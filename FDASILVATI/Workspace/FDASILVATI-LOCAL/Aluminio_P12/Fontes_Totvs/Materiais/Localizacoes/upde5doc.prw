#INCLUDE "upde5doc.ch"
#INCLUDE "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณUPDE5DOC  บAutor  ณMarcello Gabriel    บFecha ณ 19/03/2009  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAjustar o tamanho do conteudo gravado no campo E5_DOCUMEN   บฑฑ
ฑฑบ          ณpara comportar alteracoes na mudanca de tamanho dos campos  บฑฑ
ฑฑบ          ณde nota fiscal.                                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Financeiro                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function UpdE5Doc()
Local cMsg		:= ""
Local nG		:= 0
Local aHeadCpo	:= {}
Local aColsCpo	:= {}
Local oDlg
Local oPnlTopo
Local oPnlEsq
Local oPnlDir
Local oPnlBase
Local oPnlCentro
Local oBtnOk
Local oBrwCpo
Local oFonte

Private aCposE5 := {}

If MyOpenSm0Ex()
	dbSelectArea("SM0")
	dbGotop()
	RpcSetType(2)
	RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
	//Campos que formam o conteudo do E5_DOCUMEN. Devem ser colocados na ordem em que sao concatenados.
	Aadd(aCposE5,{"E2_PREFIXO",TamSX3("E2_PREFIXO")[1],0})
	Aadd(aCposE5,{"E2_NUM",TamSX3("E2_NUM")[1],0})
	Aadd(aCposE5,{"E2_PARCELA",TamSX3("E2_PARCELA")[1],0})
	Aadd(aCposE5,{"E2_TIPO",TamSX3("E2_TIPO")[1],0})
	//
	oFonte := TFont():New("Arial",,,,.T.,,,,.T.,,,,,,,)
	cMsg := STR0001 + ":" + CRLF //"Verifique os itens abaixo antes de usar esta rotina"
	cMsg += "     1) " + STR0002 + CRLF //"Todos os usuarios sairam do sistema"
	cMsg += "     2) " + STR0003 + CRLF //"Fez-se uma copia da base de dados"
//	cMsg += "     3) " + "O tamanho do campo E5_DOCUMEN foi alterado"
	//
	Aadd(aHeadCpo,{STR0004,"CAMPO","@!",10,0,NIL,NIL,"C",NIL,NIL,NIL,NIL}) //"Campo"
	Aadd(aHeadCpo,{STR0005,"TAMATU","99",3,0,NIL,NIL,"N",NIL,NIL,NIL,NIL}) //"Tamanho atual do campo"
	Aadd(aHeadCpo,{STR0006,"TAMANT","99",3,0,NIL,NIL,"C",NIL,NIL,NIL,NIL}) //"Informe o tamanho anterior do campo"
	For nG := 1 To Len(aCposE5)
		Aadd(aColsCpo,{aCposE5[nG,1],aCposE5[nG,2],0,.F.})
	Next
	//
	oDlg:=TDialog():New(0,0,350,500,"",,,,,,,,,.T.,,,,,)
		oDlg:lCentered := .T.
		oPnlTopo := TPanel():New(01,01,cMsg,oDlg,oFonte,,,CLR_RED,RGB(221,221,221),5,15,.F.,.F.)
			oPnlTopo:Align   := CONTROL_ALIGN_TOP
			oPnlTopo:nHeight := 70
		oPnlEsq := TPanel():New(01,01,,oDlg,,,,,RGB(221,221,221),5,15,.F.,.F.)
		oPnlEsq:Align  := CONTROL_ALIGN_LEFT
			oPnlEsq:nWidth := 5
		oPnlDir := TPanel():New(01,01,,oDlg,,,,,RGB(221,221,221),5,15,.F.,.F.)
			oPnlDir:Align  := CONTROL_ALIGN_RIGHT
			oPnlDir:nWidth := 5
		oPnlBase := TPanel():New(01,01,,oDlg,,,,,RGB(200,200,200),5,15,.F.,.F.)
			oPnlBase:Align   := CONTROL_ALIGN_BOTTOM
			oPnlBase:nHeight := 20
			oBtnOk := SButton():New(10,00,1,{|| If(AjustE5DOC(oDlg,oBrwCpo:aCols),oDlg:End(),.F.)},oPnlBase,.T.,,)
				oBtnOk:Align := CONTROL_ALIGN_RIGHT
		oBrwCpo := MsNewGetDados():New(0,0,100,100,GD_UPDATE,"AllwaysTrue()","AllwaysTrue()","",{"TAMANT"},,,,,,oDlg,aHeadCpo,aColsCpo)
			oBrwCpo:oBrowse:Align := CONTROL_ALIGN_TOP
			oBrwCpo:oBrowse:nHeight := oDlg:nHeight/3
		oPnlCentro := TPanel():New(01,01,,oDlg,,,,,RGB(221,221,221),5,15,.F.,.F.)
			oPnlCentro:Align  := CONTROL_ALIGN_ALLCLIENT
 		oDlg:bInit := {|| oBrwCpo:oBrowse:SetFocus(),oBrwCpo:oBrowse:nColPos := 3}
	oDlg:Activate()
	RpcClearEnv()
Endif
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAJUSTE5DOCบAutor  ณMarcello Gabriel    บFecha ณ 20/03/2009  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAjustar o tamanho do conteudo gravado no campo E5_DOCUMEN   บฑฑ
ฑฑบ          ณpara comportar alteracoes na mudanca de tamanho dos campos  บฑฑ
ฑฑบ          ณde nota fiscal.                                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Financeiro                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AjustE5Doc(oDlg,aColsCpo)
Local lRet			:= .F.
Local cQuery		:= ""
Local cAliasSE5		:= ""
Local cContNovo		:= ""
Local cContAux		:= ""
Local cMsg			:= ""
Local nEmp			:= 0
Local nReg			:= 0
Local nRegE5		:= 0
Local nTamAnt		:= 0
Local nTamAtu		:= 0
Local nPos			:= 0
Local nX			:= 0
Local aRecnoSM0		:= {}
Local oPnlTopo
Local oPnlMsgTop
Local oPnlMsg
Local oFonte
Local oMtrEmp
Local oMtrReg

nX := 0
lRet := .T.
While (nX < Len(aColsCpo)) .And. lRet
	nX++
	If (lRet := (aColsCpo[nX,3] > 0))
		nTamAnt += aColsCpo[nX,3]
		nTamAtu += aColsCpo[nX,2]
		aCposE5[nX,3] := aColsCpo[nX,3]
	Else
		MsgStop(STR0007 + ".") //"Informe o tamanho anterior de todos os campos"
	Endif
Enddo
If lRet
	If (lRet := MsgYesNo(STR0008 + " ?")) //"Confirma o ajuste do conteudo do campo E5_DOCUMEN"
		oFonte := TFont():New("Arial",,,,.T.,,,,.T.,,,,,,,)
		oPnlTopo := TPanel():New(01,01,,oDlg,,,,,RGB(221,221,221),5,15,.F.,.F.)
			oPnlTopo:Align   := CONTROL_ALIGN_TOP
			oPnlTopo:nHeight := 5
		oPnlMsgTop := TPanel():New(01,01,STR0015 + ".",oDlg,oFonte,.T.,,CLR_RED,RGB(221,221,221),5,15,.F.,.F.)	//"Aguarde o t้rmino do processo"
			oPnlMsgTop:Align   := CONTROL_ALIGN_TOP
			oPnlMsgTop:nHeight := 30
		oPnlMsg := TPanel():New(01,01,STR0009 + ". " + STR0010 + ".",oDlg,oFonte,,,,RGB(221,221,221),5,15,.F.,.F.) //"Verificando o ambiente"###"Aguarde"
			oPnlMsg:nHeight := 25
			oPnlMsg:Align   := CONTROL_ALIGN_TOP
			oPnlMsg:nHeight := 25
		ProcessMessages()
		RpcClearEnv()
		nRegE5 := 0
		If MyOpenSm0Ex()
			dbSelectArea("SM0")
			dbGotop()
			While !Eof()
				Aadd(aRecnoSM0,SM0->(RECNO()))
				dbSkip()
			EndDo
			oMtrEmp := TMeter():New(08,08,,Len(aRecnoSM0)+1,oDlg,8,8,,.T.,,,.F.,,,RGB(221,221,221),,)
				oMtrEmp:Align := CONTROL_ALIGN_TOP
				oMtrEmp:nHeight := 15
			nX := 0
			While (nX < Len(aRecnoSM0)) .And. lRet
				nX++
				SM0->(DbGoto(aRecnoSM0[nX]))
				oPnlMsg:cCaption := STR0011 + ": " + Alltrim(SM0->M0_NOME) //"Empresa"
				RpcSetType(2)
				RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
				#IFDEF TOP
					cQuery := "select count(*) as REGSE5 from " + RetSqlName("SE5")
					cQuery += " where E5_MOTBX = 'CMP'"
					cQuery += " and D_E_L_E_T_=''"
					cAliasSE5 := GetNextAlias()
					cQuery := ChangeQuery(cQuery)
					dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSE5,.T.,.T.)
					DbSelectArea(cAliasSE5)
					(cAliasSE5)->(DbGoTop())
					oMtrReg := TMeter():New(08,08,,(cAliasSE5)->REGSE5+1,oDlg,8,8,,.T.,,,.F.,,,,,)
						oMtrReg:nHeight := 15
						oMtrReg:Align := CONTROL_ALIGN_TOP
						oMtrReg:nHeight := 15
					DbCloseArea()
					//
					cQuery := "select R_E_C_N_O_ as REGSE5 from " + RetSqlName("SE5")
					cQuery += " where E5_MOTBX = 'CMP'"
					cQuery += " and D_E_L_E_T_=''"
					cAliasSE5 := GetNextAlias()
					cQuery := ChangeQuery(cQuery)
					dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSE5,.T.,.T.)
				#ELSE
					cAliasSE5 := "SE5"
					cQuery := "E5_MOTBX == 'CMP'"
					SE5->(DbSetFilter({|| &cQuery},cQuery))
				#ENDIF
				DbSelectArea(cAliasSE5)
				(cAliasSE5)->(DbGoTop())
				nReg := 0
				Begin Transaction
					While !((cAliasSE5)->(Eof()))
						#IFDEF TOP
							SE5->(DbGoto((cAliasSE5)->REGSE5))
						#ENDIF
						RecLock("SE5",.F.)
						nPos := 1
						cContAux := Rtrim(SE5->E5_DOCUMEN)
						cContNovo := Space(nTamAtu) + Rtrim(Substr(SE5->E5_DOCUMEN,nTamAtu+1))
						If Len(cContAux) <> Len(cContNovo)
							cContNovo := ""
							For nX := 1 To Len(aCposE5)
								cContAux := Substr(SE5->E5_DOCUMEN,nPos,aCposE5[nX,3])
								cContAux := PadR(cContAux,aCposE5[nX,2])
								cContNovo += cContAux
								nPos += aCposE5[nX,3]
							Next
							cContNovo += Rtrim(Substr(SE5->E5_DOCUMEN,nTamAnt + 1))
							cContAux := Rtrim(SE5->E5_DOCUMEN)
							Replace SE5->E5_DOCUMEN With cContNovo
							SE5->(MsUnLock())
						Endif
						nRegE5++
						(cAliasSE5)->(DbSkip())
						#IFDEF TOP
							nReg++
							oMtrReg:Set(nReg)
						#ENDIF
					Enddo
				End Transaction
				DbCommitAll()
				#IFDEF TOP
					nReg++
					oMtrReg:Set(nReg)
					DbSelectArea(cAliasSE5)
					DbCloseArea()
					oMtrReg:Free()
				#ELSE
					SE5->(DbClearFilter())
				#ENDIF
				RpcClearEnv()
				lRet := MyOpenSm0Ex()
				nEmp++
				oMtrEmp:Set(nEmp)
			Enddo
			oPnlMsg:cCaption := ""
			oPnlMsgTop:cCaption := ""
			ProcessMessages()
			nEmp++
			oMtrEmp:Set(nEmp)
			oMtrEmp:Free()
			cMsg := STR0012 + "." + CRLF //"Processo encerrado"
//			cMsg += AllTrim(Str(nEmp-1)) + " empresa(s)" + CRLF
//			cMsg += Alltrim(Str(nRegE5)) + " registro(s)"
			MsgAlert(cMsg)
		Endif
	Endif
Endif
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuncao    ณMyOpenSM0Exณ Autor ณSergio Silveira       ณ Data ณ07/01/2003ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao ณ Efetua a abertura do SM0 exclusivo                         ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MyOpenSM0Ex()

Local lOpen := .F.
Local nLoop := 0

For nLoop := 1 To 20
	dbUseArea( .T.,, "SIGAMAT.EMP", "SM0", .F., .F. )
	If !Empty( Select( "SM0" ) )
		lOpen := .T.
		dbSetIndex("SIGAMAT.IND")
		Exit
	EndIf
	Sleep( 500 )
Next nLoop

If !lOpen
	Aviso( OemToAnsi(STR0013), OemToAnsi(STR0014), { "Ok" }, 2 ) //"กAtencion !"###"กNo fue posible abrir la tabla de empresas de forma exclusiva!"
EndIf

Return( lOpen ) 