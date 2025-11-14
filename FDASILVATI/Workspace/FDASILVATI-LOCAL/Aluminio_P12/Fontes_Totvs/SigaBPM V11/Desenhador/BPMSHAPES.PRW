#INCLUDE "protheus.ch"
#INCLUDE "bpmshapes.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³BPMSHAPES ºAutor  ³Marcello            ºFecha ³ 16/01/2007  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotinas para manutencao dos arquivos de shapes              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ BPM                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function BPMShapes()
	Local oDlg
	Local oBarBtn
	Local oBtnPes
	Local oBtnVis
	Local oBtnInc
	Local oBtnAlt
	Local oBtnExc
	Local oBtnSai
	Local nColBtn   := 2
	Local nPassoBtn := 40
	Local nG        := 0
	Local aScrRes := {}	

	Private oShBrw
	
	//Cria os arquivos com as definicoes dos shapes
	BPMCriaIP6()
	BPMCriaIP7()
	
	DbSelectArea("IP8")
	DbSetOrder(2)
	DbSelectArea("IP7")
	DbSetOrder(1)
	DbSelectArea("IP6")
	DbSetOrder(1)
	DbGoTop()
	aScrRes := MsAdvSize(,.F.,400)
	oDlg:=TDialog():New(aScrRes[7],0,aScrRes[6],aScrRes[5],STR0001,,,,,,,,,.T.,,,,,) //"BPM - Shapes"
		oDlg:nClrPane := CLR_BLACK
		oBarBtn := TPanel():New(01,01,,oDlg,,,,,RGB(221,221,221),5,15,.F.,.F.)
		oBarBtn:Align := CONTROL_ALIGN_BOTTOM
		/*
		oBtnPes := TButton():New(03,nColBtn+(nPassoBtn * nG++),"Pesquisar" ,oBarBtn,{|| },30,10,,,,.T.,,"",,,,)
		oBtnInc := TButton():New(03,nColBtn+(nPassoBtn * nG++),"Incluir"   ,oBarBtn,{|| oShBrw:MostraSh(,"1"),oShBrw:SetFocus()},30,10,,,,.T.,,"Incluir novo Shape",,,,)
		oBtnAlt := TButton():New(03,nColBtn+(nPassoBtn * nG++),"Alterar"   ,oBarBtn,{|| oShBrw:MostraSh(,"2"),oShBrw:SetFocus()},30,10,,,,.T.,,"Alterar o shape selecionado",,,,)
		oBtnExc := TButton():New(03,nColBtn+(nPassoBtn * nG++),"Excluir"   ,oBarBtn,{|| oShBrw:MostraSh(,"3"),oShBrw:SetFocus()},30,10,,,,.T.,,"Excluir o shape selecionado",,,,) 
		*/
		oBtnSai := TButton():New(03,nColBtn+(nPassoBtn * nG++),STR0002      ,oBarBtn,{|| oShBrw:Free(),oDlg:End()},30,10,,,,.T.,,STR0003,,,,) //"Sair"###"Sair da rotina de cadastro de shapes"
		oShBrw := EdtShape():New(oDlg,.T.)
 		oDlg:bInit := {|| oShBrw:Refresh()}
	oDlg:Activate()
Return

/*==============================================
Classe EdtShape
----------------------------------------------*/
Class EdtShape
	Data oBrw
	Data oBrwProp
	Data oBrwPropEd
	Data oImagem
	Data oFtArial8
	Data oFtArial8b
	Data oPnlProp
	Data cAcao			//0-visualizacao;1-inclusao;2-alteracao;3-exclusao
	Data cCposNVis
	Data cCposNAlt
	Data cName
	Data nCposIP7
	
	Method New(oWindow,lProp)
	Method Free()
	Method Refresh()
	Method SetFocus()
	Method GravaSh()
	Method ChkCposGrv()
	Method ApagaSh()
	Method MostraSh(nReg,cAcao)
	Method CabecSh(oWindow)
	Method PropSh(oWindow)
	Method AtuPropSh()
	Method BarBtn()
	Method TrataErro(e)
	Method SeleImg()
	Method WhenEdt()
	Method ValEdt()
	Method LinOkEdt()
	Method DelOkSh()
End Class

Method New(oWindow,lProp) Class EdtShape
	Local aCoors := GetScreenRes()
	
	Default lProp := .T.
	
	::oFtArial8  := TFont():New("Arial",,,,.F.,,,8,.F.,,,,,,,)
	::oFtArial8b := TFont():New("Arial",,,,.T.,,,8,.F.,,,,,,,)
	::cAcao      := "0"
	::nCposIP7   := IP7->(FCount())
	::cCposNVis  := "R_E_C_N_O_,D_E_L_E_T_,IP7_FILIAL,IP7_SHAPE,IP7_DONO,IP7_TITENG,IP7_TITESP"
	::cCposNAlt  := "IP7_ITEM"
	::oBrw := TCBrowse():New(0,0,100,100,,,,oWindow,,,,,,,,,,,,,"IP6",.T.,,,,.T.,)
		::oBrw:AddColumn(TCColumn():New(RetTitle("IP6_IMAGEM"),{|| LoadBitmap(GetResources(),Alltrim(IP6->IP6_IMAGEM))},,,,,40,.T.,.F.,,,,,))
		::oBrw:AddColumn(TCColumn():New(RetTitle("IP6_SHAPE") ,{|| IP6->IP6_SHAPE+"       "},,,,,030,.F.,.F.,,,,,))
		::oBrw:AddColumn(TCColumn():New(RetTitle("IP6_NOME")  ,{|| IP6->IP6_NOME}           ,,,,,070,.F.,.F.,,,,,))
		::oBrw:AddColumn(TCColumn():New(RetTitle("IP6_DESCR") ,{|| IP6->IP6_DESCR}          ,,,,,100,.F.,.F.,,,,,))
		::oBrw:bChange   := {|| Self:AtuPropSh()}
		::oBrw:Align     := CONTROL_ALIGN_TOP
		::oBrw:nHeight   := aCoors[2] * .45
		::oBrw:lAutoEdit := .F.
		::oBrw:lReadOnly := .F.
	//Propriedades
	If lProp
		::oPnlProp := TPanel():New(01,01,STR0004,oWindow,::oFtArial8B,.T.,,,RGB(221,221,221),5,15,.F.,.F.) //"Propriedades do Shape selecionado"
			::oPnlProp:Align := CONTROL_ALIGN_TOP
			::oPnlProp:nHeight := 15
		::oBrwProp := Self:PropSh(oWindow)
	Endif
Return(Self)

Method Free() Class EdtShape
	If ::oPnlProp <> Nil
		::oPnlProp:End()
		::oPnlProp := Nil
		::oBrwProp:= Nil
	Endif
	::oBrw:End()
	::oBrw := Nil
	::oBrwPropEd:= Nil
	::oFtArial8:End()
	::oFtArial8 := Nil
	::oFtArial8b:End()
	::oFtArial8b:= Nil
	::oImagem := Nil
Return

Method SetFocus() Class EdtShape
	::oBrw:SetFocus()
Return

Method Refresh() Class EdtShape
	::oBrw:Refresh()
	If ::oBrwProp <> Nil
		::oBrwProp:ForceRefresh()
	Endif
Return

Method MostraSh(nReg,cAcao) Class EdtShape
	Local oDlg
	Local oSh
	Local lOk     := .T.
	Local bInicio := {|| }
	Local aIP5    := {}
	Local aArea   := {}

	Private __EDTSH__   := Self
	Private M->IP6_SHAPE:= ""
	Private M->IP6_NOME := ""
	Private M->IP6_DESCR:= ""
	Private agets       :={}
	Private atela       :={}

	Default nReg := IP6->(Recno())
	Default cAcao := "0"
	
	::cAcao := cAcao
	Do Case
		Case ::cAcao == "0"			//consultar
			IP6->(DbGoTo(nReg))
			lOk := .T.
			bInicio := {|| ::oBrwPropEd:ForceRefresh()}
		Case ::cAcao == "1"			//incluir
			lOk := .T.
			bInicio := {|| }
		Case ::cAcao == "2"			//alterar
			IP6->(DbGoTo(nReg))
			lOk := RecLock("IP6",.F.,,.T.)
			bInicio := {||::oBrwPropEd:ForceRefresh()}
		Case ::cAcao == "3"			//excluir
			//verifica se o shape esta em uso na tabela IP5 (itens de processos)
			IP6->(DbGoTo(nReg))
			aArea := GetArea()
			aIP5 := IP5->(GetArea())
			IP5->(DbSetOrder(2))
			lOk := (IP5->(DbSeek(xFilial("IP5") + IP6->IP6_SHAPE)))
			IP5->(RestArea(aIP5))
			If lOK
				/*
				::cAcao := "0"
				bInicio := {|| oBrw:ForceRefresh(),MsgAlert("Este shape nao podera ser excluido, pois é usado em diagramas de processos.","Shape em uso")}
				*/
				lOk := .F.
				MsgAlert(STR0005,STR0006) //"Este shape não pode ser excluído, pois é usado em diagramas de processos."###"Shape em uso"
			Else
				lOk := RecLock("IP6",.F.,,.T.)
				bInicio := {||::oBrwPropEd:ForceRefresh()}
			Endif
			RestArea(aArea)
	EndCase
	If lOk
		oDlg:=TDialog():New(03,03,03,03,AllTrim(IP6->IP6_SHAPE) + " - " + AllTrim(IP6->IP6_NOME),,,,,,,,,.T.,,,,::oBrw:oParent:nWidth-200,::oBrw:oParent:nHeight-200)
			oSh := Self:CabecSh(oDlg)
			::oBrwPropEd := Self:PropSh(oDlg)
			Self:BarBtn(oDlg)
			oDlg:bInit := bInicio
		oDlg:Activate(,,,.T.)
		::oBrwPropEd := Nil
		__EDTSH__    := Nil
	Endif
Return

Method BarBtn(oWindow) Class EdtShape
	Local oBarBtn
	Local oBtnGrv
	Local oBtnCan
	Local oBtnOk
	
	oBarBtn := TPanel():New(01,01,,oWindow,,,,,RGB(221,221,221),5,10,.F.,.F.)
	oBarBtn:Align := CONTROL_ALIGN_BOTTOM
	If ::cAcao <> "0"
		If ::cAcao =="3"
			oBtnGrv := TButton():New(00,03,STR0007,oBarBtn,{|| If(Self:ApagaSh(),(Self:AtuPropSh(),oWindow:End()),.T.)},30,10,,,,.T.,,"",,,,) //"Excluir"
			oBtnGrv:Align := CONTROL_ALIGN_LEFT
		Else
			oBtnGrv := TButton():New(00,03,STR0008,oBarBtn,{|| If(Self:GravaSh(),(ConfirmSX8(),Self:AtuPropSh(),oWindow:End()),.T.)},30,10,,,,.T.,,"",,,,) //"Gravar"
			oBtnGrv:Align := CONTROL_ALIGN_LEFT
		Endif
		oBtnCan := TButton():New(00,03,STR0009,oBarBtn,{|| RollBackSX8(),IP6->(MsUnLock()),oWindow:End(),.T.},30,10,,,,.T.,,"",,,,) //"Cancelar"
		oBtnCan:Align := CONTROL_ALIGN_LEFT
	Else
		oBtnOk := TButton():New(00,03,STR0010,oBarBtn,{|| oWindow:End()},30,10,,,,.T.,,"",,,,) //"Ok"
		oBtnOk:Align := CONTROL_ALIGN_LEFT
	Endif
Return

Method CabecSh(oWindow) Class EdtShape
	Local oPnlCab
	Local oPnlImg
	Local oShape
	Local oBtnImg
	Local oTxtImg
	Local cImagem := ""
	Local cValid  := ""
	Local cF3     := ""
	Local lEditar := ::cAcao$"1,2"
	Local aSX3    := {}
	Local aArea   := GetArea()
	
	If ::cAcao == "1"
		M->IP6_SHAPE  := GetSXENum("IP6","IP6_SHAPE")   //CriaVar("IP6->IP6_SHAPE")
		M->IP6_NOME := CriaVar("IP6->IP6_NOME")
		M->IP6_DESCR := CriaVar("IP6->IP6_DESCR")
	Else
		M->IP6_SHAPE := IP6->IP6_SHAPE
		M->IP6_NOME  := IP6->IP6_NOME
		M->IP6_DESCR := IP6->IP6_DESCR
		cImagem	     := AllTrim(IP6->IP6_IMAGEM)
	Endif
	oPnlCab := TPanel():New(00,00,,oWindow,,,,,RGB(221,221,221),5,50,.F.,.F.)
	oPnlCab:Align := CONTROL_ALIGN_TOP
	//shape
	TSay():New(05,02,{|| RetTitle("IP6_SHAPE")},oPnlCab,,::oFtArial8,,,,.T.,,,30,10,,,,,,)
	oShape := TGet():New(12,02,{|u| If(PCount()>0,M->IP6_SHAPE:=u,M->IP6_SHAPE)},oPnlCab,20,08,PesqPict("IP6","IP6_SHAPE"),,,,::oFtArial8B,,,.T.,,,{|| .F.},,,,,,cF3,("M->IP6_SHAPE"))
	//nome
	TSay():New(05,32,{|| RetTitle("IP6_NOME")},oPnlCab,,::oFtArial8,,,,.T.,,,70,10,,,,,,)
	oShNome := TGet():New(12,32,{|u| If(PCount()>0,M->IP6_NOME:=u,M->IP6_NOME)},oPnlCab,160,08,PesqPict("IP6","IP6_NOME"),,,,::oFtArial8B,,,.T.,,,{|| lEditar},,,,,,cF3,"M->IP6_NOME")
	//descricao
	TSay():New(25,02,{|| RetTitle("IP6_DESCR")},oPnlCab,,::oFtArial8,,,,.T.,,,70,10,,,,,,)
	oShDesc := TGet():New(32,02,{|u| If(PCount()>0,M->IP6_DESCR:=u,M->IP6_DESCR)},oPnlCab,310,08,PesqPict("IP6","IP6_DESCR"),,,,::oFtArial8B,,,.T.,,,{|| lEditar},,,,,,cF3,"M->IP6_DESCR")
	//Validacoes
	If lEditar
		aSX3 := SX3->(GetArea())
		SX3->(DbSetOrder(2))
		//shape
		SX3->(DbSeek("IP6_SHAPE"))
		oShape:cF3 := AllTrim(SX3->X3_F3)
		//nome
		SX3->(DbSeek("IP6_NOME"))
		oShape:cF3 := AllTrim(SX3->X3_F3)
		//descricao
		SX3->(DbSeek("IP6_DESCR"))
		oShape:cF3 := AllTrim(SX3->X3_F3)
		//
		RestArea(aSX3)
	Endif
	//imagem
	oPnlImg := TPanel():New(00,00,,oPnlCab,,,,,RGB(221,221,221),5,50,.F.,.F.)
	oPnlImg:Align := CONTROL_ALIGN_RIGHT
	oPnlImg:nWidth := 160
	If lEditar
		oBtnImg := TButton():New(00,00,"Selecionar " + AllTrim(RetTitle("IP6_IMAGEM")),oPnlImg,{|| Self:SeleImg()},30,08,,,,.T.,,"Pressione para selecionar uma imagem para o shape",,,,)
		oBtnImg:Align := CONTROL_ALIGN_BOTTOM
		oBtnImg:nHeight := 15
	Else
		oTxtImg := TPanel():New(00,00,AllTrim(RetTitle("IP6_IMAGEM")),oPnlImg,::oFtArial8B,.T.,,,RGB(221,221,221),5,50,.F.,.F.)
		oTxtImg:Align := CONTROL_ALIGN_BOTTOM
		oTxtImg:nHeight := 15
	Endif
	::oImagem := TBitmap():New(00,00,100,100,,,.T.,oPnlImg,,,,.F.,,,,,.T.,,)
	::oImagem:SetBmp(cImagem)
	If Empty(::oImagem:cResname)
		cImagem := "ger_canc_vermelho.png"
		::oImagem:SetBmp(cImagem)
	Endif
	::oImagem:lAutoSize := .T.
	::oImagem:lTransparent := .T.
	::oImagem:nLeft := (oPnlImg:nClientWidth - ::oImagem:nCLientWidth)/2
	::oImagem:nTop  := (oPnlImg:nClientHeight - ::oImagem:nCLientHeight)/2
	::oImagem:Refresh()
	RestArea(aArea)
Return

Method PropSh(oWindow) Class EdtShape
	Local oBrw
	Local cFilIP7   := ""
	Local cAliasIP7 := ""
	Local cQuery    := ""
	Local cCpo      := ""
	Local aCposAlt  := {}
	Local nLenACols := 0
	Local nLenAHead := 0
	Local nG        := 0
	Local aArea     := GetArea()
	Local aSX3      := {}
	Local aHeadIP7  := {}
	Local aColsIP7  := {}
	Local aRecsIP7  := {}
	
	DbSelectArea("SX3")
	aSX3 := GetArea()
	DbSetOrder(1)
	DbSeek("IP7")
	While X3_ARQUIVO == "IP7"
		cCpo := AllTrim(SX3->X3_CAMPO)
		If !(cCpo $ ::cCposNVis)
			If X3USO(SX3->X3_USADO) .AND. cNivel >= SX3->X3_NIVEL
				AADD(aHeadIP7,{ AllTrim(x3titulo()),;
					SX3->X3_CAMPO,;
					SX3->X3_PICTURE,;
					SX3->X3_TAMANHO,;
					SX3->X3_DECIMAL,;
					Iif(Alltrim(SX3->X3_CAMPO) $ ::cCposNAlt,".T.",("__EDTSH__:ValEdt()" + If(!Empty(SX3->X3_VALID)," .And. " + SX3->X3_VALID,""))),;
					SX3->X3_USADO,;
					SX3->X3_TIPO,;
					SX3->X3_F3,;
					SX3->X3_CONTEXT,;
					,;
					,;
					'__EDTSH__:WhenEdt("' + AllTrim(SX3->X3_CAMPO) + '")'})
				If !(cCpo $ ::cCposNAlt)
					Aadd(aCposAlt,cCpo)
				Endif
				If cCpo == "IP7_TITULO"
					nG := Len(aHeadIP7)
				Endif
			EndIf
		Endif
		dbSkip()
	Enddo
	If nG <> 0
		aColsIP7 := Aclone(aHeadIP7[nG])
		Adel(aHeadIP7,nG)
		Ains(aHeadIP7,3)
		aHeadIP7[3] := Aclone(aColsIP7)
		aColsIP7 := {}
	Endif
	nLenAHead := Len(aHeadIP7)
	RestArea(aSX3)
	DbSelectArea("IP7")
	If ::cAcao <> "1"
		cFilIP7 := xFilial("IP7")
		cAliasIP7 := GetNextAlias()
		cQuery := "select "
		For nG := 1 To nLenAHead
			cQuery += AllTrim(aHeadIP7[nG,2]) 
			cQuery += ","
		Next
		cQuery += "IP7_FILIAL,IP7_SHAPE,R_E_C_N_O_"
		cQuery += " from " + RetSqlName("IP7") + " where"
		cQuery += " IP7_FILIAL = '" + cFilIP7 + "'"
		cQuery += " and IP7_SHAPE = '" + IP6->IP6_SHAPE + "'"
		cQuery += " and D_E_L_E_T_ = ''"
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasIP7,.F.,.T.)
		For nG := 1 To Len(aHeadIP7)
			If aHeadIP7[nG,8] <> "C"
				TCSetField(cAliasIP7,aHeadIP7[nG,2],aHeadIP7[nG,8],aHeadIP7[nG,4],aHeadIP7[nG,5])
			Endif
		Next
		aRecsIP7 := {}
		DbSelectArea(cAliasIP7)
		While !((cAliasIP7)->(Eof())) .And. (cAliasIP7)->IP7_FILIAL == cFilIP7 .And. (cAliasIP7)->IP7_SHAPE == IP6->IP6_SHAPE
			Aadd(aColsIP7,Array(nLenAHead + 1))
			nLenAcols := Len(aColsIP7)
			For nG := 1 To nLenAHead
				aColsIP7[nLenAcols,nG] := FieldGet(FieldPos(aHeadIP7[nG,2]))
			Next
			aColsIP7[nLenAcols,nLenAHead + 1] := .F.
			Aadd(aRecsIP7,{(cAliasIP7)->IP7_ITEM,(cAliasIP7)->R_E_C_N_O_})
			DbSkip()
		Enddo
		DbSelectArea(cAliasIP7)
		DbCloseArea()
		DbSelectArea("IP7")
	Endif
//MsNewGetDados():New(nSuperior,nEsquerda,nInferior,nDireita,nOperacao,cLinhaOk,cTudoOk,cIniCpos,aAlter,nFreeze,nMax,cCampoOk,cSuperApagar,cApagaOk,oWnd,aHeader,aCols)
	oBrw := MsNewGetDados():New(0,0,10,10,If(::cAcao$"1,2",GD_INSERT+GD_DELETE+GD_UPDATE,),"__EDTSH__:LinOkEdt()","AllwaysTrue()","+IP7_ITEM",aCposAlt,,,,,"__EDTSH__:DelOkSh()",oWindow,aHeadIP7,aColsIP7)
		oBrw:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
		oBrw:Cargo := AClone(aRecsIP7)
		oBrw:oBrowse:bDelOk := {|| }
		oBrw:ForceRefresh()
    RestArea(aArea)
Return(oBrw)

Method DelOkSh() Class EdtShape
	Local lRet     := .T.
    Local nPosItem := 0  

	nPosItem := Ascan(Self:oBrwPropEd:aHeader,{|x| Alltrim(x[2]) == "IP7_ITEM"})
	If (IP8->(DbSeek(xFilial("IP8") + IP6->IP6_SHAPE + Self:oBrwPropEd:aCols[Self:oBrwPropEd:nAt,nPosItem])))
		lRet := .F.
		MsgAlert(STR0011,STR0012) //"Esta propriedade não pode ser excluída, pois é usada em diagramas de processos."###"Propriedade em uso"
	Endif
Return lRet

Method LinOkEdt() Class EdtShape
	Local lRet       := .T.
	Local nPosTpObj  := 0
	Local nPosTpProp := 0
	Local nPosCBox   := 0

	nPosTpObj := Ascan(Self:oBrwPropEd:aHeader,{|x| Alltrim(x[2]) == "IP7_OBJETO"})
	nPoscBox  := Ascan(Self:oBrwPropEd:aHeader,{|x| Alltrim(x[2]) == "IP7_CBOX"})
	If Self:oBrwPropEd:aCols[Self:oBrwPropEd:nAt,nPosTpObj] == "3"
		If Empty(Self:oBrwPropEd:aCols[Self:oBrwPropEd:nAt,nPosCBox])
			lRet := .F.
			MsgAlert(STR0013+CRLF+CRLF+STR0014+CRLF+STR0015) //"Preencha as opções para a combobox."###"Exemplo:"###"1=Opcaoum;2=Opcaodois;..."
		Endif
	Endif
Return lRet

Method WhenEdt(cCpo) Class EdtShape
	Local lRet       := .T.
	Local nPosTpProp := 0
	Local nPosTpObj  := 0
	Local nPosItem   := 0
	
	nPosItem := Ascan(Self:oBrwPropEd:aHeader,{|x| Alltrim(x[2]) == "IP7_ITEM"})
	If (IP8->(DbSeek(xFilial("IP8") + IP6->IP6_SHAPE + Self:oBrwPropEd:aCols[Self:oBrwPropEd:nAt,nPosItem])))
		lRet := .F.
		MsgAlert(STR0016,STR0012) //"Esta propriedade não pode ser alterada, pois é usada em diagramas de processos."###"Propriedade em uso"
	Else
		cCpo := AllTrim(cCpo)
		Do Case
			Case cCpo == "IP7_DEC"
				//permitir a edicao somente quando o tipo da propriedade for 2-numerico
				nPosTpProp := Ascan(Self:oBrwPropEd:aHeader,{|x| Alltrim(x[2]) == "IP7_TIPO"})
				lRet       := Self:oBrwPropEd:aCols[Self:oBrwPropEd:nAt,nPosTpProp] == "2"
			Case cCpo == "IP7_CBOX"
				//permitir a edicao somente quando o tipo da propriedade for 1-caracter e o tipo do objeto for 3-combo
				nPosTpProp := Ascan(Self:oBrwPropEd:aHeader,{|x| Alltrim(x[2]) == "IP7_TIPO"})
				nPosTpObj  := Ascan(Self:oBrwPropEd:aHeader,{|x| Alltrim(x[2]) == "IP7_OBJETO"})
				lRet       := (Self:oBrwPropEd:aCols[Self:oBrwPropEd:nAt,nPosTpProp] == "1") .And. (Self:oBrwPropEd:aCols[Self:oBrwPropEd:nAt,nPosTpObj] == "3")
			Case cCpo == "IP7_EXEC"	
				//permitira a edicao somente quando o tipo da propriedade for 1-caracter e o tipo do objeto for 1-get
				nPosTpProp := Ascan(Self:oBrwPropEd:aHeader,{|x| Alltrim(x[2]) == "IP7_TIPO"})
				nPosTpObj  := Ascan(Self:oBrwPropEd:aHeader,{|x| Alltrim(x[2]) == "IP7_OBJETO"})
				lRet       := (Self:oBrwPropEd:aCols[Self:oBrwPropEd:nAt,nPosTpProp] == "1") .And. (Self:oBrwPropEd:aCols[Self:oBrwPropEd:nAt,nPosTpObj] == "1")
			Case cCpo == "IP7_TAM"
				//permitir a edicao somente quando o tipo da propriedade nao for 3-logico ou 4-data
				nPosTpProp := Ascan(Self:oBrwPropEd:aHeader,{|x| Alltrim(x[2]) == "IP7_TIPO"})
				lRet       := !(Self:oBrwPropEd:aCols[Self:oBrwPropEd:nAt,nPosTpProp] $ "3,4")
			OtherWise
				lRet := .T.
		EndCase
	Endif
Return lRet

Method ValEdt() Class EdtShape
	Local lRet       := .T.
	Local nPosDec    := 0
	Local nPosTpObj  := 0
	Local nPosTpProp := 0
	Local nPosCBox   := 0
	Local nPosExec   := 0
	Local nPosTam    := 0
	
	cCpo := AllTrim(ReadVar())
	
	Do Case
		Case cCpo == "M->IP7_CBOX"
			//Nao pode estar vazio se o objeto for 3-combo
			nPosTpObj := Ascan(Self:oBrwPropEd:aHeader,{|x| Alltrim(x[2]) == "IP7_OBJETO"})
			If Self:oBrwPropEd:aCols[Self:oBrwPropEd:nAt,nPosTpObj] == "3"
				lRet := !Empty(M->IP7_CBOX)
			Endif
		Case cCpo == "M->IP7_OBJETO
			//nao permitir que seja 3-combobox quando o tipo da propriedade nao for 1-caracter
			//nao deve ser rotina para execucao se for diferete de 1-caracter
			nPosTpProp := Ascan(Self:oBrwPropEd:aHeader,{|x| Alltrim(x[2]) == "IP7_TIPO"})
			If Self:oBrwPropEd:aCols[Self:oBrwPropEd:nAt,nPosTpProp] <> "1"
				lRet := (M->IP7_OBJETO $ "1,2")
			Endif
			If lRet
				If M->IP7_OBJETO <> "1"
					nPosExec  := Ascan(Self:oBrwPropEd:aHeader,{|x| Alltrim(x[2]) == "IP7_EXEC"})
					Self:oBrwPropEd:aCols[Self:oBrwPropEd:nAt,nPosExec] := "2"
				Endif
			Endif
		Case cCpo == "M->IP7_TIPO"
			//zerar o campo de casas decimais quando o tipo for 1-caracter ou 3-logico ou 4-data (diferente de 2-numerico)
			If M->IP7_TIPO == "1" 
				nPosDec := Ascan(Self:oBrwPropEd:aHeader,{|x| Alltrim(x[2]) == "IP7_DEC"})
				Self:oBrwPropEd:aCols[Self:oBrwPropEd:nAt,nPosDec] := 0
			Else
				//limpar os itens do combobox
				//o objeto nao pode ser 3-combo 
				//nao deve ser rotina para execucao
				//zerar cadas decimais para nao 2-numericos
				//campo 3-logico - tamanho 1
				//campo 4-data - tamanho 8
				nPosTpObj := Ascan(Self:oBrwPropEd:aHeader,{|x| Alltrim(x[2]) == "IP7_OBJETO"})
				nPosCBox  := Ascan(Self:oBrwPropEd:aHeader,{|x| Alltrim(x[2]) == "IP7_CBOX"})
				nPosExec  := Ascan(Self:oBrwPropEd:aHeader,{|x| Alltrim(x[2]) == "IP7_EXEC"})
				nPosTam   := Ascan(Self:oBrwPropEd:aHeader,{|x| Alltrim(x[2]) == "IP7_TAM"})
				nPosDec   := Ascan(Self:oBrwPropEd:aHeader,{|x| Alltrim(x[2]) == "IP7_DEC"})
				Self:oBrwPropEd:aCols[Self:oBrwPropEd:nAt,nPosCBox] := ""
				Self:oBrwPropEd:aCols[Self:oBrwPropEd:nAt,nPosExec] := "2"
				If Self:oBrwPropEd:aCols[Self:oBrwPropEd:nAt,nPosTpObj] == "3" 
					Self:oBrwPropEd:aCols[Self:oBrwPropEd:nAt,nPosTpObj] := "1"
				Endif
				If M->IP7_TIPO <> "2"
					Self:oBrwPropEd:aCols[Self:oBrwPropEd:nAt,nPosDec] := 0
					If M->IP7_TIPO == "3"
						Self:oBrwPropEd:aCols[Self:oBrwPropEd:nAt,nPosTam] := 1
					ElseIF M->IP7_TIPO == "4"
						Self:oBrwPropEd:aCols[Self:oBrwPropEd:nAt,nPosTam] := 8
					Endif
				Endif
			Endif
	EndCase
Return lRet

Method AtuPropSh() Class EdtShape
	Local cFilIP7   := ""
	Local cAliasIP7 := ""
	Local cQuery    := ""
	Local nLenACols := 0
	Local nLenAHead := 0
	Local nG        := 0
	Local aArea     := {}
	Local aColsIP7  := {}
	Local aRecsIP7  := {}
	
	If ::oBrwProp <> Nil
		aArea := GetArea()
		::oBrwProp:aCols := {}
		nLenAHead := Len(::oBrwProp:aHeader)
		cFilIP7 := xFilial("IP7")
		cAliasIP7 := GetNextAlias()
		cQuery := "select * from " + RetSqlName("IP7") + " where"
		cQuery += " IP7_FILIAL = '" + cFilIP7 + "'"
		cQuery += " and IP7_SHAPE = '" + IP6->IP6_SHAPE + "'"
		cQuery += " and D_E_L_E_T_ = ''"
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasIP7,.F.,.T.)
		DbSelectArea(cAliasIP7)
		While !((cAliasIP7)->(Eof())) .And. (cAliasIP7)->IP7_FILIAL == cFilIP7 .And. (cAliasIP7)->IP7_SHAPE == IP6->IP6_SHAPE
			Aadd(aColsIP7,Array(nLenAHead + 1))
			nLenAcols := Len(aColsIP7)
			For nG := 1 To nLenAHead
				aColsIP7[nLenAcols,nG] := FieldGet(FieldPos(::oBrwProp:aHeader[nG,2]))
			Next
			aColsIP7[nLenAcols,nLenAHead + 1] := .F.
			Aadd(aRecsIP7,{(cAliasIP7)->IP7_ITEM,(cAliasIP7)->R_E_C_N_O_})
			DbSkip()
		Enddo
		DbSelectArea(cAliasIP7)
		DbCloseArea()
		::oBrwProp:aCols := Aclone(aColsIP7)
		::oBrwProp:Cargo := aClone(aRecsIP7)
		::oBrwProp:ForceRefresh()
		RestArea(aArea)
	Endif
Return

Method GravaSh() Class EdtShape
	Local cFilIP7  := ""
	Local nG       := 0
	Local nH       := 0
	Local nProps   := 0
	Local nlProps  := 0
	Local nPos     := 0
	Local nPosIt   := 0
	Local lRet     := .T.
	Local aHeadIP7 := {}
	
	If (lRet := (Self:ChkCposGrv()))
		Begin Transaction
			DbSelectArea("IP6")
			If ::cAcao == "1"
				If (lRet := RecLock("IP6",.T.))
					Replace IP6_FILIAL	With xFilial("IP6")
					Replace IP6_SHAPE	With M->IP6_SHAPE
				Endif
			Endif
			If lRet
				Replace IP6_NOME	With M->IP6_NOME
				Replace IP6_DESCR	With M->IP6_DESCR
				Replace IP6_IMAGEM	With ::oImagem:cResName
				MsUnLock()
				FkCommit()
				//propriedades
				DbSelectArea("IP7")
				cFilIP7 := xFilial("IP7")
				aHeadIP7 := {}
				For nG := 1 To Len(::oBrwPropEd:aHeader)
					Aadd(aHeadIP7,{::oBrwPropEd:aHeader[nG,2],IP7->(FieldPos(::oBrwPropEd:aHeader[nG,2]))})
				Next
				nProps  := Len(::oBrwPropEd:aCols)
				nLProps := Len(aHeadIP7)
				nPosIt  := Ascan(::oBrwPropEd:aHeader,{|x| AllTrim(x[2]) == "IP7_ITEM"})
				For nG := 1 To nProps
					nPos := Ascan(::oBrwPropEd:Cargo,{|x| x[1] == ::oBrwPropEd:aCols[nG,nPosIt]})
					If !(::oBrwPropEd:aCols[nG,(nLProps+1)])
						If nPos == 0
							RecLock("IP7",.T.)
							Replace IP7_FILIAL	With cFilIP7
							Replace IP7_SHAPE	With IP6->IP6_SHAPE
						Else
							IP7->(DbGoto(::oBrwPropEd:Cargo[nPos,2]))
							RecLock("IP7",.F.)
						Endif
						For nH := 1 To nLProps
							FieldPut(aHeadIP7[nH,2],::oBrwPropEd:aCols[nG,nH])
						Next
						MsUnLock()
						FkCommit()
					Else
						If nPos > 0
							IP7->(DbGoto(::oBrwPropEd:Cargo[nPos,2]))
							RecLock("IP7",.F.)
							DbDelete()
							MsUnLock()
							FkCommit() 
						Endif
					Endif
				Next
			Endif
		End Transaction
	Endif
Return lRet

Method ChkCposGrv() Class EdtShape
	Local oPaiImg
	Local lRet := .T.
	Local nPos := 0
	Local aIP5 := {}
	
	If AllTrim(::oImagem:cResname) <> AllTrim(IP6->IP6_IMAGEM)
		aIP5 := IP5->(GetArea())
		IP5->(DbSetOrder(2))
		lRet := !(IP5->(DbSeek(xFilial("IP5") + IP6->IP6_SHAPE)))
		IP5->(RestArea(aIP5))
		If !lRet
			If !(lRet := MsgYesNo(STR0017,STR0018))
				oPaiImg := ::oImagem:oParent
				::oImagem := Nil
				::oImagem := TBitmap():New(00,00,100,100,,,.T.,oPaiImg,,,,.F.,,,,,.T.,,)
				::oImagem:Hide()
				::oImagem:SetBmp(Alltrim(IP6->IP6_IMAGEM))
				If Empty(::oImagem:cResName)
					cImagem := "ger_canc_vermelho.png"
					::oImagem:SetBmp(cImagem)
				Endif
				::oImagem:lAutoSize := .T.
				::oImagem:lTransparent := .T.
				::oImagem:nLeft := (::oImagem:oParent:nClientWidth - ::oImagem:nClientWidth)/2
				::oImagem:nTop  := (::oImagem:oParent:nClientHeight - ::oImagem:nClientHeight)/2
				::oImagem:Show()
				::oImagem:Refresh()
			Endif
		Endif
	Endif
	lRet := .T.
	If Empty(M->IP6_NOME)
		nPos := Ascan(Self:oBrwPropEd:oWnd:aControls,{|x| AllTrim(x:cReadVar) == "M->IP6_NOME"})
		lRet := .F.
	Endif
	IF Empty(M->IP6_SHAPE)
		nPos := Ascan(Self:oBrwPropEd:oWnd:aControls,{|x| AllTrim(x:cReadVar) == "M->IP6_SHAPE"})
		Self:oBrwPropEd:oWnd:aControls[3]:SetFocus()
		lRet := .F.
	Endif
	If !lRet
		MsgStop(STR0019 + AllTrim(RetTitle("IP6_SHAPE")) + " e " + AllTrim(RetTitle("IP6_NOME")) + STR0020)
		Self:oBrwPropEd:oWnd:aControls[nPos]:SetFocus()
	Endif
Return lRet

Method ApagaSh() Class EdtShape
	Local lRet    := .T.
	Local cFilIP7 := ""
	Local bErro   := {|| }
	
	DbSelectArea("IP7")
	cFilIP7 := xFilial("IP7")
	DbSeek(cFilIP7 + IP6->IP6_SHAPE)
	lRet := .F.
	bErro := ErrorBlock({|e| Self:TrataErro(e)})
	Begin Sequence
		Begin Transaction 
			While IP7_FILIAL == cFilIP7 .And. IP7_SHAPE == IP6->IP6_SHAPE
				RecLock("IP7",.F.)
				DbDelete()
				MsUnLock()
				DbSkip()
			Enddo
			DbCommit()
			DbSelectArea("IP6")
			DbDelete()
			MsUnLock()
			DbCommit()
			DbSkip(-1)
			lRet := .T.
		End Transaction
	End Sequence
	ErrorBlock(bErro)
Return lRet

Method TrataErro(e) Class EdtShape
	Local nErro := 0
	
	nErro := e:gencode
	If nErro > 0
		MsgStop(STR0021 + AllTrim(Str(nErro)) + " - " + AllTrim(e:description))
		Break
	Endif
Return

Method SeleImg() Class EdtShape
	Local oBrwImg
	Local oDlg
	Local oPaiImg
	Local oBmp
	Local oBarBtn
	Local oBtnOk
	Local oBtnCan
	Local cImagen  := ""
	Local nG       := 0
	Local nImg     := 0
	Local aImg     := {}
	Local aImagens :={	"obj_atv_atividade.png","obj_atv_atividade_timer.png","obj_atv_compensacao.png",;
						"obj_atv_looping.png","obj_atv_paralelo.png","obj_atv_subp_compensacao.png","obj_atv_subp_looping.png",;
						"obj_atv_subp_paralelo.png","obj_atv_subp_processo.png","obj_atv_subp_processo_timer.png",;
						"obj_evto_final.png","obj_evto_final_cancelar.png","obj_evto_final_compensacao.png",;
						"obj_evto_final_erro.png","obj_evto_final_link.png","obj_evto_final_mensagem.png",;
						"obj_evto_final_multiplo.png","obj_evto_final_terminador.png","obj_evto_inicio.png",;
						"obj_evto_inicio_link.png","obj_evto_inicio_mensagem.png","obj_evto_inicio_multiplo.png",;
						"obj_evto_inicio_regra.png","obj_evto_inicio_timer.png","obj_evto_inrtermediario_multiplo.png",;
						"obj_evto_intermediario.png","obj_evto_intermediario_compensacao.png","obj_evto_intermediario_erro.png",;
						"obj_evto_intermediario_link.png","obj_evto_intermediario_mensagem.png","obj_evto_intermediario_regra.png",;
						"obj_evto_intermediario_timer.png","obj_evto_intermedirario_cancelar.png","obj_gat_and.png",;
						"obj_gat_baseado_evento.png","obj_gat_complexo.png","obj_gat_or.png","obj_gat_xor.png","obj_gat_xor1.png",;
						"art_esp_melhoria.png","art_esp_risco.png","art_pad_anotacao.png","art_pad_dados.png",;
						"art_pad_grupo.png","ger_canc_vermelho.png"}
						
	cImagem := Lower(AllTrim(::oImagem:cResName))
	For nG := 1 To Len(aImagens)
		Aadd(aImg,LoadBitMap(GetResources(),aImagens[nG]))
		If Lower(aImagens[nG]) == cImagem
			nImg := nG
		Endif
	Next
	oDlg := TDialog():New(03,03,03,03,RetTitle("IP6_IMAGEM"),,,,,,,,::oBrwPropEd:oBrowse:oParent,.T.,,,,350,400)
		oBrwImg := TCBrowse():New(0,0,100,300,,,,oDlg,cImagem,,,,,,,,,,,,,.T.,,,,.T.,)
			oBrwImg:AddColumn(TCColumn():New(RetTitle("IP6_IMAGEM"),{|| aImg[oBrwImg:nAt]}    ,,,,,40,.T.,.F.,,,,,))
			oBrwImg:AddColumn(TCColumn():New(STR0022               ,{|| aImagens[oBrwImg:nAt]},,,,,50,.F.,.F.,,,,,))
			oBrwImg:SetArray(aImg)
			oBrwImg:bLDblClick := {|| (cImagem := AllTrim(aImagens[oBrwImg:nAt])),oDlg:End()}
			oBrwImg:Align      := CONTROL_ALIGN_ALLCLIENT
			oBrwImg:lAutoEdit  := .F.
			oBrwImg:lReadOnly  := .F.
			oBrwImg:nAt        := Max(nImg,1)
			oBrwImg:Refresh()
		oBarBtn := TPanel():New(01,01,,oDlg,,,,,RGB(221,221,221),5,10,.F.,.F.)
			oBarBtn:Align := CONTROL_ALIGN_BOTTOM
			oBtnOk := TButton():New(00,03,STR0023,oBarBtn,{|| (cImagem := aImagens[oBrwImg:nAt]),oDlg:End()},30,10,,,,.T.,,"",,,,)
				oBtnOk:Align := CONTROL_ALIGN_LEFT
			oBtnCan := TButton():New(00,03,STR0024,oBarBtn,{|| oDlg:End()},30,10,,,,.T.,,"",,,,)
				oBtnCan:Align := CONTROL_ALIGN_LEFT
	oDlg:Activate(,,,.T.)
	::oImagem:Hide()
	oPaiImg := ::oImagem:oParent
	::oImagem := Nil
	::oImagem := TBitmap():New(00,00,100,100,,,.T.,oPaiImg,,,,.F.,,,,,.T.,,)
		::oImagem:Hide()
		::oImagem:SetBmp(cImagem)
		If Empty(::oImagem:cResName)
			cImagem := "ger_canc_vermelho.png"
			::oImagem:SetBmp(cImagem)
		Endif
		::oImagem:lAutoSize := .T.
		::oImagem:lTransparent := .T.
		::oImagem:nLeft := (::oImagem:oParent:nClientWidth - ::oImagem:nClientWidth)/2
		::oImagem:nTop  := (::oImagem:oParent:nClientHeight - ::oImagem:nClientHeight)/2
		::oImagem:Show()
		::oImagem:Refresh()
Return