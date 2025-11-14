#INCLUDE "protheus.ch"
#INCLUDE "BPMCTRLUSRS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³BPMCtrlUsrsºAutor  ³Marcello            ºFecha ³ 05/07/2007  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Classe para controle das permissoes dadas aos usuarios do BPMº±±
±±º          ³                                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ BPM - Permissoes                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Class BPMCtrlUsrs
	Method New() Constructor
	Method Free()
	Method TelPerm(cCod,oObj,cVlrs,lLeitura)
	Method TodasPerm(oBrw)
	Method VisPermUsr(cUsr,oObj)
	Method RetPermUsr(cUsr,oObj)
	Method DefPermUsr(cUsr,oObj)
	Method AltPermUsr(cUsr,oObj,cVlrs)
	Method ExcPermUsr(cUsr,oObj)
	Method VisPermGrp(cGrp,oObj)
	Method RetPermGrp(cGrp,oObj)
	Method DefPermGrp(cUsr,oObj)
	Method AltPermGrp(cUsr,oObj,cVlrs)
	Method ExcPermGrp(cUsr,oObj)
	Method TrataErro(e) 
EndClass
/**/
Method New() Class BPMCtrlUsrs
Return
/**/
Method Free() Class BPMCtrlUsrs
Return
/**/
Method TrataErro(e) Class BPMCtrlUsrs
	Local nErro := 0
	
	nErro := e:gencode
	If nErro > 0
		MsgStop(STR0001 + AllTrim(Str(nErro)) + " - " + AllTrim(e:description)) //"Ocorreu um erro durante a alteração do arquivo de permissões: "
		Break
	Endif
Return
/*Retorna permissão do Usuário*/
Method RetPermUsr(cUsr,oObj) Class BPMCtrlUsrs
	Local cQuery    := ""
	Local cAliasIPN := ""
	Local cFilIPN   := ""
	Local cPerm     := ""
	Local cCtrls    := ""
	Local cVal      := ""
	Local cPermAux  := ""
	Local nG        := 0
	Local aArea     := {}
	Local aRet      := {}
	
	Default cUsr := ""
	
	If !Empty(cUsr)
		cFilIPN := xFilial("IPN")
		cQuery := "select IPN_IDACES,IPN_ACESSO from " + RetSqlName("IPN") + " where"
		cQuery += " IPN_FILIAL = '" + cFilIPN + "'"
		cQuery += " and IPN_IDUSER = '" + cUsr + "'"
		If oObj <> Nil
			cQuery += " and IPN_IDACES = '" + oObj:cID + "'"
		Endif
		cQuery += " and D_E_L_E_T_=''"
		aRet := {}
		aArea := GetArea()
		cAliasIPN := GetNextAlias()
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasIPN,.F.,.T.)	
		DbSelectArea(cAliasIPN)
		While (cAliasIPN)->(!Eof())
			cCtrls   := oObj:RetCtrlObj()
			cPerm    := ""
			cPermAux := AllTrim((cAliasIPN)->IPN_ACESSO)
			For nG := 1 To Len(cPermAux)
				cVal := Substr(cPermAux,nG,1)
				If cVal $ cCtrls
					cPerm += cVal
				Endif
			Next
			If !Empty(cPerm)
				Aadd(aRet,{(cAliasIPN)->IPN_IDACES,cPerm})
			Endif
			(cAliasIPN)->(DbSkip())
		Enddo
		DbSelectarea(cAliasIPN)
		DbCloseArea()
		RestArea(aArea)
	Endif
Return(aRet)
/*Visualiza Permissão do usuário*/
Method VisPermUsr(cUsr,oObj) Class BPMCtrlUsrs
	Local cPerm := ""
	Local lRet  := .F.
	Local aPerm := {}
	
	Default cUsr  := ""
	
	If !Empty(cUsr)
		If oObj <> Nil
			aPerm := ::RetPermUsr(cUsr,oObj)
			If !Empty(aPerm)
				cPerm := aPerm[1,2]
			Else
				cPerm := ""
			Endif
			lRet := ::TelPerm(cUsr,oObj,@cPerm,.T.)
		Endif
	Endif
Return(lRet)
/*Define Permissão do Usuário*/
Method DefPermUsr(cUsr,oObj) Class BPMCtrlUsrs
	Local nG       := 0
	Local nLen     := 0
	Local cPerm    := ""
	Local cPermAnt := ""
	Local cVal     := ""
	Local cCtrl    := ""
	Local lRet     := .F.
	Local aPerm    := {}
	
	Default cUsr  := ""
	
	If !Empty(cUsr)
		If oObj <> Nil
			aPerm := ::RetPermUsr(cUsr,oObj)
			If !Empty(aPerm)
				cPerm    := aPerm[1,2]
				cPermAnt := aPerm[1,2]
			Else
				cPerm    := ""
				cPermAnt := ""
			Endif
			If ::TelPerm(cUsr,oObj,@cPerm,.F.)
				lRet   := .T.
				cCtrl  := oObj:RetCtrlObj()
				nLen   := Len(cCtrl)
				nG     := 0
				While (nG < nLen) .And. lRet
					nG ++
					cVal := Substr(cCtrl,nG,1)
					lRet := (At(cVal,cPerm) == At(cVal,cPermAnt))
				Enddo
				If !lRet
					lRet := ::AltPermUsr(cUsr,oObj,cPerm)
				Else
					lRet := .T.
				Endif
			Else
				lRet := .F.
			Endif
		Endif
	Endif
Return(lRet)
/*Altera Permissao do Usuário*/
Method AltPermUsr(cUsr,oObj,cVlrs) Class BPMCtrlUsrs
	Local lRet  := .F.
	Local aArea := {}
	Local bErro := {|| }
	
	Default cUsr  := ""
	Default cVlrs := ""
	
	If !Empty(cUsr)
		If oObj <> Nil
			If Empty(cVlrs)
				lRet := ::ExcPermUsr(cUsr,oObj)
			Else
				aArea := GetArea()
				bErro := ErrorBlock({|e| ::TrataErro(e)})
				Begin Sequence
					IPN->(DbSetOrder(1))
					If !(IPN->(DbSeek(xFilial("IPN") + cUsr + oObj:cID)))
						RecLock("IPN",.T.)
						Replace IPN->IPN_FILIAL		With xFilial("IPN")
						Replace IPN->IPN_IDUSER		With cUsr
						Replace IPN->IPN_IDACES		With oObj:cID
					Else
						RecLock("IPN",.F.)
					Endif
					Replace IPN->IPN_ACESSO With cVlrs
					IPN->(MsUnLock())
					IPN->(DbCommit())
					lRet := .T.
				End Sequence
				ErrorBlock(bErro)
				RestArea(aArea)
			Endif
		Endif
	Endif
Return(lRet)
/*Exclui Permissão do Usuário*/
Method ExcPermUsr(cUsr,oObj) Class BPMCtrlUsrs
Local cNomeUsr := ""
Local cNomeObj := ""
Local lRet     := .F.
Local lFound   := .F. //O usuário ainda não foi localizado na tabela IPP ou IP4
Local aArea    := {}
Local bErro    := {|| }

Local oLocale

Default cUsr  := ""

If !Empty(cUsr)
	If oObj <> Nil
		bErro := ErrorBlock({|e| ::TrataErro(e)})
		Begin Sequence
		PswOrder(1)
		PswSeek(cUsr,.T.)
		cNomeUsr := Alltrim(cUsr) + " - " + AllTrim(PswRet(1)[1,2])
		cNomeObj   := Alltrim(oObj:cID) + " - " + AllTrim(oObj:RetObjTitulo())
		IPN->(DbSetOrder(1))
		If (IPN->(MsSeek(xFilial("IPN") + cUsr + oObj:cID)))
			aArea := GetArea()
			If IPN->(RecLock("IPN",.F.))
				
				//Cria uma instancia da classe BPMUserLocator
				oLocale = BPMUserLocator():new(cUsr)
				//Verifica se está sendo modificado o Formulário (001) ou o Fluxo (002)
				If oObj:cID == '001'
					If ( lFound := oLocale:FindIPx("IPP") )
						MsgAlert (STR0019 + CRLF + STR0020) //"Usuário com permissão a formulário. Remova as permissões atribuídas ao usuário antes de prosseguir."
					EndIf
				ElseIf oObj:cID == '002'
					If ( lFound := oLocale:FindIPx("IP4") )
						MsgAlert (STR0021 + CRLF + STR0022) //"Usuário responsável por processo. Altere o responsável pelos processos atribuídos ao usuário antes de prosseguir."
					EndIf			
				EndIf
				
				//Se o usuário não possuir permissão em Formulário ou não for responsável por Fluxo
				If !(lFound)
					If MsgYesNo(STR0017 + '"' + cNomeUsr + '"' + " / " + cNomeObj + '"',STR0002) //"Confirma a exclusão das permissões do usuário ""  Permissões
						IPN->(DbDelete())
						IPN->(MsUnLock())	
						IPN->(DbCommit())
						lRet := .T.
					Else
						IPN->(MsUnLock())
					Endif
				Else
					IPN->(MsUnLock())
				EndIf
				//Limpo a instancia do BPMUserLocator
				oLocale:Free()
				
			Endif
			RestArea(aArea)
		Else
			lRet := .T.
		Endif
		End Sequence
		ErrorBlock(bErro)
	Endif
Endif
Return(lRet)





/**/
Method RetPermGrp(cGrp,oObj) Class BPMCtrlUsrs
	Local cQuery    := ""
	Local cAliasIPN := ""
	Local cFilIPN   := ""
	Local cPerm     := ""
	Local cCtrls    := ""
	Local cVal      := ""
	Local nG        := 0
	Local aArea     := {}
	Local aRet      := {}
	
	Default cGrp := ""
	
	If !Empty(cGrp)
		cFilIPN := xFilial("IPN")
		cQuery := "select IPN_IDACES,IPN_ACESSO from " + RetSqlName("IPN") + " where"
		cQuery += " IPN_FILIAL = '" + cFilIPN + "'"
		cQuery += " and IPN_IDGRUP = '" + cGrp + "'"
		If oObj <> Nil
			cQuery += " and IPN_IDACES = '" + oObj:cID + "'"
		Endif
		cQuery += " and D_E_L_E_T_=''"
		aRet := {}
		aArea := GetArea()
		cAliasIPN := GetNextAlias()
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasIPN,.F.,.T.)	
		DbSelectArea(cAliasIPN)
		While (cAliasIPN)->(!Eof())
			cCtrls  := oObj:RetCtrlObj()
			cPerm  := ""
			For nG := 1 To Len((cAliasIPN)->IPN_ACESSO)
				cVal := Substr((cAliasIPN)->IPN_ACESSO,nG,1)
				If cVal $ cCtrls
					cPerm += cVal
				Endif
			Next
			If !Empty(cPerm)
				Aadd(aRet,{(cAliasIPN)->IPN_IDACES,cPerm})
			Endif
			(cAliasIPN)->(DbSkip())
		Enddo
		DbSelectarea(cAliasIPN)
		DbCloseArea()
		RestArea(aArea)
	Endif
Return(aRet)
/**/
Method VisPermGrp(cGrp,oObj) Class BPMCtrlUsrs
	Local cPerm := ""
	Local lRet  := .F.
	Local aPerm := {}
	
	Default cGrp  := ""
	
	If !Empty(cGrp)
		If oObj <> Nil
			aPerm := ::RetPermGrp(cGrp,oObj)
			If !Empty(aPerm)
				cPerm := aPerm[1,2]
			Else
				cPerm := ""
			Endif
			lRet := ::TelPerm(cGrp,oObj,@cPerm,.T.)
		Endif
	Endif
Return(lRet)
/**/
Method DefPermGrp(cGrp,oObj) Class BPMCtrlUsrs
	Local nG       := 0
	Local nLen     := 0
	Local cPerm    := ""
	Local cPermAnt := ""
	Local cVal     := ""
	Local cCtrl    := ""
	Local lRet     := .F.
	Local aPerm    := {}
	
	Default cGrp  := ""
	
	If !Empty(cGrp)
		If oObj <> Nil
			aPerm := ::RetPermGrp(cGrp,oObj)
			If !Empty(aPerm)
				cPerm    := aPerm[1,2]
				cPermAnt := aPerm[1,2]
			Else
				cPerm    := ""
				cPermAnt := ""
			Endif
			If ::TelPerm(cGrp,oObj,@cPerm,.F.)
				lRet   := .T.
				cCtrl  := oObj:RetCtrlObj()
				nLen   := Len(cCtrl)
				nG     := 0
				While (nG < nLen) .And. lRet
					nG ++
					cVal := Substr(cCtrl,nG,1)
					lRet := (At(cVal,cPerm) == At(cVal,cPermAnt))
				Enddo
				If !lRet
					lRet := ::AltPermGrp(cGrp,oObj,cPerm)
				Else
					lRet := .T.
				Endif
			Else
				lRet := .F.
			Endif
		Endif
	Endif
Return(lRet)
/**/
Method AltPermGrp(cGrp,oObj,cVlrs) Class BPMCtrlUsrs
	Local lRet  := .F.
	Local aArea := {}
	Local bErro := {|| }
	
	Default cGrp  := ""
	Default cVlrs := ""
	
	If !Empty(cGrp)
		If oObj <> Nil
			If Empty(cVlrs)
				lRet := ::ExcPermGrp(cGrp,oObj)
			Else
				aArea := GetArea()
				bErro := ErrorBlock({|e| ::TrataErro(e)})
				Begin Sequence
					IPN->(DbSetOrder(2))
					If !(IPN->(DbSeek(xFilial("IPN") + cGrp + oObj:cID)))
						RecLock("IPN",.T.)
						Replace IPN->IPN_FILIAL		With xFilial("IPN")
						Replace IPN->IPN_IDGRUP		With cGrp
						Replace IPN->IPN_IDACES		With oObj:cID
					Else
						RecLock("IPN",.F.)
					Endif
					Replace IPN->IPN_ACESSO With cVlrs
					IPN->(MsUnLock())
					IPN->(DbCommit())
					lRet := .T.
				End Sequence
				ErrorBlock(bErro)
				RestArea(aArea)
			Endif
		Endif
	Endif
Return(lRet)
/**/
Method ExcPermGrp(cGrp,oObj) Class BPMCtrlUsrs
	Local cNomeGrp := ""
	Local cNomeObj := ""
	Local lRet     := .F.
	Local aArea    := {}
	Local bErro    := {|| }
	
	Default cGrp  := ""
	
	If !Empty(cGrp)
		If oObj <> Nil
			aArea := GetArea()
			bErro := ErrorBlock({|e| ::TrataErro(e)})
			Begin Sequence
				PswOrder(1)
				PswSeek(cGrp,.F.)
				cNomeGrp := Alltrim(cGrp) + " - " + AllTrim(PswRet(1)[1,1,2])
				cNomeObj := Alltrim(oObj:cID) + " - " + AllTrim(oObj:RetObjTitulo())
				IPN->(DbSetOrder(2))
				If (IPN->(MsSeek(xFilial("IPN") + cGrp + oObj:cID)))
					aArea := GetArea()
					If IPN->(RecLock("IPN",.F.))
						If MsgYesNo(STR0018 + "'"  + cNomeGrp + '"' + " / " + cNomeObj + '"',STR0002)	//"Confirma a exclusão das permissoes do grupo "##"Permissoes"
							IPN->(DbDelete())
							IPN->(MsUnLock())
							IPN->(DbCommit())
							lRet := .T.
						Else
							IPN->(MsUnLock())
						Endif
					Endif
					RestArea(aArea)
				Else
					lRet := .T.
				Endif
			End Sequence
			ErrorBlock(bErro)
		Endif
	Endif
Return(lRet)
/**/
Method TelPerm(cCod,oObj,cPerm,lLeitura) Class BPMCtrlUsrs
	Local oCtrl
   	Local oDlg
	Local oPnl
	Local oBarBtn
	Local oBtnCan
	Local oBtnOk
	Local oBrw
	Local oFtArial8b
	Local oChk
	Local oNChk
	Local cCtrl    := ""
	Local cNome    := ""
	Local cDescObj := ""
	Local cUsrGrp  := ""
	Local nG       := 0
	Local nPos     := 0
	Local lOk      := .F.
	Local lUsr     := .F.
	Local aValor   := {}  	

	Default cCod     := ""
	Default cPerm    := ""
	Default lLeitura := .T.
	
	If !Empty(cCod)
		If oObj <> Nil
			cCtrl := oObj:RetCtrlObj()
			oCtrl := BPMCtrls():New()
			For nG := 1 To Len(cCtrl)
				Aadd(aValor,{.F.,oCtrl:CodRetDescr(Substr(cCtrl,nG,1)),Substr(cCtrl,nG,1)})
			Next
			oCtrl:Free()
			For nG := 1 To Len(cPerm)
				cVlr := Substr(cPerm,nG,1)
				nPos := Ascan(aValor,{|aVlr| aVlr[3] == cVlr})
				If nPos > 0
					aValor[nPos,1] := .T.
				Endif
			Next	
			If Upper(AllTrim(ProcName(1))) $ "DEFPERMUSR|VISPERMUSR"
				PswOrder(1)
				PswSeek(cCod,.T.)
				cUsrGrp := STR0003 //"Usuário"
				cNome   := Alltrim(cCod) + " - " + PswRet(1)[1,2]
			Else
				PswOrder(1)
				PswSeek(cCod,.F.)
				cUsrGrp := STR0004 //"Grupo"
				cNome   := Alltrim(cCod) + " - " + PswRet(1)[1,1,2]
			Endif
			cDescObj   := Alltrim(oObj:cID) + " - " + AllTrim(oObj:RetObjTitulo())
			oFtArial8b := TFont():New("Arial",,,,.T.,,,8,.F.,,,,,,,)
			oChk       := LoadBitmap(GetResources(),"wfchk")
			oNChk      := LoadBitmap(GetResources(),"wfunchk")
			lOk        :=.F.
			oDlg := TDialog():New(0,0,400,300,STR0005,,,,,,,,,.T.,,,,400,300) //"BPM - Permissões"
				oPnl := TPanel():New(01,01,,oDlg,,,,,RGB(221,221,221),5,15,.F.,.F.)
					oPnl:Align := CONTROL_ALIGN_TOP
					oPnl:nHeight := 55
					TSay():New(02,02,{|| cUsrGrp},oPnl,,,,,,.T.,,,30,10,,,,,,)
						TGet():New(02,32,{|u| If(PCount()>0,cNome:=u,cNome)},oPnl,170,08,,,,,oFtArial8B,,,.T.,,,{|| .F.},,,,,,,("cNome"))
					TSay():New(15,02,{|| STR0006},oPnl,,,,,,.T.,,,130,10,,,,,,) //"Controle"
						TGet():New(15,32,{|u| If(PCount()>0,cDescObj:=u,cDescObj)},oPnl,170,08,,,,,oFtArial8B,,,.T.,,,{|| .F.},,,,,,,("cDescObj"))
				oPnlBrw := TPanel():New(01,01,,oDlg,,,,,RGB(221,221,221),5,15,.F.,.F.)
					oPnlBrw:Align := CONTROL_ALIGN_ALLCLIENT
				oBrw := TWBrowse():New(0,0,100,100,,{" ",STR0007},,oDlg,,,,,,,,,,,,,,.T.,,,,.T.,) //"Descrição"
					oBrw:Align := CONTROL_ALIGN_ALLCLIENT
					oBrw:lAdjustColSize := .T.
					oBrw:lAutoEdit      := .F.
					oBrw:lReadOnly      := .F.
					oBrw:lJustific      := .T.
					oBrw:SetArray(aValor)
					oBrw:bLine := {|| {If(aValor[oBrw:nAt,1],oChk,oNChk),aValor[oBrw:nAt,2]}}
					oBrw:bLDblClick := If(lLeitura,{|| },{|| aValor[oBrw:nAt,1] := !aValor[oBrw:nAt,1]})
				oBarBtn := TPanel():New(01,01,,oDlg,,,,,RGB(221,221,221),5,15,.F.,.F.)
					oBarBtn:Align := CONTROL_ALIGN_BOTTOM
					oBarBtn:nHeight := 25
					If lLeitura
						oBtnCan:= TButton():New(03,02,STR0008 ,oBarBtn,{||lOk := .F.,oDlg:End()},30,08,,,,.T.,,,,,,) //"Fechar"
					Else
						If Len(aValor) > 1
							oBtnMar := TButton():New(03,02,STR0009,oBarBtn,{|| ::TodasPerm(oBrw,.T.)},30,08,,,,.T.,,,,,,) //"Todas"
								oBtnMar:cToolTip := STR0010 //"Marca todas as permissões."
							oBtnDMar := TButton():New(03,37,STR0011,oBarBtn,{|| ::TodasPerm(oBrw,.F.)},30,08,,,,.T.,,,,,,) //"Desmarcar"
								oBtnDMar:cToolTip := STR0012 //"Desmarca todas as permissões."
							oBtnOK := TButton():New(03,72,STR0013,oBarBtn,{||lOk := .T.,oDlg:End()},30,08,,,,.T.,,,,,,) //"Atualizar"
								oBtnOk:cToolTip := STR0014 //"Atualiza as permissões"
							oBtnCan:= TButton():New(03,107,STR0015 ,oBarBtn,{||lOk := .F.,oDlg:End()},30,08,,,,.T.,,,,,,) //"Cancelar"
								oBtnCan:cToolTip := STR0016 //"Restaura os valores anteriores."
						Else
							oBtnOK := TButton():New(03,02,STR0013,oBarBtn,{||lOk := .T.,oDlg:End()},30,08,,,,.T.,,,,,,) //"Atualizar"
								oBtnOk:cToolTip := STR0014 //"Atualiza as permissões"
							oBtnCan:= TButton():New(03,37,STR0015 ,oBarBtn,{||lOk := .F.,oDlg:End()},30,08,,,,.T.,,,,,,) //"Cancelar"
								oBtnCan:cToolTip := STR0016	//"Restaura os valores anteriores.
						Endif
					Endif
			oDlg:Activate(,,,.T.)
			If !lLeitura
				If lOk
					cPerm := ""
					For nG := 1 To Len(aValor)
						If aValor[nG,1]
							cPerm += aValor[nG,3]
						Endif
					Next
				Endif
			Else
				lOk := .T.
			Endif
			oFtArial8B := Nil
		Endif
	Endif
Return(lOk)

Method TodasPerm(oBrw,lVlr) Class BPMCtrlUsrs
	Local nG := 0
	
	Default lVlr := .T.
	
	For nG := 1 To Len(oBrw:aArray)
		oBrw:aArray[nG,1] := lVlr
	Next
Return