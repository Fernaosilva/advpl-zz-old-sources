#INCLUDE "protheus.ch"
#INCLUDE "fileio.ch"
#INCLUDE "BPMEXIM.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³BPMIMEX   ºAutor  ³Marcello            ºFecha ³ 03/01/2008  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Classe para importacao e exportacao de arquivos.            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ BPM                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Class BPMImEx
	Data xCargo
	/**/
	Data cBufGrv
	Data nHdlArq
	Data nLimBuffer
	Data ErroCriacao
	Data ErroAbertura
	Data ErroLeituraGravacao
	Data ErroFechamento
	Data lErroExec
	/**/
	Data aAliasRegs
	Data aEstrsRegs
	Data aCposReg
	Data aQueryRegs
	Data cArqRegs
	Data cAliasReg
	/**/
	Data cLocalGrv
	Data cTipoArq
	Data cMsgOper
	Data aItens
	Data nItemOper
	Data nMtrOper
	Data oMtrOper
	Data oBrwItens
	Data oTipoArq
	Data oPnlOpc
	Data oSeparOpc
	Data oSeparOpcB
	Data oPnlLocal
	Data oBtnLocal
	Data oSeparPnl
	Data oLocalGrv
	Data oPnlBtn
	Data oBtnNUsr
	Data oBtnTUsr
	
	Method New() Constructor
	Method Free()
	Method TrataErro(e)
	Method AdicItem(cItem,cArq,cExp,cImp)
	Method SelecItens(oWnd)
	Method ExbMsgOper()
	Method VerifLocalGrv()
	Method ProcExpRegs(aAlias,aEstrs,aQuery,cArq)
	Method ProcImpRegs(cArq,nMeter,cFunc)
	Method ConvBytes(nVal,nTam)
	Method ConvValor(cBytes)
	Method MarcaDesmarca()
	/**/
	Method CriaArqBin(cArq)
	Method AbreArqBin(cArq)
	Method GravaArqBin(cBuffer)
	Method LeArqBin(nBytes)
	Method FechaArqBin() 
	Method MovePosArqBin(nBytes)
	/**/
	Method LeRegCtrl()
	Method LeCabecCpos()
	Method LeRegistro()
	/**/
	Method Exportar()
	/**/
	Method Importar()
EndClass
/**/
Method New() Class BPMImEx
	::aItens := {}
	::cLocalGrv := "C:\"
	::cTipoArq  := "1"
	::cMsgOper  := ""
	/**/
	::cBufGrv             := ""
	::nHdlArq             := 0
	::nLimBuffer          := 0
	::ErroCriacao         := 0
	::ErroAbertura        := 0
	::ErroLeituraGravacao := 0
	::ErroFechamento      := 0
	::aAliasRegs          := {}
	::aEstrsRegs          := {}
	::aCposReg            := {}
	::aQueryRegs          := {}
	::cArqRegs            := ""
	::cAliasReg           := ""
	::nItemOper           := 0
	::lErroExec           := .F.
Return()
/**/
Method Free() Class BPMImEx
	::xCargo              := Nil
	::cBufGrv             := Nil
	::nHdlArq             := Nil
	::nLimBuffer          := Nil
	::ErroCriacao         := Nil
	::ErroAbertura        := Nil
	::ErroLeituraGravacao := Nil
	::ErroFechamento      := Nil
	::aAliasRegs          := Nil
	::aEstrsRegs          := Nil
	::aCposReg            := Nil
	::aQueryRegs          := Nil
	::cArqRegs            := Nil
	::cAliasReg           := Nil
	::cLocalGrv           := Nil
	::cTipoArq            := Nil
	::cMsgOper            := Nil
	::aItens              := Nil
	::oBrwItens           := Nil
	::oTipoArq            := Nil
	::oSeparOpc           := Nil
	::oSeparOpcB          := Nil
	::oBtnLocal           := Nil
	::oSeparPnl           := Nil
	::oLocalGrv           := Nil
	::oMtrOper            := Nil
	::nMtrOper            := Nil
	::oBtnNUsr            := Nil
	::oBtnTUsr            := Nil
	::oPnlBtn             := Nil
	::oPnlLocal           := Nil
	::oPnlOpc             := Nil
	::nItemOper           := Nil
	::lErroExec           := Nil
Return()
/**/
Method TrataErro(e) Class BPMImEx
	Local nErro := 0
	
	nErro := e:gencode
	If nErro > 0
		::cMsgOper += "        *** " + STR0001 + AllTrim(Str(nErro)) + " - " + AllTrim(e:description) + " ***" + CRLF //"Erro durante a execucao:
		MsgStop(STR0002 + AllTrim(Str(nErro)) + " - " + AllTrim(e:description)) //"Operacao interrompida: erro: "
		::lErroExec := .T.
		Break
	Endif
Return
/**/
Method AdicItem(cItem,cArq,cExp,cImp) Class BPMImEx
	Local lRet  := .F.
	Local cIt   := ""
	Local cFunE := ""
	Local cFunI := ""
	Local nPos  := 0
	
	If !Empty(cItem) .And. !Empty(cArq) .And. !Empty(cImp) .And. !Empty(cExp)
		cIt := Alltrim(cItem)
		If Len(cIt) < 40
			PadR(cIt,40)
		Endif
		cFunE := AllTrim(cExp)
		nPos := At("(",cFunE)
		If nPos > 0
			cFunE := Substr(cFunE,1,nPos-1)
		Endif
		cFunI := AllTrim(cImp)
		nPos := At("(",cFunI)
		If nPos > 0
			cFunI := Substr(cFunI,1,nPos-1)
		Endif
		Aadd(::aItens,{.F.,cItem,Alltrim(cArq),cFunE,cFunI})
	Endif
Return(lRet)
/**/
Method ExbMsgOper() Class BPMImEx
	Local cTime := ""
	Local cMD5  := ""
	Local oDlg
	Local oFont
	Local oMemo
	Local oPnlBtn
	Local oBtnEnc
	
	oFont := TFont():New("Arial",,,,.F.,,,10,.F.,,,,,,,)
	oDlg := TDialog():New(30,02,500,400,STR0003,,,,,,,,,.T.,,,,500,400) //"BPM - Resultado da operacao"
		oPnlBtn := BPMBarBtn():New(oDlg,"B")
			oBtnEnc := oPnlBtn:AddBtn(STR0004,STR0005,{|| oDlg:End()}) //"Fechar"###"Fecha esta janela."
		oMemo := TMultiGet():New(00,00,{|u| If(PCount()>0,::cMsgOper:=u,::cMsgOper)},oDlg,50,50,oFont,.F.,,,,.T.,,,{|| .T.},,,.F.,,,,,)
		oMemo:lReadOnly := .T.
		oMemo:Align := CONTROL_ALIGN_ALLCLIENT
	oDlg:Activate(,,,.T.)
	cTime := Dtos(Date())
	cTime += StrTran(Substr(Time(),1,5),":","")
	cMD5  := MD5(cTime + ::cMsgOper,1) + CRLF
	MemoWrite("BPMImEx_" + cTime + ".Log",cMD5 + ::cMsgOPer)
Return()
/**/
Method VerifLocalGrv() Class BPMImEx
	Local lRet    := .T.
	
	::cLocalGrv := AllTrim(::cLocalGrv)
	If Right(::cLocalGrv,1) != "\"
		::cLocalGrv += "\"
	Endif
	If !ExistDir(::cLocalGrv)
		MsgStop(STR0006,STR0007) //"O local para gravacao/leitura dos arquivos nao foi encontrado."###"BPM - Exportacao/Importacao"
		lRet := .F.
	Endif
Return(lRet)
/**/
Method SelecItens(oWnd) Class BPMImEx
	Local cLocalGrv := ""
	Local oChk
	Local oNChk
	
	If !Empty(::aItens)
		oChk      := LoadBitmap(GetResources(),"wfchk")
		oNChk     := LoadBitmap(GetResources(),"wfunchk")
		cLocalGrv := PadR(AllTrim(::cLocalGrv),100)
		::oPnlOpc := TPanel():New(01,01,,oWnd,,,,,,5,15,.F.,.F.)
			::oPnlOpc:Align := CONTROL_ALIGN_TOP
			::oPnlOpc:nWidth := 20
			::oSeparOpc := TPanel():New(01,01,,::oPnlOpc,,,,,,5,15,.F.,.F.)
				::oSeparOpc:Align := CONTROL_ALIGN_TOP
				::oSeparOpc:nHeight := 5
			::oSeparOpcB := TPanel():New(01,01,,::oPnlOpc,,,,,,5,15,.F.,.F.)
				::oSeparOpcB:Align := CONTROL_ALIGN_BOTTOM
				::oSeparOpcB:nHeight := 3
			::oPnlBtn := TPanel():New(01,01,,::oPnlOpc,,,,,,5,15,.F.,.F.)
				::oPnlBtn:Align := CONTROL_ALIGN_LEFT
				::oPnlBtn:nWidth :=50
					::oBtnTUsr := TBtnBmp2():New(01,01,20,10,"wfchk","wfchk",,,{|| ::MarcaDesMarca(.T.)},::oPnlBtn,STR0008,,,) //"Marca todos os itens"
						::oBtnTUsr:Align   := CONTROL_ALIGN_LEFT
						::oBtnTUsr:nWidth  := 20
					::oBtnNUsr := TBtnBmp2():New(01,01,20,10,"wfunchk","wfunchk",,,{|| ::MarcaDesMarca(.F.)},::oPnlBtn,STR0009,,,) //"Desmarca todos os itens"
						::oBtnNUsr:Align   := CONTROL_ALIGN_LEFT
						::oBtnNUsr:nWidth  := 20
			::oSeparPnl := TPanel():New(01,01,,::oPnlOpc,,,,,,5,15,.F.,.F.)
				::oSeparPnl:Align  := CONTROL_ALIGN_LEFT
				::oSeparPnl:nWidth := 10
			::oPnlLocal := TPanel():New(01,01,,::oPnlOpc,,,,,,5,15,.F.,.F.)
				::oPnlLocal:Align := CONTROL_ALIGN_ALLCLIENT
				::oBtnLocal := TBtnBmp():NewBar("open","open",,,,{|| ::cLocalGrv := cGetFile("",STR0010,0,"C:\",.T.,GETF_LOCALHARD + GETF_RETDIRECTORY ),cLocalGrv := Padr(::cLocalGrv,Len(cLocalGrv))},,::oPnlLocal,,,STR0011,,,,,"") //"Selecione a pasta para gravacao/leitura"###"Pasta para geracao / leitura dos arquivos."
					::oBtnLocal:Align  := CONTROL_ALIGN_RIGHT
					::oBtnLocal:nWidth := 30
				::oLocalGrv := TGet():New(00,00,{|u| If(PCount()>0,cLocalGrv:=u,cLocalGrv),::cLocalGrv:=cLocalGrv},::oPnlLocal,100,5,,,,,,,,.T.,,,{|| .T.},,,,,,,cLocalGrv,,,)
					::oLocalGrv:Align  := CONTROL_ALIGN_ALLCLIENT
		::oBrwItens := TCBrowse():New(0,0,100,100,,,,oWnd,,,,,,,,,,,,,,.T.,,,,.T.,)
			::oBrwItens:AddColumn(TCColumn():New(" " ,{|| If(::aItens[::oBrwItens:nAt,1],oChk,oNChk)},,,,,10,.T.,.F.,,,,,))
			::oBrwItens:AddColumn(TCColumn():New(STR0012,{|| ::aItens[::oBrwItens:nAt,2]},,,,,100,.F.,.F.,,,,,)) //"Itens para importacao / exportacao"
			::oBrwItens:AddColumn(TCColumn():New(STR0013,{|| ::aItens[::oBrwItens:nAt,3]},,,,,30,.F.,.F.,,,,,)) //"Nome do arquivo"
			::oBrwItens:SetArray(::aItens)
			::oBrwItens:Align      := CONTROL_ALIGN_ALLCLIENT
			::oBrwItens:lAutoEdit  := .F.
			::oBrwItens:lReadOnly  := .F.
			::oBrwItens:bLDblClick := {|| (::aItens[::oBrwItens:nAt,1] := !::aItens[::oBrwItens:nAt,1])}
			::oBrwItens:bHeaderClick := {|o| ::MarcaDesMarca()}
	Endif
Return()
/**/
Method MarcaDesMarca(lMarca) Class BPMImEx
	Local nG := 0
	
	For nG := 1 To Len(::aItens)
		::aItens[nG,1] := lMarca
	Next
Return()
/**/
Method ConvBytes(nVal,nTam) Class BPMImEx
	Local cRet     := ""
	Local nG       := 0
	Local nValor   := 0
    Local nValAux  := 0
	
	nValor   := nVal
	For nG := 1 To nTam
		nValAux := nValor % 256
		nValor := Int(nValor/256)
		cRet += Chr(nValAux)
	Next
Return(cRet)
/**/
Method ConvValor(cBytes) Class BPMImEx
	Local nRet  := 0
	Local nG    := 0
	Local cByte := ""
	
	For nG := 0 To (Len(cBytes) - 1)
		cByte := Substr(cBytes,nG+1,1)
		nRet += Asc(cByte) * (256 ** nG)
	Next
Return(nRet)
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Metodo para criacao do arquivo de exportacao³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/
Method ProcExpRegs() Class BPMImEx
	Local nEstrs     := 0
	Local nContEstrs := 0
	Local nG         := 0
	Local nLenEstr   := 0
	Local nTtlRegs   := 0
	Local cQry       := ""
	Local cAliasIP   := ""
	Local cBuffer    := ""
	Local cListaCpos := ""
	Local lGravacao  := .F.
	Local aRegCtrl   := {}		//{header, campos, tamanho do header, qtde registros, md5 do header }
	Local aArea      := GetArea()
	Local bErro	     := {||}
	
	bErro := ErrorBlock({|e| Self:TrataErro(e)})
	nContEstrs   := 0
	nEstrs       := Len(::aEstrsRegs)
	lGravacao    := .F.
	::lErroExec  := .F.
	Begin Sequence
		If ::CriaArqBin(AllTrim(::cLocalGrv) + Lower(::cArqRegs) + ".txt")
			/*
				Calculo dos registros de verificacao e total de registros
			*/
			nTtlRegs := 0
			aRegCtrl := {}
			For nContEstrs := 1 To nEstrs
				Aadd(aRegCtrl,{})
				cBuffer    := ""
				cListaCpos := ""
				For nG := 1 To Len(::aEstrsRegs[nContEstrs])
					cCpo := AllTrim(::aEstrsRegs[nContEstrs,nG,1])
					cBuffer += AllTrim(::aEstrsRegs[nContEstrs,nG,2]) + ","
					cBuffer += AllTrim(Str(::aEstrsRegs[nContEstrs,nG,3])) + ","
					cBuffer += AllTrim(Str(::aEstrsRegs[nContEstrs,nG,4],2)) + ","
					cBuffer += cCpo + "|"
					If nG > 1
						cListaCpos += ","
					Endif
					cListaCpos += cCpo
				Next
				Aadd(aRegCtrl[nContEstrs],cBuffer + CRLF)
				Aadd(aRegCtrl[nContEstrs],cListaCpos)
				Aadd(aRegCtrl[nContEstrs],::ConvBytes(Len(cBuffer),3))
				cQry := "select count(*) as TTLREG from " + RetSQLName(::aAliasRegs[nContEstrs])
				cQry += " " + ::aQueryRegs[nContEstrs]
				cAliasIP := GetNextAlias()
				cQry := ChangeQuery(cQry)
				dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQry),cAliasIP,.F.,.T.)
				DbSelectArea(cAliasIP)
				nTtlRegs += (cALiasIP)->TTLREG
				Aadd(aRegCtrl[nContEstrs],::ConvBytes((cALiasIP)->TTLREG,5))
				Aadd(aRegCtrl[nContEstrs],MD5(cBuffer,1) + CRLF)
				DbCloseArea()
			Next
			/*
				Exportacao dos registros
			*/
			nContEstrs := 0
			lGravacao  := .T.
			::oMtrOper:DefTitMtr(STR0014,::nMtrOper) //"Processando os registros de controle"
			lGravacao := ::GravaArqBin(::ConvBytes(nEstrs,2) + CRLF)
			While nContEstrs < nEstrs .And. lGravacao
				nContEstrs++
				lGravacao := ::GravaArqBin(::aAliasRegs[nContEstrs]) .And. ;
							::GravaArqBin(aRegCtrl[nContEstrs,3]) .And. ;
							::GravaArqBin(aRegCtrl[nContEstrs,4]) .And. ;
							::GravaArqBin(aRegCtrl[nContEstrs,5]) .And. ;
							::GravaArqBin(aRegCtrl[nContEstrs,1])
	        Enddo
	        If lGravacao
				nContEstrs := 0
				::oMtrOper:DefTtl(nTtlRegs+1,::nMtrOper)
				::oMtrOper:DefTitMtr(STR0015 + " " + AllTrim(::aItens[::nItemOper,2]),::nMtrOper) //"Processando "
				While nContEstrs < nEstrs .And. lGravacao
					nContEstrs++
					cQry := "select " + aRegCtrl[nContEstrs,2] + ",R_E_C_N_O_ from " + RetSQLName(::aAliasRegs[nContEstrs])
					cQry += " " + ::aQueryRegs[nContEstrs]
					cAliasIP := GetNextAlias()
					cQry := ChangeQuery(cQry)
					dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQry),cAliasIP,.F.,.T.)
					DbSelectArea(cAliasIP)
					lGravacao := .T.
					While !((cAliasIP)->(Eof())) .And. lGravacao
						cBuffer := ""
						For nG := 1 To Len(::aEstrsRegs[nContEstrs])
							cCpo := AllTrim(::aEstrsRegs[nContEstrs,nG,1])
							Do Case
								Case ::aEstrsRegs[nContEstrs,nG,2] == "C"
									cBuffer += AllTrim((cAliasIP)->&cCpo) + "|"
								Case ::aEstrsRegs[nContEstrs,nG,2] == "M"
									(::aAliasRegs[nContEstrs])->(DbGoto((cAliasIP)->R_E_C_N_O_))
									cBuffer += (::aAliasRegs[nContEstrs])->&cCpo + "|"
								Case ::aEstrsRegs[nContEstrs,nG,2] == "D"
									cCpo := (cAliasIP)->&cCpo 
									cCpo := Right(cCpo,2) + "/" + Substr(cCpo,5,2) + "/" + Left(cCpo,4)
									cBuffer += cCpo + "|"
								Case ::aEstrsRegs[nContEstrs,nG,2] == "L"
									cBuffer += (cAliasIP)->&cCpo + "|"
								Case ::aEstrsRegs[nContEstrs,nG,2] == "N"
									cBuffer += AllTrim(Str((cAliasIP)->&cCpo,::aEstrsRegs[nContEstrs,nG,3],::aEstrsRegs[nContEstrs,nG,4])) + "|"
							EndCase
						Next
						cBuffer := ::ConvBytes(Len(cBuffer),5) + cBuffer + CRLF
						If !(lGravacao := ::GravaArqBin(cBuffer))
							::cMsgOper += "        *** " + STR0016 + " - " + AllTrim(Str(::ErroLeituraGravacao)) + " ***" + CRLF //"Erro na gravacao dos registros"
						Endif
						(cAliasIP)->(DbSkip())
						::oMtrOper:Inc(::nMtrOper)
					Enddo
					DbCloseArea()
				Enddo
			Else
				::cMsgOper += "        *** " + STR0017 + " - " + AllTrim(Str(::ErroLeituraGravacao)) + " ***" + CRLF //Erro na gravacao do registro de verificacao"
			Endif
			::oMtrOper:Inc(::nMtrOper)
			::oMtrOper:DefTitMtr(AllTrim(::aItens[::nItemOper,2]),::nMtrOper)
			If lGravacao
				::cMsgOper += "        " + AllTrim(Str(nTtlRegs)) + " " + STR0018 +  CRLF //" registro(s) exportado(s)"
			Endif
			If !::FechaArqBin()
				::cMsgOper += "        *** " + STR0019 + Alltrim(::cArqRegs) + " - " + AllTrim(Str(::ErroLeituraGravacao)) + " / " + AllTrim(Str(::ErroFechamento)) + " ***" + CRLF //Erro no fechamento do arquivo "
				lGravacao := .F.
			Endif
		Else
			::cMsgOper += "        *** " + STR0020 + AllTrim(::cArqRegs) + " - " + AllTrim(Str(::ErroLeituraGravacao)) + " ***" + CRLF //"        *** Erro na criacao do arquivo "
			lGravacao := .F.
		Endif
	End Sequence
	ErrorBlock(bErro)
	If !lGravacao
		::cMsgOper += "        *** " + STR0021 + " ***" + CRLF //"        *** Ocorreram erros na operacao de exportacao ***"
	Endif
	RestArea(aArea)
Return(lGravacao)
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Metodo para importacao dos registros        ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/
Method ProcImpRegs() Class BPMImEx
	Local nCabs      := 0
	Local nContArqs  := 0
	Local nContRegs  := 0
	Local nTamReg    := 0
	Local nLenEstr   := 0
	Local nTtlRegs   := 0
	Local nRegsImp   := 0
	Local nLenReg    := 0
	Local nPos       := 0
	Local nG         := 0
	Local cFuncaoImp := ""
	Local cBuffer    := ""
	Local cBuffer2   := ""
	Local cListaCpos := ""
	Local cArq       := ""
	Local cCpo       := ""
	Local lLeGrava   := .F.
	Local lRet       := .T.
	Local lExCpo     := .F.
	Local aRegCtrl   := {}		//{arquivo, tamanho do header, tamanho do registro, qtde registros, md5 do header}
	Local aCpos      := {}
	Local aArea      := GetArea()
	Local bErro	     := {||}
		
	Private __cSelf__ := Self

	lLeGrava := .F.
	cArq := AllTrim(::cLocalGrv) + Lower(::cArqRegs) + ".txt"
	::aEstrsRegs := {}
	::aAliasRegs := {}
	::lErroExec  := .F.
	If File(cArq)
		bErro := ErrorBlock({|e| Self:TrataErro(e)})
		Begin Sequence
			Begin Transaction
				If ::AbreArqBin(cArq)
					If ::LeArqBin(@cBuffer,4)
						nCabs := ::ConvValor(Substr(cBuffer,1,2))
						If nCabs > 0
							lLeGrava := .T.
							nContArqs := 0
							::oMtrOper:DefTitMtr(STR0014,::nMtrOper) //"Processando os registros de controle"
							While nContArqs < nCabs .And. lLeGrava
								nContArqs++
								lLeGrava := ::LeArqBin(@cBuffer,29)	//27 + crlf
								If lLeGrava
									Aadd(::aAliasRegs,Array(5))
									::aAliasRegs[nContArqs,1] := Substr(cBuffer,01,03)	  				//alias do arquivo
									::aAliasRegs[nContArqs,2] := ::ConvValor(Substr(cBuffer,04,03))	//tamanho do header
									::aAliasRegs[nContArqs,4] := ::ConvValor(Substr(cBuffer,07,05))	//numero de registros
									::aAliasRegs[nContArqs,5] := Substr(cBuffer,12,16)			  		//MD5 do header
									nTtlRegs += ::aAliasRegs[nContArqs,4]
									lLeGrava := ::LeArqBin(@cBuffer,::aAliasRegs[nContArqs,2] + 2)		// + crlf
									//Monta array com os campos
									nPos := At("|",cBuffer)
									aCpos := {}
									nTamReg := 0
									While nPos > 0
										Aadd(aCpos,Array(4))		//{nome, tipo, tamanho, decimais
										nLenEstrs := Len(aCpos)
										cBuffer2 := Substr(cBuffer,1,nPos-1)
										cBuffer := Substr(cBuffer,nPos+1)
										//Tipo
										nPos := At(",",cBuffer2)
										aCpos[nLenEstrs,2] := Substr(cBuffer2,1,nPos-1)
										cBuffer2 := Substr(cBuffer2,nPos+1)
										//Tamanho
										nPos := At(",",cBuffer2)
										aCpos[nLenEstrs,3] := Val(Substr(cBuffer2,1,nPos-1))
										nTamReg += aCpos[nLenEstrs,3]
										cBuffer2 := Substr(cBuffer2,nPos+1)
										//Decimais
										nPos := At(",",cBuffer2)
										aCpos[nLenEstrs,4] := Val(Substr(cBuffer2,1,nPos-1))
										cBuffer2 := Substr(cBuffer2,nPos+1)
										//Nome
										aCpos[nLenEstrs,1] := Alltrim(cBuffer2)
										//
										nPos := At("|",cBuffer)
									Enddo
									::aAliasRegs[nContArqs,3] := nTamReg
									Aadd(::aEstrsRegs,aCpos)
								Endif
							Enddo
							If lLeGrava
								nContArqs := 0
								nRegsImp  := 0
								::oMtrOper:DefTitMtr(STR0015 + " " + AllTrim(::aItens[::nItemOper,2]),::nMtrOper)		//"Processando" 
								::oMtrOper:DefTtl(nTtlRegs+1,::nMtrOper)
								While nContArqs < nCabs .And. lLeGrava
									nContArqs++
									nContRegs := 0
									nRegImp   := 0
									nLenEstrs := Len(::aEstrsRegs[nContArqs])
									While nContRegs < ::aAliasRegs[nContArqs,4]
										nContRegs++
										lLeGrava := ::LeArqBin(@cBuffer,5)		//tamanho do registro
										If lLeGrava
											nLenReg  := ::ConvValor(cBuffer)
											lLeGrava := ::LeArqBin(@cBuffer,nLenReg + 2)		// + crlf
											If lLeGrava
												::aCposReg := {}
												nPos := At("|",cBuffer)
												For nG := 1 To nLenEstrs
													cCpo := Substr(cBuffer,1,nPos - 1)
													Do Case
														Case ::aEstrsRegs[nContArqs,nG,2] == "C"
															Aadd(::aCposReg,{::aEstrsRegs[nContArqs,nG,1],cCpo})
														Case ::aEstrsRegs[nContArqs,nG,2] == "M"
															Aadd(::aCposReg,{::aEstrsRegs[nContArqs,nG,1],cCpo})
														Case ::aEstrsRegs[nContArqs,nG,2] == "D"
															Aadd(::aCposReg,{::aEstrsRegs[nContArqs,nG,1],Ctod(cCpo)})
														Case ::aEstrsRegs[nContArqs,nG,2] == "N"
															Aadd(::aCposReg,{::aEstrsRegs[nContArqs,nG,1],Val(cCpo)})
														Case ::aEstrsRegs[nContArqs,nG,2] == "L"
															Aadd(::aCposReg,{::aEstrsRegs[nContArqs,nG,1],(cCpo=="T")})
													EndCase
													cBuffer := Substr(cBuffer,nPos+1)
													nPos := At("|",cBuffer)
												Next
												::cAliasReg := ::aAliasRegs[nContArqs,1]
												cFuncaoImp := AllTrim(::aItens[::nItemOper,5])
												cFuncaoImp += "(__cSelf__)"
												lRet := &cFuncaoImp.
												If lRet
													lExCpo := .F.
													For nG := 1 To Len(::aCposReg)
														nPos := (::aAliasRegs[nContArqs,1])->(FieldPos(::aCposReg[nG,1]))
														Aadd(::aCposReg[nG],nPos)
														If nPos > 0
															lExCpo := .T.
														Else
															::cMsgOper += "        *** " + ::aCposReg[nG,1] + " " + STR0022 + " ***" + CRLF //" nao encontrado na estrutura do registro "
														Endif
													Next
													If lExCpo
														RecLock(::aAliasRegs[nContArqs,1],.T.)
														For nG := 1 To Len(::aCposReg)
															(::aAliasRegs[nContArqs,1])->(FieldPut(::aCposReg[nG,3],::aCposReg[nG,2]))
														Next
														nRegsImp++
														(::aAliasRegs[nContArqs,1])->(MsUnLock())
													Endif
												Endif
											Else
												::cMsgOper += "        *** " + STR0023 + " " + AllTrim(Str(nContRegs)) + " ***" + CRLF //Erro na leitura do registro "
											Endif
										Else
											::cMsgOper += "        *** " + STR0024 + " " + AllTrim(Str(nContRegs)) + CRLF //Erro na obtencao do tamanho do registro"
										Endif
										::oMtrOper:Inc(::nMtrOper)
									Enddo
								Enddo
								DbCommitAll()
								::oMtrOper:Inc(::nMtrOper)
							Else
								::cMsgOper += "        *** " + STR0025 + " - " + AllTrim(Str(::ErroLeituraGravacao)) +  " ***" + CRLF //"Erro na montagem do cabecalho do arquivo"
							Endif
						Else
							::cMsgOper += "        *** " + STR0026 + " " + Alltrim(::cArqRegs) + " - " + AllTrim(Str(::ErroLeituraGravacao)) +  " ***" + CRLF //"Nao encontrado o cabecalho do arquivo"
						Endif
					Endif
					::oMtrOper:DefTitMtr(AllTrim(::aItens[::nItemOper,2]),::nMtrOper)
					If lLeGrava
						::cMsgOper += "         " + STR0027 + " " + AllTrim(Str(nRegsImp)) + " / " + AllTrim(Str(nTtlRegs)) + " " + STR0028 +  CRLF //"Importado(s)"###" registro(s)"
					Endif
					If !::FechaArqBin()
						::cMsgOper += "        *** " + STR0019 + " " + Alltrim(::cArqRegs) + " - " + AllTrim(Str(::ErroLeituraGravacao)) + " / " + AllTrim(Str(::ErroFechamento)) + " ***" + CRLF //"Erro no fechamento do arquivo"
					Endif
				Else
					::cMsgOper += CRLF + "        *** " + STR0029 + " " + AllTrim(::cArqRegs) + " - " + AllTrim(Str(::ErroLeituraGravacao)) + " ***" + CRLF //"Erro na abertura do arquivo"
				Endif
			End Transaction
		End Sequence
		ErrorBlock(bErro)
		If ::lErroExec
			DisarmTransaction()
		Endif
	Else
		::cMsgOper += CRLF + "        *** " + STR0030 + " " + cArq + " " + STR0045 + " ***" + CRLF //"O arquivo"###" nao encontrado"
	Endif
	::cAliasReg := ""
	If !lLeGrava
		::cMsgOper += "        *** " + STR0031 + " ***" + CRLF //"Ocorreram erros na operacao de importacao"
	Endif
	RestArea(aArea)
Return(lLeGrava)
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Metodo para exportacao dos arquivos³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/
Method Exportar() Class BPMImEx
	Local nG        := 0
	Local nLenItens := 0
	Local aItens    := {}
	Local lRet      := .T.
	
	Private __cSelf__ := Self

	//Verificando os itens selecionados	
	nG := 0
	::nItemOper := 0
	nLenItens := Len(::aItens)
	lRet := .T.
	While (nG < nLenItens) .And. lRet
		nG++
		If ::aItens[nG,1]
			If Empty(::aItens[nG,3])
				MsgAlert(STR0032,STR0033) //"Ha itens selecionados com o nome do arquivo em branco."###"BPM - Exportacao"
				lRet := .F.
			Else
				Aadd(aItens,::aItens[nG,2])
			Endif
		Endif
	Enddo
	If lRet
		If Empty(aItens)
			MsgAlert(STR0034,STR0033) //"Nao ha itens selecionados para esta operacao."  "BPM - Exportacao"
		Else
			If ::VerifLocalGrv()
				If MsgYesNo(STR0046,STR0033)		//"Confirma a exportacao dos dados ?" "BPM - Exportacao"
					__cSelf__ := Self
					::cMsgOper := STR0035 + CRLF //"BPM - Exportacao de arquivos"
					::cMsgOper += STR0036 + " " + ::cLocalGrv + CRLF + CRLF //"Localizacao do(s) arquivo(s): "
					::cMsgOper += STR0037 + CRLF //"Dados da operacao"
					::cMsgOper += "----------------------------------------------------------------------------------------------------------------------------------------------------------"
					::oMtrOper := BPMMeter():New(::oBrwItens:oParent,Len(aItens),STR0038,aItens) //"Executando a exportacao dos itens"
					::nItemOper := 0
					::nMtrOper  := 0
					::lErroExec := .F.
					lRet        := .T.
					nG := 0
					While nG < nLenItens .And. lRet
						nG++
						If ::aItens[nG,1]
							If ::lErroExec
								lRet := MsgYesNo(STR0047 + " " + AllTrim(::aItens[::nItemOper,2]) + ". " + STR0048,STR0033) //"Ocorreram erros durante a execucao sobre"  "Deseja continuar com os demais itens ?" "BPM - Exportacao"
							Endif
							If lRet
								::lErroExec := .F.
								::nItemOper := nG
								::nMtrOper++
								::oMtrOper:DefTitMtr(STR0049 + " " + AllTrim(::aItens[nG,2]),::nMtrOper)		//"Preparando os dados de"
								::cArqRegs := ::aItens[nG,3]
								::cMsgOper += CRLF + AllTrim(::aItens[nG,2]) + CRLF
								::cMsgOper += "        " + STR0039 + " " + ::cArqRegs + CRLF //Arquivo criado:"
								cMetodo := AllTrim(::aItens[nG,4])
								cMetodo += "(__cSelf__)"
								&cMetodo.
								::ProcExpRegs()
							Endif
						Endif
					Enddo
					For nG := 1 To nLenItens
						::aItens[nG,1] := .F.
					Next
					__cSelf := Nil
					::oMtrOper:Free()
					::ExbMsgOper()
				Endif
			Endif
		Endif
	Endif
	__cSelf__ := Nil
Return(lRet)
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Metodo para importacao dos arquivos³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/
Method Importar() Class BPMImEx
	Local nG        := 0
	Local nLenItens := 0
	Local cArq      := ""
	Local lRet      := .T.
	Local aItens    := {}
	Local aArqs     := {}
	
	Private __cSelf__ := Self

	//Verificando os itens selecionados	
	nG := 0
	nLenItens := Len(::aItens)
	lRet := .T.
	If ::VerifLocalGrv()
		While (nG < nLenItens) .And. lRet
			nG++
			If ::aItens[nG,1]
				If Empty(::aItens[nG,3])
					MsgAlert(STR0032,STR0040)		//"Ha itens selecionados com o nome do arquivo em branco." "BPM - Importacao"
					lRet := .F.
				Else
					If !File(Alltrim(::cLocalGrv) + ::aItens[nG,3] + ".txt")
						Aadd(aArqs,Alltrim(::cLocalGrv) + ::aItens[nG,3] + ".txt")
					Endif
					Aadd(aItens,::aItens[nG,2])
				Endif
			Endif
		Enddo
		If lRet
			If Empty(aItens)
				MsgAlert(STR0034,STR0040) //"Nao ha itens selecionados para esta operacao." "BPM - Importacao"
			Else
				If !Empty(aArqs)
					cArq := STR0041 //"Nao encontrado(s) o(s) seguinte(s) arquivo(s):"
					For nG := 1 To Len(aArqs)
						cArq += CRLF + aArqs[nG]
					Next
					MsgAlert(cArq,STR0040)		//"BPM - Importacao"
					lRet := .F.
				Else
					If MsgYesNo(STR0042,STR0040) //"Confirma a importacao dos dados ?"  "BPM - Importacao"
						__cSelf__ := Self
						::cMsgOper := STR0050 + CRLF		//"BPM - Importacao de arquivos"
						::cMsgOper += STR0036 + " " + ::cLocalGrv + CRLF + CRLF		//"Localizacao do(s) arquivo(s): 
						::cMsgOper += STR0037 + CRLF		//"Dados da operacao"
						::cMsgOper += "----------------------------------------------------------------------------------------------------------------------------------------------------------"
						::oMtrOper := BPMMeter():New(::oBrwItens:oParent,Len(aItens),STR0043,aItens) //"Executando a importacao dos itens"
						::nMtrOper  := 0
						::nItemOper := 0
						::lErroExec := .F.
						lRet        := .T.
						nG := 0
						While nG < nLenItens .And. lRet
							nG++
							If ::aItens[nG,1]
								If ::lErroExec
									lRet := MsgYesNo(STR0047 + AllTrim(::aItens[::nItemOper,2]) + ". " + STR0048,STR0040) //"Ocorreram erros durante a execucao sobre" "Deseja continuar com os demais itens ?" "BPM - Importacao"
								Endif
								If lRet
									::lErroExec := .F.
									::nMtrOper++
									::nItemOper := nG
									::oMtrOper:DefTitMtr(STR0049 + " " + AllTrim(::aItens[nG,2]),::nMtrOper)		//"Preparando os dados de 
									::cArqRegs := ::aItens[nG,3]
									::cMsgOper += CRLF + AllTrim(::aItens[nG,2]) + CRLF
									::cMsgOper += "        " + STR0044 + " " + ::cArqRegs + CRLF //Arquivo processado:"
									::xCargo  := ""
									::ProcImpRegs()
								Endif
							Endif
						Enddo
						For nG := 1 To nLenItens
							::aItens[nG,1] := .F.
						Next
						__cSelf := Nil
						::oMtrOper:Free()
						::ExbMsgOper()
					Endif
				Endif
			Endif
		Endif
	Endif
Return(lRet)
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Metodos para manipulacao dos arquivos em formato binario³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/
Method CriaArqBin(cArq) Class BPMImEx
	Local lRet := .F.
	
	::ErroCriacao    := 0
	::ErroAbertura   := 0
	::ErroLeituraGravacao   := 0
	::ErroFechamento := 0
	::nLimBuffer     := 2048
	::cBufGrv        := ""
	::nHdlArq := FCreate(cArq,FC_NORMAL)
	::ErroCriacao := FError()
	lRet := (::nHdlArq > 0)
Return(lRet)
/**/
Method AbreArqBin(cArq) Class BPMImEx
	Local lRet := .F.
	
	::ErroCriacao    := 0
	::ErroLeituraGravacao   := 0
	::ErroFechamento := 0
	::ErroAbertura   := 0
	::nLimBuffer     := 2048
	::cBufGrv        := ""
	::nHdlArq := FOpen(cArq,FO_READ)
	::ErroAbertura := FError()
	lRet := (::nHdlArq > 0)
Return(lRet)
/**/	
Method MovePosArqBin(nBytes) Class BPMImEx
	Local nRet := 0
	
	If ::nHdlArq <> 0
		nRet := FSeek(::nHdlArq,nBytes,FS_SET)
	Endif
Return(nRet)
/**/
Method LeArqBin(cBuffer,nBytes) Class BPMImEx
	Local lRet    := .F.
	Local nLidos  := 0

	::ErroLeituraGravacao := 0	
	If ::nHdlArq <> 0
		cBuffer := ""
		nLidos := FRead(::nHdlArq,@cBuffer,nBytes)
		::ErroLeituraGravacao := FError()
		lRet := (::ErroLeituraGravacao == 0)
	Endif
Return(lRet)
/**/
Method GravaArqBin(cBuffer) Class BPMImEx
	Local lRet  := .F.
	Local cBuf  := ""
	Local nGrvs := 0

	::ErroLeituraGravacao   := 0	
	If ::nHdlArq <> 0
		::cBufGrv += cBuffer
		lRet := .T.
		If Len(::cBufGrv) > ::nLimBuffer
			cBuf := Substr(::cBufGrv,1,::nLimBuffer)
			nGrvs := FWrite(::nHdlArq,@cBuf,::nLimBuffer)
			If nGrvs <> ::nLimBuffer
				lRet := .F.
				::ErroLeituraGravacao := FError()
			Else
				::cBufGrv := Substr(::cBufGrv,::nLimBuffer+1)
				lRet := .T.
			Endif
		Endif
	Endif
Return(lRet)
/**/
Method FechaArqBin() Class BPMImEx
	Local lRet  := .T.
	Local nGrvs := 0

	::ErroFechamento := 0
	If ::nHdlArq > 0
		If !Empty(::cBufGrv)
			::ErroLeituraGravacao := 0
			::nLimBuffer := Len(::cBufGrv)
			nGrvs := FWrite(::nHdlArq,@::cBufGrv,::nLimBuffer)
			lRet := (nGrvs == ::nLimBuffer)
			::ErroLeituraGravacao := Ferror()
			lRet := (::ErroLeituraGravacao == 0)
		Endif
		FClose(::nHdlArq)
		::ErroFechamento := Ferror()
		lRet := (lRet .And. ::ErroFechamento == 0)
		::cBufGrv    := ""
		::nLimBuffer := 0
		::nHdlArq    := 0
	Endif
Return(lRet)