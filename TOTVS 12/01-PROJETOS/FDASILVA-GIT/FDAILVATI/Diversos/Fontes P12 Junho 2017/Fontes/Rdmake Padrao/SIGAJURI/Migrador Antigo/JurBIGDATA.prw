#include "totvs.ch"
#include "fileio.ch"

#DEFINE ERROR "JurBigData: ERROR - "

#DEFINE TYPE_ARRAY 1
#DEFINE TYPE_CTREE 2
#DEFINE TYPE_FILE  3

#DEFINE MAX_SIZE 1048575

#DEFINE DATA   1
#DEFINE LENGTH 2

CLASS JurBigData FROM JurBase

	Data lActivate
	Data lEncode
	Data nType
	Data aData
	Data nAt
	Data nTotal
	Data nLenthData
	Data aStruct
	Data cTMP
	Data cAlias
	Data cFile
	Data nHdl

	Method New() CONSTRUCTOR
	Method Activate()
	Method DeActivate()
	Method Destroy()
	Method SetAsArray()
	Method SetAsCTMP()
	Method SetAsFile()
	Method HasMore()
	Method Clear()
	Method Get()
	Method Set(xData)
	
ENDCLASS

//-----------------------------------------------------------------
Method New(cType, lEncode) CLASS JurBigData

Default cType   := TYPE_ARRAY
Default lEncode := .F.

	_Super:New()
	::lActivate  := .F.
	::lEncode    := lEncode
	::nAt        := 1
	::nTotal     := 0
	::nLenthData := 0
	::aStruct    := {}
	::cTMP       := ""
	::cAlias     := I18N( "JurBD_#1_#2", {AllTrim(Str(ThreadID())), FWUUID(Str(Seconds()))} )
	::cFile      := "\"+CurDir()+::cAlias+".txt"
	::nHdl       := 0

	Do Case
		Case cType == TYPE_ARRAY
			::SetAsArray()
		Case cType == TYPE_CTREE 
			::SetAsCTMP()
		Case cType == TYPE_FILE 
			::SetAsFile()
	End Case

Return Self

Method Activate() CLASS JurBigData
Local lOk := .F.

	If !::lActivate

		Do Case
			Case ::nType == TYPE_ARRAY
				::aData := {}
				lOk     := .T.
	
			Case ::nType == TYPE_CTREE
				::aStruct := { {"SIZE", "N", 1000000 ,0}, {"CONTENT", "M", 10,0} }
				::cTMP    := FWOPENTEMP(::cAlias, ::aStruct)
				lOk       := (Select(::cAlias) > 0)
	
			Case ::nType == TYPE_FILE
				::nHdl  := FCREATE(::cFile)
				If !( lOk := (::nHdl <> -1) )
					Self:SetError(ERROR+"Can't create file. (FError #1)", {Str(Ferror())})
				EndIf
	
		End Case
	
	EndIf

	::lActivate := lOk	

Return lOk

Method DeActivate() CLASS JurBigData
Local lOk := .F.
local nI

	If lOk := ::lActivate
		Do Case
			Case ::nType == TYPE_ARRAY
				::aData := {}
	
			Case ::nType == TYPE_CTREE
				FWCLOSETEMP(::cAlias)
	
			Case ::nType == TYPE_FILE
	
				For nI := 1 to 1000
					If FCLOSE(::nHdl)
						If lOk := (FErase(::cFile) != -1)
							Exit
						Else
							Self:SetError(ERROR+"Can't erase file(#1). (FError #2)", {::cFile, Str(Ferror())})
						EndIf
					EndIf
					Sleep(10)
				Next
	
		End Case
	EndIf

Return lOk

Method Destroy() CLASS JurBigData

	::DeActivate()

	FreeObj(Self)

Return Nil

Method SetAsArray() CLASS JurBigData
	::nType := TYPE_ARRAY
Return Nil

Method SetAsCTMP() CLASS JurBigData
	::nType := TYPE_CTREE
Return Nil

Method SetAsFile() CLASS JurBigData
	::nType := TYPE_FILE
Return Nil

Method HasMore() CLASS JurBigData
Local lOk := .F.

	If ::lActivate
		lOk := (::nAt <= ::nTotal)
	EndIf

Return lOk

Method Clear() CLASS JurBigData
Local lOk := .F.

	If ::lActivate

		::nAt       := 1
		::nTotal    := 0

		Do Case
			Case ::nType == TYPE_ARRAY
				::aData := {}
				lOk     := .T.
		
			Case ::nType == TYPE_CTREE
				(::cAlias)->(__dbZap())

			Case ::nType == TYPE_FILE
				If FCLOSE(::nHdl)
					If FErase(::cFile) == -1
						Self:SetError(ERROR+"Can't erase file(#1). (FError #2)", {::cFile, Str(Ferror())})
					Else
						::nHdl  := FCREATE(::cFile)
						If !( lOk := (::nHdl <> -1) )
							Self:SetError(ERROR+"Can't create file. (FError #1)", {Str(Ferror())})
						EndIf
					EndIf
				EndIf

		End Case

	EndIf

Return lOk

Method Get(nPos) CLASS JurBigData
Local cRet   := ""
Local lForce := .F.
Local nI

Default nPos := 0

	If ::lActivate

		If nPos > 0 .and. nPos <= ::nTotal
			lForce := .T.
		Else
			nPos := ::nAt
		EndIf

		Do Case
			Case ::nType == TYPE_ARRAY
				If !Empty(::aData)
					If lForce .Or. ::HasMore()
						cRet := ::aData[nPos][DATA]
					EndIf
				EndIf

			Case ::nType == TYPE_CTREE
				If lForce .Or. ::HasMore()
					(::cAlias)->(dbGoto(nPos))
					cRet := (::cAlias)->CONTENT
				EndIf

			Case ::nType == TYPE_FILE
				If lForce .Or. ::HasMore()
					FSEEK(::nHdl, 0)
					for nI := 1 to nPos
						FSEEK(::nHdl, 1, MAX_SIZE)
					Next
					cRet := FReadStr(::nHdl, MAX_SIZE)
				EndIf

		End Case

		::nAt++

		If ::lEncode .And. !Empty(cRet)
			cRet := Decode64(cRet)
		EndIf

	EndIf

Return cRet

Method Set(cData) CLASS JurBigData
Local lOk      := .F.
Local nSize    := 0

Default cData := ""

	If ::lActivate

		If lOk := !Empty(cData)

			If ::lEncode
				cData := Encode64(cData)
			EndIf
			nSize := Len(cData)
			::nLenthData += nSize

			::nTotal++

			Do Case
				Case ::nType == TYPE_ARRAY
					aAdd(::aData, {cData, nSize})
	
				Case ::nType == TYPE_CTREE
					(::cAlias)->(dbAppend(.F.))
					(::cAlias)->CONTENT := cData
					(::cAlias)->SIZE    := nSize
					(::cAlias)->(dbRUnlock())

				Case ::nType == TYPE_FILE
					FSEEK(::nHdl, 0, 2)
					If !(lOk := (FWrite(::nHdl, cData) == nSize))
						Self:SetError(ERROR+"Can't set value on file (#1). (FError #1)", {::cFile, Str(Ferror())})
					EndIf
					::nTotal := Ceiling(::nLenthData / MAX_SIZE)

			End Case

		Else
			Self:SetError(ERROR+"Content is null.")
		EndIf
		
	Else
		Self:SetError(ERROR+"JurBigData: ERROR - Class is not activated.")
	EndIf

Return lOk