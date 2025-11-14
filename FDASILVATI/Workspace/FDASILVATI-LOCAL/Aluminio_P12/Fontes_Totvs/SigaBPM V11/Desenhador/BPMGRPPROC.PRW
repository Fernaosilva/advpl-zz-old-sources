#INCLUDE "protheus.ch"
#INCLUDE "BPMGRPPROC.ch"
#INCLUDE "bpmprocinc.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³BPMGRPPROC ºAutor  ³Marcello            ºFecha ³ 11/10/2007  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina para manutencao dos grupos de processos e agrupamento º±±
±±º          ³dos processos.                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ BPM                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Class BPMGrpProc
	Data oBrwProc
	Data oBrwGrp
	Data cFunc
	Data aCopAcols
	Data aGrupos
	Data aProcs
	Data lAltCadGrp
	Data lAltVinculo
	
	Method New() Constructor
	Method Free()
	//
	Method IncGrupo(cGrp,cNome)
	Method AltGrupo(cGrp,cNome)
	Method ExcGrupo(cGrp)
	Method RetGrupos()
	Method CadGrupos(lLeitura)
	Method ModEstBrw(lAlt)
	Method ValEdtGrp()
	Method LinOkGrp()
	Method DelOkGrp()
	//
	Method GrpsxProcs(lLeitura)
	Method AltOpcVis(lGrp)
	Method DefGrpProc(cProc,cVersao)
	Method DefProcGrp(cGrupo)
	Method IncProcGrp(cGrp,cProc,cVersao)
	Method ExcProcGrp(cGrp,cProc,cVersao)
	//
	Method RetGrpsProc(cProc,cVersao)
	Method RetProcsGrp(cGrp)
	Method ExcGrpsProc(cProc,cVersao)
	Method ExcProcsGrp(cGrp)
	//
	Method TrataErro(e)
EndClass
/**/
Method New() Class BPMGrpProc
	::cFunc       := ""
	::aCopAcols   := {}
	::aGrupos     := {}
	::aProcs      := {}
	::lAltCadGrp  := .F.
	::lAltVinculo := .F.
Return(Self)
/**/
Method Free() Class BPMGrpProc
	::cFunc       := Nil
	::oBrwProc    := Nil
	::oBrwGrp     := Nil
	::aCopAcols   := Nil
	::aGrupos     := Nil
	::aProcs      := Nil
	::lAltCadGrp  := Nil
	::lAltVinculo := Nil
Return()
/**/
Method TrataErro(e) Class BPMGrpProc
	Local nErro := 0
	
	nErro := e:gencode
	If nErro > 0
		MsgStop(STR0001 + CRLF + AllTrim(Str(nErro)) + " - " + AllTrim(e:description),"BPM - " + ::cFunc) //"Ocorreu um erro durante a alteração do arquivo de grupos de processos: "
		Break
	Endif
Return()
/**/
Method IncGrupo(cGrp,cNome,cDesc) Class BPMGrpProc
	Local cQuery  := ""
	Local cFilIPQ := ""
	Local nOrdIPQ := 0
	Local lRet    := .T.
	Local bErro   := ErrorBlock({|e| Self:TrataErro(e)})
	Local aArea   := {}
	
	Default cGrp  := ""
	Default cNome := ""
	Default cDesc := ""
	
	nOrdIPQ := IPQ->(IndexOrd())
	IPQ->(DbSetOrder(1))
	cFilIPQ := xFilial("IPQ")
	If !(IPQ->(DbSeek(cFilIPQ + cGrp)))
		aArea := GetArea()
		Begin Sequence 
			lRet := .F.
			::cFunc := "INCGRUPO"
			Begin Transaction
				RecLock("IPQ",.T.)
				Replace IPQ->IPQ_FILIAL		With cFilIPQ
				Replace IPQ->IPQ_GRUPO		With cGrp
				Replace IPQ->IPQ_NOME		With cNome
				Replace IPQ->IPQ_DESCR		With cDesc
				IPQ->(MsUnLock())
				IPQ->(DbCommit())
				lRet := .T.
			End Transaction
		End Sequence
		If !lRet
			DisarmTransaction()
		Else
			::lAltCadGrp := .T.
		Endif
		RestArea(aArea)
	Endif
	IPQ->(DbSetOrder(nOrdIPQ))
	ErrorBlock(bErro)
Return(lRet)
/**/
Method AltGrupo(cGrp,cNome,cDesc) Class BPMGrpProc
	Local cQuery  := ""
	Local nOrdIPQ := 0
	Local lRet    := .T.
	Local bErro   := ErrorBlock({|e| Self:TrataErro(e)})
	Local aArea   := {}
	
	Default cGrp  := ""
	Default cNome := ""
	Default cDesc := ""

	nOrdIPQ := IPQ->(IndexOrd())
	IPQ->(DbSetORder(1))
	If IPQ->(DbSeek(xFilial("IPQ") + cGrp))	
		aArea := GetArea()
		Begin Sequence
			::cFunc := "ALTGRUPO"
			lRet := .F.
			Begin Transaction
				RecLock("IPQ",.F.)
				Replace IPQ->IPQ_NOME		With cNome
				Replace IPQ->IPQ_DESCR		With cDesc
				IPQ->(MsUnLock())
				IPQ->(DbCommit())
				lRet := .T.
			End Transaction
		End Sequence
		If !lRet
			DisarmTransaction()
		Else
			::lAltCadGrp := .T.
		Endif
		RestArea(aArea)
	Endif
	IPQ->(DbSetOrder(nOrdIPQ))
	ErrorBlock(bErro)
Return(lRet)
/**/
Method ExcGrupo(cGrp) Class BPMGrpProc
	Local cQuery  := ""
	Local nOrdIPQ := 0
	Local lRet    := .T.
	Local bErro   := ErrorBlock({|e| Self:TrataErro(e)})
	Local aArea   := {}
	
	Default cGrp  := ""
	
	nOrdIPQ := IPQ->(IndexOrd())
	IPQ->(DbSetOrder(1))
	If IPQ->(DbSeek(xFilial("IPQ") + cGrp))
		aArea := GetArea()
		Begin Sequence 
			::cFunc := "EXCGRUPO"
			lRet := .F.
			Begin Transaction
				RecLock("IPQ",.F.)
				IPQ->(DbDelete())
				IPQ->(MsUnLock())
				IPQ->(DbCommit())
				lRet := .T.
			End Transaction
		End Sequence
		If !lRet
			DisarmTransaction()
		Else
			::lAltCadGrp := .T.
		Endif
		RestArea(aArea)
	Endif
	IPQ->(DbSetOrder(nOrdIPQ))
	ErrorBlock(bErro)
Return(lRet)
/**/
Method CadGrupos(lLeitura) Class BPMGrpProc
	Local oDlg
	Local oBarBtn
	Local oBtnOK
	Local oBtnFec
	Local oBtnAlt
	Local cQuery    := ""
	Local cAliasIPQ := ""
	Local cCpo      := ""
	Local nG        := 0
	Local nLenAHead := 0
	Local nLenAcols := 0
	Local nLenLin   := 0
	Local nPosGrp   := 0
	Local nPosNom   := 0
	Local nPosDes   := 0
	Local lRet      := .F.
	Local aSX3      := {}
	Local aArea     := {}
	Local aHeadIPQ  := {}
	Local aColsIPQ  := {}
	Local aColsAlt  := {}
	Local aRegIPQ   := {}

	Private __EDTSH__ := Self
	
	Default lLeitura := .F.
	
	aArea := GetArea()
	DbSelectArea("SX3")
	aSX3 := GetArea()
	DbSetOrder(1)
	DbSeek("IPQ")
	While X3_ARQUIVO == "IPQ"
		cCpo := AllTrim(SX3->X3_CAMPO)
		If X3USO(SX3->X3_USADO) .AND. cNivel >= SX3->X3_NIVEL
			AADD(aHeadIPQ,{ AllTrim(x3titulo()),;
					SX3->X3_CAMPO,;
					SX3->X3_PICTURE,;
					SX3->X3_TAMANHO,;
					SX3->X3_DECIMAL,;
					("__EDTSH__:ValEdtGrp()" + If(!Empty(SX3->X3_VALID)," .And. " + SX3->X3_VALID,"")),;
					SX3->X3_USADO,;
					SX3->X3_TIPO,;
					SX3->X3_F3,;
					SX3->X3_CONTEXT,;
					,;
					,})
		Endif
		dbSkip()
	Enddo
	nLenAHead := Len(aHeadIPQ)
	RestArea(aSX3)
	cQuery := "select IPQ_GRUPO,IPQ_NOME,IPQ_DESCR,R_E_C_N_O_ from " + RetSQLName("IPQ")
	cQuery += " where D_E_L_E_T_=''"
	cQuery += " order by IPQ_NOME"
	cAliasIPQ := GetNextAlias()
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasIPQ,.F.,.T.)
	For nG := 1 To nLenAHead
		If aHeadIPQ[nG,8] <> "C"
			TCSetField(cAliasIPQ,aHeadIPQ[nG,2],aHeadIPQ[nG,8],aHeadIPQ[nG,4],aHeadIPQ[nG,5])
		Endif
	Next
	DbSelectArea(cAliasIPQ)
	While !((cAliasIPQ)->(Eof()))
		Aadd(aColsIPQ,Array(nLenAHead + 1))
		nLenAcols := Len(aColsIPQ)
		For nG := 1 To nLenAHead
			aColsIPQ[nLenAcols,nG] := FieldGet(FieldPos(aHeadIPQ[nG,2]))
		Next
		aColsIPQ[nLenAcols,nLenAHead + 1] := .F.
		Aadd(aRegIPQ,(cAliasIPQ)->(Recno()))
		DbSkip()
	Enddo
	DbSelectArea(cAliasIPQ)
	DbCloseArea()
	DbSelectArea("IPQ")
	DbSetOrder(1)
	oDlg := TDialog():New(0,0,400,300,STR0002,,,,,,,,,.T.,,,,600,300) //"BPM - Grupos de processos"
		oBarBtn := BPMBarBtn():New(oDlg)
			oBtnFec:= oBarBtn:AddBtn(STR0003,STR0019,{||lRet := .F.,oDlg:End()}) //"Encerra esta operacao."
			If !lLeitura
				oBtnAlt := oBarBtn:AddBtn(STR0004,,{|| (oBtnOk:lVisible := !oBtnOk:lVisible),(oBtnAlt:cCaption := If(oBtnOk:lVisible,STR0005,STR0004)),(oBtnAlt:cToolTip := If(oBtnOk:lVisible,STR0020,STR0021 )),::ModEstBrw(oBtnOK:lVisible)}) //"Cancela as alteracoes."###"Altera o cadastro de grupos."
				oBtnOk  := oBarBtn:AddBtn(STR0006,STR0022,{||lRet := .T.,aColsAlt := Aclone(::oBrwGrp:aCols),oDlg:End()}) //"Grava as alteracoes do cadastro."
					oBtnOk:lVisible := .F.
			Endif
		//MsNewGetDados():New(nSuperior,nEsquerda,nInferior,nDireita,nOperacao,cLinhaOk,cTudoOk,cIniCpos,aAlter,nFreeze,nMax,cCampoOk,cSuperApagar,cApagaOk,oWnd,aHeader,aCols)
		::oBrwGrp := MsNewGetDados():New(0,0,10,10,,"__EDTSH__:LinOkGrp()","AllwaysTrue()","",,,,,,"__EDTSH__:DelOkGrp()",oDlg,aHeadIPQ,aColsIPQ)
			::oBrwGrp:oBrowse:Align  := CONTROL_ALIGN_ALLCLIENT
			::oBrwGrp:oBrowse:bDelOk := {|| }
			::oBrwGrp:lCanEditLine   := .F.
			::oBrwGrp:lInsert        := .F.
			::oBrwGrp:lUpdate        := .F.
			::oBrwGrp:lDelete        := .F.
			::oBrwGrp:ForceRefresh()
	oDlg:Activate(,,,.T.)
	If lRet
		nG        := 0
		nLenAcols := Len(aColsAlt)
		nLenLin   := If(Empty(aColsIPQ),0,Len(aColsIPQ[1]))
		nPosGrp   := Ascan(::oBrwGrp:aHeader,{|x| Alltrim(x[2]) == "IPQ_GRUPO"})
		nPosNom   := Ascan(::oBrwGrp:aHeader,{|x| Alltrim(x[2]) == "IPQ_NOME"})
		nPosDes   := Ascan(::oBrwGrp:aHeader,{|x| Alltrim(x[2]) == "IPQ_DESCR"})
		While (nG < nLenAcols) .And. (lRet)
			nG ++ 
			If nG > Len(AcolsIPQ)
				lRet := ::IncGrupo(aColsAlt[nG,nPosGrp],aColsAlt[nG,nPosNom],aColsAlt[nG,nPosDes])
			Else
				If aColsAlt[nG,nLenLin]
					lRet := ::ExcProcsGrp(aColsAlt[nG,nPosGrp])
					If lRet
						lRet := ::ExcGrupo(aColsIPQ[nG,nPosGrp])
					Endif
				Else
					lRet := ::AltGrupo(aColsAlt[nG,nPosGrp],aColsAlt[nG,nPosNom],aColsAlt[nG,nPosDes])
				Endif
			Endif
		Enddo
	Endif
	::aCopAcols := Nil
	RestArea(aArea)
Return(lRet)
/**/
Method ModEstBrw(lAlt) Class BPMGrpProc
	Default lAlt := .F.

	::oBrwGrp:lCanEditLine := lAlt
	::oBrwGrp:lInsert      := lAlt
	::oBrwGrp:lUpdate      := lAlt
	::oBrwGrp:lDelete      := lAlt
	If lAlt
		::aCopAcols := Aclone(::oBrwGrp:aCols)
		::oBrwGrp:oBrowse:SetFocus()
	Else
		::oBrwGrp:aCols := Aclone(::aCopAcols)
		::oBrwGrp:ForceRefresh()
	Endif
Return()
/**/
Method ValEdtGrp() Class BPMGrpProc
	Local lRet    := .T.
	Local cCpo    := ""
	Local nPos    := 0
	Local nPosGrp := 0

	cCpo := AllTrim(ReadVar())
	Do Case
		Case cCpo == "M->IPQ_GRUPO"
			If !(Empty(M->IPQ_GRUPO))
				nPosGrp := Ascan(::oBrwGrp:aHeader,{|x| Alltrim(x[2]) == "IPQ_GRUPO"})
				nPos := Ascan(::oBrwGrp:aCols,{|grp| grp[nPosGrp] == M->IPQ_GRUPO})
				If nPos > 0
					If !::oBrwGrp:aCols[nPos,Len(::oBrwGrp:aCols[nPos])]
						MsgAlert(STR0007,STR0002) //"Grupo já cadastrado."
						lRet := .F.
					Endif
				Endif
			Else
				lRet := .T.
			Endif
		Case cCpo == "M->IPQ_NOME"
			lRet := !(Empty(M->IPQ_NOME))
	EndCase
Return(lRet)
/**/
Method LinOkGrp() Class BPMGrpProc
	Local lRet := .T.
Return(lRet)
/**/
Method DelOkGrp() Class BPMGrpProc
	Local nPosGrp := 0
	Local lRet    := .T.
	Local aIPR    := {}
	Local aArea   := {}
	
	aArea := GetArea()
	DbSelectArea("IPR")
	aIPR := GetArea()
	IPR->(DbSetOrder(1))	
	nPosGrp := Ascan(::oBrwGrp:aHeader,{|x| Alltrim(x[2]) == "IPQ_GRUPO"})
	If nPosGrp > 0
		If IPR->(DbSeek(xFilial("IPR") + ::oBrwGrp:aCols[::oBrwGrp:nAt,nPosGrp]))
//			MsgAlert(STR0008,STR0002) //"Este grupo não pode ser excluído pois já é utilizado para agrupar processos."
//			lRet := .F.
			lRet := MsgYesNo(STR0009,STR0002) //"Este grupo e utilizado para agrupar processos. Deseja realmente exclui-lo ?"
		Endif
	Endif
	RestArea(aIPR)
	RestArea(aArea)
Return(lRet)
/**/
Method RetGrupos() Class BPMGrpProc
	Local cAlias  := ""
	Local cQuery  := ""
	Local aArea   := {}
	Local aGrupos := {}
	
	aArea  := GetArea()
	aGrupos := {}
	cQuery := "select IPQ_GRUPO,IPQ_NOME from " + RetSqlName("IPQ")
	cQuery += " where IPQ_FILIAL = '" + xFilial("IPQ") + "'"
	cQuery += " and D_E_L_E_T_=''"
	cQuery += " order by IPQ_NOME"
	cAlias := GetNextAlias()
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAlias,.F.,.T.)
	While !((cAlias)->(Eof()))
		Aadd(aGrupos,{(cAlias)->IPQ_GRUPO,(cAlias)->IPQ_NOME})
		(cAlias)->(DbSkip())
	Enddo
	DbSelectArea(cAlias)
	DbCloseArea()
	RestArea(aArea)
Return(aClone(aGrupos))
/**/
Method GrpsxProcs(lLeitura) Class BPMGrpProc
	Local oDlg
	Local oBarBtn
	Local oBtnFec
	Local oBtnGrp
	Local oBtnLst
	Local oAcesProc
	Local cAlias   := ""
	Local cQuery   := ""
	Local cProcs   := ""
	Local nG       := 0
	Local lVisGrp  := .T.
	Local aArea    := {}
	Local aProcs   := {}
	
	Default lLeitura := .F.
	
	aArea  := GetArea()
	oAcesProc := BPMAcesProc():New()
	aProcs := oAcesProc:RetProcsUsr()
	For nG := 1 To Len(aProcs)
		If cProcs <> ""
			cProcs += ","
		Endif
		cProcs += "'" + aProcs[nG,1] + "'"
	Next
	If cProcs <> ""
		cProcs := "(" + cProcs + ")"
	Else
		cProcs := "('')"
	Endif
	oAcesProc:Free()
	::aGrupos := {}
	::aProcs  := {}
	/* Grupos */
	::aGrupos := ::RetGrupos()
	/* Processos */
	cQuery := "select IP4_PROC,IP4_VRPROC,IP4_NOME from " + RetSqlName("IP4")
	cQuery += " where IP4_FILIAL = '" + xFilial("IP4") + "'"
	cQuery += " and IP4_PROC in " + cProcs
	cQuery += " and D_E_L_E_T_=''"
	cQuery += " order by IP4_NOME"
	cAlias := GetNextAlias()
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAlias,.F.,.T.)
	While !((cAlias)->(Eof()))
		Aadd(::aProcs,{(cAlias)->IP4_PROC,(cAlias)->IP4_NOME,(cAlias)->IP4_VRPROC})
		(cAlias)->(DbSkip())
	Enddo
	DbSelectArea(cAlias)
	DbCloseArea()
	/* Gride */
	oFtArial8B := TFont():New("Arial",,,,.T.,,,8,.F.,,,,,,,)
	lVisGrp    := .T.
	oDlg := TDialog():New(0,0,400,300,"BPM - " + STR0010 + " x " + STR0011,,,,,,,,,.T.,,,,400,400) //"Grupos x Processos"
		oBarBtn := BPMBarBtn():New(oDlg)
			oBtnFec := oBarBtn:AddBtn(STR0003,STR0019,{|| oDlg:End()})		//"Fechar" "Encerrar esta operacao."
			oBtnLst := oBarBtn:AddBtn(If(lVisGrp,STR0011,STR0010),STR0023 + " " + If(lVisGrp,STR0011,STR0010),{|| (lVisGrp := !lVisGrp),(oBtnLst:cCaption := If(lVisGrp,STR0011,STR0010)),(oBtnLst:cToolTip := "Exibe a relacao de "+If(lVisGrp,STR0011,STR0010)),::AltOpcVis(lVisGrp)}) //"Exibe a relacao de"
			If !lLeitura
				oBtnGrp := oBarBtn:AddBtn(STR0012,STR0024,{|| If(::CadGrupos(),(::aGrupos := ::RetGrupos(),::AltOpcVis(lVisGrp)),)}) //"Acessa o cadastro de grupos."
				oBtnDef := oBarBtn:AddBtn(STR0013,STR0025,{|| If(lVisGrp,::DefProcGrp(::oBrwProc:aArray[::oBrwProc:nAt,1],lLeitura),::DefGrpProc(::oBrwProc:aArray[::oBrwProc:nAt,1],::oBrwProc:aArray[::oBrwProc:nAt,3],lLeitura))}) //"Define a relacao entre grupos e processos."
					oBtnDef:bWhen := {|| !Empty(::aGrupos) .And. !Empty(::aProcs)}
			Endif
		::oBrwProc := TCBrowse():New(0,0,100,100,,,,oDlg,,,,,,,,,,,,,,.T.,,,,.T.,)
		::oBrwProc:AddColumn(TCColumn():New(STR0026,{|| If(lVisGrp,::oBrwProc:aArray[::oBrwProc:nAt,1],::oBrwProc:aArray[::oBrwProc:nAt,1]+"/"+::oBrwProc:aArray[::oBrwProc:nAt,3])},,,,,25,.F.,.F.,,,,,)) //"Codigo" //"Codigo"
		::oBrwProc:AddColumn(TCColumn():New(STR0027  ,{|| ::oBrwProc:aArray[::oBrwProc:nAt,2]},,,,,50,.F.,.F.,,,,,)) //"Nome" //"Nome"
		::oBrwProc:SetArray(::aGrupos)
		::oBrwProc:Align      := CONTROL_ALIGN_ALLCLIENT
		::oBrwProc:lAutoEdit  := .F.
		::oBrwProc:lReadOnly  := .F.
		::oBrwProc:Refresh()
	oDlg:Activate(,,,.T.)
	RestArea(aArea)
Return()
/**/
Method AltOpcVis(lGrp) Class BPMGrpProc
	If lGrp
		::oBrwProc:SetArray(::aGrupos)
	Else
		::oBrwProc:SetArray(::aProcs)
	Endif
	::oBrwProc:Refresh()
	::oBrwProc:SetFocus()
Return()
/**/
Method DefGrpProc(cProc,cVersao,lLeitura) Class BPMGrpProc
	Local oDlg
	Local oBrw
	Local oChk
	Local oNChk
	Local oBarBtn
	Local oBtnFec
	Local oBtnGrv
	Local oMeter
	Local oFtArial8B
	Local cAlias   := ""
	Local cProces  := ""
	Local cQuery   := ""
	Local nPos     := 0
	Local lOk      := .F.
	Local aArea    := {}
	Local aGrupos  := {}
	
	Default lLeitura := .F.
	
	If !Empty(cProc) .And. !Empty(cVersao)
		aArea := GetArea()
		aGrupos := IP4->(GetArea())
		IP4->(DbSetOrder(1))
		IP4->(MsSeek(xFilial("IP4") + cProc + cVersao))
		cProces := cProc + "/" + cVersao + " - " + AllTrim(IP4->IP4_NOME)
		IP4->(RestArea(aGrupos))
		aGrupos := {}
		oChk    := LoadBitmap(GetResources(),"wfchk")
		oNChk   := LoadBitmap(GetResources(),"wfunchk")
		/* Grupos */
		oMeter := BPMMeter():New(oMainWnd,2,"",{STR0014,STR0015}) //"Verificando o arquivo de grupos."###"Verificando a relacao grupos x processos."
		cQuery := "select count(*) as nTtlGrp from " + RetSqlName("IPQ")
		cQuery += " where IPQ_FILIAL = '" + xFilial("IPQ") + "'"
		cQuery += " and D_E_L_E_T_=''"
		cAlias := GetNextAlias()
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAlias,.F.,.T.)
		If !((cAlias)->(Eof()))
			nPos := (cAlias)->nTtlGrp
		Else
			nPos := 0
		Endif
		DbSelectArea(cAlias)
		DbCloseArea()
		//
		cQuery := "select IPQ_GRUPO,IPQ_NOME from " + RetSqlName("IPQ")
		cQuery += " where IPQ_FILIAL = '" + xFilial("IPQ") + "'"
		cQuery += " and D_E_L_E_T_=''"
		cQuery += " order by IPQ_NOME"
		cAlias := GetNextAlias()
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAlias,.F.,.T.)
		oMeter:DefTTL(nPos+1,1)
		While !((cAlias)->(Eof()))
			Aadd(aGrupos,{(cAlias)->IPQ_GRUPO,(cAlias)->IPQ_NOME,.F.,0})
			(cAlias)->(DbSkip())
			oMeter:Inc(1)
		Enddo
		DbSelectArea(cAlias)
		DbCloseArea()
		oMeter:Inc(1)
		/* Processos */
		cQuery := "select count(*) as nTtlProc from " + RetSqlName("IPR")
		cQuery += " where IPR_FILIAL = '" + xFilial("IPR") + "'"
		cQuery += " and IPR_PROC = '" + cProc + "'"
		cQuery += " and IPR_VRPROC = '" + cVersao + "'"
		cQuery += " and D_E_L_E_T_=''"
		cAlias := GetNextAlias()
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAlias,.F.,.T.)
		If !((cAlias)->(Eof()))
			nPos := (cAlias)->nTtlProc
		Else
			nPos := 0
		Endif
		DbSelectArea(cAlias)
		DbCloseArea()
		//
		cQuery := "select IPR_GRUPO,R_E_C_N_O_ from " + RetSqlName("IPR")
		cQuery += " where IPR_FILIAL = '" + xFilial("IPR") + "'"
		cQuery += " and IPR_PROC = '" + cProc + "'"
		cQuery += " and IPR_VRPROC = '" + cVersao + "'"
		cQuery += " and D_E_L_E_T_=''"
		cAlias := GetNextAlias()
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAlias,.F.,.T.)
		oMeter:DefTTL(nPos+1,2)
		While !((cAlias)->(Eof()))
			nPos := Ascan(aGrupos,{|agrupo| agrupo[1] == (cAlias)->IPR_GRUPO })
			If nPos > 0
				aGrupos[nPos,3] := .T.
				aGrupos[nPos,4] := (cAlias)->R_E_C_N_O_
			Endif
			(cAlias)->(DbSkip())
			oMeter:Inc(2)
		Enddo
		DbSelectArea(cAlias)
		DbCloseArea()
		DbSelectArea("IPQ")
		oMeter:Inc(2)
		oMeter:Free()
		lOk := .F.
		If !Empty(aGrupos)
			oFtArial8B := TFont():New("Arial",,,,.T.,,,8,.F.,,,,,,,)
			oDlg := TDialog():New(0,0,300,300,cProces,,,,,,,,,.T.,,,,450,400) //"Grupos x Processos"
				oBarBtn := BPMBarBtn():New(oDlg)
					oBtnFec:= oBarBtn:AddBtn(STR0003,STR0019,{|| lOk := .F.,oDlg:End()})	//"Fechar" "Encerra esta operacao."
					If !lLeitura
						oBtnGrv:= oBarBtn:AddBtn(STR0006,STR0022,{|| lOk := .T.,oDlg:End()})	//"Atualizar" "Grava as alteracoes."
					Endif
				oBrw := TCBrowse():New(0,0,100,100,,,,oDlg,,,,,,,,,,,,,,.T.,,,,.T.,)
				oBrw:AddColumn(TCColumn():New(""      ,{|| If(oBrw:aArray[oBrw:nAt,3],oChk,oNChk)},,,,,25,.T.,.F.,,,,,))
				oBrw:AddColumn(TCColumn():New(RetTitle("IPQ_GRUPO"),{|| oBrw:aArray[oBrw:nAt,1]},,,,,40,.F.,.F.,,,,,))
				oBrw:AddColumn(TCColumn():New(RetTitle("IPQ_NOME") ,{|| oBrw:aArray[oBrw:nAt,2]},,,,,50,.F.,.F.,,,,,))
				oBrw:SetArray(aGrupos)
				oBrw:Align      := CONTROL_ALIGN_ALLCLIENT
				oBrw:lAutoEdit  := .F.
				oBrw:lReadOnly  := .F.
				oBrw:bLDblClick := {|| (oBrw:aArray[oBrw:nAt,3] := !oBrw:aArray[oBrw:nAt,3])}
			oDlg:Activate(,,,.T.)
		Endif
		If lOK
			oMeter := BPMMeter():New(oMainWnd,1,STR0016) //"Atualizando o arquivo de grupos x processos. Aguarde."
			oMeter:DefTTL(Len(aGrupos) + 1)
			For nPos := 1 To Len(aGrupos)
				If aGrupos[nPos,3]
					If aGrupos[nPos,4] == 0
						::IncProcGrp(aGrupos[nPos,1],cProc,cVersao)
					Endif
				Else
					If aGrupos[nPos,4] <> 0
						::ExcProcGrp(aGrupos[nPos,1],cProc,cVersao)
					Endif
				Endif
				oMeter:Inc()
			Next
			oMeter:Inc()
			oMeter:Free()
		Endif
		RestArea(aArea)
	Endif
	If ::oBrwProc <> Nil
		::oBrwProc:SetFocus()
	Endif
Return()
/**/
Method DefProcGrp(cGrupo,lLeitura) Class BPMGrpProc
	Local oDlg
	Local oBrw
	Local oChk
	Local oNChk
	Local oBarBtn
	Local oBtnFec
	Local oBtnGrv
	Local oMeter
	Local oAcesProc
	Local oFtArial8B
	Local cAlias := ""
	Local cQuery := ""
	Local cProcs := ""
	Local cGrp   := ""
	Local nPos   := 0
	Local nG     := 0
	Local lOk    := .F.
	Local aArea  := {}
	Local aProcs := {}
	
	Default lLeitura := .F.
	
	If !Empty(cGrupo)
		aArea := GetArea()
		aProcs := IPQ->(GetArea())
		IPQ->(DbSetOrder(1))
		IPQ->(MsSeek(xFilial("IPQ") + cGrupo))
		cGrp := cGrupo + " - " + AllTrim(IPQ->IPQ_NOME)
		IPQ->(RestArea(aProcs))
		aProcs := {}
		oAcesProc := BPMAcesProc():New()
		aProcs := oAcesProc:RetProcsUsr()
		For nG := 1 To Len(aProcs)
			If cProcs <> ""
				cProcs += ","
			Endif
			cProcs += "'" + aProcs[nG,1] + "'"
		Next
		If cProcs <> ""
			cProcs := "(" + cProcs + ")"
		Else
			cProcs := "('')"
		Endif
		oAcesProc:Free()
		aProcs := {}
		oChk    := LoadBitmap(GetResources(),"wfchk")
		oNChk   := LoadBitmap(GetResources(),"wfunchk")
		/* Grupos */
		oMeter := BPMMeter():New(oMainWnd,2,"",{STR0018,STR0015})	//"Verificando o arquivo de processos.","Verificando a relacao grupos x processos."
		cQuery := "select count(*) as nTtlProc from " + RetSqlName("IP4")
		cQuery += " where IP4_FILIAL = '" + xFilial("IP4") + "'"
		cQuery += " and IP4_PROC in " + cProcs
		cQuery += " and D_E_L_E_T_=''"
		cAlias := GetNextAlias()
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAlias,.F.,.T.)
		If !((cAlias)->(Eof()))
			nPos := (cAlias)->nTtlProc
		Else
			nPos := 0
		Endif
		DbSelectArea(cAlias)
		DbCloseArea()
		//
		cQuery := "select IP4_PROC,IP4_VRPROC,IP4_NOME from " + RetSqlName("IP4")
		cQuery += " where IP4_FILIAL = '" + xFilial("IP4") + "'"
		cQuery += " and IP4_PROC in " + cProcs
		cQuery += " and D_E_L_E_T_=''"
		cQuery += " order by IP4_NOME"
		cAlias := GetNextAlias()
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAlias,.F.,.T.)
		oMeter:DefTTL(nPos+1,1)
		While !((cAlias)->(Eof()))
			Aadd(aProcs,{(cAlias)->IP4_PROC,(cAlias)->IP4_VRPROC,(cAlias)->IP4_NOME,.F.,0})
			(cAlias)->(DbSkip())
			oMeter:Inc(1)
		Enddo
		DbSelectArea(cAlias)
		DbCloseArea()
		oMeter:Inc(1)
		/* Processos */
		cQuery := "select count(*) as nTtlProc from " + RetSqlName("IPR")
		cQuery += " where IPR_FILIAL = '" + xFilial("IPR") + "'"
		cQuery += " and IPR_GRUPO = '" + cGrupo + "'"
		cQuery += " and D_E_L_E_T_=''"
		cAlias := GetNextAlias()
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAlias,.F.,.T.)
		If !((cAlias)->(Eof()))
			nPos := (cAlias)->nTtlProc
		Else
			nPos := 0
		Endif
		DbSelectArea(cAlias)
		DbCloseArea()
		//
		cQuery := "select IPR_PROC,IPR_VRPROC,R_E_C_N_O_ from " + RetSqlName("IPR")
		cQuery += " where IPR_FILIAL = '" + xFilial("IPR") + "'"
		cQuery += " and IPR_GRUPO = '" + cGrupo + "'"
		cQuery += " and D_E_L_E_T_=''"
		cAlias := GetNextAlias()
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAlias,.F.,.T.)
		oMeter:DefTTL(nPos+1,2)
		While !((cAlias)->(Eof()))
			nPos := Ascan(aProcs,{|aproc| aproc[1] == (cAlias)->IPR_PROC .And. aproc[2] == (cAlias)->IPR_VRPROC})
			If nPos > 0
				aProcs[nPos,4] := .T.
				aProcs[nPos,5] := (cAlias)->R_E_C_N_O_
			Endif
			(cAlias)->(DbSkip())
			oMeter:Inc(2)
		Enddo
		DbSelectArea(cAlias)
		DbCloseArea()
		DbSelectarea("IP4")
		oMeter:Inc(2)
		oMeter:Free()
		lOk := .F.
		If !Empty(aProcs)
			oFtArial8B := TFont():New("Arial",,,,.T.,,,8,.F.,,,,,,,)
			oDlg := TDialog():New(0,0,300,300,cGrp,,,,,,,,,.T.,,,,450,400)	//grupos x processos
				oBarBtn := BPMBarBtn():New(oDlg)
					oBtnFec:= oBarBtn:AddBtn(STR0003,STR0019,{|| lOk := .F.,oDlg:End()})	//"Fechar" "Encerra esta operacao."
					If !lLeitura
						oBtnGrv:= oBarBtn:AddBtn(STR0006,STR0022,{|| lOk := .T.,oDlg:End()})	//"Atualizar" "Grava as alteracoes."
					Endif
				oBrw := TCBrowse():New(0,0,100,100,,,,oDlg,,,,,,,,,,,,,,.T.,,,,.T.,)
				oBrw:AddColumn(TCColumn():New(""      ,{|| If(oBrw:aArray[oBrw:nAt,4],oChk,oNChk)},,,,,25,.T.,.F.,,,,,))
				oBrw:AddColumn(TCColumn():New(RetTitle("IP4_PROC")  ,{|| oBrw:aArray[oBrw:nAt,1]},,,,,30,.F.,.F.,,,,,))
				oBrw:AddColumn(TCColumn():New(RetTitle("IP4_VRPROC"),{|| oBrw:aArray[oBrw:nAt,2]},,,,,25,.F.,.F.,,,,,))
				oBrw:AddColumn(TCColumn():New(RetTitle("IP4_NOME")  ,{|| oBrw:aArray[oBrw:nAt,3]},,,,,50,.F.,.F.,,,,,))
				oBrw:SetArray(aProcs)
				oBrw:Align      := CONTROL_ALIGN_ALLCLIENT
				oBrw:lAutoEdit  := .F.
				oBrw:lReadOnly  := .F.
				oBrw:bLDblClick := {|| (oBrw:aArray[oBrw:nAt,4] := !oBrw:aArray[oBrw:nAt,4])}
			oDlg:Activate(,,,.T.)
		Endif
		If lOK
			oMeter := BPMMeter():New(oMainWnd,1,STR0016)	//"Atualizado o arquivo de grupos x processos. Aguarde."
			oMeter:DefTTL(Len(aProcs) + 1)
			For nPos := 1 To Len(aProcs)
				If aProcs[nPos,4]
					If aProcs[nPos,5] == 0
						::IncProcGrp(cGrupo,aProcs[nPos,1],aProcs[nPos,2])
					Endif
				Else
					If aProcs[nPos,5] <> 0
						::ExcProcGrp(cGrupo,aProcs[nPos,1],aProcs[nPos,2])
					Endif
				Endif
				oMeter:Inc()
			Next
			oMeter:Inc()
			oMeter:Free()
		Endif
		RestArea(aArea)
	Endif
	If ::oBrwProc <> Nil
		::oBrwProc:SetFocus()
	Endif
Return()
/**/
Method IncProcGrp(cGrp,cProc,cVersao) Class BPMGrpProc
	Local cQuery  := ""
	Local cFilIPR := ""
	Local nOrdIPR := 0
	Local lRet    := .T.
	Local bErro   := ErrorBlock({|e| Self:TrataErro(e)})
	Local aArea   := {}
	
	Default cGrp    := ""
	Default cProc   := ""
	Default cVersao := ""
	
	nOrdIPR := IPR->(IndexOrd())
	IPR->(DbSetOrder(1))
	cFilIPR := xFilial("IPR")
	If !(IPR->(DbSeek(cFilIPR + cGrp + cProc + cVersao)))
		aArea := GetArea()
		Begin Sequence 
			lRet := .F.
			::cFunc := "INCPROCGRUPO"
			Begin Transaction
				RecLock("IPR",.T.)
				Replace IPR->IPR_FILIAL		With cFilIPR
				Replace IPR->IPR_GRUPO		With cGrp
				Replace IPR->IPR_PROC		With cProc
				Replace IPR->IPR_VRPROC		With cVersao
				IPR->(MsUnLock())
				IPR->(DbCommit())
				lRet := .T.
			End Transaction
		End Sequence
		If !lRet
			DisarmTransaction()
		Else
			::lAltVinculo := .T.
		Endif
		RestArea(aArea)
	Endif
	IPR->(DbSetOrder(nOrdIPR))
	ErrorBlock(bErro)
Return(lRet)
/**/       
Method ExcProcGrp(cGrp,cProc,cVersao) Class BPMGrpProc
	Local cQuery  := ""
	Local nOrdIPR := 0
	Local lRet    := .T.
	Local bErro   := ErrorBlock({|e| Self:TrataErro(e)})
	Local aArea   := {}
	
	Default cGrp  := ""
	Default cProc   := ""
	Default cVersao := ""
	
	nOrdIPR := IPR->(IndexOrd())
	IPR->(DbSetOrder(1))
	If IPR->(DbSeek(xFilial("IPR") + cGrp + cProc + cVersao))
		aArea := GetArea()
		Begin Sequence 
			::cFunc := "EXCPROCGRUPO"
			lRet := .F.
			Begin Transaction
				RecLock("IPR",.F.)
				IPR->(DbDelete())
				IPR->(MsUnLock())
				IPR->(DbCommit())
				lRet := .T.
			End Transaction
		End Sequence
		If !lRet
			DisarmTransaction()
		Else
			::lAltVinculo := .T.
		Endif
		RestArea(aArea)
	Endif
	IPR->(DbSetOrder(nOrdIPR))
	ErrorBlock(bErro)
Return(lRet)
/**/
Method RetGrpsProc(cProc,cVersao) Class BPMGrpProc
	Local oMeter
	Local cAlias  := ""
	Local cQuery  := ""
	Local nTtlGrp := 0
	Local aArea   := {}
	Local aGrupos := {}
	
	If !Empty(cProc) .And. !Empty(cVersao)
		aArea := GetArea()
		lTodos := (AllTrim(cProc) == "*")
		/* Grupos */
		oMeter := BPMMeter():New(oMainWnd,1,STR0015)	//"Verificando a relacao grupos x processos."
		cQuery := "select count(*) as nTtlGrp from " + RetSqlName("IPR")
		cQuery += " where IPR_FILIAL = '" + xFilial("IPR") + "'"
		cQuery += " and IPR_PROC = '" + cProc + "'"
		cQuery += " and IPR_VRPROC = '" + cVersao + "'"
		cQuery += " and D_E_L_E_T_=''"
		cAlias := GetNextAlias()
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAlias,.F.,.T.)
		If !((cAlias)->(Eof()))
			nTtlGrp := (cAlias)->nTtlGrp
		Else
			nTtlGrp := 0
		Endif
		DbSelectArea(cAlias)
		DbCloseArea()
		//
		cQuery := "select IPR_GRUPO,IPQ_NOME,IPR.R_E_C_N_O_ from " + RetSqlName("IPR") + " IPR, " + RetSqlName("IPQ") + " IPQ"
		cQuery += " where IPR_FILIAL = '" + xFilial("IPR") + "'"
		cQuery += " and IPR_PROC = '" + cProc + "'"
		cQuery += " and IPR_VRPROC = '" + cVersao + "'"
		cQuery += " and IPR.D_E_L_E_T_=''"
		cQuery += " and IPQ_FILIAL = '" + xFilial("IPQ") + "'"
		cQuery += " and IPQ_GRUPO = IPR_GRUPO"
		cQuery += " and IPQ.D_E_L_E_T_=''"
		cAlias := GetNextAlias()
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAlias,.F.,.T.)
		oMeter:DefTTL(nTtlGrp+1)
		While !((cAlias)->(Eof()))
			Aadd(aGrupos,{(cAlias)->IPR_GRUPO,(cAlias)->IPQ_NOME,(cAlias)->R_E_C_N_O_})
			(cAlias)->(DbSkip())
			oMeter:Inc()
		Enddo
		DbSelectArea(cAlias)
		DbCloseArea()
		oMeter:Inc()
		oMeter:Free()
		RestArea(aArea)
	Endif
Return(aClone(aGrupos))
/**/
Method RetProcsGrp(cGrupo) Class BPMGrpProc
	Local oMeter	
	Local oAcesProc
	Local cAlias     := ""
	Local cQuery     := ""
	Local nTtlProc   := 0
	Local aArea      := {}
	Local aProcs     := {}
	Local lTodosProc := .F.
	
	Default cGrupo := ""
	
	aArea := GetArea()	
	oAcesProc := BPMAcesProc():New()
	/* Grupos */
	lTodosProc := Empty(cGrupo)
	oMeter := BPMMeter():New(oMainWnd,1,STR0015)	//"Verificando a relacao grupos x processos."
	cQuery := "select count(*) as nTtlProc from " + RetSqlName("IPR")
	cQuery += " where IPR_FILIAL = '" + xFilial("IPR") + "'"
	If lTodosProc
		cQuery += " and IPR_GRUPO = '" + cGrupo + "'"
	Endif
	cQuery += " and D_E_L_E_T_=''"
	cAlias := GetNextAlias()
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAlias,.F.,.T.)
	If !((cAlias)->(Eof()))
		nTtlProc := (cAlias)->nTtlProc
	Else
		nTtlProc := 0
	Endif
	DbSelectArea(cAlias)
	DbCloseArea()
	//
	cQuery := " where IPR_FILIAL = '" + xFilial("IPR") + "'"
	If lTodosProc
		cQuery := "select IPR_GRUPO,IPR_PROC,IPR_VRPROC,IP4_NOME,IPR.R_E_C_N_O_,IP4.R_E_C_N_O_ as REGIP4from " + RetSqlName("IPR") + " IPR, " + RetSqlName("IP4") + " IP4" + cQuery
	Else
		cQuery := "select IPR_PROC,IPR_VRPROC,IP4_NOME,IPR.R_E_C_N_O_,IP4.R_E_C_N_O_ as REGIP4 from " + RetSqlName("IPR") + " IPR, " + RetSqlName("IP4") + " IP4" + cQuery
		cQuery += " and IPR_GRUPO = '" + cGrupo + "'"
	Endif
	cQuery += " and IPR.D_E_L_E_T_=''"
	cQuery += " and IP4_FILIAL = '" + xFilial("IPQ") + "'"
	cQuery += " and IP4_PROC = IPR_PROC"
	cQuery += " and IP4_VRPROC = IPR_VRPROC"
	cQuery += " and IP4.D_E_L_E_T_=''"
	If lTodosProc
		cQuery += " order by IPR_PROC"
	Endif
	cAlias := GetNextAlias()
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAlias,.F.,.T.)
	oMeter:DefTTL(nTtlProc+1)
	While !((cAlias)->(Eof()))
		If lTodosProc
			Aadd(aProcs,{(cAlias)->IPR_GRUPO,(cAlias)->IPR_PROC,(cAlias)->IPR_VRPROC,(cAlias)->IP4_NOME,(cAlias)->R_E_C_N_O_,(cAlias)->REGIP4})
		Else
			Aadd(aProcs,{(cAlias)->IPR_PROC,(cAlias)->IPR_VRPROC,(cAlias)->IP4_NOME,(cAlias)->R_E_C_N_O_,(cAlias)->REGIP4})
		Endif
		(cAlias)->(DbSkip())
		oMeter:Inc()
	Enddo
	DbSelectArea(cAlias)
	DbCloseArea()
	oMeter:Inc()
	oMeter:Free()
	RestArea(aArea)
Return(aClone(aProcs))
/**/
Method ExcGrpsProc(cProc,cVersao) Class BPMGrpProc
	Local oMeter
	Local lRet    := .F.
	Local nTtlGrp := 0
	Local nG      := 0
	Local bErro   := ErrorBlock({|e| Self:TrataErro(e)})
	Local aGrupos := {}
	Local aArea   := {}

	If !Empty(cProc) .And. !Empty(cVersao)
		aGrupos := ::RetGrpsProc(cProc,cVersao)
		nTtlGrp := Len(aGrupos)
		aArea   := GetArea()
		oMeter  := BPMMeter():New(oMainWnd,1,STR0017) //"Apagando o vinculo entre processos e grupos."
		oMeter:DefTtl(nTtlGrp + 1)
		Begin Sequence
			::cFunc := "EXCGRUPOSPROC"
			lRet := .F.
			Begin Transaction
				For nG := 1 To nTtlGrp
					IPR->(DbGoto(aGrupos[nG,3]))
					RecLock("IPR",.F.)
					IPR->(DbDelete())
					IPR->(MsUnLock())
					IPR->(DbCommit())
					oMeter:Inc()
				Next
				lRet := .T.
			End Transaction
		End Sequence
		If !lRet
			DisarmTransaction()
		Else
			::lAltVinculo := .T.
		Endif
		oMeter:Inc()
		RestArea(aArea)
		ErrorBlock(bErro)
		oMeter:Free()
	Endif
Return(lRet)
/**/
Method ExcProcsGrp(cGrp) Class BPMGrpProc
	Local oMeter
	Local lRet      := .F.
	Local nTtlProcs := 0
	Local nG        := 0
	Local bErro     := ErrorBlock({|e| Self:TrataErro(e)})
	Local aProcs    := {}
	Local aArea     := {}

	If !Empty(cGrp)
		aProcs    := ::RetProcsGrp(cGrp)
		nTtlProcs := Len(aProcs)
		aArea     := GetArea()
		oMeter    := BPMMeter():New(oMainWnd,1,STR0017)	//"Apagando o vinculo entre processos e grupos."
		oMeter:DefTtl(nTtlProcs + 1)
		Begin Sequence
			::cFunc := "EXCPROCGRUPOS"
			lRet := .F.
			Begin Transaction
				For nG := 1 To nTtlProcs
					IPR->(DbGoto(aProcs[nG,4]))
					RecLock("IPR",.F.)
					IPR->(DbDelete())
					IPR->(MsUnLock())
					IPR->(DbCommit())
					oMeter:Inc()
				Next
				lRet := .T.
			End Transaction
		End Sequence
		If !lRet
			DisarmTransaction()
		Else
			::lAltVinculo := .T.
		Endif
		oMeter:Inc()
		RestArea(aArea)
		ErrorBlock(bErro)
		oMeter:Free()
	Endif
Return(lRet)