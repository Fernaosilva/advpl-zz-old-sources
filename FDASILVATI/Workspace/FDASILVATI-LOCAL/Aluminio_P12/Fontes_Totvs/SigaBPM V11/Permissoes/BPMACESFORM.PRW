#INCLUDE "protheus.ch"
#INCLUDE "BPMACESFORM.CH"

#DEFINE PERM_COD   1
#DEFINE PERM_NOME  2
#DEFINE PERM_VALOR 3
#DEFINE PERM_VLANT 4
#DEFINE PERM_REG   5
#DEFINE PERM_TAM   5

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³BPMAcesFormºAutor  ³Marcello            ºFecha ³ 23/07/2007  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Classe para manutencao dos controles sobre os acessos dos    º±±
±±º          ³usuarios aos formularios                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ BPM - Permissoes                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Class BPMAcesForm
	Data aUsrs
	Data aGrps
	Data cForm
	Data cDesc
	Data cFunc
	Data cAliasTmp
	Data cArqTmp

	Method New(cForm) Constructor
	Method Free()
	Method CarrPerms(cForm)
	Method VerPermForm(cForm,cUsr)
	Method RetUsrsForm(cForm)
	Method RetFormsUsr(cUsr)
	Method RetFormsTmp(cUsr,cAlias)
	Method FechaTmp()
	Method RetNomeTmp()
	Method RetAliasTmp()
	Method RetGrpsForm(cForm)
	Method PermForms(cForm,lLeitura,lAtual)
	Method AltPermForm()
	Method IncPermForm(cForm,cUsr)
	Method DelPermForm(cForm,cUsr)
	Method ExclForm(cForm)
	Method AltBrwUsr(oBrw,lVlr)
	Method AltBrwGrp(oBrw,lVlr)
	Method TrataErro(e)
EndClass
/**/
Method New(cForm) Class BPMAcesForm
	Default cForm := ""
	
	::aUsrs     := {}
	::aGrps     := {}
	::cForm     := ""
	::cDesc     := ""
	::cAliasTmp := ""
	If !Empty(cForm)
		::CarrPerms(cForm)
	Endif
Return
/**/
Method Free() Class BPMAcesForm
	::aGrps   := Nil
	::aUsrs   := Nil
	::cForm   := Nil
	::cDesc   := Nil
	::FechaTmp()
Return
/**/
Method TrataErro(e) Class BPMAcesForm
	Local nErro := 0
	
	nErro := e:gencode
	If nErro > 0
		MsgStop(STR0001 + CRLF + AllTrim(Str(nErro)) + " - " + AllTrim(e:description),"BPM - " + ::cFunc)
		Break
	Endif
Return
/**/
Method VerPermForm(cForm,cUsr) Class BPMAcesForm
	Local cQuery    := ""
	Local cGrupos   := ""
	Local cAliasIPP := ""
	Local nG        := 0
	Local nOrdIPP   := 0
	Local aGrupos   := {}
	Local aArea     := {}
	Local lRet      := .F.
	
	Default cUsr    := __cUserID
	Default cForm   := ::cForm
	
	If !Empty(cUsr)
		If !Empty(cForm)
			nOrdIPP := IPP->(IndexOrd())
			IPP->(DbSetOrder(3))
			If IPP->(DbSeek(xFilial("IPP") + cForm))
				PswOrder(1)
				PswSeek(cUsr,.T.)
				aGrupos := PswRet(1)[1,10]
				cGrupos := ""
				If !Empty(aGrupos)
					cGrupos := "(
					For nG := 1 To Len(aGrupos)
						If nG > 1
							cGrupos += ","
						Endif
						cGrupos += "'" + aGrupos[nG] + "'"
					Next
					cGrupos += ")"
				Endif
				aArea  := GetArea()
				cQuery := "select R_E_C_N_O_ from " + RetSqlName("IPP")
				cQuery += " where IPP_FILIAL= '" + xFilial("IPP") + "'"
				cQuery += " and IPP_FORM = '" + cForm + "'"
				cQuery += " and (IPP_IDUSER = '" + cUsr + "'"
				If !Empty(cGrupos)
					cQuery += " or IPP_IDGRUP in " + cGrupos
				Endif
				cQuery += ")"
				cQuery += " and D_E_L_E_T_=''"
				cAliasIPP := GetNextAlias()
				cQuery := ChangeQuery(cQuery)
				dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasIPP,.F.,.T.)
				DbSelectArea(cAliasIPP)
				lRet := (cAliasIPP)->(!Eof())
				DbCloseArea()
				RestArea(aArea)
			Else
				lRet := .T.
			Endif
			IPP->(DbSetOrder(nOrdIPP))
		Endif
	Endif
Return(lRet)
/**/
Method RetFormsUsr(cUsr) Class BPMAcesForm
	Local cQuery    := ""
	Local cGrupos   := ""
	Local cAliasIPP := ""
	Local nG        := 0
	Local nPos      := 0
	Local nDel      := 0
	Local aArea     := {}
	Local aRet      := {}
	Local aIPB      := {}
	Local aGrupos   := {}
	
	Default cUsr := __cUserID
	
	cGrupos := ""
	PswOrder(1)
	PswSeek(cUsr,.T.)
	aGrupos := PswRet(1)[1,10]
	For nG := 1 To Len(aGrupos)
		If cGrupos <> ""
			cGrupos += ","
		Endif
		cGrupos += "'" + aGrupos[nG] + "'"
	Next
	If cGrupos <> ""
		cGrupos := "(" + cGrupos + ")"
	Endif
	aArea  := GetArea()
	/*
		Formularios com restricao de acesso
	*/
	cQuery := "select IPP_FORM from " + RetSqlName("IPP")
	cQuery += " where IPP_FILIAL= '" + xFilial("IPP") + "'"
	cQuery += " and (IPP_IDUSER = '" + cUsr + "'"
	If !Empty(cGrupos)
		cQuery += " or IPP_IDGRUP in " + cGrupos
	Endif
	cQuery += ")"
	cQuery += " and D_E_L_E_T_=''"
	cAliasIPP := GetNextAlias()
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasIPP,.F.,.T.)
	DbSelectArea(cAliasIPP)
	While !((cAliasIPP)->(Eof()))
		Aadd(aRet,(cAliasIPP)->IPP_FORM)
		(cAliasIPP)->(DbSkip())
	Enddo
	DbCloseArea()
	/*
		Formularios sem restricao
	*/
	cQuery := "select IPB_CODIGO from " + RetSqlName("IPB")
	cQuery += " where IPB_FILIAL= '" + xFilial("IPB") + "'"
	cQuery += " and D_E_L_E_T_=''"
	cAliasIPP := GetNextAlias()
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasIPP,.F.,.T.)
	DbSelectArea(cAliasIPP)
	While !((cAliasIPP)->(Eof()))
		Aadd(aIPB,(cAliasIPP)->IPB_CODIGO)
		(cAliasIPP)->(DbSkip())
	Enddo
	DbCloseArea()
	/**/
	aIPP := {}
	nDel := 0
	cQuery := "select distinct IPP_FORM from " + RetSqlName("IPP")
	cQuery += " where IPP_FILIAL= '" + xFilial("IPP") + "'"
	cQuery += " and D_E_L_E_T_=''"
	cAliasIPP := GetNextAlias()
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasIPP,.F.,.T.)
	DbSelectArea(cAliasIPP)
	While !((cAliasIPP)->(Eof()))
		nPos := Ascan(aIPB,{|form| form <> Nil .And. form == (cAliasIPP)->IPP_FORM})
		If nPos > 0
			Adel(aIPB,nPos)
			nDel++
		Endif
		(cAliasIPP)->(DbSkip())
	Enddo
	DbCloseArea()
	Asize(aIPB,Len(aIPB)-nDel)
	For nG := 1 To Len(aIPB)
		Aadd(aRet,aIPB[nG])
	Next
	aRet := Asort(aRet,,,{|x,y| x < y})
	RestArea(aArea)
Return(aClone(aRet))
/**/
Method RetFormsTmp(cUsr,cAlias) Class BPMAcesForm
	Local cQuery    := ""
	Local cGrupos   := ""
	Local cAliasIPP := ""
	Local nG        := 0
	Local nPos      := 0
	Local aArea     := {}
	Local aRet      := {}
	Local aGrupos   := {}
	Local aEstrTmp  := {}
	Local lRet      := .T.
	
	Default cUsr   := __cUserID
	Default cAlias := GetNextAlias()

	::FechaTmp()
	aArea  := GetArea()	
	::cAliasTmp := cAlias
	If Select(::cAliasTmp) > 0
		DbSelectArea(::cAliasTmp)
		DbCloseArea()
	Endif
	Aadd(aEstrTmp,{"IPP_FORM"  ,"C",TamSX3("IPP_FORM")[1]  ,0})
	Aadd(aEstrTmp,{"IPB_NOME"  ,"C",TamSX3("IPB_NOME")[1]  ,0})
	Aadd(aEstrTmp,{"IPB_DESCR" ,"C",TamSX3("IPB_DESCR")[1] ,0})
	::cArqTmp := Criatrab(aEstrTmp,.T.)
	dbUseArea(.T.,__LocalDriver,::cArqTmp,::cAliasTmp,.F.,.F.)
	DbCreateInd(::cArqTmp+OrdBagExt(),"IPP_FORM",{|| IPB_CODIGO})
	//
	cGrupos := ""
	PswOrder(1)
	PswSeek(cUsr,.T.)
	aGrupos := PswRet(1)[1,10]
	For nG := 1 To Len(aGrupos)
		If cGrupos <> ""
			cGrupos += ","
		Endif
		cGrupos += "'" + aGrupos[nG] + "'"
	Next
	If cGrupos <> ""
		cGrupos := "(" + cGrupos + ")"
	Endif
	cQuery := "select IPP_FORM,IPB_NOME,IPB_DESCR from " + RetSqlName("IPP") + " IPP , " + RetSqlName("IPB") + " IPB"
	cQuery += " where IPP_FILIAL= '" + xFilial("IPP") + "'"
	cQuery += " and (IPP_IDUSER = '" + cUsr + "'"
	If !Empty(cGrupos)
		cQuery += " or IPP_IDGRUP in " + cGrupos
	Endif
	cQuery += ")"
	cQuery += " and IPP.D_E_L_E_T_=''"
	cQuery += " and IPB_CODIGO = IPP_FORM"
	cQuery += " and IPB.D_E_L_E_T_=''"
	cAliasIPP := GetNextAlias()
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasIPP,.F.,.T.)
	DbSelectArea(cAliasIPP)
	While !((cAliasIPP)->(Eof()))
		RecLock(::cAliasTmp,.T.)
		Replace (::cAliasTmp)->IPP_FORM		With (cAliasIPP)->IPP_FORM
		Replace (::cAliasTmp)->IPB_NOME		With (cAliasIPP)->IPB_NOME
		Replace (::cAliasTmp)->IPB_DESCR	With (cAliasIPP)->IPB_DESCR
		(::cAliasTmp)->(MsUnLock())
		(cAliasIPP)->(DbSkip())
	Enddo
	DbSelectArea(cAliasIPP)
	DbCloseArea() 
	(::cAliasTmp)->(DbCommit())
	(::cAliasTmp)->(DbGoTop())
	RestArea(aArea)
Return(lRet)
/**/
Method FechaTmp() Class BPMAcesForm
	If !Empty(::cAliasTmp) .And. Select(::cAliasTmp) > 0
		DbSelectArea(::cAliasTmp)
		DbCloseArea()
		FErase(::cArqTmp+OrdBagExt())
		FErase(::cArqTmp+GetDBExtension())
	Endif
	::cAliasTmp := ""
	::cArqTmp   := ""
Return
/**/
Method RetNomeTmp() Class BPMAcesForm
	Local cRet := ""
	
	If Select(::cAliasTmp) > 0
		cRet := AllTrim(::cArqTmp)
	Endif
Return(cRet)
/**/
Method RetAliasTmp() Class BPMAcesForm
	Local cRet := ""
	
	If Select(::cAliasTmp) > 0
		cRet := AllTrim(::cAliasTmp)
	Endif
Return(cRet)
/**/
Method RetUsrsForm(cForm) Class BPMAcesForm
	Local cQuery    := ""
	Local cGrupos   := ""
	Local cAliasIPP := ""
	Local nG        := 0
	Local nH        := 0
	Local nPos      := 0
	Local aUsrs     := 0
	Local nOrdIPP   := 0
	Local aGrupos   := {}
	Local aArea     := {}
	Local aRet      := {}
	
	Default cForm   := ::cForm
	
	If !Empty(cForm)
		aUsrs := AllUsers()
		nOrdIPP := IPP->(IndexOrd())
		IPP->(DbSetOrder(3))
		If IPP->(DbSeek(xFilial("IPP") + cForm))
			cGrupos := ""
			aGrupos := {}
			For nG := 1 To Len(aUsrs)
				For nH := 1 To Len(aUsrs[nG,1,10])
					If cGrupos <> ""
						cGrupos += ","
					Endif
					cGrupos += "'" + aUsrs[nG,1,10,nH] + "'"
					/**/
					nPos := Ascan(aGrupos,{|grp| grp[1] == aUsrs[nG,1,10,nH]})
					If nPos == 0
						Aadd(aGrupos,{aUsrs[nG,1,10,nH],{},.F.})
						nPos := Len(aGrupos)
					Endif
					Aadd(aGrupos[nPos,2],aUsrs[nG,1,1])
				Next
			Next
			If cGrupos <> ""
				cGrupos := "(" + cGrupos + ")"
			Endif
			aArea  := GetArea()
			cQuery := "select IPP_IDUSER,IPP_IDGRUP from " + RetSqlName("IPP")
			cQuery += " where IPP_FILIAL= '" + xFilial("IPP") + "'"
			cQuery += " and IPP_FORM = '" + cForm + "'"
			If !Empty(cGrupos)
				cQuery += " and (IPP_IDUSER <> '' or IPP_IDGRUP in " + cGrupos + ")"
			Endif
			cQuery += " and D_E_L_E_T_=''"
			cQuery += " order by IPP_IDGRUP,IPP_IDUSER"			//nessa ordem os usuarios estao no "inicio da fila"
			cAliasIPP := GetNextAlias()
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasIPP,.F.,.T.)
			DbSelectArea(cAliasIPP)
			//leio primeiramente os usuarios
			While !((cAliasIPP)->(Eof())) .And. !Empty((cAliasIPP)->IPP_IDUSER)
				Aadd(aRet,{(cAliasIPP)->IPP_IDUSER,""})
				(cAliasIPP)->(DbSkip())
			Enddo
			//tratamento para os grupos
			While !((cAliasIPP)->(Eof()))
				nPos := Ascan(aGrupos,{|grp| grp[1] == (cAliasIPP)->IPP_IDGRUP})
				If nPos > 0
					aGrupos[nPos,3] := .T.
				Endif
				(cAliasIPP)->(DbSkip())
			Enddo
			DbCloseArea()
			RestArea(aArea)
			For nG := 1 To Len(aGrupos)
				If aGrupos[nG,3]
					For nH := 1 To Len(aGrupos[nG,2])
						nPos := Ascan(aRet,{|usr| usr[1] == aGrupos[nG,2,nH]})
						If nPos == 0
							Aadd(aRet,{aGrupos[nG,2,nH],aGrupos[nG,1]})
						Endif
					Next
				Endif
			Next
		Else
			For nG := 1 To Len(aUsrs)
				Aadd(aRet,{aUsrs[nG,1,1],""})
			Next
		Endif
		aRet := Asort(aRet,,,{|x,y| x[1] < y[1]})
	Endif
Return(aClone(aRet))
/**/
Method CarrPerms(cForm) Class BPMAcesForm
	Local cQuery    := ""
	Local cAliasIPP := ""
	Local nG        := 0
	Local nPos      := 0
	Local lRet      := .F.
	Local aTemp  := {}
	
	Default cForm := ""

	If !Empty(cForm)
		If Empty(::aUsrs)
			aTemp := AllUsers()
			For nG := 1 To Len(aTemp)
				Aadd(::aUsrs,Array(PERM_TAM))
				::aUsrs[nG,PERM_COD]   := aTemp[nG,1,1]
				::aUsrs[nG,PERM_NOME]  := aTemp[nG,1,2]
				::aUsrs[nG,PERM_VALOR] := .F.
				::aUsrs[nG,PERM_VLANT] := .F.
				::aUsrs[nG,PERM_REG]   := 0
			Next
		Endif
		If Empty(::aGrps)
			aTemp := AllGroups()
			For nG := 1 To Len(aTemp)
				Aadd(::aGrps,Array(PERM_TAM))
				::aGrps[nG,PERM_COD]   := aTemp[nG,1,1]
				::aGrps[nG,PERM_NOME]  := aTemp[nG,1,2]
				::aGrps[nG,PERM_VALOR] := .F.
				::aGrps[nG,PERM_VLANT] := .F.
				::aGrps[nG,PERM_REG]   := 0
			Next
		Endif
		For nG := 1 To Len(::aUsrs)
			::aUsrs[nG,PERM_VALOR] := .F.
			::aUsrs[nG,PERM_VLANT] := .F.
			::aUsrs[nG,PERM_REG]   := 0
		Next
		For nG := 1 To Len(::aGrps)
			::aGrps[nG,PERM_VALOR] := .F.
			::aGrps[nG,PERM_VLANT] := .F.
			::aGrps[nG,PERM_REG]   := 0
		Next
		aArea := GetArea()
		::cForm := cForm
		IPB->(DbSetOrder(1))
		IPB->(DbSeek(xFilial("IPB")+cForm))
		::cDesc := AllTrim(IPB->IPB_NOME)
		cQuery := "select IPP_IDUSER,IPP_IDGRUP,IPP.R_E_C_N_O_ from " + RetSqlName("IPP") + " IPP"
		cQuery += " where IPP_FILIAL = '" + xFilial("IPP") + "'"
		cQuery += " and IPP_FORM = '" + cForm + "'"
		cQuery += " and IPP.D_E_L_E_T_ = ''"
		cAliasIPP := GetNextAlias()
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasIPP,.F.,.T.)
		DbSelectArea(cAliasIPP)
		While (cAliasIPP)->(!Eof())
			If !Empty((cAliasIPP)->IPP_IDUSER)
				nPos := Ascan(::aUsrs,{|usr| usr[PERM_COD] == (cAliasIPP)->IPP_IDUSER})
				If nPos > 0
					::aUsrs[nPos,PERM_VALOR] := .T.
					::aUsrs[nPos,PERM_VLANT] := .T.
					::aUsrs[nPos,PERM_REG] := (cAliasIPP)->R_E_C_N_O_
				Endif
			Endif
			If !Empty((cAliasIPP)->IPP_IDGRUP)
				nPos := Ascan(::aGrps,{|grp| grp[PERM_COD] == (cAliasIPP)->IPP_IDGRUP})
				If nPos > 0
					::aGrps[nPos,PERM_VALOR] := .T.
					::aGrps[nPos,PERM_VLANT] := .T.
					::aGrps[nPos,PERM_REG  ] := (cAliasIPP)->R_E_C_N_O_
				Endif
			Endif
			(cAliasIPP)->(DbSkip())
		Enddo
		RestArea(aArea)
		lRet := .T.
	Endif
Return lRet
/**/
Method PermForms(cForm,lLeitura,lAtual) Class BPMAcesForm
	Local oDlg
	Local oBrwUsr
	Local oBrwGrp
	Local oSplt
	Local oPnlUsr
	Local oPnlGrp
	Local oPnlTUsr
	Local oPnlTGrp
	Local oFtArial8B
	Local oChk
	Local oNChk
	Local oBtnCan
	Local oBtnOk
	Local oBarBtn
	Local oBarBtnUsr
	Local oBarBtnGrp
	Local oBtnTUsr
	Local oBtnNUsr
	Local oBtnTGrp
	Local oBtnNGrp
	Local oPnl1
	Local oPnl2
	Local oPnl3
	Local oPnl4
	Local lRet := .F.
	Local aGrp := {}
	Local aUsr := {}
	
	Default cForm    := ""
	Default lAtual   := .T.
	Default lLeitura := .T.
	
	If !Empty(cForm)
		::CarrPerms(cForm)
	Endif
	If !Empty(::cForm)
		oFtArial8B := TFont():New("Arial",,,,.T.,,,8,.F.,,,,,,,)
		oChk       := LoadBitmap(GetResources(),"wfchk")
		oNChk      := LoadBitmap(GetResources(),"wfunchk")
		If !lLeitura .And. lAtual
			aGrp       := Aclone(::aGrps)
			aUsr       := Aclone(::aUsrs)
		Endif
		lRet       := .F.
		oDlg := TDialog():New(0,0,400,300,STR0002 + ::cDesc,,,,,,,,,.T.,,,,600,300)	//"BPM - Permissões a " 
			oSplt := tSplitter():New(0,0,oDlg,100,100,0)
				oSplt:Align := CONTROL_ALIGN_ALLCLIENT
				oPnlUsr := TPanel():New(0,0,,oSplt,,,,,RGB(221,221,221),5,5,.F.,.F.)
					oPnlUsr:Align := CONTROL_ALIGN_LEFT
					oPnlUsr:nWidth := 270
					oPnlTUsr := TPanel():New(02,02,STR0003,oPnlUsr,oFtArial8B,.T.,,RGB(95,95,95),RGB(175,175,175),10,10,.T.,.F.)	//"Usuários"
						oPnlTUsr:Align := CONTROL_ALIGN_TOP
						oPnlTUsr:nHeight := 20
					oBrwUsr := TWBrowse():New(0,0,100,100,{||},{" ",STR0004,STR0005},,oPnlUsr,,,,,,,,,,,,,,.T.,,,,.T.,)	//"Código","Nome"
						oBrwUsr:Align := CONTROL_ALIGN_ALLCLIENT
						oBrwUsr:lAutoEdit := .F.
						oBrwUsr:lReadOnly := .F.
						oBrwUsr:SetArray(::aUsrs)
						If !lLeitura
							oBrwUsr:bLDblClick := {|| ::aUsrs[oBrwUsr:nAt,PERM_VALOR] := !::aUsrs[oBrwUsr:nAt,PERM_VALOR]}
						Endif
						oBrwUsr:bLine := {|| {If(::aUsrs[oBrwUsr:nAt,PERM_VALOR],oChk,oNChk),::aUsrs[oBrwUsr:nAt,PERM_COD],::aUsrs[oBrwUsr:nAt,PERM_NOME]}}
					If !lLeitura .And. lAtual
							oPnl1 := TPanel():New(01,01,,oPnlTUsr,,,,,RGB(175,175,175),5,5,.F.,.F.)
								oPnl1:Align   := CONTROL_ALIGN_LEFT
								oPnl1:nWidth  := 2
							oBtnNUsr := TBtnBmp2():New(01,01,20,10,"wfunchk","wfunchk",,,{|| ::AltBrwUsr(oBrwUsr,.F.)},oPnlTUsr,STR0006,,,)	//"Desmarca todos os usuários"
								oBtnNUsr:Align   := CONTROL_ALIGN_LEFT
								oBtnNUsr:nWidth  := 15
							oPnl2 := TPanel():New(01,01,,oPnlTUsr,,,,,RGB(175,175,175),5,5,.F.,.F.)
								oPnl2:Align   := CONTROL_ALIGN_LEFT
								oPnl2:nWidth  := 2
							oBtnTUsr := TBtnBmp2():New(01,01,20,10,"wfchk","wfchk",,,{|| ::AltBrwUsr(oBrwUsr,.T.)},oPnlTUsr,STR0007,,,)	//"Marca todos os usuários"
								oBtnTUsr:Align   := CONTROL_ALIGN_LEFT
								oBtnTUsr:nWidth  := 15
					Endif
				oPnlGrp := TPanel():New(0,0,,oSplt,,,,,RGB(221,221,221),5,5,.F.,.F.)
					oPnlGrp:Align := CONTROL_ALIGN_RIGHT
					oPnlGrp:nWidth := 270
					oPnlTGrp := TPanel():New(02,02,STR0010,oPnlGrp,oFtArial8B,.T.,,RGB(95,95,95),RGB(175,175,175),10,10,.T.,.F.)	//"Grupos"
						oPnlTGrp:Align := CONTROL_ALIGN_TOP
						oPnlTGrp:nHeight := 20
					oBrwGrp := TWBrowse():New(0,0,100,100,{||},{" ",STR0004,STR0005},,oPnlGrp,,,,,,,,,,,,,,.T.,,,,.T.,)	//"Código","Nome"
						oBrwGrp:Align := CONTROL_ALIGN_ALLCLIENT
						oBrwGrp:lAutoEdit := .F.
						oBrwGrp:lReadOnly := .F.
						oBrwGrp:SetArray(::aGrps)
						If !lLeitura
							oBrwGrp:bLDblClick := {|| ::aGrps[oBrwGrp:nAt,PERM_VALOR] := !::aGrps[oBrwGrp:nAt,PERM_VALOR]}
						Endif
						oBrwGrp:bLine := {|| {If(::aGrps[oBrwGrp:nAt,PERM_VALOR],oChk,oNChk),::aGrps[oBrwGrp:nAt,PERM_COD],::aGrps[oBrwGrp:nAt,PERM_NOME]}}
					If !lLeitura .And. lAtual
							oPnl3 := TPanel():New(01,01,,oPnlTGrp,,,,,RGB(175,175,175),5,15,.F.,.F.)
								oPnl3:Align := CONTROL_ALIGN_LEFT
								oPnl3:nWidth  := 2
							oBtnNGrp := TBtnBmp2():New(01,01,20,10,"wfunchk","wfunchk",,,{||  ::AltBrwGrp(oBrwGrp,.F.)},oPnlTGrp,STR0011,,,)	//"Desmarca todos os grupos"
								oBtnNGrp:Align := CONTROL_ALIGN_LEFT
								oBtnNGrp:nWidth  := 15
							oPnl4 := TPanel():New(01,01,,oPnlTGrp,,,,,RGB(175,175,175),5,15,.F.,.F.)
								oPnl4:Align := CONTROL_ALIGN_LEFT
								oPnl4:nWidth  := 2
							oBtnTGrp := TBtnBmp2():New(01,01,20,10,"wfchk","wfchk",,,{||  ::AltBrwGrp(oBrwGrp,.T.)},oPnlTGrp,STR0012,,,)		//"Marca todos os grupos"
								oBtnTGrp:Align  := CONTROL_ALIGN_LEFT
								oBtnTGrp:nWidth := 15
					Endif
			oBarBtn := TPanel():New(01,01,,oDlg,,,,,RGB(221,221,221),5,15,.F.,.F.)
				oBarBtn:Align := CONTROL_ALIGN_BOTTOM
				oBarBtn:nHeight := 25
				oBtnCan:= TButton():New(03,02,STR0008,oBarBtn,{||lRet := .F.,oDlg:End()},30,08,,,,.T.,,,,,,)	//"Fechar"
				If !lLeitura .And. lAtual
					oBtnOK := TButton():New(03,37,STR0009,oBarBtn,{||lRet := .T.,::AltPermForm(),oDlg:End()},30,08,,,,.T.,,,,,,)	//"Atualizar"
				Endif
		oDlg:Activate(,,,.T.)
		If !lLeitura .And. lAtual
			If !lRet
				::aGrps := Aclone(aGrp)
				::aUsrs := Aclone(aUsr)
			Endif
		Endif
	Endif
Return(lRet)
/**/
Method AltBrwUsr(oBrw,lVlr) Class BPMAcesForm
	Local nG
	
	Default lVlr := .T.
	
	For nG := 1 To Len(::aUsrs)
		::aUsrs[nG,PERM_VALOR] := lVlr
	Next
	oBrw:Refresh()
Return(.T.)
/**/
Method AltBrwGrp(oBrw,lVlr) Class BPMAcesForm
	Local nG
	
	Default lVlr := .T.
	
	For nG := 1 To Len(::aGrps)
		::aGrps[nG,PERM_VALOR] := lVlr
	Next
	oBrw:Refresh()
Return(.T.)
/**/
Method AltPermForm() Class BPMAcesForm
	Local cFilIPP := ""
	Local nH      := 0
	Local lRet    := .F.
	Local aArea   := GetArea()
	Local bErro   := {|| }

	bErro := ErrorBlock({|e| ::TrataErro(e)})
	::cFunc := "ALTPERMFORM"
	Begin Sequence	
		cFilIPP := xFilial("IPP")
		For nH := 1 To Len(::aUsrs)
			If ::aUsrs[nH,PERM_VALOR]
				If !::aUsrs[nH,PERM_VLANT]
					IPP->(RecLock("IPP",.T.))
					Replace IPP->IPP_FILIAL		With cFilIPP
					Replace IPP->IPP_IDUSER		With ::aUsrs[nH,PERM_COD]
					Replace IPP->IPP_FORM		With ::cForm
					IPP->(MsUnLock())
					::aUsrs[nH,PERM_REG] := IPP->(Recno())
				Endif
			Else
				If ::aUsrs[nH,PERM_REG] > 0
					IPP->(DbGoto(::aUsrs[nH,PERM_REG]))
					RecLock("IPP",.F.)
					IPP->(DbDelete())
					IPP->(MsUnLock())
					::aUsrs[nH,PERM_REG] := 0
				Endif
			Endif
			::aUsrs[nH,PERM_VLANT] := ::aUsrs[nH,PERM_VALOR]
		Next
		/**/
		For nH := 1 To Len(::aGrps)
			If ::aGrps[nH,PERM_VALOR]
				If !::aGrps[nH,PERM_VLANT]
					IPP->(RecLock("IPP",.T.))
					Replace IPP->IPP_FILIAL		With cFilIPP
					Replace IPP->IPP_IDGRUP		With ::aGrps[nH,PERM_COD]
					Replace IPP->IPP_FORM		With ::cForm
					IPP->(MsUnLock())
					::aGrps[nH,PERM_REG] := IPP->(Recno())
				Endif
			Else
				If ::aGrps[nH,PERM_REG] > 0
					IPP->(DbGoto(::aGrps[nH,PERM_REG]))
					RecLock("IPP",.F.)
					IPP->(DbDelete())
					IPP->(MsUnLock())
					::aGrps[nH,PERM_REG] := 0
				Endif
			Endif
			::aGrps[nH,PERM_VLANT] := ::aGrps[nH,PERM_VALOR]
		Next
		IPP->(MsUnLock())
		IPP->(DbCOmmit())
	End Sequence
	ErrorBlock(bErro)
	RestArea(aArea)
Return lRet
/**/
Method IncPermForm(cForm,cUsr) Class BPMAcesForm
	Local cFilIPP := ""
	Local nPos    := 0
	Local nReg    := 0
	Local lRet    := .F.
	Local aIPP    := {}
	Local aArea   := {}
	Local bErro   := {|| }
	
	Default cForm   := ::cForm
	Default cUsr    := __cUserID

	aArea := GetArea()
	DbSelectArea("IPP")
	aIPP := GetArea()
	lRet := .F.
	bErro := ErrorBlock({|e| ::TrataErro(e)})
	::cFunc := "INCPERMFORM"
	Begin Sequence
		cFilIPP := xFilial("IPP")
		IPP->(DbSetOrder(1))
		If IPP->(DbSeek(cFilIPP + cUsr + cForm))
			lRet := .T.
		Else
			If RecLock("IPP",.T.)
				Replace IPP->IPP_FILIAL		With cFilIPP
				Replace IPP->IPP_IDUSER		With cUsr
				Replace IPP->IPP_FORM		With cForm
				IPP->(MsUnLock())
				IPP->(DbCommit())
				nReg := IPP->(Recno())
				If cForm == ::cForm
					nPos := Ascan(::aUsrs,{|usr| usr[PERM_COD] == cUsr})
					If nPos > 0
						::aUsrs[nPos,PERM_VALOR] := .T.
						::aUsrs[nPos,PERM_REG]   := nReg
					Endif
				Endif
				lRet := .T.
			Endif
		Endif
	End Sequence
	ErrorBlock(bErro)
	RestArea(aIPP)
	RestArea(aArea)
Return(lRet)
/**/
Method DelPermForm(cForm,cUsr) Class BPMAcesForm
	Local lRet    := .F.
	Local aIPP    := {}
	Local aArea   := {}
	Local bErro   := {|| }
	
	Default cForm   := ::cForm
	Default cUsr    := __cUserID

	aArea := GetArea()
	DbSelectArea("IPP")
	aIPP := GetArea()
	lRet := .F.
	bErro := ErrorBlock({|e| ::TrataErro(e)})
	::cFunc := "DELPERMFORM"
	Begin Sequence
		IPP->(DbSetOrder(1))
		If IPP->(DbSeek(xFilial("IPP") + cUsr + cForm))
			If RecLock("IPP",.F.)
				IPP->(DbDelete())
				IPP->(MsUnLock())
				IPP->(DbCommit())
				If cForm == ::cForm
					nPos := Ascan(::aUsrs,{|usr| usr[PERM_COD] == cUsr})
					If nPos > 0
						::aUsrs[nPos,PERM_VALOR] := .F.
						::aUsrs[nPos,PERM_REG]   := 0
					Endif
				Endif
				lRet := .T.
			Endif
		Else
			lRet := .T.
		Endif
	End Sequence
	ErrorBlock(bErro)
	RestArea(aIPP)
	RestArea(aArea)
Return(lRet)
/**/
Method ExclForm(cForm) Class BPMAcesForm
	Local cFilIPP := ""
	Local nIdxIPP := 0
	Local lRet    := .F.
	Local aArea   := {}
	Local bErro   := {|| }
	
	Default cForm := ::cForm

	aArea := GetArea()
	DbSelectArea("IPP")
	lRet := .F.
	bErro := ErrorBlock({|e| ::TrataErro(e)})
	::cFunc := "EXCLFORM"
	cFilIPP := xFilial("IPP")
	nIdxIPP := IPP->(IndexOrd())
	IPP->(DbSetOrder(3))
	lRet := .F.
	Begin Sequence
		Begin Transaction
			IPP->(DbSeek(cFilIPP + cForm))
			While IPP->IPP_FILIAL == cFilIPP .And. IPP->IPP_FORM == cForm
				RecLock("IPP",.F.)
				IPP->(DbDelete())
				IPP->(DbSkip())
			Enddo
			IPP->(MsUnLock())
			IPP->(DbCommit())
			lRet := .T.
		End Transaction
	End Sequence
	ErrorBlock(bErro)
	If !lRet
		DisarmTransaction()
	Endif
	IPP->(DbSetOrder(nIdxIPP))
	RestArea(aArea)
Return(lRet)