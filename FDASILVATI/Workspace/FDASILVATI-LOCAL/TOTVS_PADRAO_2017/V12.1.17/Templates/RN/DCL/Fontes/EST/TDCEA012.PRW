#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

#DEFINE CTMARCA  1
#DEFINE CTLACRE  2
#DEFINE CTNOVLAC 3

//-Solução Emergencial para evitar Warning
Function _TDCEA012()
Menudef()
ModelDef()
ViewDef()
Return

//------------------------------------------------------
/*/	Cadastro de Lacres TEMPLATE COMBUSTIVEIS / DCL-EST
@author Vicco
@version P11
@since 12/02/2014
/*/
//------------------------------------------------------
Template Function TDCEA012()

CHKTEMPLATE("DCLEST")

dbSelectArea("LBU")
dbSetOrder(2) //LBU_FILIAL+LBU_CORLAC+LBU_NROLAC
oBrowse := FWMBrowse():New()
oBrowse:SetAlias("LBU")
oBrowse:SetMenuDef("TDCEA012")
oBrowse:SetDescription("Cadastro de Lacres")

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

Local oModel
Local oStruLBU := FWFormStruct(1, "LBU" )

oModel := MPFormModel():New("TDCEA012", /*bPreValidacao*/,/*bPosValidacao*/{|oModel| PosVldMdl(oModel)},/*bCommit*/,/*bCancel*/)
oModel:AddFields("TDCEA012_LBU",/*cOwner*/,oStruLBU,/*bPreValidacao*/,/*bPosValidacao*/,/*bCarga*/)
oModel:SetDescription("Cadastro de Lacres")
oModel:SetPrimaryKey({"LBU_NROLAC"})

Return oModel

//-----------------------------------------------------
/*/	Controle de Lacres - View do Cadastro
@author Vicco
@version P11
@since 12/02/2014
/*/
//------------------------------------------------------
Static Function ViewDef()

Local oView
Local oModel   := FWLoadModel("TDCEA012")
Local oStruLBU := FWFormStruct(2, "LBU" )

oView := FWFormView():New()
oView:SetModel(oModel)
oView:AddField("VIEW_LBU",oStruLBU,"TDCEA012_LBU")
oView:CreateHorizontalBox("FIELDS", 100)
oView:SetOwnerView("VIEW_LBU","FIELDS")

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
Local aArea := GetArea()
Local nOpcx := oMdl:GetOperation()

If nOpcx == MODEL_OPERATION_INSERT
	If Len(Trim(M->LBU_NROLAC)) < TamSx3("LBU_NROLAC")[1]
		Help(" ",1,"LBU_NROLAC",,"Tamanho do campo inferior ao permitido",2,1)
		lRet :=.F.
	EndIf
EndIf

RestArea(aArea)
Return(lRet)

//-----------------------------------------------------
/*/	Controle de Lacres - Menu de opcoes
@author Vicco
@version P11
@since 12/02/2014
/*/
//------------------------------------------------------
Static Function MenuDef()

Local aRotina := {}

ADD OPTION aRotina TITLE "Pesquisar"   ACTION "PesqBrw"          OPERATION 1 ACCESS 0
ADD OPTION aRotina TITLE "Visualizar"  ACTION "VIEWDEF.TDCEA012" OPERATION 2 ACCESS 0
ADD OPTION aRotina TITLE "Incluir"     ACTION "VIEWDEF.TDCEA012" OPERATION 3 ACCESS 0
ADD OPTION aRotina TITLE "Alterar"     ACTION "VIEWDEF.TDCEA012" OPERATION 4 ACCESS 0
ADD OPTION aRotina TITLE "Excluir"     ACTION "VIEWDEF.TDCEA012" OPERATION 5 ACCESS 0
ADD OPTION aRotina TITLE "Inc.Lacres"  ACTION "DCEA12IncLc"      OPERATION 3 ACCESS 0
ADD OPTION aRotina TITLE "Est.Lacres"  ACTION "DCEA12EstLc"      OPERATION 3 ACCESS 0

Return(aRotina)

//-----------------------------------------------------
/*/	Controle de Lacres - Inclusão de Lacres (Automatico)
@author Vicco
@version P11
@since 12/02/2014
/*/
//------------------------------------------------------
Function DCEA12IncLc()
Local aArea   := GetArea()
Local aCor    := {}
Local aRetSX3 := RetSx3Box(Posicione("SX3",2,"LBU_CORLAC","X3CBox()"),,,1)
Local cCorLac := ""
Local cCor    := ""
Local cIni    := Space(TamSx3("LBU_NROLAC")[1])
Local cFin    := ""
Local nQtd    := 0
Local nX      := 0
Local nOpc    := 0
Local nTotLac := 0
Local oDlg    := Nil
Local oSize
Local cCodInst:= ""
Local cCodSIMP:= ""
Local cInst	:= PadR(SuperGetMV("MV_T_INST",,""),TamSx3("LBU_CDINST")[1])
Local cSIMP	:= PadR(SuperGetMV("MV_T_CSIMP",,""),TamSx3("LBU_CDSIMP")[1])

//-- Opcoes de Cores
For nX := 1 To Len(aRetSX3)
	aAdd(aCor,aRetSX3[nX,3])
Next nX
//-- Tela geracao de numeracao de lacres automatico
DEFINE FONT oBold NAME "Arial" SIZE 0, -12  BOLD
DEFINE MSDIALOG oDlg TITLE OemtoAnsi("Inclusão de Lacres") FROM 0,0 TO 295,390 PIXEL

	oSize := FwDefSize():New(,,,oDlg)                
	oSize:AddObject( "CABECALHO",  100, 100, .T.) // Totalmente dimensionavel 
	
	oSize:lProp 		:= .T. // Proporcional             
	oSize:aMargins 	:= { 3, 3, 3, 3 } // Espaco ao lado dos objetos 0, entre eles 3 
	
	oSize:Process() 	   // Dispara os calculos   

	@ oSize:GetDimension("CABECALHO","LININI") ,oSize:GetDimension("CABECALHO","COLINI")  Say "Cor Lacre:"					Size C(055),C(008) COLOR CLR_BLUE  PIXEL OF oDlg FONT oBold
	@ oSize:GetDimension("CABECALHO","LININI") ,oSize:GetDimension("CABECALHO","COLINI")+60 MSCOMBOBOX oLacCor	Var cCor		Size C(040),C(008) COLOR CLR_BLACK PIXEL ITEMS aCor  ; oLacCor:bChange := {||cCorLacre := aRetSX3[oLacCor:nAt][2]}
	@ oSize:GetDimension("CABECALHO","LININI")+18 ,oSize:GetDimension("CABECALHO","COLINI") Say "Lacre Inicial:"				Size C(055),C(008) COLOR CLR_BLUE  PIXEL OF oDlg FONT oBold
	@ oSize:GetDimension("CABECALHO","LININI")+18 ,oSize:GetDimension("CABECALHO","COLINI")+60  MsGet oLacIni Var cIni		Size C(080),C(008) COLOR CLR_BLACK PIXEL OF oDlg VALID Empty(cIni) .Or. VldCodLacr(cCorLacre,cIni) WHEN .T.
	@ oSize:GetDimension("CABECALHO","LININI")+36 ,oSize:GetDimension("CABECALHO","COLINI") Say "Qtd.Lacres:"				Size C(055),C(008) COLOR CLR_BLUE  PIXEL OF oDlg FONT oBold
	@ oSize:GetDimension("CABECALHO","LININI")+36 ,oSize:GetDimension("CABECALHO","COLINI")+60 MsGet oLacQtd		Var nQtd	Size C(080),C(008) COLOR CLR_BLACK PIXEL  OF oDlg Picture "99999" VALID VldQtdLacr(cIni,nQtd,@cFin)
	@ oSize:GetDimension("CABECALHO","LININI")+54 ,oSize:GetDimension("CABECALHO","COLINI")  Say "Lacre Final:"				Size C(055),C(008) COLOR CLR_BLUE  PIXEL OF oDlg FONT oBold
	@ oSize:GetDimension("CABECALHO","LININI")+54 ,oSize:GetDimension("CABECALHO","COLINI")+60 MsGet oLacFin		Var cFin	Size C(080),C(008) COLOR CLR_BLACK PIXEL OF oDlg WHEN .F.
	@ oSize:GetDimension("CABECALHO","LININI")+72 ,oSize:GetDimension("CABECALHO","COLINI")  Say "Cód. Inst do ARI:"		Size C(055),C(008) COLOR CLR_BLUE  PIXEL OF oDlg FONT oBold
	@ oSize:GetDimension("CABECALHO","LININI")+72 ,oSize:GetDimension("CABECALHO","COLINI")+60 MsGet cCodInst Var cInst		Size C(080),C(008) COLOR CLR_BLACK PIXEL OF oDlg F3 "LJN" WHEN .T.
	@ oSize:GetDimension("CABECALHO","LININI")+90 ,oSize:GetDimension("CABECALHO","COLINI")  Say "Cód. SIMP do ARI:"		Size C(055),C(008) COLOR CLR_BLUE  PIXEL OF oDlg FONT oBold
	@ oSize:GetDimension("CABECALHO","LININI")+90 ,oSize:GetDimension("CABECALHO","COLINI")+60 MsGet cCodSIMP Var cSIMP		Size C(080),C(008) COLOR CLR_BLACK PIXEL OF oDlg F3 "LJ7" WHEN .T.
	
ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg, {||nOpc:=1,oDlg:End()}, {||oDlg:End()})
//-- Gravacao dos lacres
If nOpc == 1 .And. nQtd > 0
	//-- Confirma inclusao
	cCorLac := aRetSX3[Ascan(aRetSX3, {|aBox|aBox[3] = Trim(cCor)})][2]
	For nX := 1 To nQtd
		LBU->(dbSetOrder(3)) //LBU_FILIAL+LBU_CORLAC+LBU_NROLAC+LBU_CDINST
		If !LBU->(dbSeek(xFilial("LBU")+cCorLac+cIni+cInst))
			RecLock("LBU", .T.)
			REPLACE LBU_FILIAL WITH xFilial("LBU")
			REPLACE LBU_NROLAC WITH cIni
			REPLACE LBU_CORLAC WITH cCorLac
			REPLACE LBU_STATUS WITH "L" //-- Livre
			REPLACE LBU_CDINST WITH cInst
			REPLACE LBU_CDSIMP WITH cSIMP
			MsUnLock()
			nTotLac ++
		EndIf
		cIni := Soma1(cIni)
	Next nX
	MsgInfo(Str(nTotLac)+" lacre(s) gerado(s).", "ATENCAO")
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
Function DCEA12EstLc()
Local aArea     := GetArea()
Local aCor      := {}
Local aRetSX3   := RetSx3Box(Posicione("SX3",2,"LBU_CORLAC","X3CBox()"),,,1)
Local cCorLacre := ""
Local cCor      := ""
Local cIni      := Space(TamSx3("LBU_NROLAC")[1])
Local cFin      := ""
Local nQtd      := 0
Local nX        := 0
Local nOpc      := 0
Local nTotLac   := 0
Local oDlg      := Nil
Local oSize     := Nil
Local cCodInst  := ""
Local cCodSIMP  := ""
Local cInst     := PadR(SuperGetMV("MV_T_INST",,""),TamSx3("LBU_CDINST")[1])
Local cSIMP     := PadR(SuperGetMV("MV_T_CSIMP",,""),TamSx3("LBU_CDSIMP")[1])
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
	oSize:lProp 		:= .T. // Proporcional             
	oSize:aMargins 	:= { 3, 3, 3, 3 } // Espaco ao lado dos objetos 0, entre eles 3
	oSize:Process() 	   // Dispara os calculos   

	nLinIni := oSize:GetDimension("CABECALHO","LININI")
	nColIni := oSize:GetDimension("CABECALHO","COLINI")

	@ nLinIni   , nColIni Say "Cor Lacre:"                Size C(055),C(008) COLOR CLR_BLUE  PIXEL OF oDlg FONT oBold // "Cor Lacre:"
	@ nLinIni   , nColIni+60 MSCOMBOBOX oLacCor Var cCor  Size C(040),C(008) COLOR CLR_BLACK PIXEL ITEMS aCor ; oLacCor:bChange := {||cCorLacre := aRetSX3[oLacCor:nAt][2]} // "Lacre Inicial:"
	@ nLinIni+18, nColIni Say "Lacre Inicial:"            Size C(055),C(008) COLOR CLR_BLUE  PIXEL OF oDlg FONT oBold
	@ nLinIni+18, nColIni+60  MsGet oLacIni     Var cIni  Size C(080),C(008) COLOR CLR_BLACK PIXEL OF oDlg VALID Empty(cIni) .Or. VldCodLacr(cCorLacre,cIni) WHEN .T.
	@ nLinIni+36, nColIni Say "Qtd.Lacres:"               Size C(055),C(008) COLOR CLR_BLUE  PIXEL OF oDlg FONT oBold // "Qtd.Lacres:"
	@ nLinIni+36, nColIni+60 MsGet oLacQtd      Var nQtd  Size C(080),C(008) COLOR CLR_BLACK PIXEL OF oDlg Picture "99999" VALID VldQtdLacr(cIni,nQtd,@cFin)
	@ nLinIni+54, nColIni Say "Lacre Final:"              Size C(055),C(008) COLOR CLR_BLUE  PIXEL OF oDlg FONT oBold // "Lacre Final:"
	@ nLinIni+54, nColIni+60 MsGet oLacFin      Var cFin  Size C(080),C(008) COLOR CLR_BLACK PIXEL OF oDlg WHEN .F.
	@ nLinIni+72, nColIni Say "Cód. Inst do ARI:"         Size C(055),C(008) COLOR CLR_BLUE  PIXEL OF oDlg FONT oBold // "Cód. Inst do ARI:"
	@ nLinIni+72, nColIni+60 MsGet cCodInst     Var cInst Size C(080),C(008) COLOR CLR_BLACK PIXEL OF oDlg F3 "LJN" WHEN .T.
	@ nLinIni+90, nColIni Say "Cód. SIMP do ARI:"         Size C(055),C(008) COLOR CLR_BLUE  PIXEL OF oDlg FONT oBold // "Cód. SIMP do ARI:"
	@ nLinIni+90, nColIni+60 MsGet cCodSIMP     Var cSIMP Size C(080),C(008) COLOR CLR_BLACK PIXEL OF oDlg F3 "LJ7" WHEN .T.

ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg, {|| Iif(VldExcLote(cCor,cIni,nQtd,@cInst,@cSIMP),(nOpc:=1,oDlg:End()),.T.)}, {||oDlg:End()})

// Procede com a exclusão dos lacres
If nOpc == 1 .And. nQtd > 0
	// Monta a condição para o Loop do While
	If !Empty(cInst)
		cCondLoop := "!(LBU->LBU_CDINST == cInst)"
	EndIf
	If !Empty(cSIMP)
		cCondLoop += Iif(!Empty(cCondLoop)," .Or. ","")+"!(LBU->LBU_CDSIMP == cSIMP)"
	EndIf
	LBU->(dbSetOrder(3)) //LBU_FILIAL+LBU_CORLAC+LBU_NROLAC+LBU_CDINST
	If LBU->(dbSeek(xFilial("LBU")+cCorLacre+cIni+cInst))
		// Somente os lacres com status 'L - Livre' serão excluídos!
		MsgAlert("Somente os lacres com status 'L - Livre' serão excluídos!")
		While !LBU->(Eof()) .And. LBU->LBU_CORLAC == cCorLacre .And. nQtd > nTotLac
			// Pula o registro se não estiver livre ou possuir um Cód. Instalação ou um Cód. SIMP diferente
			If !(LBU->LBU_STATUS == "L") .Or. &cCondLoop
				LBU->(DbSkip())
				Loop
			EndIf
			RecLock("LBU",.F.)
			LBU->(DbDelete())
			LBU->(MsUnlock())
			nTotLac++
			LBU->(DbSkip())
		EndDo
		If nTotLac > 0
			MsgInfo(Str(nTotLac)+" lacre(s) foram excluído(s).") // X lacre(s) foram excluído(s).
		Else
			MsgInfo("Nenhum lacre foi excluído.") // Nenhum lacre foi excluído.
		EndIf
	Else
		MsgStop("Não foram encontrados lacres na Cor, Número ou Código de SIMP informado.") // Não foram encontrados lacres na Cor, Número ou Código de SIMP informado.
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
Static Function VldCodLacr(cCorLacre,cIni)
Local aAreaAnt := LBU->(GetArea())

	If Len(AllTrim(cIni)) < TamSx3("LBU_NROLAC")[1]
		Help(" ",1,"LBU_NROLAC",,"Tamanho do campo inferior ao permitido.",2,1) // Tamanho do campo inferior ao permitido.
		Return .F.
	EndIf

	LBU->(DbSetOrder(3))
	If !LBU->(DbSeek(xFilial("LBU")+cCorLacre+cIni))
		Help(" ",1,"LBU_NROLAC",,"não existe na configuração especificada!",2,1) // "não existe na configuração especificada!"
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
		cFin := StrZero(Val(cIni) + nQtd - 1, TamSx3("LBU_NROLAC")[1])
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
		MsgStop("Campos obrigatórios não foram preenchidos!") // "Campos obrigatórios não foram preenchidos!"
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
Function DCVA04Aloc()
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
Private cCadastro := "Alocacao Compartimentos"
Private aRotina   := {	{"Pesquisar",  "AxPesqui", 0, 1}}
Private aListBox  := {}

If	Empty(DAK->DAK_CAMINH)
	MsgAlert("Carga sem veículo associado", "ATENCAO")
	Return
EndIf

dbSelectArea("LBS")
dbSelectArea("LBT")
dbSelectArea("LBU")

If !LBS->(FieldPos("LBS_CDINST")) > 0
	MsgAlert("Devida a atualização do sistema será necessário rodar o UPD UDCLES02", "ATENCAO")
	Return
EndIf

If !DCVA04Qry(aListBox,@cVeiculo,@cPlaca,@cVeiculo2,@cPlaca2,@cVeiculo3,@cPlaca3)
	MsgAlert("Informações não localizadas.", "ATENCAO")
	Return
EndIf

If LBS->(FieldPos("LBS_LACANT")) > 0
	aHeaders := {"Seq.Entrega","Cliente","Loja","Produto","Desc.Produto","Pedido","Item","Seq.","Compartimento","Qtd.Total Pedido","Qtd.Comp.Alocada","Nro Envelope","Lacres","Lacres Alterados","Motivo","Cód. Inst. ARI","Cód. SIMP ARI"  }
Else
	aHeaders := {"Seq.Entrega","Cliente","Loja","Produto","Desc.Produto","Pedido","Item","Seq.","Compartimento","Qtd.Total Pedido","Qtd.Comp.Alocada","Nro Envelope","Lacres" }
EndIf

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
If LBS->(FieldPos("LBS_LACANT")) > 0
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

DEFINE MSDIALOG oDlg TITLE "Alocacao Compartimentos" From aSize[7],0 to aSize[6],aSize[5] PIXEL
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
	@ aPosObj[3,1],aPosObj[3,4] - 100 BUTTON oBtn01 PROMPT "Alocar"	ACTION DCVA04Exe(1) OF oDlg PIXEL SIZE 035,011
	@ aPosObj[3,1],aPosObj[3,4] - 060 BUTTON oBtn02 PROMPT "Estornar"	ACTION DCVA04Exe(2) OF oDlg PIXEL SIZE 035,011
	@ aPosObj[3,1],aPosObj[3,4] - 020 BUTTON oBtn03 PROMPT "Lib.Lacr."	ACTION DCVA04Exe(3) OF oDlg PIXEL SIZE 035,011
	@ aPosObj[3,1],aPosObj[3,4] + 020 BUTTON oBtn04 PROMPT "Est.Lacr."	ACTION DCVA04Exe(4) OF oDlg PIXEL SIZE 035,011
	@ aPosObj[3,1],aPosObj[3,4] + 060 BUTTON oBtn05 PROMPT "Envelope"	ACTION DCVA04Exe(5) OF oDlg PIXEL SIZE 035,011
	@ aPosObj[3,1],aPosObj[3,4] + 100 BUTTON oBtn06 PROMPT "Cód. SIMP"	ACTION IncSIMP()    OF oDlg PIXEL SIZE 035,011
	@ aPosObj[3,1],aPosObj[3,4] + 140 BUTTON oBtn07 PROMPT "Relatorio"	ACTION TDCVR004()   OF oDlg PIXEL SIZE 035,011

	If lBtnUser
		@ aPosObj[3,1],aPosObj[3,4] + 180 BUTTON oBtn08 PROMPT "Sair"		ACTION oDlg:End()   OF oDlg PIXEL SIZE 035,011
		aBtnUser := ExecBlock("TDC012BUT",.F.,.F.)
		If	ValType(aBtnUser) == "A" .And. Len(aBtnUser) > 0
			@ aPosObj[3,1],aPosObj[3,4] + 180 + 40 BUTTON oBtnUser PROMPT aBtnUser[1] ACTION Eval(aBtnUser[2],aListBox[oListBox:nAT,04],aListBox[ oListBox:nAT,06 ],aListBox[ oListBox:nAT,07 ],aListBox[ oListBox:nAT,08 ],aListBox[ oListBox:nAT,09 ], oListBox:nAT) OF oDlg PIXEL SIZE 035,011	//-- "Descricao do Usuario" 
		EndIf
	Else
		@ aPosObj[3,1],aPosObj[3,4] + 180 BUTTON oBtn08 PROMPT "Sair"		ACTION oDlg:End()   OF oDlg PIXEL SIZE 035,011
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
	If LBS->(FieldPos("LBS_LACANT")) > 0
		cQuery +=             " LBS_NROCOM,"
		cQuery +=             " ISNULL(LBS.LBS_QTDPED,0) LBS_QTDPED,"
		cQuery +=             " LBS_NROENV,"
		cQuery +=             " LBS_LACRES,"
		cQuery +=             " LBS_LACANT,"
		cQuery +=             " LBS_MOTINU,"
		cQuery +=             " LBS_CDSIMP,"
		cQuery +=             " LBS_CDINST "
	Else
		cQuery +=             " LBS_NROCOM,"
		cQuery +=             " ISNULL(LBS.LBS_QTDPED,0) LBS_QTDPED,"
		cQuery +=             " LBS_NROENV,"
		cQuery +=             " LBS_LACRES "
	EndIf
	cQuery +=  " FROM "+RetSqlName("SC9")+" SC9"
	//-- Produtos
	cQuery += " INNER JOIN " + RetSqlName("SB1") + " SB1"
	cQuery +=    " ON SB1.B1_FILIAL  = '"+xFilial("SB1")+"'"
	cQuery +=   " AND SB1.B1_COD     = SC9.C9_PRODUTO "
	cQuery +=   " AND SB1.D_E_L_E_T_ = ' '"
	//-- Veiculos
	cQuery += " INNER JOIN "+RetSqlName("DA3") + " DA3"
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
	cQuery += " INNER JOIN "+RetSqlName("LBS")+" LBS"
	cQuery +=    " ON LBS.LBS_FILIAL = '"+xFilial("LBS")+"'"
	cQuery +=   " AND LBS.LBS_CODCAR = SC9.C9_CARGA"
	cQuery +=   " AND LBS.LBS_SEQCAR = SC9.C9_SEQCAR"
	cQuery +=   " AND LBS.LBS_PEDIDO = SC9.C9_PEDIDO"
	cQuery +=   " AND LBS.LBS_CODPRO = SC9.C9_PRODUTO"
	cQuery +=   " AND LBS.D_E_L_E_T_ = ' '"
	//-- Pedidos de Vendas
	cQuery += " WHERE SC9.C9_FILIAL  = '"+xFilial("SC9")+"'"
	cQuery +=   " AND SC9.C9_CARGA   = '"+DAK->DAK_COD+"'"
	cQuery +=   " AND SC9.C9_SEQCAR  = '"+DAK->DAK_SEQCAR+"'"
	cQuery +=   " AND SC9.D_E_L_E_T_ = ' '"
	cQuery += " ORDER BY C9_SEQENT, C9_CLIENTE, C9_LOJA, C9_PRODUTO, C9_PEDIDO, C9_ITEM, C9_SEQUEN, LBS_NROCOM"
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry, .F., .T.)
	If !(cAliasQry)->(Eof())
		cVeiculo  := DAK->DAK_CAMINH+" - "+AllTrim((cAliasQry)->DA3_DESC)
		cPlaca    := (cAliasQry)->DA3_PLACA
		If lDakVeics
			cVeiculo2 := DAK->DAK_VEIC2+" - "+AllTrim((cAliasQry)->DSC_VEIC2)
			cPlaca2   := (cAliasQry)->PLC_VEIC2
			cVeiculo3 := DAK->DAK_VEIC3+" - "+AllTrim((cAliasQry)->DSC_VEIC3)
			cPlaca3   := (cAliasQry)->PLC_VEIC3
		EndIf
		lRet      := .T.
		While !(cAliasQry)->(Eof())
			If LBS->(FieldPos("LBS_LACANT")) > 0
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
			aListBox[Len(aListBox),09] := (cAliasQry)->LBS_NROCOM
			aListBox[Len(aListBox),10] := Transform((cAliasQry)->C9_QTDLIB ,X3Picture("C9_QTDLIB"))
			aListBox[Len(aListBox),11] := Transform((cAliasQry)->LBS_QTDPED,X3Picture("C9_QTDLIB"))
			aListBox[Len(aListBox),12] := (cAliasQry)->LBS_NROENV
			aListBox[Len(aListBox),13] := (cAliasQry)->LBS_LACRES
			If LBS->(FieldPos("LBS_LACANT")) > 0
				If !Empty((cAliasQry)->LBS_MOTINU)
					cMotivo := FWGetSX5("EV",(cAliasQry)->LBS_MOTINU)[4]
					cMotivo := (cAliasQry)->LBS_MOTINU + ' - ' + cMotivo
				EndIf
				If !Empty((cAliasQry)->LBS_LACANT) 
					aListBox[Len(aListBox),14] := AllTrim((cAliasQry)->LBS_LACANT) 
					aListBox[Len(aListBox),15] := AllTrim(cMotivo)
				Else
					aListBox[Len(aListBox),14] := " " 
					aListBox[Len(aListBox),15] := " "
				EndIf
			EndIf
			aListBox[Len(aListBox),16] := (cAliasQry)->LBS_CDINST 
			aListBox[Len(aListBox),17] := (cAliasQry)->LBS_CDSIMP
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
Local aRecLBU   := {}
Local aRecLBS   := {}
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
Local cEnv      := Space(TamSx3("LBS_NROENV")[1])
Local cComp     := Space(TamSx3("LBS_NROCOM")[1])
Local lC5TENVT  := SC5->(FieldPos("C5_T_ENVT")) > 0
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
	If nAcao = 4 .And. LBS->(FieldPos("LBS_LACANT")) > 0
		If	MsgYesNo("A Carga já encontra-se faturada, deseja inutilizar o lacre?")
			cLacres  :=     aListBox[oListBox:nAt,13]
			AltLacre(cLacres,cPedido)
		EndIf
	Else
		MsgAlert("Carga Faturada", "ATENCAO")
	EndIf
	Return Nil
EndIf

//-- Validar conteudo parametro MV_CMPUSR
If (Empty(cCmpUsr) .Or. SC5->(FieldPos(cCmpUsr)) == 0)
	cCmpUsr := "C5_MENNOTA"
EndIf

If nAcao == 4
	If Empty(cLacres)
		MsgAlert("Lacres não associados.", "ATENCAO")
		lRet := .F.
	EndIf
ElseIf nAcao == 5
	//-- Cliente solicitou Envelope de Seguranca Amostra-Testemunha
	lDigEnv := .T.
Else
	If !Empty(cLacres)
		MsgAlert("Lacres já associados.", "ATENCAO")
		lRet := .F.
	EndIf
	If lRet
		If nAcao == 1
			If nComp >= nQtdPed
				MsgAlert("Pedido/Produto já alocado.", "ATENCAO")
				lRet := .F.
			EndIf
			lDigComp := .T.
			lDigEnv  := .T.
		ElseIf nAcao == 2
			If nComp == 0
				MsgAlert("Pedido/Produto não alocado.", "ATENCAO")
				lRet := .F.
			EndIf
		ElseIf nAcao == 3
			//-- Verificar se existem compartimentos vazios ou parcialmente ocupados.
			If !Empty(aListBox[oListBox:nAt,16]) .And. !Empty(aListBox[oListBox:nAt,17]) 
				If aScan(aListBox,{|x|Empty(x[09])}) > 0
					lRet := .F.
					cMsgErr := "Existem produtos não alocados em compartimentos."
					MsgAlert("Não foi possível associar os lacres."+CRLF+cMsgErr, "ATENCAO")
				Else
					aRetSX3 := RetSx3Box(Posicione("SX3",2,"LBU_CORLAC","X3CBox()"),,,1)
				EndIf
			Else
				MsgAlert("Para a liberação do lacre, e necessário informar o Cód. Instalação e Cód. SIMP.", "ATENCAO")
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
				lDigEnv := iif(lC5TENVT,SC5->C5_T_ENVT == '1',.F.)
				If nAcao == 5 //-- Informar Numero Envelope Seguranca amostra-testemunha
					If !lDigEnv
						MsgAlert("Cliente não solicitou Envelope de Seguranca Amostra-Testemunha.", "ATENCAO")
						lRet := .F.
					ElseIf Empty(nComp)
						MsgAlert("Compartimento não informado.", "ATENCAO")
						lRet := .F.
					EndIf
				EndIf
			EndIf
		EndIf
	EndIf
EndIf

If lRet
	//-- Retorna Compartimentos Veiculo X Compartimento alocados
	cQuery := "SELECT LBT.LBT_NROCOM, LBT.LBT_NROLAC, ISNULL(LBT.LBT_CAPAC, 0) LBT_CAPAC,"
	cQuery += " LBS.LBS_PEDIDO, LBS.LBS_CODPRO, ISNULL(LBS.LBS_QTDPED,0) LBS_QTDPED,"
	cQuery += "	LBS.LBS_LACRES, LBS.LBS_NROENV, LBS.LBS_CDINST, LBS.LBS_CDSIMP, LBS.R_E_C_N_O_ RECLBS, SC5.C5_CLIENTE, SC5.C5_LOJACLI"+iif(lC5TENVT,", SC5.C5_T_ENVT ","")
	cQuery += "      FROM " + RetSqlName("LBT") + " LBT "
	//-- cargas x Compartimentos
	cQuery += " LEFT JOIN " + RetSqlName("LBS") + " LBS "
	cQuery += "    ON LBS.LBS_FILIAL = '" + xFilial("LBS")  + "'"
	cQuery += "   AND LBS.LBS_CODCAR = '" + DAK->DAK_COD    + "'"
	cQuery += "   AND LBS.LBS_SEQCAR = '" + DAK->DAK_SEQCAR + "'"
	cQuery += "   AND LBS.LBS_NROCOM = LBT.LBT_NROCOM"
	cQuery += "   AND LBS.D_E_L_E_T_ = ' '"
	If nAcao == 2 .Or. nAcao == 5
		//-- Verifica estorno do compartimento selecionado.
		cComp  := aListBox[oListBox:nAt,09]
		cEnv   := aListBox[oListBox:nAt,12]
		cQuery += "   AND LBS.LBS_NROCOM = '" + cComp + "'"
	EndIf
	//-- Pedido de Vendas
	cQuery += " LEFT JOIN " + RetSqlName("SC5") + " SC5 "
	cQuery += "    ON SC5.C5_FILIAL  = '" + xFilial("SC5") + "'"
	cQuery += "   AND SC5.C5_NUM     = LBS.LBS_PEDIDO" // '" + cPedido + "'"
	cQuery += "   AND SC5.D_E_L_E_T_ = ' '"
	//-- Filtros
	cQuery += " WHERE LBT.LBT_FILIAL = '" + xFilial("LBT")  + "'"
	cQuery += "   AND LBT.LBT_CODVEI = '" + DAK->DAK_CAMINH + "'"
	cQuery += "   AND LBT.D_E_L_E_T_ = ' ' "
	cQuery += " ORDER BY LBT_FILIAL, LBT_NROCOM"
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAlias, .F., .T.)
	If !(cAlias)->(Eof())
		Begin Transaction
			While (!(cAlias)->(Eof()))
				If nAcao == 1 //-- Alocar Compartimento
					If (cAlias)->LBS_PEDIDO == cPedido .And. (cAlias)->LBS_CODPRO == cCodPro
						nPedCom += (cAlias)->LBS_QTDPED
					EndIf
					If aScan(aCapac,{|x|x[1]==(cAlias)->LBT_NROCOM}) == 0
						Aadd(aCapac,Array(5))
						aCapac[Len(aCapac),1] := (cAlias)->LBT_NROCOM
						aCapac[Len(aCapac),2] := (cAlias)->LBT_CAPAC
						aCapac[Len(aCapac),3] := (cAlias)->LBS_QTDPED
						aCapac[Len(aCapac),4] := (cAlias)->LBS_CODPRO
						aCapac[Len(aCapac),5] := (cAlias)->C5_CLIENTE
					Else
						aCapac[Len(aCapac),3] += (cAlias)->LBS_QTDPED
					EndIf
				ElseIf nAcao == 2 //-- Estornar Compartimento
					nCapac := (cAlias)->LBT_CAPAC
				ElseIf nAcao == 3 //-- Liberar Lacres
					If aScan(aCapac,{|x|x[1]==(cAlias)->LBT_NROCOM}) == 0
						Aadd(aCapac,Array(5))
						aCapac[Len(aCapac),1] := (cAlias)->LBT_NROCOM
						aCapac[Len(aCapac),2] := (cAlias)->LBT_CAPAC-(cAlias)->LBS_QTDPED
						aCapac[Len(aCapac),3] := (cAlias)->LBS_QTDPED
						aCapac[Len(aCapac),4] := (cAlias)->LBS_CODPRO
						aCapac[Len(aCapac),5] := (cAlias)->C5_CLIENTE
					Else
						aCapac[Len(aCapac),2] -= (cAlias)->LBS_QTDPED
						aCapac[Len(aCapac),3] += (cAlias)->LBS_QTDPED
					EndIf
					If (cAlias)->LBT_NROCOM <> cComp .And. !Empty((cAlias)->LBS_PEDIDO)
						nCont   := 0
						cComp   := (cAlias)->LBT_NROCOM
						nTotLac := (cAlias)->LBT_NROLAC
						cCorLac := "X"
						cLacres := ""
						SB1->(dbSetOrder(1)) //B1_FILIAL+B1_COD
						If SB1->(dbSeek(xFilial("SB1")+(cAlias)->LBS_CODPRO) .And. !Empty(B1_COLOR))
							cCorLac := Left(SB1->B1_COLOR,1)
							cCdInst := (cAlias)->LBS_CDINST
							cCdSIMP := (cAlias)->LBS_CDSIMP
						EndIf
						nPosIni := Ascan(aRetSX3, {|aBox|aBox[2] = Trim(cCorLac)})
						If nPosIni > 0
							cCorTxt := Trim(aRetSX3[nPosIni][3])
						Else
							cCorTxt := ""
						EndIf
						//-- Pesquisar lacres livres com base na cor do produto e o código da instalação
						LBU->(dbSetOrder(4)) //LBU_FILIAL+LBU_CORLAC+LBU_NROLAC+LBU_CDINST
						LBU->(dbSeek(xFilial("LBU")+cCorLac+cCdInst))
						While LBU->(!Eof() .And. LBU_FILIAL+LBU_CORLAC+LBU_CDINST == xFilial("LBU")+cCorLac+cCdInst)
							If LBU->LBU_STATUS == "L"
								aAdd(aRecLBU,LBU->(RecNo()))
								cLacres += cCorLac+LBU->LBU_NROLAC+";"
								RecLock("LBU", .F.)
								REPLACE LBU_STATUS WITH "U" //-- USADO
								If ColumnPos( 'LBU_CLIENT' ) > 0 
									REPLACE LBU_CLIENT WITH (cAlias)->C5_CLIENTE //-- Cliente que ira utilizar o lacre 
									REPLACE LBU_LOJACL WITH (cAlias)->C5_LOJACLI //-- 
								EndIf
								MsUnLock()
								nCont++ //-- Contador de lacres usados no compartimento
								If nCont >= nTotLac
									Exit
								EndIf
							EndIf
							LBU->(dbSkip())
						EndDo
						If nCont < nTotLac
							cMsgErr := "Não encontrou Lacres disponíveis (" + cCorTxt + "), Cód. Instalação (" + cCdInst + "). "
							lRet := .F.
							Exit
						EndIf
					EndIf
					If lRet .And. (cAlias)->RECLBS > 0
						//-- Gravar lacres no compartimento.
						aAdd(aRecLBS,(cAlias)->RECLBS)
						LBS->(dbGoto((cAlias)->RECLBS))
						RecLock("LBS", .F.)
						REPLACE LBS_LACRES WITH cLacres
						MsUnLock()
						//-- Array Pedido de Vendas
						nPos1 := aScan(aGrvSC5,{|x|x[1]==(cAlias)->LBS_PEDIDO})
						If nPos1 == 0
							aAdd(aGrvSC5,{(cAlias)->LBS_PEDIDO,{(cAlias)->LBS_NROENV},{{cCorTxt,{}}}})
							nPos1 := Len(aGrvSC5)
						EndIf
						//-- Array Numeros de Envelope
						nPos2 := aScan(aGrvSC5[nPos1,2],{|x|x==(cAlias)->LBS_NROENV})
						If nPos2 == 0
							aAdd(aGrvSC5[nPos1,2],(cAlias)->LBS_NROENV)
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
                    nPos := aScan(aSaldos,{|x| x[1] == (cAlias)->LBS_PEDIDO .And. x[2] == (cAlias)->LBS_CODPRO})
                    If nPos == 0
						Aadd(aSaldos,Array(3))
						nPos := Len(aSaldos)
						aSaldos[nPos,1] := (cAlias)->LBS_PEDIDO
						aSaldos[nPos,2] := (cAlias)->LBS_CODPRO
						aSaldos[nPos,3] := 0
					EndIf
					aSaldos[nPos,3] += (cAlias)->LBS_QTDPED
				ElseIf nAcao == 4 //-- Estonar Lacres
					If !Empty((cAlias)->LBS_LACRES)
						cLacres := (cAlias)->LBS_LACRES
						aLacres := Str2Arr(cLacres,";")
						//-- Estorno dos lacres usados
						For nCont := 1 To Len(aLacres)
							LBU->(dbSetOrder(2)) //LBU_FILIAL+LBU_CORLAC+LBU_NROLAC
							If LBU->(dbSeek(xFilial("LBU")+aLacres[nCont]))
								RecLock("LBU", .F.)
								REPLACE LBU_STATUS WITH "L" //-- Livre
								If ColumnPos( 'LBU_CLIENT' ) > 0 
									REPLACE LBU_CLIENT WITH "" //-- 
									REPLACE LBU_LOJACL WITH "" //-- 
								EndIf
								MsUnLock()
							EndIf
						Next nCont
						//-- Estorno dos lacres dos compartimentos.
						LBS->(dbGoto((cAlias)->RECLBS))
						RecLock("LBS", .F.)
						REPLACE LBS_LACRES WITH ""
						MsUnLock()
						//-- Estorno dos lacres e envelopes da mensagem p/nota (C5_MENNOTA) do Pedido de Vendas (MV_CMPUSR).
						SC5->(dbSetOrder(1))
						If SC5->(dbSeek(xFilial("SC5")+(cAlias)->LBS_PEDIDO))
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
							If MsgYesNo("Existem compartimentos vazios ou parcialmente ocupados, deseja continuar?")
								lRet := .T. 
							Else
								lRet := .F.
							EndIf								
						EndIf
					Else
						If aScan(aCapac,{|x|x[2]>0 .And. x[3]>0}) > 0 
							cMsgErr := "Existem compartimentos parcialmente ocupados."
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
								cMsgErr := "Existem produtos não alocados em compartimentos."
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
								cPedEnv := "Nro.Envelope.Amostra-Testemunha:"+cPedEnv
							EndIf
							cPedLac := "Lacres:"
							//-- Array Numeros de Lacres
							For nPos3 := 1 To Len(aGrvSC5[nPos1,3])
								cPedLac += " "+aGrvSC5[nPos1,3,nPos3,1]+":"
								For nPos4 := 1 To Len(aGrvSC5[nPos1,3,nPos3,2])
									cPedLac += aGrvSC5[nPos1,3,nPos3,2,nPos4]
								Next nPos4
							Next nPos3
							RecLock("SC5", .F.)
							&(cCmpUsr) := cPedLac+cPedEnv  + ' / ' + 'Cod. Instalacao ARI: ' + cCdInst + ' / ' + 'Cod. SIMP ARI ' + cCdSIMP
							MsUnLock()
						EndIf
					Next nPos1
				Else
					//-- Estorno dos Lacres usados
					For nCont := 1 To Len(aRecLBU)
						LBU->(dbGoto(aRecLBU[nCont]))
						RecLock("LBU", .F.)
						REPLACE LBU_STATUS WITH "L" //-- LIVRE
						If ColumnPos( 'LBU_CLIENT' ) > 0 
							REPLACE LBU_CLIENT WITH "" //-- 
							REPLACE LBU_LOJACL WITH "" //-- 
						EndIf
						MsUnLock()
					Next nCont
					For nCont := 1 To Len(aRecLBS)
						LBS->(dbGoto(aRecLBS[nCont]))
						RecLock("LBS", .F.)
						REPLACE LBS_LACRES WITH ""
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
			MsgInfo("Lacres associados aos compartimentos.", "ATENCAO")
		Else
			MsgAlert("Não foi possível associar os lacres."+CRLF+cMsgErr, "ATENCAO")
		EndIf
	ElseIf nAcao == 4
		MsgInfo("Lacres retirados dos compartimentos.", "ATENCAO")
	Else
		//-- Validar saldo do pedido
		If nAcao == 1
			If nPedCom >= nQtdPed
				MsgAlert("Pedido totalmente alocado.", "ATENCAO")
				lRet := .F.
			EndIf
		EndIf
		If nAcao == 1 .Or. nAcao == 5
			If lDigEnv
				//-- Retornar proximo numero de envelope de seguranca amostra-testemunha.
				If Empty(cEnv)
					cEnv := GETMV("MV_T_NRENV",.F.)
					If ValType(cEnv) <> "C"
						cEnv := StrZero(0,TamSx3("LBS_NROENV")[1])
					EndIf
					cEnv := Soma1(cEnv)
				EndIf
			EndIf
		EndIf
		//-- Montar tela usada para alocar/estornar compartimentos
		If lRet
			dbSelectArea("LBT")
			DEFINE FONT oBold NAME "Arial" SIZE 0, -12 BOLD
			DEFINE MSDIALOG oDlgCmp TITLE OemtoAnsi("Compartimento para Pedido de vendas / Produto") FROM 0,0 TO 200,380 OF oDlgCmp PIXEL
				
				oSize := FwDefSize():New(.T.,,,oDlgCmp)                
				oSize:AddObject( "CABECALHO",  100, 100, .T., .T. ) // Totalmente dimensionavel 	
				oSize:lProp 		:= .T. // Proporcional             
				oSize:aMargins 	:= { 3, 3, 3, 3 } // Espaco ao lado dos objetos 0, entre eles 3 
				oSize:Process() 	   // Dispara os calculos   


				@ oSize:GetDimension("CABECALHO","LININI"),oSize:GetDimension("CABECALHO","COLINI")     Say "Compartimento:"	Size C(055),C(010) COLOR CLR_BLUE  PIXEL OF oDlgCmp FONT oBold
				@ oSize:GetDimension("CABECALHO","LININI") ,oSize:GetDimension("CABECALHO","COLINI")+60 MsGet oGet1 Var cComp	Size C(010),C(010) COLOR CLR_BLACK PIXEL OF oDlgCmp PICTURE "@!" VALID DCVE12Vld(cComp,cCliente,cCodPro,aCapac,@nCapac) WHEN lDigComp F3 "LBT"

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
					RecLock("LBS", .T.)
					REPLACE LBS_FILIAL WITH xFilial("LBS")
					REPLACE LBS_CODCAR WITH DAK->DAK_COD
					REPLACE LBS_SEQCAR WITH DAK->DAK_SEQCAR
					REPLACE LBS_PEDIDO WITH cPedido
					REPLACE LBS_CODPRO WITH cCodPro
					REPLACE LBS_NROCOM WITH cComp
					REPLACE LBS_QTDPED WITH nComp
					REPLACE LBS_NROENV WITH cEnv
					REPLACE LBS_LACRES WITH ""
					MsUnLock()
					//-- grava numero de envelope de seguranca amostra-testemunha.
					If lDigEnv
						If !Empty(cEnv)
							PUTMV("MV_T_NRENV",cEnv)
						EndIf
					EndIf
				ElseIf nAcao == 2 //-- Estornar Compartimento
					dbSelectArea("LBS")
					dbSetOrder(1) //LBS_FILIAL+LBS_CODCAR+LBS_SEQCAR+LBS_PEDIDO+LBS_CODPRO+LBS_NROCOM
					If dbSeek(xFilial("LBS")+DAK->DAK_COD+DAK->DAK_SEQCAR+cPedido+cCodPro+cComp)
						RecLock("LBS", .F.)
						dbDelete()
						MsUnLock()
					EndIf
				ElseIf nAcao == 5 //-- Numero Envelope Seguranca amostra-testemunha
					dbSelectArea("LBS")
					dbSetOrder(1) //LBS_FILIAL+LBS_CODCAR+LBS_SEQCAR+LBS_PEDIDO+LBS_CODPRO+LBS_NROCOM
					If dbSeek(xFilial("LBS")+DAK->DAK_COD+DAK->DAK_SEQCAR+cPedido+cCodPro+cComp)
						RecLock("LBS", .F.)
						REPLACE LBS_NROENV WITH cEnv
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
		MsgAlert("Compartimento ocupado.", "ATENCAO")
		lRet := .F.
//	ElseIf  nCapac > nQPed1
//		MsgAlert("Compartimento ficara parcialmente ocupado.", "ATENCAO")
//		lRet := .F.
	EndIf
	//-- Verificar se compartimento ocupado por outro produto.
	If lRet
		nPos := aScan(aCapac,{|x| x[1]==cComp.And.!Empty(x[4]).And.x[4]<>cCodPro})
		If nPos > 0
			MsgAlert("Compartimento ocupado para outro produto.", "ATENCAO")
			lRet := .F.
		EndIf
	EndIf
	//-- Verificar se compartimento ocupado por outro cliente.
	If lRet
		nPos := aScan(aCapac,{|x| x[1]==cComp.And.!Empty(x[5]).And.x[5]<>cCliente})
		If nPos > 0
			MsgAlert("Compartimento ocupado para outro cliente.", "ATENCAO")
			lRet := .F.
		EndIf
	EndIf
Else
	MsgAlert("Compartimento não cadastrado.", "ATENCAO")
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
Local nRecLBS := 0
Local cQuery  := ""
Local cAlias  := "DCVLBS"

cEnv := StrZero(Val(cEnv),TamSx3("LBS_NROENV")[1])

dbSelectArea("LBS")
dbSetOrder(1) //LBS_FILIAL+LBS_CODCAR+LBS_SEQCAR+LBS_PEDIDO+LBS_CODPRO+LBS_NROCOM
If dbSeek(xFilial("LBS")+DAK->DAK_COD+DAK->DAK_SEQCAR+cPedido+cCodPro+cComp)
	nRecLBS := Recno()
EndIf
cQuery := "SELECT 1 NROENV "
cQuery += " FROM " + RetSqlName("LBS") + " LBS "
cQuery += " WHERE LBS.LBS_NROENV = '" + cEnv  + "'"
cQuery += "   AND LBS.R_E_C_N_O_ <> " + Str(nRecLBS)
cQuery += "   AND LBS.D_E_L_E_T_ = ' ' "
cQuery := ChangeQuery(cQuery)
DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAlias, .F., .T.)
If (cAlias)->(!Eof() .And. NROENV == 1)
	lRet := .F.
EndIf
(cAlias)->(dbCloseArea())
If !lRet
	MsgAlert("Numero de envelope usado em outro compartimento.", "ATENCAO")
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
Function TCDVB004()
Local nDisp := 0
//-- Total saldo disponivel para componente.
aEval(aCapac,{|x| If(x[1]==LBT->LBT_NROCOMP.And.(Empty(x[4]).Or.x[4]==cCodPro).And.(Empty(x[5]).Or.x[5]==cCliente),nDisp += x[2]-x[3],)})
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
Local nTamUsr := 0 
//-- Validar conteudo parametro MV_CMPUSR
If (Empty(cCmpUsr) .Or. SC5->(FieldPos(cCmpUsr)) == 0)
	cCmpUsr := "C5_MENNOTA"
EndIf
//-- Tamanho Minimo do campo de Mensagem p/Nota
If !Empty(cCmpUsr)
	nTamUsr := TamSX3(cCmpUsr)[1]
EndIf
If	nTamUsr <= 80
	nTamUsr := 80
EndIf

oReport:= TReport():New("TDCVR004","Carregamento","", {|oReport| ReportPrint(oReport)},"Relatorio de Carregamento dos compartimentos do veiculo associado a carga e seus respectivos lacres.")
oReport:SetLandScape()
oCarga:= TRSection():New(oReport,"Carga",{"DAK","DA3","DA4"},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)
oCarga:SetTotalInLine(.F.)
TRCell():New(oCarga ,"DAK_COD"    ,"DAK" ,"Carga"    ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/)
TRCell():New(oCarga ,"DAK_SEQCAR" ,"DAK" ,"Seq."     ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/)
TRCell():New(oCarga ,"DAK_CAMINH" ,"DAK" ,/*Titulo*/ ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/)
TRCell():New(oCarga ,"DA3_DESC"   ,"DA3" ,/*Titulo*/ ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/)
TRCell():New(oCarga ,"DA3_PLACA"  ,"DA3" ,/*Titulo*/ ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/)
TRCell():New(oCarga ,"DAK_MOTORI" ,"DAK" ,/*Titulo*/ ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/)
TRCell():New(oCarga ,"DA4_NOME"   ,"DA4" ,/*Titulo*/ ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/)
TRCell():New(oCarga ,"DAK_PESO"   ,"DAK" ,/*Titulo*/ ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/)
TRCell():New(oCarga ,"DAK_CAPVOL" ,"DAK" ,/*Titulo*/ ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/)
TRCell():New(oCarga ,"DAK_PTOENT" ,"DAK" ,/*Titulo*/ ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/)
TRCell():New(oCarga ,"DAK_VALOR"  ,"DAK" ,/*Titulo*/ ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/)
oItem:= TRSection():New(oCarga,"Cliente",{"DAI"},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)
TRCell():New(oItem  ,"DAI_SEQUEN" ,"DAI" ,"Sequen"   ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/)
TRCell():New(oItem  ,"A1_COD"     ,"SA1" ,/*Titulo*/ ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/)
TRCell():New(oItem  ,"A1_LOJA"    ,"SA1" ,/*Titulo*/ ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/)
TRCell():New(oItem  ,"A1_NREDUZ"  ,"SA1" ,"Cliente"  ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/)
TRCell():New(oItem  ,"A1_END"     ,"SA1" ,/*Titulo*/ ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/)
TRCell():New(oItem  ,"A1_BAIRRO"  ,"SA1" ,/*Titulo*/ ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/)
TRCell():New(oItem  ,"A1_MUN"     ,"SA1" ,/*Titulo*/ ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/)
TRCell():New(oItem  ,"A1_EST"     ,"SA1" ,"UF"       ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/)
TRCell():New(oItem  ,"DAI_NFISCA" ,"DAI" ,/*Titulo*/ ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/)
TRCell():New(oItem  ,"DAI_SERIE"  ,"DAI" ,/*Titulo*/ ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/)
oPedido:= TRSection():New(oItem,"Pedido",{"LBS"},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)
TRCell():New(oPedido,"LBS_PEDIDO" ,"LBS" ,/*Titulo*/ ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/)
TRCell():New(oPedido,"LBS_CODPRO" ,"LBS" ,/*Titulo*/ ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/)
TRCell():New(oPedido,"B1_DESC"    ,"SB1" ,/*Titulo*/ ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/)
TRCell():New(oPedido,"LBS_QTDPED" ,"LBS" ,/*Titulo*/ ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/)
TRCell():New(oPedido,"LBS_NROCOM" ,"LBS" ,/*Titulo*/ ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/)
TRCell():New(oPedido,"LBS_NROENV" ,"LBS" ,/*Titulo*/ ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/)
TRCell():New(oPedido,"LBS_LACRES" ,"LBS" ,/*Titulo*/ ,/*Picture*/ ,/*Tamanho*/ ,/*lPixel*/ ,/*{|| code-block de impressao }*/)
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
//-- LBS -> Cargas x Compartimentos - Relac Tabelas SC6 (Itens Pedidos de Vendas)
oSection3:SetRelation({||xFilial("LBS")+DAK->(DAK_COD+DAK_SEQCAR)+DAI->DAI_PEDIDO},"LBS",1,.T.)
oSection3:SetParentFilter({|cParam|LBS->(LBS_FILIAL+LBS_CODCAR+LBS_SEQCAR+LBS_PEDIDO) == cParam},{||xFilial("LBS")+DAK->(DAK_COD+DAK_SEQCAR)+DAI->DAI_PEDIDO})
TRPosition():New(oSection3,"SB1",1,{||xFilial("SB1")+LBS->LBS_CODPRO})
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
Function AltLacre(cLacres,cPedido)
	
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
aAdd(aCabec,"Lacre Atual")
aAdd(aCabec,"Lacre Alterado")

	If !Empty(aLacres)
		For nAt := 1 to Len(aLacres)
			Aadd(aListLac, Array(3))	
			aListLac[Len(aListLac),1]	:= '2'
			aListLac[Len(aListLac),2]	:= aLacres[nAt]
			aListLac[Len(aListLac),3]   := " "	
		Next

		DEFINE MSDIALOG oDlg1 TITLE "Altera Lacres" From 10,10 TO 450,1012 OF oMainWnd PIXEL
		
		@010,010 LISTBOX oListBox1 FIELDS HEADER aCabec[1], aCabec[2], aCabec[3] SIZE 480,150 PIXEL OF oDlg1
		
		oListBox1:bLDblClick := { || LacreMrk(@aListLac, @oListBox1) }
		
		oListBox1:SetArray(aListLac)
		
		oListBox1:bLine := { || { Iif(	aListLac[ oListBox1:nAT,CTMARCA ] == '1',oOk,oNo),;
								aListLac[oListBox1:nAt,CTLACRE ],;
								aListLac[oListBox1:nAt,CTNOVLAC ]}}
		
		@ 180,010 SAY "Selecione o Motivo: "  OF oDlg1 PIXEL		
		@ 180,080 MSGET oMotInu VAR cMotInu OF oDlg1 F3 "EV" Valid ExistCpo("SX5","EV"+cMotInu) PIXEL 				
		
		@ 205,400 BUTTON oBtn1 PROMPT "Confirma" ACTION GrvLacre(aListLac, oListBox1, cMotInu, cPedido) OF oDlg1 PIXEL SIZE 045,011 //"Altera Lacre"
		@ 205,455 BUTTON oBtn2 PROMPT "Sair" ACTION oDlg1:End() OF oDlg1 PIXEL SIZE 035,011 //"Sair"
	
		ACTIVATE MSDIALOG oDlg1 CENTERED
	Else
		MsgAlert("Não há lacres a serem alterados.")
	EndIf


Return()

//-----------------------------------------------------
/*/	Controle de Lacres - Impr. campo Mensagem p/Nota
@author Fabio Marchiori Sampaio
@version P11
@since 02/02/2016
/*/
//------------------------------------------------------
Function SepLacre(cLacres)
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
Function LacreMrk(aListLac, oListBox1)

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
Function GrvLacre(aListLac, oListBox1, cMotInu, cPedido)

Local nX			:= 1
Local aLacAnt 	:= {}
Local nQtdAlt 	:= 0
Local cLacAlt		:= ''
Local cLacAnt		:= ""
Local nY			:= 1
Local aLacNov		:= {}
Local aLacAlt		:= {}
Local aLacTmp		:= {}
Local n			:= 0
Local lMotivo		:= .T.
Local lDCLCC		:= SuperGetMv("MV_DCLCCNF", .F., .F.)
Local cCdInst		:= ""
Local cCdSIMP		:= ""

Default cMotInu	:= ''

	If Empty(cMotInu) 
		If MsgYesNo("Motivo do cancelamento do lacre esta em branco, gravar mesmo assim ?")	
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
	
		If nQtdAlt = 0
			MsgAlert("Nenhum lacre foi selecionado.")
			Return Nil
		EndIf
	
		Begin Transaction 
	
		//Cancela o Lacre
		CanLacre(aLacAnt, cMotInu)
		
		//Gera nova Sequencia de Lacre
		cLacAlt := SeqLacNew(nQtdAlt, aLacAnt)
		
		If lDCLCC  //-- Transmite carta de correção para SEFAZ
			If MsgYesNo("Deseja registrar carta de correção para essa operação?")
				If SC5->(dbSeek(xFilial("SC5")+cPedido))
					If SF2->(dbSeek(xFilial("SF2")+SC5->(C5_NOTA+C5_SERIE)))
						aEval(aLacAnt,{|x| cLacAnt += (x + ";" )})
						TransLacre(cLacAnt,cLacAlt,cMotInu)
					EndIf
				EndIf
			EndIf
		EndIf
		
		If Empty(cLacAlt)
			MsgAlert("Não encontrou Lacres disponíveis.")
			DisarmTransaction()
			Return Nil
		EndIf
			
		aLacTmp := SepLacre(cLacAlt)
		//Altera os Campos tabela LBS
		For nY := 1 To Len(aLacTmp)
	
			npos := ASCan(aListLac,{|x|x[1]=='1'})
			aListLac[npos][1] := '2'
			aListLac[npos][3] := aListLac[npos][2]
			aListLac[npos][2] := aLacTmp[ny]
			
		Next nY
		
		If !(AltCarga(aListLac, cMotInu))
			DisarmTransaction()
		EndIf
	
		End Transaction
	
		MsgAlert("Lacres Alterados com sucesso.")
	EndIf

Return()

//-----------------------------------------------------
/*/	Controle de Lacres - Inutiliza lacres usados
@author Fabio Marchiori Sampaio
@version P11
@since 02/02/2016
/*/
//------------------------------------------------------
Function CanLacre(aLacAnt, cMotInu)

Local aArea		:= GetArea()
Local nCont		:= 1
Local cMotivo := ""

	If !Empty(cMotInu)
		cMotivo := FWGetSX5("EV",cMotInu)[4]
		cMotivo := cMotInu + " - " + cMotivo
	EndIf

	dbSelectArea("LBU")
	LBU->(dbSetOrder(2)) //LBU_FILIAL+LBU_CORLAC+LBU_NROLAC

	//-- Inutiliza lacres usados
	//aLacres := Str2Arr(cLacres,";")
	For nCont := 1 To Len(aLacAnt)
		If LBU->(dbSeek(xFilial("LBU")+aLacAnt[nCont]))
			RecLock("LBU", .F.)
			REPLACE LBU_STATUS WITH "C" //-- Cancelado
			REPLACE LBU_MOTIVO WITH cMotivo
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
Function SeqLacNew(nQtdAlt, aLacAnt)

Local cLacres 	:= ''
Local nCont		:= 0
Local cCorLac		:= SubStr(aLacAnt[1],1,1) //Pega a cor utilizada no lacre
Local cCdInst		:= aListBox[oListBox:nAt,16] 

	//-- Pesquisar lacres livres com base na cor do lacre inutilizado
	LBU->(dbSetOrder(4)) //LBU_FILIAL+LBU_CORLAC+LBU_NROLAC+LBU_CDINST
	LBU->(dbSeek(xFilial("LBU")+cCorLac+cCdInst))
	While LBU->(!Eof() .And. LBU_FILIAL+LBU_CORLAC+LBU_CDINST == xFilial("LBU")+cCorLac+cCdInst)
		If LBU->LBU_STATUS == "L"
			//aAdd(aRecLBU,LBU->(RecNo()))
			cLacres += cCorLac+LBU->LBU_NROLAC+";"
			RecLock("LBU", .F.)
			REPLACE LBU_STATUS WITH "U" //-- USADO
			MsUnLock()
			nCont++ //-- Contador de lacres usados no compartimento
			If nCont >= nQtdAlt
				Exit
			EndIf
		EndIf
		LBU->(dbSkip())
	EndDo

Return(cLacres)


//-----------------------------------------------------
/*/	Sequencia de novos lacres
@author Fabio Marchiori Sampaio
@version P11
@since 02/02/2016
/*/
//------------------------------------------------------
Function AltCarga(aListLac, cMotInu)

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

	dbSelectArea("LBS")
	dbSetOrder(1) //LBS_FILIAL+LBS_CODCAR+LBS_SEQCAR+LBS_PEDIDO+LBS_CODPRO+LBS_NROCOM
	
	If dbSeek(xFilial("LBS")+DAK->DAK_COD+DAK->DAK_SEQCAR+cPedido+cCodPro)
		RecLock("LBS", .F.)
			REPLACE LBS_LACRES WITH cLacres
			REPLACE LBS_LACANT WITH cLacAnt
			REPLACE LBS_MOTINU WITH cMotInu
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
Function TransLacre(cLacreOri,cLacreD,cMotInu)

Local aArea		:= GetArea()
local aCfgCCe		:= {}
Local cNfeDoc		:= Alltrim(SF2->F2_DOC) + " / " + SF2->F2_SERIE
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
Local oWizard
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
				cTexto:= "Lacre(s) Alterado(s) de "+ cLacreOri +" para "+ cLacreD +" pelo motivo de " + AllTrim(cMotivo)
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
Function DCLCCeTrf(aNfe,cTexto)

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
		cRetorno := IIF(lUsaColab,"Você concluíu com sucesso a geração do arquivo para transmissão via TOTVS Colaboração.","Você concluíu com sucesso a transmissão do Protheus para o Totvs Services SPED.")+CRLF //"Você concluíu com sucesso a geração do arquivo para transmissão via TOTVS Colaboração."#"Você concluíu com sucesso a transmissão do Protheus para o Totvs Services SPED."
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
Function DCLAtuEvento(nOpc,nRecno,cIdEven,cEvento)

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
Function IncSIMP()
	
Local oOk			:= LoadBitMap(GetResources(),"LBOK")
Local oNo			:= LoadBitMap(GetResources(),"LBNO")
Local oDlgCmp		:= Nil
Local cCdInst		:= PadR(SuperGetMV("MV_T_INST",,""),TamSx3("LJN_CDINST")[1])
Local cCdSIMP		:= PadR(SuperGetMV("MV_T_CSIMP",,""),TamSx3("LJ7_CDSIMP")[1])
Local lRet 		:= .F.

If	DAK->DAK_FEZNF == "1"
	MsgAlert("A Carga já está faturada, não será possível alterar o código da instalação, ou cógido SIMP")
	Return()
EndIf

If Empty(aListBox[oListBox:nAt,16]) .Or. Empty(aListBox[oListBox:nAt,17])	
	lRet := .T.
Else
	If !Empty(aListBox[oListBox:nAt,13])
		If Alert("O código da instalação e o código SIMP já foram preenchidos, Estorne os lacres, para alterar o código SIMP ?")
			lRet := .F.
		EndIf
	Else
		lRet := .T.
	EndIf
EndIf

If lRet

	DEFINE FONT oBold NAME "Arial" SIZE 0, -12 BOLD
	DEFINE MSDIALOG oDlgCmp TITLE OemtoAnsi("Código Instalação e SIMP / ARI") FROM C(221),C(260) TO C(390),C(635) OF oDlgCmp PIXEL
	
		@ C(032),C(006) Say "Cód. Instalação ARI:"	Size C(070),C(010) COLOR CLR_BLUE  PIXEL OF oDlgCmp FONT oBold
		@ C(030),C(065) MsGet oGet1 Var cCdInst	Size C(050),C(010) COLOR CLR_BLACK PIXEL OF oDlgCmp PICTURE "@!" F3 "LJN"
	
		@ C(050),C(006) Say "Cód. SIMP ARI:"		Size C(070),C(010) COLOR CLR_BLUE  PIXEL OF oDlgCmp FONT oBold
		@ C(048),C(065) MsGet oGet2 Var cCdSIMP	Size C(050),C(010) COLOR CLR_BLACK PIXEL OF oDlgCmp PICTURE "@!" F3 "LJ7"
	
	ACTIVATE MSDIALOG oDlgCmp CENTERED ON INIT EnchoiceBar(oDlgCmp, {||nOpc := 1, Iif(AltSIMP(cCdInst, cCdSIMP),oDlgCmp:End(),msgSIMP())}, {||nOpc := 2,oDlgCmp:End()})

EndIf

Return()


//-----------------------------------------------------
/*/	Inclusao da Codigo SIMP
@author Fabio Marchiori Sampaio
@version P11
@since 31/08/2016
/*/
//------------------------------------------------------
Function AltSIMP(cCdInst, cCdSIMP)

Local cCodPro			:= aListBox[oListBox:nAt,04]
Local cPedido			:= aListBox[oListBox:nAt,06]
Local lRet				:= .F.
Local aArea			:= GetArea()
Local nX				:= 0

	dbSelectArea("LBS")
	dbSetOrder(1) //LBS_FILIAL+LBS_CODCAR+LBS_SEQCAR+LBS_PEDIDO+LBS_CODPRO+LBS_NROCOM
	
	If dbSeek(xFilial("LBS")+DAK->DAK_COD+DAK->DAK_SEQCAR)
	
		While LBS->(!Eof() .And. LBS_FILIAL+LBS_CODCAR+LBS_SEQCAR == xFilial("LBS")+DAK->DAK_COD+DAK->DAK_SEQCAR)
			
			RecLock("LBS", .F.)
				REPLACE LBS_CDINST WITH cCdInst
				REPLACE LBS_CDSIMP WITH cCdSIMP
			MsUnLock()
			lRet := .T.

			LBS->(dbSkip())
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

Function msgSIMP()

MsgAlert("E preciso alocar o compartimento, para depois informa o Código SIMP")

Return

//-----------------------------------------------------
/*/	Estornar os lacres, apos o estorno da Nota Fiscal, caso seja solicitado 
@author Fabio Marchiori Sampaio
@version P11
@since 14/09/2017
/*/
//------------------------------------------------------

Function esLacreDCL(nCodCarga)
Local cQuery		:= ''
Local nCont		:= 0
Local cLacres		:= ''
Local aLacres		:= {}
Local cAlsLBS		:= GetNextAlias()
Local cCmpUsr		:= SuperGetMV("MV_CMPUSR",,"C5_MENNOTA")

Default nCodCarga	:= 0 

cQuery := "SELECT * " 
cQuery += "	FROM " + RetSqlName("LBS") + " LBS "
cQuery += " WHERE LBS.LBS_FILIAL  = '" + xFilial("LBS") + "'"
cQuery += "   AND LBS.LBS_CODCAR   = '" + nCodCarga + "'"
cQuery += "   AND LBS.D_E_L_E_T_ = ' ' "
cQuery := ChangeQuery(cQuery)
DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAlsLBS, .F., .T.)
If !(cAlsLBS)->(Eof())

	While (!(cAlsLBS)->(Eof()))
		If !Empty((cAlsLBS)->LBS_LACRES)
			cLacres := (cAlsLBS)->LBS_LACRES
			aLacres := Str2Arr(cLacres,";")
			//-- Estorno dos lacres usados
			For nCont := 1 To Len(aLacres)
				LBU->(dbSetOrder(2)) //LBU_FILIAL+LBU_CORLAC+LBU_NROLAC
				If LBU->(dbSeek(xFilial("LBU")+aLacres[nCont]))
					RecLock("LBU", .F.)
					REPLACE LBU_STATUS WITH "L" //-- Livre
					If ColumnPos( 'LBU_CLIENT' ) > 0 
						REPLACE LBU_CLIENT WITH "" //-- 
						REPLACE LBU_LOJACL WITH "" //-- 
					EndIf
					MsUnLock()
				EndIf
			Next nCont
			//-- Estorno dos lacres dos compartimentos.
			RecLock("LBS", .F.)
			REPLACE LBS_LACRES WITH ""
			MsUnLock()
			//-- Estorno dos lacres e envelopes da mensagem p/nota (C5_MENNOTA) do Pedido de Vendas (MV_CMPUSR).
			SC5->(dbSetOrder(1))
			If SC5->(dbSeek(xFilial("SC5")+(cAlsLBS)->LBS_PEDIDO))
				RecLock("SC5", .F.)
				&(cCmpUsr) := ""
				MsUnLock()
			EndIf
		EndIf
		(cAlsLBS)->(DbSkip())
	EndDo
EndIf

(cAlsLBS)->(dbCloseArea())

Return 

//-----------------------------------------------------
/*/	verifica se há lacres, para estorna junto com o estorno da Nota Fiscal, caso seja solicitado 
@author Fabio Marchiori Sampaio
@version P11
@since 14/09/2017
/*/
//------------------------------------------------------

Function vrLacreDCL(nCodCarga)
Local cQuery		:= ''
Local cAlsLBS		:= GetNextAlias()
Local lRet			:= .F.

Default nCodCarga	:= 0 

cQuery := "SELECT * " 
cQuery += "	FROM " + RetSqlName("LBS") + " LBS "
cQuery += " WHERE LBS.LBS_FILIAL  = '" + xFilial("LBS") + "'"
cQuery += "   AND LBS.LBS_CODCAR   = '" + nCodCarga + "'"
cQuery += "   AND LBS.D_E_L_E_T_ = ' ' "
cQuery := ChangeQuery(cQuery)
DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAlsLBS, .F., .T.)
If !(cAlsLBS)->(Eof())
	lRet := .T.
	If !MsgYesNo(OemToAnsi("Os lacres foram rompidos ou inutilizados, e não poderão ser reutilizados em outra carga ?"),OemToAnsi("Atenção")) //Os lacres foram rompidos ou inutilizados, e não poderão ser reutilizados em outra carga ?
		esLacreDCL(nCodCarga)
	EndIf
EndIf

(cAlsLBS)->(dbCloseArea())

Return lRet
