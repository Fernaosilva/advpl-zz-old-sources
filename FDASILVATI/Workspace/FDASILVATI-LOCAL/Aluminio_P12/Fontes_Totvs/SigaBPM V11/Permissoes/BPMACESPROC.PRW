#INCLUDE "protheus.ch"
#INCLUDE "BPMACESPROC.CH"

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
±±ºPrograma  ³BPMACESPROCºAutor  ³Marcello            ºFecha ³ 23/07/2007  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Classe para manutencao dos controles sobre os acessos dos    º±±
±±º          ³usuarios aos fluxos de processos                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ BPM - Permissoes                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Class BPMAcesProc
	Data aUsrs
	Data aGrps
	Data cProc
	Data cVrProc
	Data cDesc
	Data cFunc
	Data cAliasTmp
	Data cArqTmp

	Method New(cProc,cVrProc) Constructor
	Method Free()
	Method CarrPerms(cProc,cVrProc)
	Method VerPermProc(cProc,cVrProc,cUsr)
	Method RetUsrsProc(cProc,cVrProc)
	Method RetProcsUsr(cUsr)
	Method RetProcsTmp(cUsr,cAlias)
	Method FechaTmp()
	Method RetNomeTmp()
	Method RetAliasTmp()
	Method RetGrpsProc(cProc,cVrProc)
	Method PermProcs(cProc,cVrProc,lLeitura,lAtual)
	Method AltPermProc()
	Method IncPermProc(cProc,cVrProc,cUsr)
	Method DelPermProc(cProc,cVrProc,cUsr)
	Method ExclProc(cProc,cVrProc)
	Method AltBrwUsr(oBrw,lVlr)
	Method AltBrwGrp(oBrw,lVlr)
	Method TrataErro(e)
EndClass
/**/
Method New(cProc,cVrProc) Class BPMAcesProc
	Default cProc    := ""
	Default cVrProc := ""
	
	::aUsrs     := {}
	::aGrps     := {}
	::cProc     := ""
	::cVrProc   := ""
	::cDesc     := ""
	::cAliasTmp := ""
	If !Empty(cProc) .And. !Empty(cVrProc)
		::CarrPerms(cProc,cVrProc)
	Endif
Return
/**/
Method Free() Class BPMAcesProc
	::aGrps   := Nil
	::aUsrs   := Nil
	::cProc   := Nil
	::cVrProc := Nil
	::cDesc   := Nil
	::FechaTmp()
Return
/**/
Method TrataErro(e) Class BPMAcesProc
	Local nErro := 0
	
	nErro := e:gencode
	If nErro > 0
		MsgStop(STR0001 + CRLF + AllTrim(Str(nErro)) + " - " + AllTrim(e:description),"BPM - " + ::cFunc) //"Ocorreu um erro durante a alteração do arquivo de permissões a processos: "
		Break
	Endif
Return
/**/
Method VerPermProc(cProc,cVrProc,cUsr) Class BPMAcesProc
	Local cQuery    := ""
	Local cGrupos   := ""
	Local cAliasIPO := ""
	Local nG        := 0
	Local aGrupos   := {}
	Local aArea     := {}
	Local lRet      := .F.
	
	Default cUsr    := __cUserID
	Default cProc   := ::cProc
	Default cVrProc := ::cVrProc
	
	If !Empty(cUsr)
		If !Empty(cProc) .And. !Empty(cVrProc)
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
			cQuery := "select R_E_C_N_O_ from " + RetSqlName("IPO")
			cQuery += " where IPO_FILIAL= '" + xFilial("IPO") + "'"
			cQuery += " and IPO_PROC = '" + cProc + "'"
			cQuery += " and IPO_VRPROC = '" + cVrProc + "'"
			cQuery += " and (IPO_IDUSER = '" + cUsr + "'"
			If !Empty(cGrupos)
				cQuery += " or IPO_IDGRUP in " + cGrupos
			Endif
			cQuery += ")"
			cQuery += " and D_E_L_E_T_=''"
			cAliasIPO := GetNextAlias()
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasIPO,.F.,.T.)
			DbSelectArea(cAliasIPO)
			lRet := (cAliasIPO)->(!Eof())
			DbCloseArea()
			RestArea(aArea)
		Endif
	Endif
Return(lRet)
/**/
Method RetProcsUsr(cUsr) Class BPMAcesProc
	Local cQuery    := ""
	Local cGrupos   := ""
	Local cAliasIPO := ""
	Local nG        := 0
	Local nPos      := 0
	Local nDel      := 0
	Local aArea     := {}
	Local aRet      := {}
	Local aIP4      := {}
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
	cQuery := "select IPO_PROC,IPO_VRPROC,IP4_NOME,IP4.R_E_C_N_O_ from " + RetSqlName("IPO") + " IPO, " + RetSqlName("IP4") + " IP4"
	cQuery += " where IPO_FILIAL = '" + xFilial("IPO") + "'"
	cQuery += " and (IPO_IDUSER = '" + cUsr + "'"
	If !Empty(cGrupos)
		cQuery += " or IPO_IDGRUP in " + cGrupos
	Endif
	cQuery += ")"
	cQuery += " and IP4_FILIAL = '" + xFilial("IP4") + "'"
	cQuery += " and IP4_PROC = IPO_PROC"
	cQuery += " and IP4_VRPROC = IPO_VRPROC" 
	cQuery += " and IPO.D_E_L_E_T_=''"
	cQuery += " and IP4.D_E_L_E_T_=''"
	cAliasIPO := GetNextAlias()
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasIPO,.F.,.T.)
	DbSelectArea(cAliasIPO)
	While !((cAliasIPO)->(Eof()))
		nPos := Ascan(aRet,{|proces| proces <> Nil .And. (proces[1] == (cAliasIPO)->IPO_PROC .And. proces[2] == (cAliasIPO)->IPO_VRPROC)})
		If nPos == 0
			Aadd(aRet,{(cAliasIPO)->IPO_PROC,(cAliasIPO)->IPO_VRPROC,(cAliasIPO)->IP4_NOME,(cAliasIPO)->R_E_C_N_O_})
		Endif
		(cAliasIPO)->(DbSkip())
	Enddo
	DbCloseArea()
	/*
		Processos sem restricao
	*/
	cQuery := "select IP4_PROC,IP4_VRPROC,IP4_NOME,R_E_C_N_O_ from " + RetSqlName("IP4")
	cQuery += " where IP4_FILIAL= '" + xFilial("IPA") + "'"
	cQuery += " and D_E_L_E_T_=''"
	cAliasIPO := GetNextAlias()
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasIPO,.F.,.T.)
	DbSelectArea(cAliasIPO)
	While !((cAliasIPO)->(Eof()))
		Aadd(aIP4,{(cAliasIPO)->IP4_PROC,(cAliasIPO)->IP4_VRPROC,(cAliasIPO)->IP4_NOME,(cAliasIPO)->R_E_C_N_O_})
		(cAliasIPO)->(DbSkip())
	Enddo
	DbCloseArea()
	/**/
	cQuery := "select distinct IPO_PROC,IPO_VRPROC from " + RetSqlName("IPO")
	cQuery += " where IPO_FILIAL= '" + xFilial("IPO") + "'"
	cQuery += " and D_E_L_E_T_=''"
	cAliasIPO := GetNextAlias()
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasIPO,.F.,.T.)
	DbSelectArea(cAliasIPO)
	While !((cAliasIPO)->(Eof()))
		nPos := Ascan(aIP4,{|proces| proces <> Nil .And. (proces[1] == (cAliasIPO)->IPO_PROC .And. proces[2] == (cAliasIPO)->IPO_VRPROC)})
		If nPos <> 0
			nDel++
			Adel(aIP4,nPos)
		Endif
		(cAliasIPO)->(DbSkip())
	Enddo
	DbCloseArea()
	Asize(aIP4,Len(aIP4)-nDel)
	For nG := 1 To Len(aIP4)
		Aadd(aRet,{aIP4[nG,1],aIP4[nG,2],aIP4[nG,3],aIP4[nG,4]})
	Next
	RestArea(aArea)
	aRet := Asort(aRet,,,{|x,y| x[1] < y[1]})
Return(aClone(aRet))
/**/
Method RetProcsTmp(cUsr,cAlias) Class BPMAcesProc
	Local cQuery    := ""
	Local cGrupos   := ""
	Local cAliasIPO := ""
	Local nG        := 0
	Local nPos      := 0
	Local aArea     := {}
	Local aRet      := {}
	Local aGrupos   := {}
	Local aProcs    := {}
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
	Aadd(aEstrTmp,{"IP4_PROC"  ,"C",TamSX3("IP4_PROC")[1]  ,0})
	Aadd(aEstrTmp,{"IP4_VRPROC","C",TamSX3("IP4_VRPROC")[1],0})
	Aadd(aEstrTmp,{"IP4_NOME"  ,"C",TamSX3("IP4_NOME")[1]  ,0})
	Aadd(aEstrTmp,{"IP4_DESCR" ,"C",TamSX3("IP4_DESCR")[1] ,0})
	::cArqTmp := Criatrab(aEstrTmp,.T.)
	dbUseArea(.T.,__LocalDriver,::cArqTmp,::cAliasTmp,.F.,.F.)
	DbCreateInd(::cArqTmp+OrdBagExt(),"IP4_PROC+IP4_VRPROC",{|| IP4_PROC+IP4_VRPROC})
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
	cQuery := "select IPO_PROC,IPO_VRPROC,IP4_NOME,IP4_DESCR from " + RetSqlName("IPO") + " IPO , " + RetSqlName("IP4") + " IP4"
	cQuery += " where IPO_FILIAL= '" + xFilial("IPO") + "'"
	cQuery += " and (IPO_IDUSER = '" + cUsr + "'"
	If !Empty(cGrupos)
		cQuery += " or IPO_IDGRUP in " + cGrupos
	Endif
	cQuery += ")"
	cQuery += " and IPO.D_E_L_E_T_=''"
	cQuery += " and IP4_PROC = IPO_PROC"
	cQuery += " and IP4_VRPROC = IPO_VRPROC"
	cQuery += " and IP4.D_E_L_E_T_=''"
	cAliasIPO := GetNextAlias()
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasIPO,.F.,.T.)
	DbSelectArea(cAliasIPO)
	While !((cAliasIPO)->(Eof()))
		nPos := Ascan(aProcs,{|proces| proces <> Nil .And. (proces[1] == (cAliasIPO)->IPO_PROC .And. proces[2] == (cAliasIPO)->IPO_VRPROC)})
		If nPos == 0
			Aadd(aProcs,{(cAliasIPO)->IPO_PROC,(cAliasIPO)->IPO_VRPROC})
			RecLock(::cAliasTmp,.T.)
			Replace (::cAliasTmp)->IP4_PROC		With (cAliasIPO)->IPO_PROC
			Replace (::cAliasTmp)->IP4_VRPROC	With (cAliasIPO)->IPO_VRPROC
			Replace (::cAliasTmp)->IP4_NOME		With (cAliasIPO)->IP4_NOME
			Replace (::cAliasTmp)->IP4_DESCR	With (cAliasIPO)->IP4_DESCR
			(::cAliasTmp)->(MsUnLock())
		Endif
		(cAliasIPO)->(DbSkip())
	Enddo
	DbSelectArea(cAliasIPO)
	DbCloseArea() 
	(::cAliasTmp)->(DbCommit())
	(::cAliasTmp)->(DbGoTop())
	RestArea(aArea)
Return(lRet)
/**/
Method FechaTmp() Class BPMAcesProc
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
Method RetNomeTmp() Class BPMAcesProc
	Local cRet := ""
	
	If Select(::cAliasTmp) > 0
		cRet := AllTrim(::cArqTmp)
	Endif
Return(cRet)
/**/
Method RetAliasTmp() Class BPMAcesProc
	Local cRet := ""
	
	If Select(::cAliasTmp) > 0
		cRet := AllTrim(::cAliasTmp)
	Endif
Return(cRet)
/**/
Method RetUsrsProc(cProc,cVrProc) Class BPMAcesProc
	Local cQuery    := ""
	Local cGrupos   := ""
	Local cAliasIPO := ""
	Local nG        := 0
	Local nH        := 0
	Local nPos      := 0
	Local aUsrs     := 0
	Local aGrupos   := {}
	Local aArea     := {}
	Local aRet      := {}
	
	Default cProc   := ::cProc
	Default cVrProc := ::cVrProc
	
	If !Empty(cProc) .And. !Empty(cVrProc)
		aUsrs := AllUsers()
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
		cQuery := "select IPO_IDUSER,IPO_IDGRUP from " + RetSqlName("IPO")
		cQuery += " where IPO_FILIAL= '" + xFilial("IPO") + "'"
		cQuery += " and IPO_PROC = '" + cProc + "'"
		cQuery += " and IPO_VRPROC = '" + cVrProc + "'"
		If !Empty(cGrupos)
			cQuery += " and (IPO_IDUSER <> '' or IPO_IDGRUP in " + cGrupos + ")"
		Endif
		cQuery += " and D_E_L_E_T_=''"
		cQuery += " order by IPO_IDGRUP,IPO_IDUSER"			//nessa ordem os usuarios estao no "inicio da fila"
		cAliasIPO := GetNextAlias()
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasIPO,.F.,.T.)
		DbSelectArea(cAliasIPO)
		//leio primeiramente os usuarios
		While !((cAliasIPO)->(Eof())) .And. !Empty((cAliasIPO)->IPO_IDUSER)
			Aadd(aRet,{(cAliasIPO)->IPO_IDUSER,""})
			(cAliasIPO)->(DbSkip())
		Enddo
		//tratamento para os grupos
		While !((cAliasIPO)->(Eof()))
			nPos := Ascan(aGrupos,{|grp| grp[1] == (cAliasIPO)->IPO_IDGRUP})
			If nPos > 0
				aGrupos[nPos,3] := .T.
			Endif
			(cAliasIPO)->(DbSkip())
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
		aRet := Asort(aRet,,,{|x,y| x[1] < y[1]})
	Endif
Return(aClone(aRet))
/**/
Method CarrPerms(cProc,cVrProc) Class BPMAcesProc
	Local cQuery    := ""
	Local cAliasIPO := ""
	Local nG        := 0
	Local nPos      := 0
	Local lRet      := .F.
	Local aTemp  := {}
	
	Default cProc := ""

	If !Empty(cProc) .And. !Empty(cVrProc)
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
		::cProc := cProc
		::cVrProc := cVrProc
		IP4->(DbSetOrder(1))
		IP4->(DbSeek(xFilial("IP4")+cProc+cVrProc))
		::cDesc := AllTrim(IP4->IP4_NOME)
		cQuery := "select IPO_IDUSER,IPO_IDGRUP,IPO.R_E_C_N_O_ from " + RetSqlName("IPO") + " IPO"
		cQuery += " where IPO_FILIAL = '" + xFilial("IPO") + "'"
		cQuery += " and IPO_PROC = '" + cProc + "'"
		cQuery += " and IPO_VRPROC = '" + cVrProc + "'"
		cQuery += " and IPO.D_E_L_E_T_ = ''"
		cAliasIPO := GetNextAlias()
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasIPO,.F.,.T.)
		DbSelectArea(cAliasIPO)
		While (cAliasIPO)->(!Eof())
			If !Empty((cAliasIPO)->IPO_IDUSER)
				nPos := Ascan(::aUsrs,{|usr| usr[PERM_COD] == (cAliasIPO)->IPO_IDUSER})
				If nPos > 0
					::aUsrs[nPos,PERM_VALOR] := .T.
					::aUsrs[nPos,PERM_VLANT] := .T.
					::aUsrs[nPos,PERM_REG] := (cAliasIPO)->R_E_C_N_O_
				Endif
			Endif
			If !Empty((cAliasIPO)->IPO_IDGRUP)
				nPos := Ascan(::aGrps,{|grp| grp[PERM_COD] == (cAliasIPO)->IPO_IDGRUP})
				If nPos > 0
					::aGrps[nPos,PERM_VALOR] := .T.
					::aGrps[nPos,PERM_VLANT] := .T.
					::aGrps[nPos,PERM_REG  ] := (cAliasIPO)->R_E_C_N_O_
				Endif
			Endif
			(cAliasIPO)->(DbSkip())
		Enddo
		RestArea(aArea)
		lRet := .T.
	Endif
Return lRet
/**/
Method PermProcs(cProc,cVrProc,lLeitura,lAtual) Class BPMAcesProc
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
	
	Default cProc    := ""
	Default cVrProc  := ""
	Default lAtual   := .T.
	Default lLeitura := .T.
	
	If !Empty(cProc) .And. !Empty(cVrProc)
		::CarrPerms(cProc,cVrProc)
	Endif
	If !Empty(::cProc) .And. !Empty(::cVrProc)
		oFtArial8B := TFont():New("Arial",,,,.T.,,,8,.F.,,,,,,,)
		oChk       := LoadBitmap(GetResources(),"wfchk")
		oNChk      := LoadBitmap(GetResources(),"wfunchk")
		If !lLeitura .And. lAtual
			aGrp       := Aclone(::aGrps)
			aUsr       := Aclone(::aUsrs)
		Endif
		lRet       := .F.
		oDlg := TDialog():New(0,0,400,300,STR0002 + ::cDesc,,,,,,,,,.T.,,,,600,300)	//"BPM - Permissoes a "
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
							oBtnNUsr := TBtnBmp2():New(01,01,20,10,"wfunchk","wfunchk",,,{|| ::AltBrwUsr(oBrwUsr,.F.)},oPnlTUsr,"Desmarca todos os usuários",,,)
								oBtnNUsr:Align   := CONTROL_ALIGN_LEFT
								oBtnNUsr:nWidth  := 15
							oPnl2 := TPanel():New(01,01,,oPnlTUsr,,,,,RGB(175,175,175),5,5,.F.,.F.)
								oPnl2:Align   := CONTROL_ALIGN_LEFT
								oPnl2:nWidth  := 2
							oBtnTUsr := TBtnBmp2():New(01,01,20,10,"wfchk","wfchk",,,{|| ::AltBrwUsr(oBrwUsr,.T.)},oPnlTUsr,"Marca todos os usuários",,,)
								oBtnTUsr:Align   := CONTROL_ALIGN_LEFT
								oBtnTUsr:nWidth  := 15
					Endif
				oPnlGrp := TPanel():New(0,0,,oSplt,,,,,RGB(221,221,221),5,5,.F.,.F.)
					oPnlGrp:Align := CONTROL_ALIGN_RIGHT
					oPnlGrp:nWidth := 270
					oPnlTGrp := TPanel():New(02,02,STR0006,oPnlGrp,oFtArial8B,.T.,,RGB(95,95,95),RGB(175,175,175),10,10,.T.,.F.)	//"Grupos"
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
							oBtnNGrp := TBtnBmp2():New(01,01,20,10,"wfunchk","wfunchk",,,{||  ::AltBrwGrp(oBrwGrp,.F.)},oPnlTGrp,STR0007,,,)	//"Desmarca todos os grupos"
								oBtnNGrp:Align := CONTROL_ALIGN_LEFT
								oBtnNGrp:nWidth  := 15
							oPnl4 := TPanel():New(01,01,,oPnlTGrp,,,,,RGB(175,175,175),5,15,.F.,.F.)
								oPnl4:Align := CONTROL_ALIGN_LEFT
								oPnl4:nWidth  := 2
							oBtnTGrp := TBtnBmp2():New(01,01,20,10,"wfchk","wfchk",,,{||  ::AltBrwGrp(oBrwGrp,.T.)},oPnlTGrp,STR0008,,,)		//"Marca todos os grupos
								oBtnTGrp:Align  := CONTROL_ALIGN_LEFT
								oBtnTGrp:nWidth := 15
					Endif
			oBarBtn := TPanel():New(01,01,,oDlg,,,,,RGB(221,221,221),5,15,.F.,.F.)
				oBarBtn:Align := CONTROL_ALIGN_BOTTOM
				oBarBtn:nHeight := 25
				oBtnCan:= TButton():New(03,02,STR0009,oBarBtn,{||lRet := .F.,oDlg:End()},30,08,,,,.T.,,,,,,)	//"Fechar"   
				If !lLeitura .And. lAtual
					oBtnOK := TButton():New(03,37,STR0010,oBarBtn,{||lRet := .T.,::AltPermProc(),oDlg:End()},30,08,,,,.T.,,,,,,)	//"Atualizar"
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
Method AltBrwUsr(oBrw,lVlr) Class BPMAcesProc
	Local nG
	
	Default lVlr := .T.
	
	For nG := 1 To Len(::aUsrs)
		::aUsrs[nG,PERM_VALOR] := lVlr
	Next
	oBrw:Refresh()
Return(.T.)
/**/
Method AltBrwGrp(oBrw,lVlr) Class BPMAcesProc
	Local nG
	
	Default lVlr := .T.
	
	For nG := 1 To Len(::aGrps)
		::aGrps[nG,PERM_VALOR] := lVlr
	Next
	oBrw:Refresh()
Return(.T.)
/**/
Method AltPermProc() Class BPMAcesProc
	Local cFilIPO := ""
	Local nH      := 0
	Local lRet    := .F.
	Local aArea   := GetArea()
	Local bErro   := {|| }

	bErro := ErrorBlock({|e| ::TrataErro(e)})
	::cFunc := "ALTPERMPROC"
	Begin Sequence	
		cFilIPO := xFilial("IPO")
		For nH := 1 To Len(::aUsrs)
			If ::aUsrs[nH,PERM_VALOR]
				If !::aUsrs[nH,PERM_VLANT]
					IPO->(RecLock("IPO",.T.))
					Replace IPO->IPO_FILIAL		With cFilIPO
					Replace IPO->IPO_IDUSER		With ::aUsrs[nH,PERM_COD]
					Replace IPO->IPO_PROC		With ::cProc
					Replace IPO->IPO_VRPROC		With ::cVrProc
					IPO->(MsUnLock())
					::aUsrs[nH,PERM_REG] := IPO->(Recno())
				Endif
			Else
				If ::aUsrs[nH,PERM_REG] > 0
					IPO->(DbGoto(::aUsrs[nH,PERM_REG]))
					RecLock("IPO",.F.)
					IPO->(DbDelete())
					IPO->(MsUnLock())
					::aUsrs[nH,PERM_REG] := 0
				Endif
			Endif
			::aUsrs[nH,PERM_VLANT] := ::aUsrs[nH,PERM_VALOR]
		Next
		/**/
		For nH := 1 To Len(::aGrps)
			If ::aGrps[nH,PERM_VALOR]
				If !::aGrps[nH,PERM_VLANT]
					IPO->(RecLock("IPO",.T.))
					Replace IPO->IPO_FILIAL		With cFilIPO
					Replace IPO->IPO_IDGRUP		With ::aGrps[nH,PERM_COD]
					Replace IPO->IPO_PROC		With ::cProc
					Replace IPO->IPO_VRPROC		With ::cVrProc
					IPO->(MsUnLock())
					::aGrps[nH,PERM_REG] := IPO->(Recno())
				Endif
			Else
				If ::aGrps[nH,PERM_REG] > 0
					IPO->(DbGoto(::aGrps[nH,PERM_REG]))
					RecLock("IPO",.F.)
					IPO->(DbDelete())
					IPO->(MsUnLock())
					::aGrps[nH,PERM_REG] := 0
				Endif
			Endif
			::aGrps[nH,PERM_VLANT] := ::aGrps[nH,PERM_VALOR]
		Next
		IPO->(MsUnLock())
		IPO->(DbCOmmit())
	End Sequence
	ErrorBlock(bErro)
	RestArea(aArea)
Return lRet
/**/
Method IncPermProc(cProc,cVrProc,cUsr) Class BPMAcesProc
	Local cFilIPO := ""
	Local nPos    := 0
	Local nReg    := 0
	Local lRet    := .F.
	Local aIPO    := {}
	Local aArea   := {}
	Local bErro   := {|| }
	
	Default cProc   := ::cProc
	Default cVrProc := ::cVrProc
	Default cUsr    := __cUserID

	aArea := GetArea()
	DbSelectArea("IPO")
	aIPO := GetArea()
	lRet := .F.
	bErro := ErrorBlock({|e| ::TrataErro(e)})
	::cFunc := "INCPERMPROC"
	Begin Sequence
		cFilIPO := xFilial("IPO")
		IPO->(DbSetOrder(1))
		If IPO->(DbSeek(cFilIPO + cUsr + cProc + cVrProc))
			lRet := .T.
		Else
			If RecLock("IPO",.T.)
				Replace IPO->IPO_FILIAL		With cFilIPO
				Replace IPO->IPO_IDUSER		With cUsr
				Replace IPO->IPO_PROC		With cProc
				Replace IPO->IPO_VRPROC		With cVrProc
				IPO->(MsUnLock())
				IPO->(DbCommit())
				nReg := IPO->(Recno())
				If cProc == ::cProc .And. cVrProc == ::cVrProc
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
	RestArea(aIPO)
	RestArea(aArea)
Return(lRet)
/**/
Method DelPermProc(cProc,cVrProc,cUsr) Class BPMAcesProc
	Local lRet    := .F.
	Local aIPO    := {}
	Local aArea   := {}
	Local bErro   := {|| }
	
	Default cProc   := ::cProc
	Default cVrProc := ::cVrProc
	Default cUsr    := __cUserID

	aArea := GetArea()
	DbSelectArea("IPO")
	aIPO := GetArea()
	lRet := .F.
	bErro := ErrorBlock({|e| ::TrataErro(e)})
	::cFunc := "DELPERMPROC"
	Begin Sequence
		IPO->(DbSetOrder(1))
		If IPO->(DbSeek(xFilial("IPO") + cUsr + cProc + cVrProc))
			If RecLock("IPO",.F.)
				IPO->(DbDelete())
				IPO->(MsUnLock())
				IPO->(DbCommit())
				If cProc == ::cProc .And. cVrProc == ::cVrProc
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
	RestArea(aIPO)
	RestArea(aArea)
Return(lRet)
/**/
Method ExclProc(cProc,cVrProc) Class BPMAcesProc
	Local cFilIPO := ""
	Local nIdxIPO := 0
	Local lRet    := .F.
	Local aArea   := {}
	Local bErro   := {|| }
	
	Default cProc   := ::cProc
	Default cVrProc := ::cVrProc

	aArea := GetArea()
	DbSelectArea("IPO")
	lRet := .F.
	bErro := ErrorBlock({|e| ::TrataErro(e)})
	::cFunc := "EXCLPROC"
	cFilIPO := xFilial("IPO")
	nIdxIPO := IPO->(IndexOrd())
	IPO->(DbSetOrder(3))
	lRet := .F.
	Begin Sequence
		Begin Transaction
			IPO->(DbSeek(cFilIPO + cProc + cVrProc))
			While IPO->IPO_FILIAL == cFilIPO .And. IPO->IPO_PROC == cProc .And. IPO->IPO_VRPROC == cVrProc
				RecLock("IPO",.F.)
				IPO->(DbDelete())
				IPO->(DbSkip())
			Enddo
			IPO->(MsUnLock())
			IPO->(DbCommit())
			lRet := .T.
		End Transaction
	End Sequence
	ErrorBlock(bErro)
	If !lRet
		DisarmTransaction()
	Endif
	IPO->(DbSetOrder(nIdxIPO))
	RestArea(aArea)
Return(lRet)