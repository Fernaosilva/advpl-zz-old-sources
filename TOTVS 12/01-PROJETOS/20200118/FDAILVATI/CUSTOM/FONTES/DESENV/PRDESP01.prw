#include 'protheus.ch'
#include 'parmtype.ch'

//-------------------------------------------------------------------
/*/{Protheus.doc} PRDESP01
Apresenta a especificação do produto posicionado.
@author  
@since   13/08/2019
@version P12 V1.17
/*/
//-------------------------------------------------------------------
User Function PRDESP01()
	Private aHeadEsp	:= {}
	Private aColsEsp	:= {}

	If GetArq()
		ViewEsp()
	Else
		HELP(' ',1, "ESPPROD" ,, "Nenhum documento foi encontrado para este produto.",2,0,,,,,, {"Informe o administrador do sistema."})
	EndIf

	aHeadEsp	:= Nil
	aColsEsp	:= Nil
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GetArq
Captura os arquivos do produto posicionado.
@author  
@since   13/08/2019
@version P12 V1.17
/*/
//-------------------------------------------------------------------
Static Function GetArq()
	Local lRet		:= .F.
	Local cDirDoc	:= AllTrim(GetMv("CT_DIRPRD", .F., "C:\totvs\Testes"))
	Local aFiles	:= {}
	Local nX		:= 0
	Local cBarra	:= IIf(IsSrvUnix(), "/","\")

	If Empty(cDirDoc)
		HELP(' ',1, "ESPPROD" ,, "Diretório dos documentos não parametrizado.",2,0,,,,,, {"Informe o administrador do sistema"})
	Else
		If Rat(cBarra, cDirDoc) != Len(cDirDoc)
			cDirDoc += cBarra
		EndIf
		aFiles	:= Directory(cDirDoc + "*.*")

		If Len(aFiles) > 0
			Aadd(aHeadEsp, {"Cód. Produto", "CODPRO", "@!", TamSX3("B1_COD")[1], TamSX3("B1_COD")[2],;
				"", /* SX3->X3_USADO */"", "C", "", "R", "", ""})

			Aadd(aHeadEsp, {"Desc. Produto", "DESPRO", "@!", TamSX3("B1_DESC")[1], TamSX3("B1_DESC")[2],;
				"", /* SX3->X3_USADO */"", "C", "", "R", "", ""})

			Aadd(aHeadEsp, {"Documento", "DOCPRO", "", 200, 0,;
				"", /* SX3->X3_USADO */"", "C", "", "R", "", ""})
		EndIf

		For nX := 1 To Len(aFiles)
			If AllTrim(SB1->B1_COD) $ AllTrim(aFiles[nX, 1])
				lRet := .T.

				Aadd(aColsEsp, {SB1->B1_COD, SB1->B1_DESC, cDirDoc + AllTrim(aFiles[nX, 1]), .F.})
			EndIf
		Next nX
	EndIf
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewEsp
Tela de visualização dos documentos de especificação.
@author  
@since   13/08/2019
@version P12 V1.17
/*/
//-------------------------------------------------------------------
Static Function ViewEsp()
	Local cAllTrue		:= "AllwaysTrue"
	Local aPos			:= {}
	Local aAlterFields	:= {}
	Local bOk			:= {|| oDlgEsp:End()}
	Local bCancel		:= {|| oDlgEsp:End()}
	Local oFWDSize		:= Nil
	Local oDlgEsp		:= Nil
	Local oGetSB1		:= Nil
	Local oGetDad		:= Nil

	oFWDSize := FwDefSize():New(.T.)
	oFWDSize:Process()
	aPos := {oFWDSize:aWindSize[1], oFWDSize:aWindSize[2], oFWDSize:aWindSize[3], oFWDSize:aWindSize[4]}

	oDlgEsp := TDialog():New(aPos[1], aPos[2], aPos[3], aPos[4], "Especificação do Produto",,,,,,,, GetWndDefault(), .T.)

	oGetSB1 := MsmGet():New("SB1",, 2,,,,,,,,,,, oDlgEsp)

	oGetDad := MsNewGetDados():New(0, 0, 600, 400, 0, cAllTrue, cAllTrue,, aAlterFields,,;
		999, cAllTrue, "", cAllTrue, oDlgEsp, aHeadEsp, aColsEsp)

	EnchoiceBar(oDlgEsp, bOk, bCancel,,,,, .F., .F., .F., .T., .F.)

	oGetSB1:oBox:Align			:= CONTROL_ALIGN_TOP
	oGetDad:oBrowse:bLDblClick	:= {|| Processa({|| ClickLine(oGetDad), "Custom Brasil", "", .F.})}
	oGetDad:oBrowse:Align		:= CONTROL_ALIGN_ALLCLIENT

	oDlgEsp:Activate(,,, .T., {|| .T.},,,,)
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ClickLine
Função auxiliar para ação do duplo clique na linha.
@author  
@since   13/08/2019
@version P12 V1.17
/*/
//-------------------------------------------------------------------
Static Function ClickLine(oGet)
	Local lOk		:= .T.
	Local cLocArq	:= GetTempPath(.T.)
	Local cArqOrig	:= ""
	Local cMsgErro	:= ""
	Local cBarra	:= IIf(IsSrvUnix(), "/","\")
	Local cTempSrv	:= cBarra + "temp" + cBarra

	Default oGet	:= Nil

	If ValType(oGet) == "O"
		ProcRegua(-1)

		cArqOrig := GDFieldGet("DOCPRO", oGet:oBrowse:nAt,, oGet:aHeader, oGet:aCols)

		If Empty(cArqOrig)
			lOk := .F.
			cMsgErro := "Não foi possível identificar o documento original!"
		Else
			IncProc("Consultando arquivo para download...")

			If File(cArqOrig)
				If CpyT2S(cArqOrig, cTempSrv)
					cTempSrv += SubStr(cArqOrig, RAt(cBarra, cArqOrig) + 1)
					If CpyS2T(cTempSrv, cLocArq)
						cLocArq += SubStr(cArqOrig, RAt(cBarra, cArqOrig) + 1)

						If !(File(cLocArq, 2))
							lOk := .F.
						EndIf
					Else
						lOk := .F.
					EndIf

					FErase(cTempSrv)
				Else
					lOk := .F.
				EndIf

				If !(lOk)
					cMsgErro := "Um erro inesperado ocorreu ao baixar o documento " + cArqOrig + " do servidor!"
				EndIf
			Else
				lOk := .F.
				cMsgErro := "O documento " + cArqOrig + " não foi encontrado no servidor!"
			EndIf
		EndIf

		If lOk
			ShellExecute("open", cLocArq, "","" , 1)
		Else
			HELP(' ',1, "ESPPROD",, cMsgErro,2,0,,,,,, {"Informe o administrador do sistema."})
		EndIf
	EndIf
Return