#INCLUDE "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBPMPermObj บAutor  ณMarcello            บFecha ณ 23/07/2007  บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณClasse para verificacao das permissoes que os usuarios       บฑฑ
ฑฑบ          ณpossuam para um objeto do bpm                                บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ BPM - Permissoes                                            บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Class BPMPermObj
	Data oObj
	Data cUsr
	Data cPerm
	Data aCtrls
	
	Method New(cUsr) Constructor
	Method InicPerm(cUsr,oObj)
	Method Free()
	Method FreePerm()
	Method VerPermUsr(cUsr,cPerm)
	Method VerPermGrp(cGrp,cPerm)
	Method VerPerm(cPerm)
	Method PermInclusao()
	Method PermAlteracao()
	Method PermExclusao()
	Method PermVisualizacao()
	Method PermCopia()
	Method PermExecucao()
	Method PermUso()
EndClass
/**/
Method New(cUsr) Class BPMPermObj
	InicPerm(cUsr)
Return
/**/
Method Free() Class BPMPermObj
	::FreePerm()
Return
/**/
Method FreePerm() Class BPMPermObj
	::aCtrls := Nil
	::cPerm  := Nil
	::cUsr   := Nil
Return
/**/
Method InicPerm(cUsr) Class BPMPermObj
	Local oCtrl
	
	Default cUsr := __cUserID
	
	oCtrl  := BPMCtrls():New()
	::aCtrls := oCtrl:RetCtrls("COD")
	oCtrl:Free()
	::cPerm := ""
	::cUsr  := cUsr
	If ::oObj <> Nil
		::cPerm := ::VerPermUsr(::cUsr)
	Endif
Return
/**/
Method VerPermUsr(cUsr,cPerm) Class BPMPermObj
	Local xRet
	Local cQuery    := ""
	Local cPermUsr  := ""
	Local cPermTmp  := ""
	Local cPermAux  := ""
	Local cGrupos   := ""
	Local cAliasIPN := ""
	Local cVal      := ""
	Local nG        := 0
	Local aGrupos   := {}
	Local aArea     := {}
	Local aGrps     := {}
	Local lAdmin    := .F.
	
	Default cUsr  := ::cUsr
	Default cPerm := ""
	
	If !Empty(cUsr)
		If ::oObj <> Nil
			lAdmin := (cUsr == "000000")
			If !lAdmin
				PswOrder(1)
				PswSeek(cUsr,.T.)
				aGrps  := PswRet(1)[1,10]
				lAdmin := (Ascan(aGrps,"000000") > 0)
			Endif
			If lAdmin
				cPermUsr := ::oObj:RetCtrlObj()
			Else
				cPermUsr := ""
				aArea  := GetArea()
				cQuery := "select IPN_ACESSO from " + RetSqlName("IPN")
				cQuery += " where IPN_FILIAL= '" + xFilial("IPN") + "'"
				cQuery += " and IPN_IDUSER = '" + cUsr + "'"
				cQuery += " and IPN_IDACES = '" + ::oObj:cID + "'"
				cQuery += " and D_E_L_E_T_=''"
				cAliasIPN := GetNextAlias()
				cQuery := ChangeQuery(cQuery)
				dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasIPN,.F.,.T.)
				DbSelectArea(cAliasIPN)
				If (cAliasIPN)->(!Eof())
					cPermUsr :=Alltrim((cAliasIPN)->IPN_ACESSO)
				Endif
				DbSelectarea(cAliasIPN)
				DbCloseArea()
				If Empty(cPermUsr)
					//verifica as permissoes para os grupos aos quais o usuario pertence
					PswOrder(1)
					PswSeek(cUsr,.T.)
					aGrupos := PswRet(1)[1,10]
					If !Empty(aGrupos)
						cGrupos := "(
						For nG := 1 To Len(aGrupos)
							If nG > 1
								cGrupos += ","
							Endif
							cGrupos += "'" + aGrupos[nG] + "'"
						Next
						cGrupos += ")"
						cPermAux := ::oObj:RetCtrlObj()
						aArea  := GetArea()
						cQuery := "select IPN_ACESSO from " + RetSqlName("IPN")
						cQuery += " where IPN_FILIAL= '" + xFilial("IPN") + "'"
						cQuery += " and IPN_IDGRUP in " + cGrupos
						cQuery += " and D_E_L_E_T_=''"
						cAliasIPN := GetNextAlias()
						cQuery := ChangeQuery(cQuery)
						dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasIPN,.F.,.T.)
						DbSelectArea(cAliasIPN)
						If (cAliasIPN)->(!Eof())
							While (cAliasIPN)->(!Eof()) .And. !Empty(cPermAux)
								cPermUsr := cPermAux
								cPermAux := ""
								For nG := 1 To Len(cPermUsr)
									cVal := Substr(cPermUsr,nG,1)
									If cVal $ (cAliasIPN)->IPN_ACESSO
										cPermAux += cVal
									Endif
								Next
								(cAliasIPN)->(DbSkip())
							Enddo
							DbSelectArea(cAliasIPN)
							DbCloseArea()
							cPermUsr := cPermAux
						Endif
					Endif
				Else
					cPermAux := ::oObj:RetCtrlObj()
					cPermTmp := cPermUsr
					cPermUsr := ""
					For nG := 1 To Len(cPermTmp)
						cVal := Substr(cPermTmp,nG,1)
						If cVal $ cPermAux
							cPermUsr += cVal
						Endif
					Next
				Endif
				RestArea(aArea)	
			Endif
		Endif
		If !Empty(cPerm)
			xRet := (Substr(cPerm,1,1) $ cPermUsr)
		Else
			xRet := Alltrim(cPermUsr)
		Endif
	Endif
Return(xRet)
/**/
Method VerPerm(cPerm) Class BPMPermObj
	Local lRet     := .F.
	Local nPos     := 0
	Local cCtrlObj := ""
	
	If !Empty(cPerm)
		cPerm := Substr(cPerm,1,1)
		If Ascan(::aCtrls,cPerm) > 0				//controle valido
			cCtrlObj := ::oObj:RetCtrlObj()
			If At(cPerm,cCtrlObj) == 0			//verifica se o objeto faz esse tipo de controle
				lRet := .T.						//se nao faz, assume que o usuario tem permissao
			Else
				nPos := At(Substr(cPerm,1,1),::cPerm)		//verifica se o usuario possui permissao
				lRet := nPos <> 0
			Endif
		Endif
	Endif
Return lRet
/**/
Method PermInclusao() Class BPMPermObj
	Local lRet := .F.
	
	lRet := ::VerPerm("I")
Return lRet
/**/
Method PermAlteracao() Class BPMPermObj
	Local lRet := .F.
	
	lRet := ::VerPerm("A")
Return lRet
/**/
Method PermExclusao() Class BPMPermObj
	Local lRet := .F.
	
	lRet := ::VerPerm("E")
Return lRet
/**/
Method PermVisualizacao() Class BPMPermObj
	Local lRet := .F.
	
	lRet := ::VerPerm("V")
Return lRet
/**/
Method PermExecucao() Class BPMPermObj
	Local lRet := .F.
	
	lRet := ::VerPerm("X")
Return lRet
/**/
Method PermCopia() Class BPMPermObj
	Local lRet := .F.
	
	lRet := ::VerPerm("C")
Return lRet
/**/
Method PermUso() Class BPMPermObj
	Local lRet := .F.
	
	lRet := ::VerPerm("U")
Return lRet