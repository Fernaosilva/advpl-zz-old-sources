#INCLUDE "protheus.ch"
#INCLUDE "BPMDOC.ch"
#INCLUDE "bpmprocinc.ch"

Class BPMDoc from TDGiDocument
	Data cProc
	Data cVersao
	Data nShapes
	Data aShapes
	Data cStatus
	Data cErro
	 
	Method New(oControl) CONSTRUCTOR
	Method GrvDoc()
	Method CarDoc(nRegIP4)
	Method ExcDoc()
	Method GerIDSh()
	Method EditInit()
	Method ViewInit()
EndClass

Method New(oControl,cTitulo) Class BPMDoc
:New(oControl)

	::cCaption := AllTrim(cTitulo)
	::Align    := CONTROL_ALIGN_ALLCLIENT
	::nShapes  := 0
	::aShapes  := {}
	::cProc    := ""
	::cVersao  := ""
	::Align    := CONTROL_ALIGN_ALLCLIENT	
	::cStatus  := BPM_PROC_STAT_DESENV //"1"
	
	::DocInit()
Return Self

Method CarDoc(nRegIP4,lMeter,oMtr) Class BPMDoc
	Local oMeter
	Local nG        := 0
	Local aShapes   := {}
	
	Default nRegIP4 := IP4->(Recno())
	Default lMeter  := .T.

	IP4->(DbGoTo(nRegIP4))
	::cProc   := IP4->IP4_PROC
	::cVersao := IP4->IP4_VRPROC
	::cStatus := IP4->IP4_SATUS
	::aShapes := {}
	aShapes := ::GetShapes()
	nShapes := 0
	aArea := GetArea()
	If lMeter
		If oMtr == Nil
			oMeter := BPMMeter():New(::oParent:oWnd,1,STR0001) //"Verificando propriedades dos Shapes. Aguarde."
			oMeter:DefTTL(Len(aShapes) + 1)
		Else
			oMtr:nTotal := Len(aShapes) + 1
			oMtr:Set(0)
		Endif
	Endif
	For nG := 1 To Len(aShapes)
		aShapes[nG]:oDoc    := Self
		aShapes[nG]:cProc   := ::cProc
		aShapes[nG]:cVersao := ::cVersao
		Aadd(::aShapes,{aShapes[nG],.F.})
		nShapes := Max(nShapes,aShapes[nG]:nID)
		If IP5->(DbSeek(xFilial("IP5") + ::cProc + ::cVersao + StrZero(aShapes[nG]:nID,TamSX3("IP5_ATIVID")[1])))
			aShapes[nG]:nRegIP5 := IP5->(Recno())
			aShapes[nG]:cForm   := IP5->IP5_FORM
		Else
			aShapes[nG]:nRegIP5 := 0
			aShapes[nG]:cForm   := ""
		Endif
		If lMeter
			If oMtr == Nil
				oMeter:Inc()
			Else
				oMtr:Set(nG)
			Endif
		Endif
	Next
	::nShapes := nShapes
	If lMeter
		If oMtr == Nil
			oMeter:Inc()
			oMeter:Free()
		Else
			oMtr:Set(oMtr:nTotal)
		Endif
	Endif
Return

Method GrvDoc(lMeter,oMtr) Class BPMDoc
	Local oMeter
	Local aArea   := {}
	Local aShapes := {}
	Local cBuffer := ""
	Local cFilIP  := ""
	Local cAtivid := ""
	Local nG      := 0
	Local nPos    := 0
	
	Default lMeter := .T.
		
	aArea   := GetArea()
	aShapes := ::GetShapes()
	If lMeter
		If oMtr == Nil
			oMeter  := BPMMeter():New(::oParent:oWnd,1,STR0002) //"Atualizando as propriedades dos Shapes. Aguarde."
			oMeter:DefTTL(Len(aShapes)+1,1)
		Else
			oMtr:nTotal := Len(aShapes) + 1
			oMtr:Set(0)
		Endif
	Endif
	For nG := 1 To Len(aShapes)
		nPos := Ascan(::aShapes,{|aSh| aSh[1]:nID == aShapes[nG]:nID})
		If nPos <> 0
			::aShapes[nPos,2] := .T.
		Endif
		aShapes[nG]:cProc   := ::cProc
		aShapes[nG]:cVersao := ::cVersao
		cAtivid := StrZero(aShapes[nG]:nID,TamSX3("IP5_ATIVID")[1])
		If aShapes[nG]:nRegIP5 == 0
			RecLock("IP5",.T.)
			Replace IP5_FILIAL	With xFilial("IP5")
			Replace IP5_PROC	With ::cProc
			Replace IP5_VRPROC	With ::cVersao
			Replace IP5_ATIVID	With cAtivid
			Replace IP5_SHAPE	With aShapes[nG]:cShape		
		Else
			IP5->(DbGoto(aShapes[nG]:nRegIP5))
			RecLock("IP5",.F.)
		Endif
		Replace IP5_FORM With aShapes[nG]:RetValProp("CFORMULARIO")
		IP5->(MsUnLock())
		IP5->(FkCommit())
		aShapes[nG]:GrvPropsSh()	//grava os valores das propriedades do shape
		aShapes[nG]:LimpaProp()		//"esvazia" as propriedades que nao serao gravadas no stream
		If lMeter
			If oMtr == Nil
				oMeter:Inc()
			Else
				oMtr:Set(nG)
			Endif
		Endif
	Next
	If lMeter
		If oMtr == Nil
			oMeter:Inc()
		Else
			oMtr:Set(oMtr:nTotal)
		Endif
	Endif
	//Excluindo os shapes apagados pelo usuario
	nH := Len(::aShapes)
	If lMeter
		If oMtr == Nil
			oMeter:Reset()
			oMeter:DefTTL(nH+1)
		Else
			oMtr:nTotal := nH + 1
			oMtr:Set(0)
		Endif
	Endif
	cFilIP  := xFilial("IP5")
	cAtivid := ""
	For nG := 1 To nH
		If !::aShapes[nG,2]
			::aShapes[nG,1]:cProc   := ::cProc
			::aShapes[nG,1]:cVersao := ::cVersao
			::aShapes[nG,1]:ExcPropsSh()
			//shapes
			IP5->(DbSeek(cFilIP + ::cProc + ::cVersao + cAtivid))
			While !(IP5->(Eof())) .And. IP5->IP5_FILIAL == cFilIP .And. IP5->IP5_PROC == ::cProc .And. IP5->IP5_VRPROC == ::cVersao .And. IP5->IP5_ATIVID == cAtivid
				RecLock("IP5",.F.)
				IP5->(DbDelete())
				IP5->(MsUnLock())
				IP5->(DbSkip())
			Enddo
		Endif
		If lMeter
			If oMtr == Nil
				oMeter:Inc()
			Else
				oMtr:Set(nG)
			Endif
		Endif
	Next
	IP5->(DbCommit())
	If lMeter
		If oMtr == Nil
			oMeter:Inc()
			oMeter:Free()
		Else
			oMtr:Set(oMtr:nTotal)
		Endif
	Endif
	::aShapes := {}
	::Save(@cBuffer)
	For nG := 1 To Len(aShapes)
		Aadd(::aShapes,{aShapes[nG],.F.})
	Next
Return cBuffer

Method ExcDoc(lMeter) Class BPMDoc
	Local aShapes := {}
	Local nG      := 0
	
	Default lMeter := .T.
		
	aShapes := ::GetShapes()
	oMeter  := BPMMeter():New(::oParent:oWnd,1,STR0003) //"Apagando shapes e as suas propriedades. Aguarde."
	oMeter:DefTTL(Len(aShapes),1)
	For nG := 1 To Len(aShapes)
		IP5->(DbGoto(aShapes[nG]:nRegIP5))
		RecLock("IP5",.F.)
		aShapes[nG]:cProc   := ::cProc
		aShapes[nG]:cVersao := ::cVersao
		aShapes[Ng]:ExcPropsSh()
		IP5->(DbDelete())
		oMeter:Inc()
	Next
	IP5->(DbCommit())
	oMeter:Free()
Return

Method GerIDSh() Class BPMDoc
	Local nID := 0
	
	nID := ::nShapes
	nId++
	::nShapes := nId
Return nID

Method EditInit() Class BPMDoc
	::oParent:oShBox := BPMShPad():New(Self)
	//::oParent:oShBox:lReadOnly := .T.
Return

Method ViewInit() Class BPMDoc
Return