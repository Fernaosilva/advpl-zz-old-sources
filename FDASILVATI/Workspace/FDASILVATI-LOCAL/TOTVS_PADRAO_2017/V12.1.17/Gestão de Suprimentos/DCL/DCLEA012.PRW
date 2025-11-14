#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "DCLEA012.CH"

#DEFINE CTMARCA  1
#DEFINE CTLACRE  2
#DEFINE CTNOVLAC 3

#DEFINE DCLEA01201 "DCLEA01201"
#DEFINE DCLEA01202 "DCLEA01202"
#DEFINE DCLEA01203 "DCLEA01203"
#DEFINE DCLEA01204 "DCLEA01204"
#DEFINE DCLEA01205 "DCLEA01205"
#DEFINE DCLEA01206 "DCLEA01206"
#DEFINE DCLEA01207 "DCLEA01207"
#DEFINE DCLEA01208 "DCLEA01208"
#DEFINE DCLEA01209 "DCLEA01209"
#DEFINE DCLEA01210 "DCLEA01210"
#DEFINE DCLEA01211 "DCLEA01211"
#DEFINE DCLEA01212 "DCLEA01212"
#DEFINE DCLEA01213 "DCLEA01213"
#DEFINE DCLEA01214 "DCLEA01214"
#DEFINE DCLEA01215 "DCLEA01215"
#DEFINE DCLEA01216 "DCLEA01216"
#DEFINE DCLEA01217 "DCLEA01217"
#DEFINE DCLEA01218 "DCLEA01218"
#DEFINE DCLEA01219 "DCLEA01219"
#DEFINE DCLEA01220 "DCLEA01220"
#DEFINE DCLEA01221 "DCLEA01221"
#DEFINE DCLEA01222 "DCLEA01222"
#DEFINE DCLEA01223 "DCLEA01223"
#DEFINE DCLEA01224 "DCLEA01224"
#DEFINE DCLEA01225 "DCLEA01225"
#DEFINE DCLEA01226 "DCLEA01226"
#DEFINE DCLEA01227 "DCLEA01227"
#DEFINE DCLEA01228 "DCLEA01228"
#DEFINE DCLEA01229 "DCLEA01229"
#DEFINE DCLEA01230 "DCLEA01230"
#DEFINE DCLEA01231 "DCLEA01231"
#DEFINE DCLEA01232 "DCLEA01232"
#DEFINE DCLEA01233 "DCLEA01233"
#DEFINE DCLEA01234 "DCLEA01234"
#DEFINE DCLEA01235 "DCLEA01235"
#DEFINE DCLEA01236 "DCLEA01236"
#DEFINE DCLEA01237 "DCLEA01237"
#DEFINE DCLEA01238 "DCLEA01238"

//------------------------------------------------------
/*/	Cadastro de Lacres TEMPLATE COMBUSTIVEIS / DCL-EST
@author Vicco
@version P11
@since 12/02/2014
/*/
//------------------------------------------------------
Function DCLEA012()

	dbSelectArea("DH8")
	dbSetOrder(2) //DH8_FILIAL+DH8_CORLAC+DH8_NROLAC
	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias("DH8")
	oBrowse:SetMenuDef("DCLEA012")
	oBrowse:SetDescription(STR0001) // Cadastro de Lacres
	oBrowse:Activate()

Return Nil

//-----------------------------------------------------
/*/	Controle de Lacres - Modelo de Dados
@author Vicco
@version P11
@since 12/02/2014
/*/
//------------------------------------------------------
Static Function ModelDef()
Local oModel   := Nil
Local oStruDH8 := FWFormStruct(1, "DH8" )

	oModel := MPFormModel():New("DCLEA012", /*bPreValidacao*/,/*bPosValidacao*/{|oModel| PosVldMdl(oModel)},/*bCommit*/,/*bCancel*/)
	oModel:AddFields("DCLEA012_DH8",/*cOwner*/,oStruDH8,/*bPreValidacao*/,/*bPosValidacao*/,/*bCarga*/)
	oModel:SetDescription(STR0001) // Cadastro de Lacres
	oModel:SetPrimaryKey({"DH8_NROLAC"})

Return oModel

//-----------------------------------------------------
/*/	Controle de Lacres - View do Cadastro
@author Vicco
@version P11
@since 12/02/2014
/*/
//------------------------------------------------------
Static Function ViewDef()
Local oView    := Nil
Local oModel   := FWLoadModel("DCLEA012")
Local oStruDH8 := FWFormStruct(2, "DH8" )

	oView := FWFormView():New()
	oView:SetModel(oModel)
	oView:AddField("VIEW_DH8",oStruDH8,"DCLEA012_DH8")
	oView:CreateHorizontalBox("FIELDS", 100)
	oView:SetOwnerView("VIEW_DH8","FIELDS")

Return oView

//-----------------------------------------------------
/*/	Controle de Lacres - Validacoes TudoOk
@author Vicco
@version P11
@since 14/04/2014
/*/
//-----------------------------------------------------
Static Function PosVldMdl(oMdl)
Local lRet  :=.T.
Local nOpcx := oMdl:GetOperation()

	If nOpcx == MODEL_OPERATION_INSERT
		If Len(Trim(M->DH8_NROLAC)) < TamSx3("DH8_NROLAC")[1]
			Help(" ",1,"DH8_NROLAC",,STR0002,2,1) // Tamanho do campo inferior ao permitido.
			lRet :=.F.
		EndIf
	EndIf

Return lRet

//-----------------------------------------------------
/*/	Controle de Lacres - Menu de opcoes
@author Vicco
@version P11
@since 12/02/2014
/*/
//------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

	ADD OPTION aRotina TITLE STR0003 ACTION "PesqBrw"          OPERATION 1 ACCESS 0 // Pesquisar
	ADD OPTION aRotina TITLE STR0004 ACTION "VIEWDEF.DCLEA012" OPERATION 2 ACCESS 0 // Visualizar
	ADD OPTION aRotina TITLE STR0005 ACTION "VIEWDEF.DCLEA012" OPERATION 3 ACCESS 0 // Incluir
	ADD OPTION aRotina TITLE STR0006 ACTION "VIEWDEF.DCLEA012" OPERATION 4 ACCESS 0 // Alterar
	ADD OPTION aRotina TITLE STR0007 ACTION "VIEWDEF.DCLEA012" OPERATION 5 ACCESS 0 // Excluir
	ADD OPTION aRotina TITLE STR0008 ACTION "DCEA12Inc"        OPERATION 3 ACCESS 0 // Inc. Lacres
	ADD OPTION aRotina TITLE STR0009 ACTION "DCEA12Est"        OPERATION 3 ACCESS 0 // Exc. Lacres

Return aRotina

//-----------------------------------------------------
/*/	Controle de Lacres - Inclusão de Lacres (Automatico)
@author Vicco
@version P11
@since 12/02/2014
/*/
//------------------------------------------------------
Function DCEA12Inc()
Local aArea   := DH8->(GetArea())
Local aCor    := {}
Local aRetSX3 := RetSx3Box(Posicione("SX3",2,"DH8_CORLAC","X3CBox()"),,,1)
Local cCorLacre := ""
Local cCor    := ""
Local cIni    := Space(TamSx3("DH8_NROLAC")[1])
Local cFin    := ""
Local nQtd    := 0
Local nX      := 0
Local nOpc    := 0
Local nTotLac := 0
Local oDlg    := Nil
Local oSize
Local cCodInst:= ""
Local cCodSIMP:= ""
Local cInst   := PadR(SuperGetMV("MV_T_INST",,""),TamSx3("DH8_CDINST")[1])
Local cSIMP   := PadR(SuperGetMV("MV_T_CSIMP",,""),TamSx3("DH8_CDSIMP")[1])

	//-- Opcoes de Cores
	For nX := 1 To Len(aRetSX3)
		aAdd(aCor,aRetSX3[nX,3])
	Next nX
	//-- Tela geracao de numeracao de lacres automatico
	DEFINE FONT oBold NAME "Arial" SIZE 0, -12  BOLD
	DEFINE MSDIALOG oDlg TITLE STR0010 FROM 0,0 TO 295,390 PIXEL // Inclusão de Lacres

		oSize := FwDefSize():New(,,,oDlg)
		oSize:AddObject( "CABECALHO",  100, 100, .T.) // Totalmente dimensionavel
		oSize:lProp 		:= .T. // Proporcional
		oSize:aMargins 	:= { 3, 3, 3, 3 } // Espaco ao lado dos objetos 0, entre eles 3
		oSize:Process() 	   // Dispara os calculos

		@ oSize:GetDimension("CABECALHO","LININI") ,oSize:GetDimension("CABECALHO","COLINI")  Say "Cor Lacre:"					Size C(055),C(008) COLOR CLR_BLUE  PIXEL OF oDlg FONT oBold
		@ oSize:GetDimension("CABECALHO","LININI") ,oSize:GetDimension("CABECALHO","COLINI")+60 MSCOMBOBOX oLacCor	Var cCor		Size C(040),C(008) COLOR CLR_BLACK PIXEL ITEMS aCor ; oLacCor:bChange := {||cCorLacre := aRetSX3[oLacCor:nAt][2]} // "Lacre Inicial:"
		@ oSize:GetDimension("CABECALHO","LININI")+18 ,oSize:GetDimension("CABECALHO","COLINI") Say "Lacre Inicial:"				Size C(055),C(008) COLOR CLR_BLUE  PIXEL OF oDlg FONT oBold
		@ oSize:GetDimension("CABECALHO","LININI")+18 ,oSize:GetDimension("CABECALHO","COLINI")+60  MsGet oLacIni Var cIni		Size C(080),C(008) COLOR CLR_BLACK PIXEL OF oDlg VALID Empty(cIni) .Or. VldCodLacr(cCorLacre,cIni) WHEN .T.
		@ oSize:GetDimension("CABECALHO","LININI")+36 ,oSize:GetDimension("CABECALHO","COLINI") Say "Qtd.Lacres:"				Size C(055),C(008) COLOR CLR_BLUE  PIXEL OF oDlg FONT oBold
		@ oSize:GetDimension("CABECALHO","LININI")+36 ,oSize:GetDimension("CABECALHO","COLINI")+60 MsGet oLacQtd		Var nQtd	Size C(080),C(008) COLOR CLR_BLACK PIXEL  OF oDlg Picture "99999" VALID VldQtdLacr(cIni,nQtd,@cFin)
		@ oSize:GetDimension("CABECALHO","LININI")+54 ,oSize:GetDimension("CABECALHO","COLINI")  Say "Lacre Final:"				Size C(055),C(008) COLOR CLR_BLUE  PIXEL OF oDlg FONT oBold
		@ oSize:GetDimension("CABECALHO","LININI")+54 ,oSize:GetDimension("CABECALHO","COLINI")+60 MsGet oLacFin		Var cFin	Size C(080),C(008) COLOR CLR_BLACK PIXEL OF oDlg WHEN .F.
		@ oSize:GetDimension("CABECALHO","LININI")+72 ,oSize:GetDimension("CABECALHO","COLINI")  Say "Cód. Inst do ARI:"		Size C(055),C(008) COLOR CLR_BLUE  PIXEL OF oDlg FONT oBold
		@ oSize:GetDimension("CABECALHO","LININI")+72 ,oSize:GetDimension("CABECALHO","COLINI")+60 MsGet cCodInst Var cInst		Size C(080),C(008) COLOR CLR_BLACK PIXEL OF oDlg F3 "D36" WHEN .T.
		@ oSize:GetDimension("CABECALHO","LININI")+90 ,oSize:GetDimension("CABECALHO","COLINI")  Say "Cód. SIMP do ARI:"		Size C(055),C(008) COLOR CLR_BLUE  PIXEL OF oDlg FONT oBold
		@ oSize:GetDimension("CABECALHO","LININI")+90 ,oSize:GetDimension("CABECALHO","COLINI")+60 MsGet cCodSIMP Var cSIMP		Size C(080),C(008) COLOR CLR_BLACK PIXEL OF oDlg F3 "D33" WHEN .T.

	ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg, {||nOpc:=1,oDlg:End()}, {||oDlg:End()})
	//-- Gravacao dos lacres
	If nOpc == 1 .And. nQtd > 0
		//-- Confirma inclusao
		cCorLac := aRetSX3[Ascan(aRetSX3, {|aBox|aBox[3] = Trim(cCor)})][2]
		For nX := 1 To nQtd
			DH8->(dbSetOrder(3)) //DH8_FILIAL+DH8_CORLAC+DH8_NROLAC+DH8_CDINST
			If !DH8->(dbSeek(xFilial("DH8")+cCorLac+cIni+cInst))
				RecLock("DH8", .T.)
				REPLACE DH8_FILIAL WITH xFilial("DH8")
				REPLACE DH8_NROLAC WITH cIni
				REPLACE DH8_CORLAC WITH cCorLac
				REPLACE DH8_STATUS WITH "L" //-- Livre
				REPLACE DH8_CDINST WITH cInst
				REPLACE DH8_CDSIMP WITH cSIMP
				DH8->(MsUnLock())
				nTotLac ++
			EndIf
			cIni := Soma1(cIni)
		Next nX
		MsgInfo(Str(nTotLac) + STR0011,DCLEA01201) // X lacre(s) gerado(s).
	EndIf

RestArea( aArea )
MbrChgLoop() //-- Nao executa esta tela novamente.
Return .T.

//-----------------------------------------------------
/*/	Controle de Lacres - Estorno de Lacres (Automatico)
@author Fabio Marchiori Sampaio
@version P12
@since 15/09/2017
/*/
//------------------------------------------------------
Function DCEA12Est()
Local aArea     := DH8->(GetArea())
Local aCor      := {}
Local aRetSX3   := RetSx3Box(Posicione("SX3",2,"DH8_CORLAC","X3CBox()"),,,1)
Local cCorLacre := ""
Local cCor      := ""
Local cIni      := Space(TamSx3("DH8_NROLAC")[1])
Local cFin      := ""
Local nQtd      := 0
Local nX        := 0
Local nOpc      := 0
Local nTotLac   := 0
Local oDlg      := Nil
Local oSize     := Nil
Local cCodInst  := ""
Local cCodSIMP  := ""
Local cInst     := PadR(SuperGetMV("MV_T_INST",,""),TamSx3("DH8_CDINST")[1])
Local cSIMP     := PadR(SuperGetMV("MV_T_CSIMP",,""),TamSx3("DH8_CDSIMP")[1])
Local nLinIni   := 1
Local nColIni   := 1
Local cCondLoop := ".F."

	//-- Opcoes de Cores
	For nX := 1 To Len(aRetSX3)
		aAdd(aCor,aRetSX3[nX,3])
	Next nX
	//-- Tela geracao de numeracao de lacres automatico
	DEFINE FONT oBold NAME "Arial" SIZE 0, -12  BOLD
	DEFINE MSDIALOG oDlg TITLE OemtoAnsi("Estorno de Lacres") FROM 0,0 TO 295,390 PIXEL

		oSize := FwDefSize():New(,,,oDlg)
		oSize:AddObject( "CABECALHO",  100, 100, .T.) // Totalmente dimensionavel
		oSize:lProp    := .T. // Proporcional
		oSize:aMargins := { 3, 3, 3, 3 } // Espaco ao lado dos objetos 0, entre eles 3
		oSize:Process() // Dispara os calculos

		nLinIni := oSize:GetDimension("CABECALHO","LININI")
		nColIni := oSize:GetDimension("CABECALHO","COLINI")

		@ nLinIni   , nColIni Say STR0016                     Size C(055),C(008) COLOR CLR_BLUE  PIXEL OF oDlg FONT oBold // "Cor Lacre:"
		@ nLinIni   , nColIni+60 MSCOMBOBOX oLacCor Var cCor  Size C(040),C(008) COLOR CLR_BLACK PIXEL ITEMS aCor ; oLacCor:bChange := {||cCorLacre := aRetSX3[oLacCor:nAt][2]} // "Lacre Inicial:"
		@ nLinIni+18, nColIni Say STR0017                     Size C(055),C(008) COLOR CLR_BLUE  PIXEL OF oDlg FONT oBold
		@ nLinIni+18, nColIni+60  MsGet oLacIni     Var cIni  Size C(080),C(008) COLOR CLR_BLACK PIXEL OF oDlg VALID Empty(cIni) .Or. VldCodLacr(cCorLacre,cIni,.T.) WHEN .T.
		@ nLinIni+36, nColIni Say STR0018                     Size C(055),C(008) COLOR CLR_BLUE  PIXEL OF oDlg FONT oBold // "Qtd.Lacres:"
		@ nLinIni+36, nColIni+60 MsGet oLacQtd      Var nQtd  Size C(080),C(008) COLOR CLR_BLACK PIXEL OF oDlg  Picture "99999" VALID VldQtdLacr(cIni,nQtd,@cFin)
		@ nLinIni+54, nColIni Say STR0019                     Size C(055),C(008) COLOR CLR_BLUE  PIXEL OF oDlg FONT oBold // "Lacre Final:"
		@ nLinIni+54, nColIni+60 MsGet oLacFin      Var cFin  Size C(080),C(008) COLOR CLR_BLACK PIXEL OF oDlg WHEN .F.
		@ nLinIni+72, nColIni Say STR0020                     Size C(055),C(008) COLOR CLR_BLUE  PIXEL OF oDlg FONT oBold // "Cód. Inst do ARI:"
		@ nLinIni+72, nColIni+60 MsGet cCodInst     Var cInst Size C(080),C(008) COLOR CLR_BLACK PIXEL OF oDlg F3 "D36" WHEN .T.
		@ nLinIni+90, nColIni Say STR0021                     Size C(055),C(008) COLOR CLR_BLUE  PIXEL OF oDlg FONT oBold // "Cód. SIMP do ARI:"
		@ nLinIni+90, nColIni+60 MsGet cCodSIMP     Var cSIMP Size C(080),C(008) COLOR CLR_BLACK PIXEL OF oDlg F3 "D33" WHEN .T.

	ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg, {|| Iif(VldExcLote(cCor,cIni,nQtd,@cInst,@cSIMP),(nOpc:=1,oDlg:End()),.T.)}, {||oDlg:End()})

	// Procede com a exclusão dos lacres
	If nOpc == 1 .And. nQtd > 0
		// Monta a condição para o Loop do While
		If !Empty(cInst)
			cCondLoop := "!(DH8->DH8_CDINST == cInst)"
		EndIf
		If !Empty(cSIMP)
			cCondLoop += Iif(!Empty(cCondLoop)," .Or. ","")+"!(DH8->DH8_CDSIMP == cSIMP)"
		EndIf
		DH8->(dbSetOrder(2)) //DH8_FILIAL+DH8_CORLAC+DH8_NROLAC+DH8_CDINST
		If DH8->(dbSeek(xFilial("DH8")+cCorLacre+cIni+cInst))
			// Somente os lacres com status 'L - Livre' serão excluídos!
			MsgAlert(STR0012,DCLEA01202)
			While !DH8->(Eof()) .And. DH8->DH8_CORLAC == cCorLacre .And. nQtd > nTotLac
				// Pula o registro se não estiver livre ou possuir um Cód. Instalação ou um Cód. SIMP diferente
				If !(DH8->DH8_STATUS == "L") .Or. &cCondLoop
					DH8->(DbSkip())
					Loop
				EndIf
				RecLock("DH8",.F.)
				DH8->(DbDelete())
				DH8->(MsUnlock())
				nTotLac++
				DH8->(DbSkip())
			EndDo
			If nTotLac > 0
				MsgInfo(Str(nTotLac)+STR0013,DCLEA01203) // X lacre(s) foram excluído(s).
			Else
				MsgInfo(STR0014,DCLEA01204) // Nenhum lacre foi excluído.
			EndIf
		Else
			MsgStop(STR0015,DCLEA01205) // Não foram encontrados lacres na Cor, Número ou Código de SIMP informado.
		EndIf
	EndIf

RestArea( aArea )
MbrChgLoop() //-- Nao executa esta tela novamente.
Return .T.

//-----------------------------------------------------
/*/ VldCodLacr
Valida o código do lacre
@author  Guilherme A. Metzger
@version P12
@since   08/02/2018
/*/
//------------------------------------------------------
Static Function VldCodLacr(cCorLacre,cIni,lEstorno)
Local aAreaAnt := DH8->(GetArea())

	If Len(AllTrim(cIni)) < TamSx3("DH8_NROLAC")[1]
		Help(" ",1,"DH8_NROLAC",,STR0002,2,1) // Tamanho do campo inferior ao permitido.
		Return .F.
	EndIf

	If !lEstorno
		Return .T.
	EndIf

	DH8->(DbSetOrder(2))
	If !DH8->(DbSeek(xFilial("DH8")+cCorLacre+cIni))
		Help(" ",1,"DH8_NROLAC",,STR0104,2,1) // "não existe na configuração especificada!"
		RestArea(aAreaAnt)
		Return .F.
	EndIf

Return .T.

//-----------------------------------------------------
/*/ VldQtdLacr
Valida o código do lacre
@author  Guilherme A. Metzger
@version P12
@since   08/02/2018
/*/
//------------------------------------------------------
Static Function VldQtdLacr(cIni,nQtd,cFin)

	If nQtd > 0
		cFin := StrZero(Val(cIni) + nQtd - 1, TamSx3("DH8_NROLAC")[1])
	Else
		cFin := ""
	EndIf

Return .T.

//-----------------------------------------------------
/*/ VldExcLote
Valida a tela de exclusão de lacres em lote
@author  Guilherme A. Metzger
@version P12
@since   08/02/2018
/*/
//------------------------------------------------------
Static Function VldExcLote(cCor,cIni,nQtd,cInst,cSIMP)

	If Empty(cCor) .Or. Empty(cIni) .Or. nQtd <= 0
		MsgStop(STR0105,DCLEA01238) // "Campos obrigatórios não foram preenchidos!"
		Return .F.
	EndIf

	If Empty(cInst)
		cInst := ""
	EndIf

	If Empty(cSIMP)
		cSIMP := ""
	EndIf

Return .T.

//-----------------------------------------------------
/*/	Controle de Lacres - Tela Principal
@author Vicco
@version P11
@since 12/02/2014
/*/
//------------------------------------------------------
Function DclVaAloc()
Local aArea     := GetArea()
Local cLine     := ""
Local oDlg      := Nil
Local lRet      := .T.
Local cCarga    := DAK->DAK_COD+"/"+DAK->DAK_SEQCAR
Local lBtnUser  := ExistBlock("TDC012BUT") //Ponto de Entrada para criação de botões adicionais na alocação e liberação de lacres
Local aBtnUser  := {}
Local cVeiculo  := ""
Local cPlaca    := ""
Local cVeiculo2 := ""
Local cPlaca2   := ""
Local cVeiculo3 := ""
Local cPlaca3   := ""

Private oListBox  := Nil
Private cCadastro := STR0022 // Alocação de Compartimentos
Private aRotina   := {	{STR0003,  "AxPesqui", 0, 1}} // Pesquisar
Private aListBox  := {}

	If	Empty(DAK->DAK_CAMINH)
		MsgAlert(STR0023, DCLEA01206) // Carga sem veículo associado.
		Return
	EndIf

	dbSelectArea("D3B")
	dbSelectArea("DHF")
	dbSelectArea("DH8")

	If !DCVA04Qry(aListBox,@cVeiculo,@cPlaca,@cVeiculo2,@cPlaca2,@cVeiculo3,@cPlaca3)
		MsgAlert(STR0024,DCLEA01207) // Informações não localizadas.
		Return
	EndIf

	aHeaders := { STR0025,; // Seq.Entrega
	              STR0026,; // Cliente
	              STR0027,; // Loja
	              STR0028,; // Produto
	              STR0029,; // Desc. Produto
	              STR0030,; // Pedido
	              STR0031,; // Item
	              STR0032,; // Seq.
	              STR0033,; // Compartimento
	              STR0034,; // Qtd. Total Pedido
	              STR0035,; // Qtd. Comp.Alocada
	              STR0036,; // Nr. Envelope
	              STR0037,; // Lacres
	              STR0038,; // Lacres Alterados
	              STR0039,; // Motivo
	              STR0040,; // Cód. Inst. ARI
	              STR0041 } // Cód. SIMP ARI

	cLine := "{"
	cLine += "aListBox[oListBox:nAT,01],"
	cLine += "aListBox[oListBox:nAT,02],"
	cLine += "aListBox[oListBox:nAT,03],"
	cLine += "aListBox[oListBox:nAT,04],"
	cLine += "aListBox[oListBox:nAT,05],"
	cLine += "aListBox[oListBox:nAT,06],"
	cLine += "aListBox[oListBox:nAT,07],"
	cLine += "aListBox[oListBox:nAT,08],"
	cLine += "aListBox[oListBox:nAT,09],"
	cLine += "aListBox[oListBox:nAT,10],"
	cLine += "aListBox[oListBox:nAT,11],"
	cLine += "aListBox[oListBox:nAT,12],"
	If D3B->(FieldPos("D3B_LACANT")) > 0
		cLine += "aListBox[oListBox:nAT,13],"
		cLine += "aListBox[oListBox:nAT,14],"
		cLine += "aListBox[oListBox:nAT,15],"
		cLine += "aListBox[oListBox:nAT,16],"
		cLine += "aListBox[oListBox:nAT,17]}"
	Else
		cLine += "aListBox[oListBox:nAT,13]}"
	EndIf
	bLine := &( "{ || " + cLine + " }" )

	aSize    := MsAdvSize(.F. )
	aObjects := {}
	AAdd( aObjects, { 100, 040, .T., .F., .T.  } )
	AAdd( aObjects, { 100, 100, .T., .T. } )
	AAdd( aObjects, { 100, 020, .F., .F. } )

	If lBtnUser
		AAdd( aObjects, { 100, 020, .F., .F. } )
	EndIf

	aInfo   := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3, .T. }
	aPosObj := MsObjSize( aInfo, aObjects, .T. )

	DEFINE MSDIALOG oDlg TITLE STR0022 From aSize[7],0 to aSize[6],aSize[5] PIXEL // Alocação de Compartimentos
		oPanel := TPanel():New(aPosObj[1,1],aPosObj[1,2],"",oDlg,,,,,CLR_WHITE,(aPosObj[1,3]), (aPosObj[1,4]), .T.,.T.)
		@ 007,005 SAY "Carga"     SIZE 25,10 OF oPanel PIXEL
		@ 005,030 MSGET cCarga    SIZE 40,10 OF oPanel PIXEL WHEN .F.
		@ 027,005 SAY "Veiculo"   SIZE 25,10 OF oPanel PIXEL
		@ 025,030 MSGET cVeiculo  SIZE 60,10 OF oPanel PIXEL WHEN .F.
		@ 027,110 SAY "Placa"     SIZE 25,10 OF oPanel PIXEL
		@ 025,135 MSGET cPlaca    SIZE 40,10 OF oPanel PIXEL WHEN .F.
		@ 027,195 SAY "Veiculo 2" SIZE 25,10 OF oPanel PIXEL
		@ 025,220 MSGET cVeiculo2 SIZE 60,10 OF oPanel PIXEL WHEN .F.
		@ 027,300 SAY "Placa 2"   SIZE 25,10 OF oPanel PIXEL
		@ 025,325 MSGET cPlaca2   SIZE 40,10 OF oPanel PIXEL WHEN .F.
		@ 027,385 SAY "Veiculo 3" SIZE 25,10 OF oPanel PIXEL
		@ 025,410 MSGET cVeiculo3 SIZE 60,10 OF oPanel PIXEL WHEN .F.
		@ 027,490 SAY "Placa 3"   SIZE 25,10 OF oPanel PIXEL
		@ 025,515 MSGET cPlaca3   SIZE 40,10 OF oPanel PIXEL WHEN .F.
		//-- Compartimentos
		@ aPosObj[2,1],aPosObj[2,2] LISTBOX oListBox Fields SIZE aPosObj[2,4]-aPosObj[2,2],aPosObj[2,3]-aPosObj[2,1]  OF oDlg PIXEL
		oListBox:aHeaders := aHeaders
		oListBox:SetArray( aListBox )
		oListBox:bLine := bLine
		//-- Botoes da tela do monitor.
		@ aPosObj[3,1],aPosObj[3,4] - 100 BUTTON oBtn01 PROMPT STR0042 ACTION DCVA04Exe(1) OF oDlg PIXEL SIZE 035,011 // Alocar
		@ aPosObj[3,1],aPosObj[3,4] - 060 BUTTON oBtn02 PROMPT STR0043 ACTION DCVA04Exe(2) OF oDlg PIXEL SIZE 035,011 // Estornar
		@ aPosObj[3,1],aPosObj[3,4] - 020 BUTTON oBtn03 PROMPT STR0044 ACTION DCVA04Exe(3) OF oDlg PIXEL SIZE 035,011 // Lib. Lacr.
		@ aPosObj[3,1],aPosObj[3,4] + 020 BUTTON oBtn04 PROMPT STR0045 ACTION DCVA04Exe(4) OF oDlg PIXEL SIZE 035,011 // Est. Lacr.
		@ aPosObj[3,1],aPosObj[3,4] + 060 BUTTON oBtn05 PROMPT STR0046 ACTION DCVA04Exe(5) OF oDlg PIXEL SIZE 035,011 // Envelope
		@ aPosObj[3,1],aPosObj[3,4] + 100 BUTTON oBtn06 PROMPT STR0047 ACTION IncSIMP()    OF oDlg PIXEL SIZE 035,011 // Cód. SIMP
		@ aPosObj[3,1],aPosObj[3,4] + 140 BUTTON oBtn07 PROMPT STR0048 ACTION TDCVR004()   OF oDlg PIXEL SIZE 035,011 // Relatório

		If lBtnUser
			@ aPosObj[3,1],aPosObj[3,4] + 180 BUTTON oBtn08 PROMPT STR0049 ACTION oDlg:End() OF oDlg PIXEL SIZE 035,011 // Sair
			aBtnUser := ExecBlock("TDC012BUT",.F.,.F.)
			If	ValType(aBtnUser) == "A" .And. Len(aBtnUser) > 0
				@ aPosObj[3,1],aPosObj[3,4] + 180 + 40 BUTTON oBtnUser PROMPT aBtnUser[1] ACTION Eval(aBtnUser[2],aListBox[oListBox:nAT,04],aListBox[ oListBox:nAT,06 ],aListBox[ oListBox:nAT,07 ],aListBox[ oListBox:nAT,08 ],aListBox[ oListBox:nAT,09 ], oListBox:nAT) OF oDlg PIXEL SIZE 035,011	//-- "Descricao do Usuario"
			EndIf
		Else
			@ aPosObj[3,1],aPosObj[3,4] + 180 BUTTON oBtn08 PROMPT STR0049 ACTION oDlg:End()   OF oDlg PIXEL SIZE 035,011 // Sair
		EndIf

	ACTIVATE MSDIALOG oDlg

RestArea(aArea)
Return Nil

//-----------------------------------------------------
/*/	Controle de Lacres - Query Tela Principal
@author Vicco
@version P11
@since 12/02/2014
/*/
//------------------------------------------------------
Static Function DCVA04Qry(aListBox,cVeiculo,cPlaca,cVeiculo2,cPlaca2,cVeiculo3,cPlaca3)
Local aAreaAnt  := GetArea()
Local cQuery    := ""
Local cAliasQry := "DCVSC9"
Local lRet      := .F.
Local cMotivo   := ""
Local lDakVeics := DAK->(FieldPos("DAK_VEIC2")) > 0 .And. DAK->(FieldPos("DAK_VEIC3")) > 0

	cQuery := "SELECT DISTINCT SC9.C9_SEQENT,"
	cQuery +=                " SC9.C9_CLIENTE,"
	cQuery +=                " SC9.C9_LOJA,"
	cQuery +=                " SC9.C9_PRODUTO,"
	cQuery +=                " SC9.C9_PEDIDO,"
	cQuery +=                " SC9.C9_ITEM,"
	cQuery +=                " SC9.C9_SEQUEN,"
	cQuery +=                " SC9.C9_QTDLIB,"
	cQuery +=                " SB1.B1_DESC,"
	cQuery +=                " DA3.DA3_DESC,"
	cQuery +=                " DA3.DA3_PLACA,"
	If lDakVeics
		cQuery +=                " DA3B.DA3_DESC  DSC_VEIC2,"
		cQuery +=                " DA3B.DA3_PLACA PLC_VEIC2,"
		cQuery +=                " DA3C.DA3_DESC  DSC_VEIC3,"
		cQuery +=                " DA3C.DA3_PLACA PLC_VEIC3,"
	EndIf
	If D3B->(FieldPos("D3B_LACANT")) > 0
		cQuery +=             " D3B_NROCOM,"
		cQuery +=             " ISNULL(D3B.D3B_QTDPED,0) D3B_QTDPED,"
		cQuery +=             " D3B_NROENV,"
		cQuery +=             " D3B_LACRES,"
		cQuery +=             " D3B_LACANT,"
		cQuery +=             " D3B_MOTINU,"
		cQuery +=             " D3B_CDSIMP,"
		cQuery +=             " D3B_CDINST"
	Else
		cQuery +=             " D3B_NROCOM,"
		cQuery +=             " ISNULL(D3B.D3B_QTDPED,0) D3B_QTDPED,"
		cQuery +=             " D3B_NROENV,"
		cQuery +=             " D3B_LACRES "
	EndIf
	cQuery +=  " FROM "+RetSqlName("SC9")+" SC9"
	cQuery += " INNER JOIN "+RetSqlName("SB1")+" SB1"
	//-- Produtos
	cQuery +=    " ON SB1.B1_FILIAL  = '"+xFilial("SB1")+"'"
	cQuery +=   " AND SB1.B1_COD     = SC9.C9_PRODUTO"
	cQuery +=   " AND SB1.D_E_L_E_T_ = ' '"
	//-- Veiculos
	cQuery += " INNER JOIN "+RetSqlName("DA3")+" DA3"
	cQuery +=    " ON DA3.DA3_FILIAL = '"+xFilial("DA3")+"'"
	cQuery +=   " AND DA3.DA3_COD    = '"+DAK->DAK_CAMINH+"'"
	cQuery +=   " AND DA3.D_E_L_E_T_ = ' '"
	If lDakVeics
		//-- Veiculos B
		cQuery +=  " LEFT JOIN "+RetSqlName("DA3") + " DA3B"
		cQuery +=    " ON DA3B.DA3_FILIAL = '"+xFilial("DA3")+"'"
		cQuery +=   " AND DA3B.DA3_COD    = '"+DAK->DAK_VEIC2+"'"
		cQuery +=   " AND DA3B.D_E_L_E_T_ = ' '"
		//-- Veiculos C
		cQuery +=  " LEFT JOIN "+RetSqlName("DA3") + " DA3C"
		cQuery +=    " ON DA3C.DA3_FILIAL = '"+xFilial("DA3")+"'"
		cQuery +=   " AND DA3C.DA3_COD    = '"+DAK->DAK_VEIC3+"'"
		cQuery +=   " AND DA3C.D_E_L_E_T_ = ' '"
	EndIf
	//-- Compartimentos alocados
	cQuery += "  LEFT JOIN "+RetSqlName("D3B")+" D3B"
	cQuery += "    ON D3B.D3B_FILIAL = '"+xFilial("D3B")+"'"
	cQuery += "   AND D3B.D3B_CODCAR = '"+DAK->DAK_COD+"'"
	cQuery += "   AND D3B.D3B_SEQCAR = '"+DAK->DAK_SEQCAR+"'"
	cQuery += "   AND D3B.D3B_PEDIDO = SC9.C9_PEDIDO"
	cQuery += "   AND D3B.D3B_CODPRO = SC9.C9_PRODUTO"
	cQuery += "   AND D3B.D_E_L_E_T_ = ' '"
	//-- Pedidos de Vendas
	cQuery += " WHERE SC9.C9_FILIAL  = '"+xFilial("SC9")+"'"
	cQuery += "   AND SC9.C9_CARGA   = '"+DAK->DAK_COD+"'"
	cQuery += "   AND SC9.C9_SEQCAR  = '"+DAK->DAK_SEQCAR+"'"
	cQuery += "   AND SC9.D_E_L_E_T_ = ' '"
	cQuery += " ORDER BY C9_SEQENT, C9_CLIENTE, C9_LOJA, C9_PRODUTO, C9_PEDIDO, C9_ITEM, C9_SEQUEN, D3B_NROCOM"
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry, .F., .T.)
	If !(cAliasQry)->(Eof())
		cVeiculo  := DAK->DAK_CAMINH+" - "+Trim((cAliasQry)->DA3_DESC)
		cPlaca    := (cAliasQry)->DA3_PLACA
		If lDakVeics
			cVeiculo2 := DAK->DAK_VEIC2+" - "+AllTrim((cAliasQry)->DSC_VEIC2)
			cPlaca2   := (cAliasQry)->PLC_VEIC2
			cVeiculo3 := DAK->DAK_VEIC3+" - "+AllTrim((cAliasQry)->DSC_VEIC3)
			cPlaca3   := (cAliasQry)->PLC_VEIC3
		EndIf
		lRet      := .T.
		While !(cAliasQry)->(Eof())
			If D3B->(FieldPos("D3B_LACANT")) > 0
				Aadd(aListBox,Array(17))
			Else
				Aadd(aListBox,Array(13))
			EndIf
			aListBox[Len(aListBox),01] := (cAliasQry)->C9_SEQENT
			aListBox[Len(aListBox),02] := (cAliasQry)->C9_CLIENTE
			aListBox[Len(aListBox),03] := (cAliasQry)->C9_LOJA
			aListBox[Len(aListBox),04] := (cAliasQry)->C9_PRODUTO
			aListBox[Len(aListBox),05] := (cAliasQry)->B1_DESC
			aListBox[Len(aListBox),06] := (cAliasQry)->C9_PEDIDO
			aListBox[Len(aListBox),07] := (cAliasQry)->C9_ITEM
			aListBox[Len(aListBox),08] := (cAliasQry)->C9_SEQUEN
			aListBox[Len(aListBox),09] := (cAliasQry)->D3B_NROCOM
			aListBox[Len(aListBox),10] := Transform((cAliasQry)->C9_QTDLIB ,X3Picture("C9_QTDLIB"))
			aListBox[Len(aListBox),11] := Transform((cAliasQry)->D3B_QTDPED,X3Picture("C9_QTDLIB"))
			aListBox[Len(aListBox),12] := (cAliasQry)->D3B_NROENV
			aListBox[Len(aListBox),13] := (cAliasQry)->D3B_LACRES
			If D3B->(FieldPos("D3B_LACANT")) > 0
				If !Empty((cAliasQry)->D3B_MOTINU)
					cMotivo := FWGetSX5("EV",(cAliasQry)->D3B_MOTINU)[4]
					cMotivo := (cAliasQry)->D3B_MOTINU + ' - ' + cMotivo
				EndIf
				If !Empty((cAliasQry)->D3B_LACANT)
					aListBox[Len(aListBox),14] := AllTrim((cAliasQry)->D3B_LACANT)
					aListBox[Len(aListBox),15] := AllTrim(cMotivo)
				Else
					aListBox[Len(aListBox),14] := " "
					aListBox[Len(aListBox),15] := " "
				EndIf
			EndIf
			aListBox[Len(aListBox),16] := (cAliasQry)->D3B_CDINST
			aListBox[Len(aListBox),17] := (cAliasQry)->D3B_CDSIMP

			(cAliasQry)->(DbSkip())
		EndDo
	EndIf
	(cAliasQry)->(dbCloseArea())

RestArea(aAreaAnt)
Return lRet

//-----------------------------------------------------
/*/	Controle de Lacres - Processamento - Alocar/Estornar Compartimentos e Associar/Estornar Lacres
@author Vicco
@version P11
@since 12/02/2014
/*/
//------------------------------------------------------
Static Function DCVA04Exe(nAcao)
Local aArea     := GetArea()
Local aLacres   := {}
Local aRetSX3   := {}
Local aSaldos   := {}
Local aGrvSC5   := {}
Local aRecDH8   := {}
Local aRecD3B   := {}
Local aRecSC5   := {}
Local cAlias    := "DCVCMP"
Local cAliasSC9 := "SLDSC9"
Local cQuery    := ""
Local cPedido   := ""
Local cLacres   := ""
Local cCorLac   := ""
Local cCorTxt   := ""
Local cPedEnv   := ""
Local cPedLac   := ""
Local cMsgErr   := ""
Local cEnv      := Space(TamSx3("D3B_NROENV")[1])
Local cComp     := Space(TamSx3("D3B_NROCOM")[1])
Local lC5TENVT  := SC5->(FieldPos("C5_SLENVT")) > 0
Local nComp     := 0
Local nCapac    := 0
Local nPedCom   := 0
Local nQtdPed   := 0
Local nCont     := 0
Local nPos1     := 0
Local nPos2     := 0
Local nPos3     := 0
Local nPos4     := 0
Local nPosIni   := 0
Local nTotLac   := 0
Local nOpc      := 0
Local lRet      := .T.
Local lDigComp  := .F.
Local lDigEnv   := .F.
Local bLineBkp  := oListBox:bLine
Local oDlgCmp   := Nil
Local cCmpUsr   := SuperGetMV("MV_CMPUSR",,"C5_MENNOTA")
Local lCompParc := SuperGetMV("MV_CMPPAR",.F.,.F.) //-- Permite o uso de compartimentos parciais
Local oSize
Local cCdInst   := ""
Local cCdSIMP   := ""

Default nAcao   := 1

Private aCapac  := {}
Private cCliente:= ""
Private cCodPro := ""

	cCliente :=     aListBox[oListBox:nAt,02]
	cCodPro  :=     aListBox[oListBox:nAt,04]
	cPedido  :=     aListBox[oListBox:nAt,06]
	nQtdPed  := Val(aListBox[oListBox:nAt,10])
	nComp    := Val(aListBox[oListBox:nAt,11])
	cLacres  :=     aListBox[oListBox:nAt,13]

	If	DAK->DAK_FEZNF == "1"
		If nAcao == 4 .And. D3B->(FieldPos("D3B_LACANT")) > 0
			If MsgYesNo(STR0050,DCLEA01208) // A carga já encontra-se faturada! Deseja inutilizar o lacre?
				cLacres  := aListBox[oListBox:nAt,13]
				AltLacre(cLacres,cPedido)
			EndIf
		Else
			MsgStop(STR0051,DCLEA01209) // A carga já encontra-se faturada!
		EndIf
		Return Nil
	EndIf

	//-- Validar conteudo parametro MV_CMPUSR
	If (Empty(cCmpUsr) .Or. SC5->(FieldPos(cCmpUsr)) == 0)
		cCmpUsr := "C5_MENNOTA"
	EndIf

	If nAcao == 4
		If Empty(cLacres)
			MsgAlert(STR0052,DCLEA01210) // "Lacres não associados."
			lRet := .F.
		EndIf
	ElseIf nAcao == 5
		//-- Cliente solicitou Envelope de Seguranca Amostra-Testemunha
		lDigEnv := .T.
	Else
		If !Empty(cLacres)
			MsgAlert(STR0053,DCLEA01211) // "Lacres já associados."
			lRet := .F.
		EndIf
		If lRet
			If nAcao == 1
				If nComp >= nQtdPed
					MsgAlert(STR0054,DCLEA01212) // "Pedido/Produto já alocado."
					lRet := .F.
				EndIf
				lDigComp := .T.
				lDigEnv  := .T.
			ElseIf nAcao == 2
				If nComp == 0
					MsgAlert(STR0055,DCLEA01213) // "Pedido/Produto não alocado."
					lRet := .F.
				EndIf
			ElseIf nAcao == 3
				//-- Verificar se existem compartimentos vazios ou parcialmente ocupados.
				If !Empty(aListBox[oListBox:nAt,16]) .And. !Empty(aListBox[oListBox:nAt,17])
					If aScan(aListBox,{|x|Empty(x[09])}) > 0
						lRet := .F.
						cMsgErr := STR0056 // "Existem produtos não alocados em compartimentos."
						MsgAlert(STR0057+CRLF+cMsgErr,DCLEA01214) // "Não foi possível associar os lacres."
					Else
						aRetSX3 := RetSx3Box(Posicione("SX3",2,"DH8_CORLAC","X3CBox()"),,,1)
					EndIf
				Else
					MsgAlert(STR0058,DCLEA01215) // "Para a liberação do lacre, e necessário informar o Cód. Instalação e Cód. SIMP."
					lRet := .F.
				EndIf
			EndIf
		EndIf
	EndIf

	If lRet
		//-- Posiciona no Pedido de Vendas do produto
		If lDigEnv
			If nAcao == 1 .Or. nAcao == 5
				SC5->(dbSetOrder(1))
				If	SC5->(MsSeek(xFilial("SC5")+cPedido))
					//-- Verificar se cliente solicitou Envelope de Seguranca Amostra-Testemunha
					lDigEnv := iif(lC5TENVT,SC5->C5_SLENVT == '1',.F.)
					If nAcao == 5 //-- Informar Numero Envelope Seguranca amostra-testemunha
						If !lDigEnv
							MsgAlert(STR0059,DCLEA01216) // "Cliente não solicitou Envelope de Seguranca Amostra-Testemunha."
							lRet := .F.
						ElseIf Empty(nComp)
							MsgAlert(STR0060,DCLEA01217) // "Compartimento não informado."
							lRet := .F.
						EndIf
					EndIf
				EndIf
			EndIf
		EndIf
	EndIf

	If lRet
		//-- Retorna Compartimentos Veiculo X Compartimento alocados
		cQuery := "SELECT DHF.DHF_NROCOM, DHF.DHF_NROLAC, ISNULL(DHF.DHF_CAPAC, 0) DHF_CAPAC,"
		cQuery += " D3B.D3B_PEDIDO, D3B.D3B_CODPRO, ISNULL(D3B.D3B_QTDPED,0) D3B_QTDPED,"
		cQuery += "	D3B.D3B_LACRES, D3B.D3B_NROENV, D3B.D3B_CDINST, D3B.D3B_CDSIMP, D3B.R_E_C_N_O_ RECD3B, SC5.C5_CLIENTE"+iif(lC5TENVT,", SC5.C5_T_ENVT ","")
		cQuery += "      FROM " + RetSqlName("DHF") + " DHF "
		//-- cargas x Compartimentos
		cQuery += " LEFT JOIN " + RetSqlName("D3B") + " D3B "
		cQuery += "    ON D3B.D3B_FILIAL = '" + xFilial("D3B")  + "'"
		cQuery += "   AND D3B.D3B_CODCAR = '" + DAK->DAK_COD    + "'"
		cQuery += "   AND D3B.D3B_SEQCAR = '" + DAK->DAK_SEQCAR + "'"
		cQuery += "   AND D3B.D3B_NROCOM = DHF.DHF_NROCOM"
		cQuery += "   AND D3B.D_E_L_E_T_ = ' '"
		If nAcao == 2 .Or. nAcao == 5
			//-- Verifica estorno do compartimento selecionado.
			cComp  := aListBox[oListBox:nAt,09]
			cEnv   := aListBox[oListBox:nAt,12]
			cQuery += "   AND D3B.D3B_NROCOM = '" + cComp + "'"
		EndIf
		//-- Pedido de Vendas
		cQuery += " LEFT JOIN " + RetSqlName("SC5") + " SC5 "
		cQuery += "    ON SC5.C5_FILIAL  = '" + xFilial("SC5") + "'"
		cQuery += "   AND SC5.C5_NUM     = D3B.D3B_PEDIDO" // '" + cPedido + "'"
		cQuery += "   AND SC5.D_E_L_E_T_ = ' '"
		//-- Filtros
		cQuery += " WHERE DHF.DHF_FILIAL = '" + xFilial("DHF")  + "'"
		cQuery += "   AND DHF.DHF_CODVEI = '" + DAK->DAK_CAMINH + "'"
		cQuery += "   AND DHF.D_E_L_E_T_ = ' ' "
		cQuery += " ORDER BY DHF_FILIAL, DHF_NROCOM"
		cQuery := ChangeQuery(cQuery)
		DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAlias, .F., .T.)
		If !(cAlias)->(Eof())
			Begin Transaction
				While (!(cAlias)->(Eof()))
					If nAcao == 1 //-- Alocar Compartimento
						If (cAlias)->D3B_PEDIDO == cPedido .And. (cAlias)->D3B_CODPRO == cCodPro
							nPedCom += (cAlias)->D3B_QTDPED
						EndIf
						If aScan(aCapac,{|x|x[1]==(cAlias)->DHF_NROCOM}) == 0
							Aadd(aCapac,Array(5))
							aCapac[Len(aCapac),1] := (cAlias)->DHF_NROCOM
							aCapac[Len(aCapac),2] := (cAlias)->DHF_CAPAC
							aCapac[Len(aCapac),3] := (cAlias)->D3B_QTDPED
							aCapac[Len(aCapac),4] := (cAlias)->D3B_CODPRO
							aCapac[Len(aCapac),5] := (cAlias)->C5_CLIENTE
						Else
							aCapac[Len(aCapac),3] += (cAlias)->D3B_QTDPED
						EndIf
					ElseIf nAcao == 2 //-- Estornar Compartimento
						nCapac := (cAlias)->DHF_CAPAC
					ElseIf nAcao == 3 //-- Liberar Lacres
						If aScan(aCapac,{|x|x[1]==(cAlias)->DHF_NROCOM}) == 0
							Aadd(aCapac,Array(5))
							aCapac[Len(aCapac),1] := (cAlias)->DHF_NROCOM
							aCapac[Len(aCapac),2] := (cAlias)->DHF_CAPAC-(cAlias)->D3B_QTDPED
							aCapac[Len(aCapac),3] := (cAlias)->D3B_QTDPED
							aCapac[Len(aCapac),4] := (cAlias)->D3B_CODPRO
							aCapac[Len(aCapac),5] := (cAlias)->C5_CLIENTE
						Else
							aCapac[Len(aCapac),2] -= (cAlias)->D3B_QTDPED
							aCapac[Len(aCapac),3] += (cAlias)->D3B_QTDPED
						EndIf
						If (cAlias)->DHF_NROCOM <> cComp .And. !Empty((cAlias)->D3B_PEDIDO)
							nCont   := 0
							cComp   := (cAlias)->DHF_NROCOM
							nTotLac := (cAlias)->DHF_NROLAC
							cCorLac := "X"
							cLacres := ""
							SB1->(dbSetOrder(1)) //B1_FILIAL+B1_COD
							If SB1->(dbSeek(xFilial("SB1")+(cAlias)->D3B_CODPRO) .And. !Empty(B1_COLOR))
								cCorLac := Left(SB1->B1_COLOR,1)
								cCdInst := (cAlias)->D3B_CDINST
								cCdSIMP := (cAlias)->D3B_CDSIMP
							EndIf
							nPosIni := Ascan(aRetSX3, {|aBox|aBox[2] = Trim(cCorLac)})
							If nPosIni > 0
								cCorTxt := Trim(aRetSX3[nPosIni][3])
							Else
								cCorTxt := ""
							EndIf
							//-- Pesquisar lacres livres com base na cor do produto e o código da instalação
							DH8->(dbSetOrder(4)) //DH8_FILIAL+DH8_CORLAC+DH8_NROLAC+DH8_CDINST
							DH8->(dbSeek(xFilial("DH8")+cCorLac+cCdInst))
							While DH8->(!Eof() .And. DH8_FILIAL+DH8_CORLAC+DH8_CDINST == xFilial("DH8")+cCorLac+cCdInst)
								If DH8->DH8_STATUS == "L"
									aAdd(aRecDH8,DH8->(RecNo()))
									cLacres += cCorLac+DH8->DH8_NROLAC+";"
									RecLock("DH8", .F.)
									REPLACE DH8_STATUS WITH "U" //-- USADO
									If ColumnPos( 'DH8_CLIENT' ) > 0
										REPLACE DH8_CLIENT WITH (cAlias)->C5_CLIENTE //-- Cliente que ira utilizar o lacre
										REPLACE DH8_LOJACL WITH (cAlias)->C5_LOJACLI //--
									EndIf
									MsUnLock()
									nCont++ //-- Contador de lacres usados no compartimento
									If nCont >= nTotLac
										Exit
									EndIf
								EndIf
								DH8->(dbSkip())
							EndDo
							If nCont < nTotLac
								cMsgErr := WmsFmtMsg(STR0061,{{"[VAR01]",cCorTxt},{"[VAR02]",cCdInst}}) // "Não encontrou Lacres disponíveis ([VAR01]), Cód. Instalação ([VAR02])."
								lRet := .F.
								Exit
							EndIf
						EndIf
						If lRet .And. (cAlias)->RECD3B > 0
							//-- Gravar lacres no compartimento.
							aAdd(aRecD3B,(cAlias)->RECD3B)
							D3B->(dbGoto((cAlias)->RECD3B))
							RecLock("D3B", .F.)
							REPLACE D3B_LACRES WITH cLacres
							MsUnLock()
							//-- Array Pedido de Vendas
							nPos1 := aScan(aGrvSC5,{|x|x[1]==(cAlias)->D3B_PEDIDO})
							If nPos1 == 0
								aAdd(aGrvSC5,{(cAlias)->D3B_PEDIDO,{(cAlias)->D3B_NROENV},{{cCorTxt,{}}}})
								nPos1 := Len(aGrvSC5)
							EndIf
							//-- Array Numeros de Envelope
							nPos2 := aScan(aGrvSC5[nPos1,2],{|x|x==(cAlias)->D3B_NROENV})
							If nPos2 == 0
								aAdd(aGrvSC5[nPos1,2],(cAlias)->D3B_NROENV)
							EndIf
							//-- Array Numeros de Lacres
							nPos3 := aScan(aGrvSC5[nPos1,3],{|x|x[1]==cCorTxt})
							If nPos3 == 0
								aAdd(aGrvSC5[nPos1,3],{cCorTxt,{}})
								nPos3 := Len(aGrvSC5[nPos1,3])
							EndIf
							aAdd(aGrvSC5[nPos1,3,nPos3,2],cLacres)
						EndIf
						//-- Acumular saldos de pedidos alocados
							  nPos := aScan(aSaldos,{|x| x[1] == (cAlias)->D3B_PEDIDO .And. x[2] == (cAlias)->D3B_CODPRO})
							  If nPos == 0
							Aadd(aSaldos,Array(3))
							nPos := Len(aSaldos)
							aSaldos[nPos,1] := (cAlias)->D3B_PEDIDO
							aSaldos[nPos,2] := (cAlias)->D3B_CODPRO
							aSaldos[nPos,3] := 0
						EndIf
						aSaldos[nPos,3] += (cAlias)->D3B_QTDPED
					ElseIf nAcao == 4 //-- Estonar Lacres
						If !Empty((cAlias)->D3B_LACRES)
							cLacres := (cAlias)->D3B_LACRES
							aLacres := Str2Arr(cLacres,";")
							//-- Estorno dos lacres usados
							For nCont := 1 To Len(aLacres)
								DH8->(dbSetOrder(2)) //DH8_FILIAL+DH8_CORLAC+DH8_NROLAC
								If DH8->(dbSeek(xFilial("DH8")+aLacres[nCont]))
									RecLock("DH8", .F.)
									REPLACE DH8_STATUS WITH "L" //-- Livre
									If ColumnPos( 'DH8_CLIENT' ) > 0
										REPLACE DH8_CLIENT WITH "" //--
										REPLACE DH8_LOJACL WITH "" //--
									EndIf
									MsUnLock()
								EndIf
							Next nCont
							//-- Estorno dos lacres dos compartimentos.
							D3B->(dbGoto((cAlias)->RECD3B))
							RecLock("D3B", .F.)
							REPLACE D3B_LACRES WITH ""
							MsUnLock()
							//-- Estorno dos lacres e envelopes da mensagem p/nota (C5_MENNOTA) do Pedido de Vendas (MV_CMPUSR).
							SC5->(dbSetOrder(1))
							If SC5->(dbSeek(xFilial("SC5")+(cAlias)->D3B_PEDIDO))
								aAdd(aRecSC5,SC5->(RecNo()))
								RecLock("SC5", .F.)
								&(cCmpUsr) := ""
								MsUnLock()
							EndIf
						EndIf
					EndIf
					(cAlias)->(DbSkip())
				EndDo
				//-- Gravacao dos lacres e envelopes da mensagem p/nota (C5_MENNOTA) do Pedido de Vendas (MV_CMPUSR).
				If nAcao == 3 //-- Liberar Lacres
					If lRet
						//-- Verificar se existem compartimentos parcialmente ocupados.
						If lCompParc
							If aScan(aCapac,{|x|x[2]>0}) > 0
								If MsgYesNo(STR0062,DCLEA01218) // "Existem compartimentos vazios ou parcialmente ocupados, deseja continuar?"
									lRet := .T.
								Else
									lRet := .F.
								EndIf
							EndIf
						Else
							If aScan(aCapac,{|x|x[2]>0 .And. x[3]>0}) > 0
								cMsgErr := STR0063 // "Existem compartimentos parcialmente ocupados."
								lRet := .F.
							EndIf
						EndIf
					EndIf
					If lRet
						//-- Verificar saldos de pedidos alocados
						For nCont := 1 To Len(aSaldos)
							cQuery := "SELECT SUM(SC9.C9_QTDLIB) SLDPED "
							cQuery += "      FROM " + RetSqlName("SC9") + " SC9 "
							cQuery += " WHERE SC9.C9_FILIAL  = '" + xFilial("SC9")   + "'"
							cQuery += "   AND SC9.C9_PEDIDO  = '" + aSaldos[nCont,1] + "'"
							cQuery += "   AND SC9.C9_PRODUTO = '" + aSaldos[nCont,2] + "'"
							cQuery += "   AND SC9.C9_CARGA   = '" + DAK->DAK_COD     + "'"
							cQuery += "   AND SC9.C9_SEQCAR  = '" + DAK->DAK_SEQCAR  + "'"
							cQuery += "   AND SC9.D_E_L_E_T_ = ' ' "
							cQuery := ChangeQuery(cQuery)
							DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasSC9, .F., .T.)
							If (cAliasSC9)->(!Eof())
								If aSaldos[nCont,3] < (cAliasSC9)->SLDPED
									(cAliasSC9)->(dbCloseArea())
									cMsgErr := STR0064 // "Existem produtos não alocados em compartimentos."
									lRet := .F.
									Exit
								EndIf
							EndIf
							(cAliasSC9)->(dbCloseArea())
						Next nCont
					EndIf
					If lRet
						//-- Gravacao da Mensagem da Nota Fiscal no Pedido de Vendas conforme parametro MV_CMPUSR
						For nPos1 := 1 To Len(aGrvSC5)
							SC5->(dbSetOrder(1))
							If SC5->(dbSeek(xFilial("SC5")+aGrvSC5[nPos1,1]))
								cPedEnv := ""
								//-- Array Numeros de Envelope
								For nPos2 := 1 To Len(aGrvSC5[nPos1,2])
									If !Empty(aGrvSC5[nPos1,2,nPos2])
										cPedEnv += aGrvSC5[nPos1,2,nPos2]+";"
									EndIf
								Next nPos2
								If !Empty(cPedEnv)
									cPedEnv := STR0065+cPedEnv // "Nr. Envelope Amostra-Testemunha:"
								EndIf
								cPedLac := STR0037+":" // "Lacres"
								//-- Array Numeros de Lacres
								For nPos3 := 1 To Len(aGrvSC5[nPos1,3])
									cPedLac += " "+aGrvSC5[nPos1,3,nPos3,1]+":"
									For nPos4 := 1 To Len(aGrvSC5[nPos1,3,nPos3,2])
										cPedLac += aGrvSC5[nPos1,3,nPos3,2,nPos4]
									Next nPos4
								Next nPos3
								RecLock("SC5", .F.)
								&(cCmpUsr) := cPedLac+cPedEnv  + ' / ' + STR0066 + cCdInst + ' / ' + STR0067 + cCdSIMP // 'Cod. Instalacao ARI: ' // 'Cod. SIMP ARI '
								MsUnLock()
							EndIf
						Next nPos1
					Else
						//-- Estorno dos Lacres usados
						For nCont := 1 To Len(aRecDH8)
							DH8->(dbGoto(aRecDH8[nCont]))
							RecLock("DH8", .F.)
							REPLACE DH8_STATUS WITH "L" //-- LIVRE
							If ColumnPos( 'DH8_CLIENT' ) > 0
								REPLACE DH8_CLIENT WITH "" //--
								REPLACE DH8_LOJACL WITH "" //--
							EndIf
							MsUnLock()
						Next nCont
						For nCont := 1 To Len(aRecD3B)
							D3B->(dbGoto(aRecD3B[nCont]))
							RecLock("D3B", .F.)
							REPLACE D3B_LACRES WITH ""
							MsUnLock()
						Next nCont
						For nCont := 1 To Len(aRecSC5)
							SC5->(dbGoto(aRecSC5[nCont]))
							RecLock("SC5", .F.)
							&(cCmpUsr) := ""
							MsUnLock()
						Next nCont
					EndIf
				EndIf
			End Transaction
		EndIf
		(cAlias)->(dbCloseArea())
		If nAcao == 3
			If lRet
				MsgInfo(STR0068,DCLEA01219) // "Lacres associados aos compartimentos."
			Else
				MsgAlert(STR0069+CRLF+cMsgErr,DCLEA01220) // "Não foi possível associar os lacres."
			EndIf
		ElseIf nAcao == 4
			MsgInfo(STR0070,DCLEA01221) // "Lacres retirados dos compartimentos."
		Else
			//-- Validar saldo do pedido
			If nAcao == 1
				If nPedCom >= nQtdPed
					MsgAlert(STR0071,DCLEA01222) // "Pedido totalmente alocado."
					lRet := .F.
				EndIf
			EndIf
			If nAcao == 1 .Or. nAcao == 5
				If lDigEnv
					//-- Retornar proximo numero de envelope de seguranca amostra-testemunha.
					If Empty(cEnv)
						cEnv := GETMV("MV_NRENVAT",.F.)
						If ValType(cEnv) <> "C"
							cEnv := StrZero(0,TamSx3("D3B_NROENV")[1])
						EndIf
						cEnv := Soma1(cEnv)
					EndIf
				EndIf
			EndIf
			//-- Montar tela usada para alocar/estornar compartimentos
			If lRet
				dbSelectArea("DHF")
				DEFINE FONT oBold NAME "Arial" SIZE 0, -12 BOLD
				DEFINE MSDIALOG oDlgCmp TITLE STR0072 FROM 0,0 TO 200,380 OF oDlgCmp PIXEL // "Compartimento para Pedido de vendas / Produto"

					oSize := FwDefSize():New(.T.,,,oDlgCmp)
					oSize:AddObject( "CABECALHO",  100, 100, .T., .T. ) // Totalmente dimensionavel
					oSize:lProp 		:= .T. // Proporcional
					oSize:aMargins 	:= { 3, 3, 3, 3 } // Espaco ao lado dos objetos 0, entre eles 3
					oSize:Process() 	   // Dispara os calculos


					@ oSize:GetDimension("CABECALHO","LININI"),oSize:GetDimension("CABECALHO","COLINI")     Say "Compartimento:"	Size C(055),C(010) COLOR CLR_BLUE  PIXEL OF oDlgCmp FONT oBold
					@ oSize:GetDimension("CABECALHO","LININI") ,oSize:GetDimension("CABECALHO","COLINI")+60 MsGet oGet1 Var cComp	Size C(010),C(010) COLOR CLR_BLACK PIXEL OF oDlgCmp PICTURE "@!" VALID DCVE12Vld(cComp,cCliente,cCodPro,aCapac,@nCapac) WHEN lDigComp F3 "DHF"

					@ oSize:GetDimension("CABECALHO","LININI")+18 ,oSize:GetDimension("CABECALHO","COLINI") Say "Disponivel:"		Size C(055),C(010) COLOR CLR_BLUE  PIXEL OF oDlgCmp FONT oBold
					@ oSize:GetDimension("CABECALHO","LININI")+18 ,oSize:GetDimension("CABECALHO","COLINI")+60 MsGet oGet2 Var nCapac	Size C(010),C(010) COLOR CLR_BLACK PIXEL OF oDlgCmp PICTURE X3Picture("C9_QTDLIB") WHEN .F.

					@ oSize:GetDimension("CABECALHO","LININI")+36 ,oSize:GetDimension("CABECALHO","COLINI") Say "Nro Envelope:"		Size C(055),C(010) COLOR CLR_BLUE  PIXEL OF oDlgCmp FONT oBold
					@ oSize:GetDimension("CABECALHO","LININI")+36 ,oSize:GetDimension("CABECALHO","COLINI")+60 MsGet oGet3 Var cEnv	Size C(010),C(010) COLOR CLR_BLACK PIXEL OF oDlgCmp PICTURE "@!" VALID DCVE12Vl2(@cEnv,cPedido,cCodPro,cComp) WHEN lDigEnv

				ACTIVATE MSDIALOG oDlgCmp CENTERED ON INIT EnchoiceBar(oDlgCmp, {||nOpc := 1,oDlgCmp:End()}, {||nOpc := 2,oDlgCmp:End()})
				If nOpc == 1
					If	nAcao == 1 //-- Alocar Compartimento
						If	nQtdPed - nPedCom <= nCapac
							nComp := nQtdPed - nPedCom
						Else
							nComp := nCapac
						EndIf
						RecLock("D3B", .T.)
						REPLACE D3B_FILIAL WITH xFilial("D3B")
						REPLACE D3B_CODCAR WITH DAK->DAK_COD
						REPLACE D3B_SEQCAR WITH DAK->DAK_SEQCAR
						REPLACE D3B_PEDIDO WITH cPedido
						REPLACE D3B_CODPRO WITH cCodPro
						REPLACE D3B_NROCOM WITH cComp
						REPLACE D3B_QTDPED WITH nComp
						REPLACE D3B_NROENV WITH cEnv
						REPLACE D3B_LACRES WITH ""
						MsUnLock()
						//-- grava numero de envelope de seguranca amostra-testemunha.
						If lDigEnv
							If !Empty(cEnv)
								PUTMV("MV_NRENVAT",cEnv)
							EndIf
						EndIf
					ElseIf nAcao == 2 //-- Estornar Compartimento
						dbSelectArea("D3B")
						dbSetOrder(1) //D3B_FILIAL+D3B_CODCAR+D3B_SEQCAR+D3B_PEDIDO+D3B_CODPRO+D3B_NROCOM
						If dbSeek(xFilial("D3B")+DAK->DAK_COD+DAK->DAK_SEQCAR+cPedido+cCodPro+cComp)
							RecLock("D3B", .F.)
							dbDelete()
							MsUnLock()
						EndIf
					ElseIf nAcao == 5 //-- Numero Envelope Seguranca amostra-testemunha
						dbSelectArea("D3B")
						dbSetOrder(1) //D3B_FILIAL+D3B_CODCAR+D3B_SEQCAR+D3B_PEDIDO+D3B_CODPRO+D3B_NROCOM
						If dbSeek(xFilial("D3B")+DAK->DAK_COD+DAK->DAK_SEQCAR+cPedido+cCodPro+cComp)
							RecLock("D3B", .F.)
							REPLACE D3B_NROENV WITH cEnv
							MsUnLock()
						EndIf
					EndIf
				EndIf
			EndIf
		EndIf
		//-- Atualiza tela
		aListBox := {}
		DCVA04Qry(aListBox)
		oListBox:SetArray( aListBox )
		oListBox:bLine := bLineBkp
		oListBox:Refresh()
	EndIf
	oListBox:SetFocus()

RestArea(aArea)
Return Nil

//-----------------------------------------------------
/*/	Controle de Lacres - Validacao ao alocar pedidos/produtos aos compartimentos
@author Vicco
@version P11
@since 12/02/2014
/*/
//------------------------------------------------------
Static Function DCVE12Vld(cComp,cCliente,cCodPro,aCapac,nCapac)
Local lRet   := .T.
Local nPos   := 0
Local nQPed1 := 0

	//-- Pesquisa compartimento
	nPos := aScan(aCapac,{|x| x[1] == cComp})
	If nPos > 0
		//-- Capacidade do compartimento.
		nCapac := aCapac[nPos,2]
		//-- Soma Quantidade pedidos alocados no compartimento.
		nQPed1 := 0
		aEval(aCapac,{|x| If(x[1]==cComp,nQPed1 += x[3],)})
		//-- Calcula disponibilidade.
		nCapac -= nQPed1
		If  nCapac <= 0
			MsgAlert(STR0073,DCLEA01223) // "Compartimento ocupado."
			lRet := .F.
	//	ElseIf  nCapac > nQPed1
	//		MsgAlert("Compartimento ficara parcialmente ocupado.", "ATENCAO")
	//		lRet := .F.
		EndIf
		//-- Verificar se compartimento ocupado por outro produto.
		If lRet
			nPos := aScan(aCapac,{|x| x[1]==cComp.And.!Empty(x[4]).And.x[4]<>cCodPro})
			If nPos > 0
				MsgAlert(STR0074,DCLEA01224) // "Compartimento ocupado para outro produto."
				lRet := .F.
			EndIf
		EndIf
		//-- Verificar se compartimento ocupado por outro cliente.
		If lRet
			nPos := aScan(aCapac,{|x| x[1]==cComp.And.!Empty(x[5]).And.x[5]<>cCliente})
			If nPos > 0
				MsgAlert(STR0075,DCLEA01225) // "Compartimento ocupado para outro cliente."
				lRet := .F.
			EndIf
		EndIf
	Else
		MsgAlert(STR0076,DCLEA01226) // "Compartimento não cadastrado."
		lRet := .F.
	EndIf

Return lRet

//-----------------------------------------------------
/*/	Controle de Lacres - Validacao do Numero do Envelope de Seguranca de Amostra-Testemunha
@author Vicco
@version P11
@since 12/02/2014
/*/
//------------------------------------------------------
Static Function DCVE12Vl2(cEnv,cPedido,cCodPro,cComp)
Local lRet    := .T.
Local nRecD3B := 0
Local cQuery  := ""
Local cAlias  := "DCVD3B"

	cEnv := StrZero(Val(cEnv),TamSx3("D3B_NROENV")[1])

	dbSelectArea("D3B")
	dbSetOrder(1) //D3B_FILIAL+D3B_CODCAR+D3B_SEQCAR+D3B_PEDIDO+D3B_CODPRO+D3B_NROCOM
	If dbSeek(xFilial("D3B")+DAK->DAK_COD+DAK->DAK_SEQCAR+cPedido+cCodPro+cComp)
		nRecD3B := Recno()
	EndIf
	cQuery := "SELECT 1 NROENV "
	cQuery += " FROM " + RetSqlName("D3B") + " D3B "
	cQuery += " WHERE D3B.D3B_NROENV = '" + cEnv  + "'"
	cQuery += "   AND D3B.R_E_C_N_O_ <> " + Str(nRecD3B)
	cQuery += "   AND D3B.D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAlias, .F., .T.)
	If (cAlias)->(!Eof() .And. NROENV == 1)
		lRet := .F.
	EndIf
	(cAlias)->(dbCloseArea())
	If !lRet
		MsgAlert(STR0077,DCLEA01227) // "Número de envelope usado em outro compartimento."
	EndIf

Return lRet

//-----------------------------------------------------
/*/	Controle de Lacres - Relatorio
@author Vicco
@version P11
@since 12/02/2014
/*/
//------------------------------------------------------
Static Function TDCVR004()
Local oReport

	oReport:= ReportDef()
	oReport:PrintDialog()

Return Nil

//-----------------------------------------------------
/*/	Controle de Lacres - Criacao consulta SXB
@author Vicco
@version P11
@since 12/03/2014
/*/
//------------------------------------------------------
Function DclVB004()
Local nDisp := 0
	//-- Total saldo disponivel para componente.
	aEval(aCapac,{|x| If(x[1]==DHF->DHF_NROCOM.And.(Empty(x[4]).Or.x[4]==cCodPro).And.(Empty(x[5]).Or.x[5]==cCliente),nDisp += x[2]-x[3],)})
Return nDisp

//-----------------------------------------------------
/*/	Controle de Lacres - Relatorio Definicao das secoes
@author Vicco
@version P11
@since 12/02/2014
/*/
//------------------------------------------------------
Static Function ReportDef()
Local oReport
Local cCmpUsr := SuperGetMV("MV_CMPUSR",,"C5_MENNOTA")
Local nTamUsr := TamSX3(cCmpUsr)[1]

	//-- Validar conteudo parametro MV_CMPUSR
	If (Empty(cCmpUsr) .Or. SC5->(FieldPos(cCmpUsr)) == 0)
		cCmpUsr := "C5_MENNOTA"
	EndIf
	//-- Tamanho Minimo do campo de Mensagem p/Nota
	If	nTamUsr <= 80
		nTamUsr := 80
	EndIf

	oReport:= TReport():New("TDCVR004",STR0078,"", {|oReport| ReportPrint(oReport)},STR0079) // "Carregamento" // "Relatorio de Carregamento dos compartimentos do veiculo associado a carga e seus respectivos lacres."
	oReport:SetLandScape()
	oCarga:= TRSection():New(oReport,STR0080,{"DAK","DA3","DA4"},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/) // "Carga"
	oCarga:SetTotalInLine(.F.)
	TRCell():New(oCarga ,"DAK_COD"    ,"DAK" , STR0080   ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/) // "Carga"
	TRCell():New(oCarga ,"DAK_SEQCAR" ,"DAK" , STR0032   ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/) // "Seq."
	TRCell():New(oCarga ,"DAK_CAMINH" ,"DAK" ,/*Titulo*/ ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/)
	TRCell():New(oCarga ,"DA3_DESC"   ,"DA3" ,/*Titulo*/ ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/)
	TRCell():New(oCarga ,"DA3_PLACA"  ,"DA3" ,/*Titulo*/ ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/)
	TRCell():New(oCarga ,"DAK_MOTORI" ,"DAK" ,/*Titulo*/ ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/)
	TRCell():New(oCarga ,"DA4_NOME"   ,"DA4" ,/*Titulo*/ ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/)
	TRCell():New(oCarga ,"DAK_PESO"   ,"DAK" ,/*Titulo*/ ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/)
	TRCell():New(oCarga ,"DAK_CAPVOL" ,"DAK" ,/*Titulo*/ ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/)
	TRCell():New(oCarga ,"DAK_PTOENT" ,"DAK" ,/*Titulo*/ ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/)
	TRCell():New(oCarga ,"DAK_VALOR"  ,"DAK" ,/*Titulo*/ ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/)
	oItem:= TRSection():New(oCarga,STR0026,{"DAI"},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/) // "Cliente"
	TRCell():New(oItem  ,"DAI_SEQUEN" ,"DAI" , STR0032   ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/) // "Seq."
	TRCell():New(oItem  ,"A1_COD"     ,"SA1" ,/*Titulo*/ ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/)
	TRCell():New(oItem  ,"A1_LOJA"    ,"SA1" ,/*Titulo*/ ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/)
	TRCell():New(oItem  ,"A1_NREDUZ"  ,"SA1" , STR0026   ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/) // "Cliente"
	TRCell():New(oItem  ,"A1_END"     ,"SA1" ,/*Titulo*/ ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/)
	TRCell():New(oItem  ,"A1_BAIRRO"  ,"SA1" ,/*Titulo*/ ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/)
	TRCell():New(oItem  ,"A1_MUN"     ,"SA1" ,/*Titulo*/ ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/)
	TRCell():New(oItem  ,"A1_EST"     ,"SA1" , STR0081   ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/) // "UF"
	TRCell():New(oItem  ,"DAI_NFISCA" ,"DAI" ,/*Titulo*/ ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/)
	TRCell():New(oItem  ,"DAI_SERIE"  ,"DAI" ,/*Titulo*/ ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/)
	oPedido:= TRSection():New(oItem,STR0082,{"D3B"},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/) // "Pedido"
	TRCell():New(oPedido,"D3B_PEDIDO" ,"D3B" ,/*Titulo*/ ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/)
	TRCell():New(oPedido,"D3B_CODPRO" ,"D3B" ,/*Titulo*/ ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/)
	TRCell():New(oPedido,"B1_DESC"    ,"SB1" ,/*Titulo*/ ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/)
	TRCell():New(oPedido,"D3B_QTDPED" ,"D3B" ,/*Titulo*/ ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/)
	TRCell():New(oPedido,"D3B_NROCOM" ,"D3B" ,/*Titulo*/ ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/)
	TRCell():New(oPedido,"D3B_NROENV" ,"D3B" ,/*Titulo*/ ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/)
	TRCell():New(oPedido,"D3B_LACRES" ,"D3B" ,/*Titulo*/ ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/)
	oMsg:= TRSection():New(oItem,"MsgNota",{"SC5"},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)
	TRCell():New(oMsg  ,cCmpUsr       ,"SC5" ,/*Titulo*/ ,/*Picture*/ ,nTamUsr          ,/*lPixel*/ ,{|| PrtMemo(&(cCmpUsr),nTamUsr) })
	oMsg:SetLineBreak(.T.)

Return( oReport )

//-----------------------------------------------------
/*/	Controle de Lacres - Relatorio Processamento
@author Vicco
@version P11
@since 12/02/2014
/*/
//------------------------------------------------------
Static Function ReportPrint(oReport)
Local oSection1 := oReport:Section(1)
Local oSection2 := oReport:Section(1):Section(1)
Local oSection3 := oReport:Section(1):Section(1):Section(1)
Local oSection4 := oReport:Section(1):Section(1):Section(2)
Local cFilter   := ""

	//-- Filtros relatorio
	oReport:NoUserFilter()
	cFilter := AddcFilter(cFilter,"DAK->DAK_FILIAL = '"+xFilial("DAK") + "'")
	cFilter := AddcFilter(cFilter,"DAK->DAK_COD    = '"+DAK->DAK_COD   + "'")
	cFilter := AddcFilter(cFilter,"DAK->DAK_SEQCAR = '"+DAK->DAK_SEQCAR+ "'")
	oSection1:SetFilter( cFilter )
	//-- DAK -> Carga - Relac Tabelas DA3 (Veiculos) e DA4 (Motoristas)
	TRPosition():New(oSection1,"DA3",1,{||xFilial("DA3")+DAK->DAK_CAMINH})
	TRPosition():New(oSection1,"DA4",1,{||xFilial("DA4")+DAK->DAK_MOTORI})
	//-- DAI -> Itens Carga - Relac Tabelas SAI (Clientes) e SC5 (Pedidos de Vendas)
	oSection2:SetRelation({||xFilial("DAI")+DAK->(DAK_COD+DAK_SEQCAR)},"DAI",1,.T.)
	oSection2:SetParentFilter({||DAI->(DAI_FILIAL+DAI_COD+DAI_SEQCAR) == xFilial("DAI")+DAK->(DAK_COD+DAK_SEQCAR)})
	TRPosition():New(oSection2,"SA1",1,{||xFilial("SA1")+DAI->(DAI_CLIENT+DAI_LOJA)})
	//-- D3B -> Cargas x Compartimentos - Relac Tabelas SC6 (Itens Pedidos de Vendas)
	oSection3:SetRelation({||xFilial("D3B")+DAK->(DAK_COD+DAK_SEQCAR)+DAI->DAI_PEDIDO},"D3B",1,.T.)
	oSection3:SetParentFilter({|cParam|D3B->(D3B_FILIAL+D3B_CODCAR+D3B_SEQCAR+D3B_PEDIDO) == cParam},{||xFilial("D3B")+DAK->(DAK_COD+DAK_SEQCAR)+DAI->DAI_PEDIDO})
	TRPosition():New(oSection3,"SB1",1,{||xFilial("SB1")+D3B->D3B_CODPRO})
	//-- SC5 -> Pedido de Vendas - Relac Tabelas DAI (Itens Carga)
	oSection4:SetRelation({||xFilial("SC5")+DAI->(DAI_PEDIDO)},"SC5",1,.T.)
	oSection4:SetParentFilter({||SC5->(C5_FILIAL+C5_NUM) == xFilial("SC5")+DAI->DAI_PEDIDO})
	//-- Impressao
	oSection1:Print()

Return

//-----------------------------------------------------
/*/	Controle de Lacres - Impr. campo Mensagem p/Nota
@author Vicco
@version P11
@since 02/06/2014
/*/
//------------------------------------------------------
Static Function PrtMemo(cCmpUsr,nTamUsr)
Local aRet  := {}
Local cRet  := ""
Local nCont := 1
Local nPos  := 1

	While nPos > 0
		nPos := At(";",cCmpUsr)
		If nPos > 0
			cTemp := SubStr(cCmpUsr,1,nPos)
			If Len(cRet + cTemp) > nTamUsr
				aAdd(aRet,cRet)
				cRet := ""
			EndIf
			cRet += cTemp
			cCmpUsr := SubStr(cCmpUsr,nPos+1)
		EndIf
	EndDo
	If Len(cRet) > 0
		aAdd(aRet,cRet)
	EndIf
	cRet := ""
	For nCont := 1 To Len(aRet)
		cRet += aRet[nCont]+CRLF
	Next nCont

Return cRet

//-----------------------------------------------------
/*/	Controle de Lacres - Impr. campo Mensagem p/Nota
@author Fabio Marchiori Sampaio
@version P11
@since 02/02/2016
/*/
//------------------------------------------------------
Static Function AltLacre(cLacres,cPedido)
Local aLacres		:= SepLacre(cLacres)
Local aCabec		:= {}
Local aListLac  	:= {}
Local nAt			:= 0
Local oOk			:= LoadBitMap(GetResources(),"LBOK")
Local oNo			:= LoadBitMap(GetResources(),"LBNO")
Local oDlg1		:= Nil
Local oListBox1	:= Nil
Local oMotInu		:= Nil
Local cMotInu		:= Space(2)

	aAdd(aCabec," ")
	aAdd(aCabec,STR0083) // "Lacre Atual"
	aAdd(aCabec,STR0084) // "Lacre Alterado"

	If !Empty(aLacres)
		For nAt := 1 to Len(aLacres)
			Aadd(aListLac, Array(3))
			aListLac[Len(aListLac),1]	:= '2'
			aListLac[Len(aListLac),2]	:= aLacres[nAt]
			aListLac[Len(aListLac),3]   := " "
		Next

		DEFINE MSDIALOG oDlg1 TITLE STR0085 From 10,10 TO 450,1012 OF oMainWnd PIXEL // "Altera Lacres"

		@010,010 LISTBOX oListBox1 FIELDS HEADER aCabec[1], aCabec[2], aCabec[3] SIZE 480,150 PIXEL OF oDlg1

		oListBox1:bLDblClick := { || LacreMrk(@aListLac, @oListBox1) }

		oListBox1:SetArray(aListLac)

		oListBox1:bLine := { || { Iif(	aListLac[ oListBox1:nAT,CTMARCA ] == '1',oOk,oNo),;
								aListLac[oListBox1:nAt,CTLACRE ],;
								aListLac[oListBox1:nAt,CTNOVLAC ]}}

		@ 180,010 SAY STR0086  OF oDlg1 PIXEL // "Selecione o Motivo: "
		@ 180,080 MSGET oMotInu VAR cMotInu OF oDlg1 F3 "EV" Valid ExistCpo("SX5","EV"+cMotInu) PIXEL

		@ 205,400 BUTTON oBtn1 PROMPT STR0087 ACTION GrvLacre(aListLac, oListBox1, cMotInu, cPedido) OF oDlg1 PIXEL SIZE 045,011 // "Confirma"
		@ 205,455 BUTTON oBtn2 PROMPT STR0049 ACTION oDlg1:End() OF oDlg1 PIXEL SIZE 035,011 // "Sair"

		ACTIVATE MSDIALOG oDlg1 CENTERED
	Else
		MsgStop(STR0088,DCLEA01228) // "Não há lacres a serem alterados."
	EndIf


Return()

//-----------------------------------------------------
/*/	Controle de Lacres - Impr. campo Mensagem p/Nota
@author Fabio Marchiori Sampaio
@version P11
@since 02/02/2016
/*/
//------------------------------------------------------
Static Function SepLacre(cLacres)
Local aRet		:= {}
Local nPos  	:= 1
Local cTemp 	:= ""

	While nPos > 0
		nPos := At(";",cLacres)
		If nPos > 0
			cTemp := SubStr(cLacres,1,nPos-1)
			aAdd(aRet,cTemp)
			cLacres := SubStr(cLacres,nPos+1)
		EndIf
	EndDo

Return(aRet)

//-----------------------------------------------------
/*/	Controle de Lacres - Impr. campo Mensagem p/Nota
@author Fabio Marchiori Sampaio
@version P11
@since 02/02/2016
/*/
//------------------------------------------------------
Static Function LacreMrk(aListLac, oListBox1)
Local nLin		:= oListBox1:nAT

	If aListLac[nLin][1] == '2'
		aListLac[nLin][1] := '1'
	Else
		aListLac[nLin][1] := '2'
	EndIf

Return()

//-----------------------------------------------------
/*/	Controle de Lacres - Impr. campo Mensagem p/Nota
@author Fabio Marchiori Sampaio
@version P11
@since 02/02/2016
/*/
//------------------------------------------------------
Static Function GrvLacre(aListLac, oListBox1, cMotInu, cPedido)
Local nX			:= 1
Local aLacAnt 	:= {}
Local nQtdAlt 	:= 0
Local cLacAlt		:= ''
Local cLacAnt		:= ""
Local nY			:= 1
Local aLacTmp		:= {}
Local n			:= 0
Local lMotivo		:= .T.
Local lDCLCC		:= SuperGetMv("MV_DCLCCNF", .F., .F.)
Local cCdInst		:= ""
Local cCdSIMP		:= ""

Default cMotInu	:= ''

	If Empty(cMotInu)
		If MsgYesNo(STR0089,DCLEA01229) // "O motivo do cancelamento do lacre não foi informado. Deseja gravar mesmo assim?"
			lMotivo := .T.
		Else
			lMotivo := .F.
		EndIf
	EndIf

	If lMotivo
		For nX := 1 To Len(aListLac)
			If aListLac[nX][1] == '1'
				aadd(aLacAnt, aListLac[nX][2])
				nQtdAlt += 1
			EndIf
		Next nX

		If nQtdAlt == 0
			MsgStop(STR0090,DCLEA01230) // "Nenhum lacre foi selecionado."
			Return Nil
		EndIf

		Begin Transaction

		//Cancela o Lacre
		CanLacre(aLacAnt, cMotInu)

		//Gera nova Sequencia de Lacre
		cLacAlt := SeqLacNew(nQtdAlt, aLacAnt)

		If lDCLCC  //-- Transmite carta de correção para SEFAZ
			If MsgYesNo(STR0091,DCLEA01231) // "Deseja registrar uma carta de correção para essa operação?"
				If SC5->(dbSeek(xFilial("SC5")+cPedido))
					If SF2->(dbSeek(xFilial("SF2")+SC5->(C5_NOTA+C5_SERIE)))
						aEval(aLacAnt,{|x| cLacAnt += (x + ";" )})
						TransLacre(cLacAnt,cLacAlt,cMotInu)
					EndIf
				EndIf
			EndIf
		EndIf

		If Empty(cLacAlt)
			MsgStop(STR0092,DCLEA01232) // "Não foi possível encontrar lacres disponíveis."
			DisarmTransaction()
			Return Nil
		EndIf

		aLacTmp := SepLacre(cLacAlt)
		//Altera os Campos tabela D3B
		For nY := 1 To Len(aLacTmp)

			npos := ASCan(aListLac,{|x|x[1]=='1'})
			aListLac[npos][1] := '2'
			aListLac[npos][3] := aListLac[npos][2]
			aListLac[npos][2] := aLacTmp[nY]

		Next nY

		If !(AltCarga(aListLac, cMotInu))
			DisarmTransaction()
		EndIf

		End Transaction

		MsgInfo(STR0093,DCLEA01233) // "Lacres alterados com sucesso."
	EndIf

Return()

//-----------------------------------------------------
/*/	Controle de Lacres - Inutiliza lacres usados
@author Fabio Marchiori Sampaio
@version P11
@since 02/02/2016
/*/
//------------------------------------------------------
Static Function CanLacre(aLacAnt, cMotInu)
Local aArea   := GetArea()
Local nCont   := 1
Local cMotivo := ""

	If !Empty(cMotInu)
		cMotivo := FWGetSX5("EV",cMotInu)[4]
		cMotivo := cMotInu + " - " + cMotivo
	EndIf

	dbSelectArea("DH8")
	DH8->(dbSetOrder(2)) //DH8_FILIAL+DH8_CORLAC+DH8_NROLAC

	//-- Inutiliza lacres usados
	//aLacres := Str2Arr(cLacres,";")
	For nCont := 1 To Len(aLacAnt)
		If DH8->(dbSeek(xFilial("DH8")+aLacAnt[nCont]))
			RecLock("DH8", .F.)
			REPLACE DH8_STATUS WITH "C" //-- Cancelado
			REPLACE DH8_MOTIVO WITH cMotivo
			MsUnLock()
		EndIf
	Next nCont

RestArea(aArea)
Return()

//-----------------------------------------------------
/*/	Sequencia de novos lacres
@author Fabio Marchiori Sampaio
@version P11
@since 02/02/2016
/*/
//------------------------------------------------------
Static Function SeqLacNew(nQtdAlt, aLacAnt)
Local cLacres 	:= ''
Local nCont		:= 0
Local cCorLac		:= SubStr(aLacAnt[1],1,1) //Pega a cor utilizada no lacre
Local cCdInst		:= aListBox[oListBox:nAt,16]

	//-- Pesquisar lacres livres com base na cor do lacre inutilizado
	DH8->(dbSetOrder(4)) //DH8_FILIAL+DH8_CORLAC+DH8_NROLAC+DH8_CDINST
	DH8->(dbSeek(xFilial("DH8")+cCorLac+cCdInst))
	While DH8->(!Eof() .And. DH8_FILIAL+DH8_CORLAC+DH8_CDINST == xFilial("DH8")+cCorLac+cCdInst)
		If DH8->DH8_STATUS == "L"
			//aAdd(aRecDH8,DH8->(RecNo()))
			cLacres += cCorLac+DH8->DH8_NROLAC+";"
			RecLock("DH8", .F.)
			REPLACE DH8_STATUS WITH "U" //-- USADO
			MsUnLock()
			nCont++ //-- Contador de lacres usados no compartimento
			If nCont >= nQtdAlt
				Exit
			EndIf
		EndIf
		DH8->(dbSkip())
	EndDo

Return(cLacres)


//-----------------------------------------------------
/*/	Sequencia de novos lacres
@author Fabio Marchiori Sampaio
@version P11
@since 02/02/2016
/*/
//------------------------------------------------------
Static Function AltCarga(aListLac, cMotInu)
Local cLacres			:= ''
Local cLacAnt			:= ''
Local nX				:= 1
Local cCodPro			:= aListBox[oListBox:nAt,04]
Local cPedido			:= aListBox[oListBox:nAt,06]
Local lRet				:= .F.
Local cMotivo			:= ''

Default cMotInu		:= ''

	For nX := 1 To Len(aListLac)
		cLacres	+= aListLac[nX][2] + ';'
		cLacAnt	+= aListLac[nX][3] + ';'
	Next nX

	dbSelectArea("D3B")
	dbSetOrder(1) //D3B_FILIAL+D3B_CODCAR+D3B_SEQCAR+D3B_PEDIDO+D3B_CODPRO+D3B_NROCOM

	If dbSeek(xFilial("D3B")+DAK->DAK_COD+DAK->DAK_SEQCAR+cPedido+cCodPro)
		RecLock("D3B", .F.)
			REPLACE D3B_LACRES WITH cLacres
			REPLACE D3B_LACANT WITH cLacAnt
			REPLACE D3B_MOTINU WITH cMotInu
		MsUnLock()
		lRet := .T.
		aListBox[oListBox:nAt,13] := cLacres
		aListBox[oListBox:nAt,14] := cLacAnt

		If !Empty(cMotInu)
			cMotivo := FWGetSX5("EV",cMotInu)[4]
			cMotivo := cMotInu + " - " + cMotivo
		EndIf

		aListBox[oListBox:nAt,15] := cMotivo
		oListBox:Refresh()
	EndIf

Return(lRet)


//-----------------------------------------------------
/*/	Efetua transmissão de carta de correção para troca lacres pelo TSS
@author Totvs
@version P11
@since 02/02/2016
/*/
//------------------------------------------------------
Static Function TransLacre(cLacreOri,cLacreD,cMotInu)
Local aArea		:= GetArea()
local aCfgCCe		:= {}
Local nLimite		:= Val(Right(RTrim(SF2->F2_IDCCE),2))		//Limite do numero de eventos
Local aNfe			:= {}
Local cAmbiente	:= ""
Local cVerLayout	:= "1.00"
Local cVerLayEven	:= "1.00"
Local cVerEven	:= "1.00"
Local cVerCCe		:= "1.00"
Local cHoraVeraoCCe	:= "2"	// Horario de verao: 1-Sim ### 2-Nao
Local cHorarioCCe	:= "2"	// Horario: 1-Fernando de Noronha ### 2-Brasilia ### 3-Manaus
Local lOk			:= .T.
Local cIdEnt		:= ""
Local cURL			:= PadR(GetNewPar("MV_SPEDURL","http://"),250)
local cError		:=  ""
Local nX			:= 0
Local cTexto		:= ""
Local cRetorno	:= ""
Local oWs
Local lUsaColab	:= UsaColaboracao("1")
Local aTexto		:= Str2Arr(SuperGetMv("MV_DCLTXCC", .F., ""),"|")
Local cMotivo     := ""

Default cLacreOri	:= ""
Default cLacreD	:= ""

	// Verifica se a entidade foi configurada e o limite por eventos
	If CTIsReady(,,,lUsaColab) .And. nLimite < 20

		// Dados da Nfe
		aNfe := {	SF2->F2_CHVNFE		,; //01 - Chave da Nfe
						SF2->(Recno())	,; //02 - Recno
						SF2->F2_SERIE		,; //03 - Serie
						SF2->F2_DOC}		   //04 - Numero

		// Obtem o codigo da entidade
		cIdEnt := RetIdEnti(lUsaColab)

		If !Empty(cIdEnt)

			If lUsaColab
				cAmbiente		:= ColGetPar("MV_AMBIENT","")
				cVerLayout		:= ColGetPar("MV_CCEVLAY","1.00")
				cVerLayEven	:= ColGetPar("MV_EVENTOV","1.00")
				cVerEven		:= ColGetPar("MV_LAYOUTV","1.00")
				cVerCCe 		:= ColGetPar("MV_CCEVER","1.00")
				cHoraVeraoCCe := ColGetPar("MV_HRVERAO","")
				cHorarioCCe 	:= 	ColGetPar("MV_HORARIO","")

				lOk				:= .T.
			Else
				// Obtem o ambiente da carta de correcao
				oWS:=WsSpedCfgNfe():New()
				oWS:cUSERTOKEN 	  	:= "TOTVS"
				oWS:cID_ENT    		:= cIdEnt
				oWS:nAMBIENTECCE		:= 0
				oWS:cVERCCELAYOUT		:= "1.00"
				oWS:cVERCCELAYEVEN	:= "1.00"
				oWS:cVERCCEEVEN		:= "1.00"
				oWS:cVERCCE			:= "1.00"
				oWS:cHORAVERAOCCE		:= "2"
				oWS:cHORARIOCCE		:= "2"
				oWS:_URL       		:= AllTrim(cURL)+"/SpedCfgNfe.apw"

				aCfgCCe := getCfgCCe(@cError, cIdEnt)
				lOk:= Empty(cError)

			EndIf
			If lOk
				if !lUsaColab
					// Ambiente
					If Valtype(aCfgCCe[1]) <> "U"
						cAmbiente := aCfgCCe[1]
					Else
						cAmbiente := "2-Homologacao"	//"2-Homologacao"
					EndIf
					// Versao do leiaute
					If ValType(aCfgCCe[8]) <> "U"
						cVerLayout := aCfgCCe[8]
					Else
						cVerLayout := "1.00"
					EndIF
					// Versao do leiaute do evento
					If ValType(aCfgCCe[7]) <> "U"
						cVerLayEven := aCfgCCe[7]
					Else
						cVerLayEven := "1.00"
					EndIF
					// Versao do evento
					If ValType(aCfgCCe[6]) <> "U"
						cVerEven := aCfgCCe[6]
					Else
						cVerEven := "1.00"
					EndIF
					// Versao da carta de correcao
					If ValType(aCfgCCe[5]) <> "U"
						cVerCCe := aCfgCCe[5]
					Else
						cVerCCe := "1.00"
					EndIF
					// Horario de verao
					If ValType(aCfgCCe[3]) <> "U"
						cHoraVeraoCCe := aCfgCCe[3]
					Else
						cHoraVeraoCCe := "2"
					EndIF
					// Horario
					If ValType(aCfgCCe[2]) <> "U"
						cHorarioCCe := aCfgCCe[2]
					Else
						cHorarioCCe := "2"
					EndIF
				EndIf

				If !Empty(cMotInu)
					cMotivo := FWGetSX5("EV",cMotInu)[4]
				EndIf

				If !Empty(aTexto) .And. Len(aTexto) == 3
					cTexto:= aTexto[1] + " " + cLacreOri + " " + aTexto[2] + " " + cLacreD + " " + aTexto[3] + " " + AllTrim(cMotivo)
				Else
					cTexto:= WmsFmtMsg(STR0094,{{"[VAR01]",cLacreOri},{"[VAR02]",cLacreD},{"[VAR03]",AllTrim(cMotivo)}}) // "Lacre(s) alterado(s) de [VAR01] para [VAR02] pelo motivo de [VAR03]."
				EndIf

				SpedCCeTexto(@cTexto,1000,.T.)

				Processa({|lEnd| cRetorno := DCLCCeTrf(aNfe,cTexto,"SF2")})
				Aviso("SPED",cRetorno,{"OK"},3)

			EndIf

		EndIf

	EndIf

Return NIL

//--------------------------------------------------------------------------------------------
/*/{Protheus.doc} DCLCCeTrf
Função que transmite a carta de correcao eletronica do DCL para correção de lacres

@author TOTVS
@since 04.04.2016
@version 1.00

@param	Null

/*/
//--------------------------------------------------------------------------------------------
Static Function DCLCCeTrf(aNfe,cTexto)
Local cXml      := ""
Local cIdEven	:= ""
Local cRetorno  := ""
Local lRetorno	:= .F.
Local cURL		:= PadR(GetNewPar("MV_SPEDURL","http://"),250)
Local cErro		:= ""
Local cIdEnt	:= ""
Local nEnvio	:= 0
Local nRegSF2	:= aNfe[2]
Local lUsaColab := UsaColaboracao("1")

	// Verifica se a entidade foi configurada e o limite por eventos
	If CTIsReady(,,,lUsaColab)

		// Obtem o codigo da entidade
		cIdEnt := RetIdEnti(lUsaColab)

		// Monta o Xml
		cXml := SpedCCeXml(aNfe,cTexto)

		If lUsaColab
			if ColEnvEvento("CCE",aNfe,cXml,@cIdEven,@cErro)
				DCLAtuEvento(1,nRegSF2,cIdEven)
				nEnvio++
				lRetorno:= .T.
			EndIf
		Else
			// Chamado do metodo e envio
			oWs:= WsNFeSBra():New()
			oWs:cUserToken	:= "TOTVS"
			oWs:cID_ENT		:= cIdEnt
			oWs:cXML_LOTE	:= cXml
			oWS:_URL		:= AllTrim(cURL)+"/NFeSBRA.apw"

			If oWs:NfeRemessaEvento()
				If Type("oWS:oWsNfeRemessaEventoResult:cString[1]") <> "U"
					cIdEven := oWS:oWsNfeRemessaEventoResult:cString[1]
					If !Empty(cIdEven)
						DCLAtuEvento(1,nRegSF2,cIdEven)
						nEnvio++
						lRetorno:= .T.
					Endif
				Endif
			Else
				lRetorno:= .F.
				cErro	:= IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3))
			Endif
		endif
		If lRetorno
			cRetorno := IIF(lUsaColab,STR0095,STR0096)+CRLF  // "Você concluíu com sucesso a geração do arquivo para transmissão via TOTVS Colaboração." // "Você concluíu com sucesso a transmissão do Protheus para o Totvs Services SPED."
		EndIf
	Endif

Return(cRetorno)

//-----------------------------------------------------------------------
/*/{Protheus.doc} DCLAtuEvento
Função que atualiza a tabela SF2 e SF1 com o ID do evento

@author TOTVS
@since 04.04.2016
@version 1.00

@param	Null

/*/
//-----------------------------------------------------------------------
Static Function DCLAtuEvento(nOpc,nRecno,cIdEven,cEvento)
Default nOpc 	:= 1
Default cIdEven	:= SF2->F2_IDCCE
Default cEvento	:= "110110"

	SF2->(dbGoTo(nRecno))
	SF2->(RecLock("SF2",.F.))
	If cEvento == "110110"
		If nOpc == 1				// Grava o ID da CCe
			SF2->F2_IDCCE := cIdEven
		Else
			SF2->F2_EVENFLG	:= "1"	// Grava o flag de vinculo
		Endif

	ElseIf cEvento == "110999"
		If nOpc = 1
			SF2->F2_CODRGS:= 'T'//registro transmitido
			SF2->F2_IDRGS	:= cIdEven
		ElseIf nOpc == 2
			SF2->F2_CODRGS:= 'S'//registro autorizado(NF vinculada)
		ElseIf nOpc == 3
			SF2->F2_CODRGS:= 'N'//registro rejeitado
		ElseIf nOpc == 4
			SF2->F2_CODRGS:= 'M'//cancelmanto transmitido
		ElseIF 	nOpc == 5
			SF2->F2_CODRGS:= 'R'//cancelamento rejeitado
		ElseIF 	nOpc == 6
			SF2->F2_CODRGS:= 'C'//cancelamento autorizado
		EndIF
	EndIF
	SF2->(MsUnlock())
Return

//-----------------------------------------------------
/*/	Controle de Lacres - Impr. campo Mensagem p/Nota
@author Fabio Marchiori Sampaio
@version P11
@since 02/02/2016
/*/
//------------------------------------------------------
Static Function IncSIMP()
Local oOk			:= LoadBitMap(GetResources(),"LBOK")
Local oNo			:= LoadBitMap(GetResources(),"LBNO")
Local oDlgCmp		:= Nil
Local cCdInst       := PadR(SuperGetMV("MV_T_INST",,""),TamSx3("D36_CDINST")[1])
Local cCdSIMP       := PadR(SuperGetMV("MV_T_CSIMP",,""),TamSx3("D33_CDSIMP")[1])

Local lRet 		:= .F.

	If	DAK->DAK_FEZNF == "1"
		MsgAlert(STR0097,DCLEA01234) // "A carga já está faturada, não será possível alterar o código da instalação ou o cógido SIMP."
		Return()
	EndIf

	If Empty(aListBox[oListBox:nAt,16]) .Or. Empty(aListBox[oListBox:nAt,17])
		lRet := .T.
	Else
		If !Empty(aListBox[oListBox:nAt,13])
			If MsgYesNo(STR0098,DCLEA01235) // "O Código da Instalação e o Código SIMP já foram preenchidos. Estornar os lacres para alterar o código SIMP?"
				lRet := .F.
			EndIf
		Else
			lRet := .T.
		EndIf
	EndIf

	If lRet

		DEFINE FONT oBold NAME "Arial" SIZE 0, -12 BOLD
		DEFINE MSDIALOG oDlgCmp TITLE STR0099 FROM C(221),C(260) TO C(390),C(635) OF oDlgCmp PIXEL // "Código Instalação e SIMP / ARI"

			@ C(032),C(006) Say STR0100 Size C(070),C(010) COLOR CLR_BLUE  PIXEL OF oDlgCmp FONT oBold // "Cód. Instalação ARI:"
			@ C(030),C(065) MsGet oGet1 Var cCdInst	Size C(050),C(010) COLOR CLR_BLACK PIXEL OF oDlgCmp PICTURE "@!" F3 "D36"

			@ C(050),C(006) Say STR0101 Size C(070),C(010) COLOR CLR_BLUE  PIXEL OF oDlgCmp FONT oBold // "Cód. SIMP ARI:"
			@ C(048),C(065) MsGet oGet2 Var cCdSIMP	Size C(050),C(010) COLOR CLR_BLACK PIXEL OF oDlgCmp PICTURE "@!" F3 "D33"

		ACTIVATE MSDIALOG oDlgCmp CENTERED ON INIT EnchoiceBar(oDlgCmp, {||nOpc := 1, Iif(AltSIMP(cCdInst, cCdSIMP),oDlgCmp:End(),DcMsgSIMP())}, {||nOpc := 2,oDlgCmp:End()})

	EndIf

Return()

//-----------------------------------------------------
/*/	Inclusao da Codigo SIMP
@author Fabio Marchiori Sampaio
@version P11
@since 31/08/2016
/*/
//------------------------------------------------------
Static Function AltSIMP(cCdInst, cCdSIMP)
Local cCodPro			:= aListBox[oListBox:nAt,04]
Local cPedido			:= aListBox[oListBox:nAt,06]
Local lRet				:= .F.
Local aArea			:= GetArea()
Local nX				:= 0

	dbSelectArea("D3B")
	dbSetOrder(1) //D3B_FILIAL+D3B_CODCAR+D3B_SEQCAR+D3B_PEDIDO+D3B_CODPRO+D3B_NROCOM

	If dbSeek(xFilial("D3B")+DAK->DAK_COD+DAK->DAK_SEQCAR)

		While D3B->(!Eof() .And. D3B_FILIAL+D3B_CODCAR+D3B_SEQCAR == xFilial("D3B")+DAK->DAK_COD+DAK->DAK_SEQCAR)

			RecLock("D3B", .F.)
				REPLACE D3B_CDINST WITH cCdInst
				REPLACE D3B_CDSIMP WITH cCdSIMP
			MsUnLock()
			lRet := .T.

			D3B->(dbSkip())
		EndDo

		For nX := 1 To Len(aListBox)
			aListBox[nX , 16] := cCdInst
			aListBox[nX , 17] := cCdSIMP
		Next nX

	EndIf

	oListBox:Refresh()

RestArea(aArea)
Return(lRet)

//-----------------------------------------------------
/*/	Inclusao da Codigo SIMP
@author Fabio Marchiori Sampaio
@version P11
@since 31/08/2016
/*/
//------------------------------------------------------
Function DcMsgSIMP()

	MsgAlert(STR0102,DCLEA01236) // "É preciso alocar o compartimento antes de informar o Código SIMP."

Return
//-----------------------------------------------------
/*/	Estornar os lacres, apos o estorno da Nota Fiscal, caso seja solicitado
@author Fabio Marchiori Sampaio
@version P11
@since 14/09/2017
/*/
//------------------------------------------------------
Function DclEsLacre(nCodCarga)
Local aAreaAnt := GetArea()
Local cQuery		:= ''
Local nCont		:= 0
Local cLacres		:= ''
Local aLacres		:= {}
Local cAlsLBS		:= GetNextAlias()
Local cCmpUsr		:= SuperGetMV("MV_CMPUSR",,"C5_MENNOTA")

Default nCodCarga	:= 0

	cQuery := "SELECT * "
	cQuery += "	FROM " + RetSqlName("LBS") + " LBS "
	cQuery += " WHERE LBS.D3B_FILIAL  = '" + xFilial("LBS") + "'"
	cQuery += "   AND LBS.D3B_CODCAR   = '" + nCodCarga + "'"
	cQuery += "   AND LBS.D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAlsLBS, .F., .T.)
	If !(cAlsLBS)->(Eof())

		While (!(cAlsLBS)->(Eof()))
			If !Empty((cAlsLBS)->D3B_LACRES)
				cLacres := (cAlsLBS)->D3B_LACRES
				aLacres := Str2Arr(cLacres,";")
				//-- Estorno dos lacres usados
				For nCont := 1 To Len(aLacres)
					LBU->(dbSetOrder(2)) //DH8_FILIAL+DH8_CORLAC+DH8_NROLAC
					If LBU->(dbSeek(xFilial("LBU")+aLacres[nCont]))
						RecLock("LBU", .F.)
						REPLACE DH8_STATUS WITH "L" //-- Livre
						If ColumnPos( 'DH8_CLIENT' ) > 0
							REPLACE DH8_CLIENT WITH "" //--
							REPLACE DH8_LOJACL WITH "" //--
						EndIf
						MsUnLock()
					EndIf
				Next nCont
				//-- Estorno dos lacres dos compartimentos.
				RecLock("LBS", .F.)
				REPLACE D3B_LACRES WITH ""
				MsUnLock()
				//-- Estorno dos lacres e envelopes da mensagem p/nota (C5_MENNOTA) do Pedido de Vendas (MV_CMPUSR).
				SC5->(dbSetOrder(1))
				If SC5->(dbSeek(xFilial("SC5")+(cAlsLBS)->D3B_PEDIDO))
					RecLock("SC5", .F.)
					&(cCmpUsr) := ""
					MsUnLock()
				EndIf
			EndIf
			(cAlsLBS)->(DbSkip())
		EndDo
	EndIf
(cAlsLBS)->(dbCloseArea())

RestArea(aAreaAnt)
Return

//-----------------------------------------------------
/*/	verifica se há lacres, para estorna junto com o estorno da Nota Fiscal, caso seja solicitado
@author Fabio Marchiori Sampaio
@version P11
@since 14/09/2017
/*/
//------------------------------------------------------
Function DclVrLacre(nCodCarga)
Local aAreaAnt := GetArea()
Local cQuery		:= ''
Local cAlsLBS		:= GetNextAlias()
Local lRet			:= .F.

Default nCodCarga	:= 0

	cQuery := "SELECT * "
	cQuery += "	FROM " + RetSqlName("LBS") + " LBS "
	cQuery += " WHERE LBS.D3B_FILIAL  = '" + xFilial("LBS") + "'"
	cQuery += "   AND LBS.D3B_CODCAR   = '" + nCodCarga + "'"
	cQuery += "   AND LBS.D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAlsLBS, .F., .T.)
	If !(cAlsLBS)->(Eof())
		lRet := .T.
		If !MsgYesNo(STR0103,DCLEA01237) // "Os lacres foram rompidos ou inutilizados. Deseja que eles não sejam utilizados em outra carga?"
			DclEsLacre(nCodCarga)
		EndIf
	EndIf
	(cAlsLBS)->(dbCloseArea())

RestArea(aAreaAnt)
Return lRet
