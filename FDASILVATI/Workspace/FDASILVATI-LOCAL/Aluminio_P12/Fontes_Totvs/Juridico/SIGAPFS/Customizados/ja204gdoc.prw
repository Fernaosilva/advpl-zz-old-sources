#include "protheus.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} JA204GDoc
Ponto de entrada apos a geração dos relatórios da emissão de fatura
e gravação do alias NXM (Documentos Relacionados)

@author Daniel Magalhaes
@since 05/10/2012
@version 1.0
/*/
//-------------------------------------------------------------------
User Function JA204GDoc()
Local aArea    := GetArea()
Local aDocs    := {}
Local aOper    := {}
Local cCodEscr := ParamIXB[1] //Codigo do escritorio
Local cCodFatr := ParamIXB[2] //Codigo da fatura
Local aParams  := ParamIXB[3] //Parametros da emissao da rotina JURA203
Local aRelat   := ParamIXB[4] //Relatorios selecionados ao refazer a fatura
Local nOrdNXM  := 0
Local nFor     := 0
Local cChave   := ""
Local cNewFile := Upper(AllTrim(cCodFatr)+".pdf")
Local cFileOri := ""
Local cRootIni := GetSrvProfString( "RootPath", "" )
Local cRoot    := GetMV( "MV_JIMGFT ", Nil, cRootIni )
Local cPstDest := GetPasFat(cCodEscr, cCodFatr) //GetMV( "MV_JPASFAT", Nil, "" )
Local lUniRelat:= .F.
Local aDirPdf  := {}
Local aPutDir  := {}
Local aPutNXM  := {}

//Verifica os novos nomes de arquivos que a funcao J204getdocs nao contempla.
cRoot    := Alltrim(cRoot)
cPstDest := Alltrim(cPstDest)

cRoot    += IIf(Right(cRoot     , 1) == "\", "", "\")
cPstDest += IIf(Right(cPstDest, 1) == "\", "", "\")

If ExistDir(cRoot+cPstDest)
	aDirPdf := Directory ( cRoot+cPstDest+"*.pdf", Nil, Nil, .T. )
ElseIf ExistDir(cPstDest)
	aDirPdf := Directory ( cPstDest+"*.pdf", Nil, Nil, .T. )
EndIf

If Len(aDirPdf) > 0
	For nFor := 1 To Len(aDirPdf)
		cArqTmp := aDirPdf[nFor][1]

		If (Upper(AllTrim(cCodFatr)) $ Upper(cArqTmp) )
			aAux := {}

			AAdd(aAux,aDirPdf[nFor][1])
			AAdd(aAux,cCodEscr)
			AAdd(aAux,cCodFatr)

			AAdd( aPutDir, aAux )

			lRet := .T.
		EndIf

	Next nFor

	For nFor := 1 To Len(aPutDir)
		AAdd(aPutNXM,aPutDir[nFor])
	Next nFor

	//Define a ordenacao inicial
	cChave := xFilial("NXM")+AvKey(cCodEscr,"NXM_CESCR" )+AvKey(cCodFatr,"NXM_CFATUR")

	NXM->( DbSetOrder(1) ) // NXM_FILIAL+NXM_CESCR+NXM_CFATUR+NXM_ORDEM
	NXM->( DbSeek(cChave) )

	nOrdAnt := 0

	While !NXM->(Eof()) .And. NXM->(NXM_FILIAL + NXM_CESCR + NXM_CFATUR) == cChave
		nOrdAnt := NXM->NXM_ORDEM
		lRet := .T.

		NXM->(DbSkip())
	EndDo

	For nFor := 1 To Len(aPutNXM)
		NXM->(DbSetOrder(2)) // NXM_FILIAL+NXM_NOMARQ

		If NXM->( DbSeek(xFilial("NXM")+AvKey(aPutNXM[nFor][1],"NXM_NOMARQ") ) )
			If NXM->NXM_TKRET
				Reclock("NXM",.F.)
				NXM->NXM_TKRET  := .F.
				NXM->( MsUnlock() )
			EndIf
		Else
			nOrdAnt := nOrdAnt + 1

			Reclock("NXM",.T.)
			NXM->NXM_FILIAL := xFilial("NXM")
			NXM->NXM_TKRET  := .F.
			NXM->NXM_NOMARQ := AvKey(aPutNXM[nFor][1],"NXM_NOMARQ")
			NXM->NXM_EMAIL  := "1"
			NXM->NXM_ORDEM  := nOrdAnt
			NXM->NXM_CESCR  := AvKey(aPutNXM[nFor][2],"NXM_CESCR" )
			NXM->NXM_CFATUR := AvKey(aPutNXM[nFor][3],"NXM_CFATUR")
			NXM->NXM_CTIPO  := "1"//"S"
			NXM->NXM_NOMORI := AvKey(aPutNXM[nFor][1],"NXM_NOMORI")
			NXM->NXM_CPATH  := ""
			NXM->( MsUnlock() )
		EndIf

	Next nFor
EndIf

//Verifica o parametro da emissao para Unificar os documentos
If Len(aParams) < 22 .Or. !(aParams[22] == "S")
	Return Nil
EndIf

cChave := xFilial("NXM")+cCodEscr+cCodFatr

NXM->(DbSetOrder(1))

If NXM->(DbSeek(cChave))

	While !NXM->(Eof()) .And. NXM->(NXM_FILIAL + NXM_CESCR + NXM_CFATUR) == cChave

		cFileOri := NXM->NXM_NOMARQ

		If !File( cRoot+cPstDest+cFileOri ) .Or. Alltrim(Lower(cFileOri)) == Alltrim(Lower(cNewFile))
			Reclock("NXM",.F.)
			NXM->(DbDelete())
			NXM->(MsUnlock())
		Else
			//Valida o array aRelat
			If ValType(aRelat) == "A" .And. Len(aRelat) > 0

				Do Case
					Case ( "relatorio" $ AllTrim( Lower(NXM->NXM_NOMARQ) ) .And. aRelat[1] )
						lUniRelat := .T.

					Case ( "_f" $ AllTrim(Lower(NXM->NXM_NOMARQ)) .And. aRelat[1]) .And. !( "-" $ AllTrim( Lower( NXM->NXM_NOMARQ ) ) )
						lUniRelat := .T.

					Case ( "carta" $ AllTrim(Lower(NXM->NXM_NOMARQ)) .And. aRelat[2])
						lUniRelat := .T.

					Case (Upper(AllTrim(cCodFatr)) $ AllTrim(Lower(NXM->NXM_NOMARQ)) .And. aRelat[2]) .And. "-" $ AllTrim(Lower(NXM->NXM_NOMARQ))
						lUniRelat := .F.
						If ChkPrdRJ(cCodEscr, cCodFatr)
							If ( "-1.pdf" $ AllTrim( Lower(NXM->NXM_NOMARQ) ) ) .Or. ( "-2.pdf" $ AllTrim( Lower(NXM->NXM_NOMARQ) ) )
								lUniRelat := .T.
							EndIf
						Else
							lUniRelat := .T.
						EndIf

					Case (   "recibo" $ AllTrim(Lower(NXM->NXM_NOMARQ)) .And. aRelat[3])
						lUniRelat := .T.

					Otherwise
						lUniRelat := .F.

				EndCase
			Else
				lUniRelat := .T.
			EndIf

			If NXM->NXM_CTIPO == "1" .And. lUniRelat
				aAdd( aDocs, cFileOri )
				aAdd( aOper, { NXM->(Recno()), .T. }  )
			Else
				nOrdNXM++
				aAdd( aOper, { NXM->(Recno()), .F., nOrdNXM }  )
			EndIf
		EndIf

		NXM->(DbSkip())
	EndDo

	//Ajusta a ordem dos arquivos para junção no caso de FN Carioca
	aDocs := AjusOrdem(aDocs)

	If U_J204JOIN(cCodEscr, cCodFatr, aDocs, cNewFile, .F.)
		For nFor := 1 To Len(aOper)
			NXM->( DbGoTo(aOper[nFor][1]) )
			If aOper[nFor][2]
				cFileOri := NXM->NXM_NOMARQ

				If File(cRoot+cPstDest+cFileOri)
					If FErase(cRoot+cPstDest+cFileOri) == -1 .And. File(cPstDest+cFileOri)
						FErase(cPstDest+cFileOri)
					EndIf
				EndIf

				Reclock("NXM",.F.)
				NXM->(DbDelete())
				NXM->(MsUnlock())
			Else
				Reclock("NXM",.F.)
				NXM->NXM_ORDEM := aOper[nFor][3]
				NXM->(MsUnlock())
			EndIf
		Next nFor

		Reclock("NXM",.T.)
		NXM->NXM_FILIAL := xFilial("NXM")
		NXM->NXM_TKRET  := .F.
		NXM->NXM_CESCR  := cCodEscr
		NXM->NXM_CFATUR := cCodFatr
		NXM->NXM_NOMARQ := AvKey(cNewFile,"NXM_NOMARQ")
		NXM->NXM_EMAIL  := "1"
		NXM->NXM_ORDEM  := nOrdNXM+1
		NXM->NXM_CTIPO  := "1"//"S"
		NXM->NXM_NOMORI := AvKey(cNewFile,"NXM_NOMORI")
		NXM->NXM_CPATH  := ""
		NXM->(MsUnlock())

		If aParams[23] == '2' // Tela
			OpenPDF(cNewFile, cCodEscr, cCodFatr)
		EndIf

	EndIf

EndIf

RestArea(aArea)

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} ChkPrdRJ
Verifica se o cliente da fatura utiliza a configuracao de separar a
producao do RJ

@Param	@cCodEscr	- Codigo do Escritorio da Fatura
@cNumFatura - Numero da Fatura

@author Daniel Magalhaes
@since 11/09/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ChkPrdRJ(cCodEscr, cNumFatura)
Local aArea  := GetArea()
Local cChave := ""
Local lRet   := .T.

cChave := xFilial("NXA")
cChave += PadR(cCodEscr  ,TamSX3("NXA_CESCR")[1])
cChave += PadR(cNumFatura,TamSX3("NXA_COD"  )[1])

NXA->(DbSetOrder(1)) //NXA_FILIAL + NXA_CESCR + NXA_COD
NUH->(DbSetOrder(1)) //NUH_FILIAL + NUH_COD + NUH_LOJA
SA1->(DbSetOrder(1)) //A1_FILIAL + A1_COD + A1_LOJA

If lRet := NXA->( DbSeek(cChave) )
	cChave := NXA->NXA_CLIPG  //deve considerar o cliente do título
	cChave += NXA->NXA_LOJPG

	If lRet := ( NUH->( DbSeek(xFilial("NUH")+cChave) ) .And. SA1->( DbSeek(xFilial("SA1")+cChave) ) )
		lRet := (NUH->NUH__PRDRJ == "1") //"Sim"
	EndIf
Else
	ConOut("Fatura Não localizada: '"+ cChave + "'" )
EndIf

RestArea(aArea)
Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} AjusOrdem()
Rotina de ajuste do array de documentos conforme os critérios da PNA.

@Param	@aDocs	- Array com os arquivos para ajustar a Ordem

@Return @aRet - Array com os a ordem dos aquivos ajustada

@author TOTVS
@since 01/09/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function AjusOrdem(aDocs)
Local aRet    := {}
Local nPosSP  := aScan(aDocs, {|aX|  "-1.pdf" $ Lower(aX) } )
Local nPosRJ  := aScan(aDocs, {|aX|  "-2.pdf" $ Lower(aX) } )
Local nPosCon := aScan(aDocs, {|aX|  "carta"  $ Lower(aX) } )
Local nPosRel := aScan(aDocs, {|aX|  "relatorio" $ Lower(aX) } )
Local nPosRec := aScan(aDocs, {|aX|  "recibo"  $ Lower(aX) } )
Local nI

If nPosCon > 0 //Consolidado
	AAdd(aRet,aDocs[nPosCon])
EndIf

If nPosSP > 0 //Carta SP
	AAdd(aRet,aDocs[nPosSP])
EndIf

If nPosRJ > 0 //Carta Rio
	AAdd(aRet,aDocs[nPosRJ])
EndIf

If nPosRel > 0 //Relatório
	AAdd(aRet,aDocs[nPosRel])
EndIf

If nPosRec > 0 //Recibo
	AAdd(aRet,aDocs[nPosRec])
EndIf

For nI := 1 to len(aDocs) //Copia o restante dos Docs

	If nI != nPosSP .And. nI != nPosRJ .And. nI != nPosCon .And. nI != nPosRel .And. nI != nPosRec
		AAdd(aRet,aDocs[nI])
	EndIf

Next nI

Return aRet


//-------------------------------------------------------------------
/*/{Protheus.doc} OpenPDF()
Função para abrir o pdf

@author TOTVS

@since 01/09/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function OpenPDF(cArquivo, cEsc, cFatura)
Local lRet   := .T.
Local cRoot2 := GetSrvProfString("RootPath","")
Local cRoot  := IIf( Empty(GetMV("MV_JIMGFT", , "")), cRoot2, GetMV("MV_JIMGFT", , "") )
Local nErro  := 0
Local cPath  := cRoot+GetPasFat(cEsc, cFatura)
Local cMsg   := ""

nErro	:= ShellExecute("open", cPath+cArquivo, cPath, cPath, 1)

Do Case
	Case nErro =   2
		cMsg := 'file not found'
	Case nErro =   3
		cMsg := 'path not found'
	Case nErro =   5
		cMsg := 'access denied'
	Case nErro =   8
		cMsg := 'not enough memory'
	Case nErro =   32
		cMsg := 'dynamic-link library not found'
	Case nErro =   26
		cMsg := 'sharing violation'
	Case nErro =   27
		cMsg := 'filename association incomplete or invalid'
	Case nErro =   28
		cMsg := 'DDE request timed out'
	Case nErro =   29
		cMsg := 'DDE transaction failed'
	Case nErro =   30
		cMsg := 'DDE busy'
	Case nErro =   31
		cMsg := 'no application associated with the given filename extension'
	Otherwise //Tela
		cMsg := 'Undefined Error'
EndCase

If  nErro <= 32
	MsgStop("Erro ao abrir o relatório." + CRLF + " ("+cPath+cArquivo+") " + CRLF + " Error: " + AllTrim(str( nErro )) + " - " + cMsg )
	lRet := .F.
EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} GetPasFat()
Função para buscar o caminho da pasta dos relatórios da fatura

@author TOTVS

@since 01/09/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GetPasFat(cEsc, cFatura)
Local cRet := SuperGetMV("MV_JPASFAT",,"")

cRet := IIf(Left(cRet, 1 ) == '\', cRet, "\" + cRet)
cRet := IIf(Right(cRet, 1) == '\', cRet, cRet + "\")
cRet := cRet + GetPasGrp(cEsc, cFatura)

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} GetPasGrp()
Função para buscar o caminho da pasta dos relatórios da fatura

@author TOTVS

@since 01/09/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GetPasGrp(cEscr, cFatura)
Local aAreaNXA := NXA->(GetArea())
Local cPasta   :=  SuperGetMV("MV_JPASGRF",,"")
Local cRet     := ""
Local aCampos  := JurSToA( cPasta , "+", .T. )
Local ni       := 0
Local nMax     := 0

If !Empty(cPasta) .AND. !Empty(cEscr) .AND. !Empty(cFatura)
	dbSelectArea('NXA')

	NXA->( dbSetOrder(1) )
	If (NXA->( DbSeek( xFilial("NXA") + cEscr + cFatura  ) ))
		nMax := len(aCampos)
		For ni := 1 to nMax
			cRet := cRet + NXA->&( aCampos[ni] )
			If  ni < nMax
				cRet := cRet + "_"
			EndIf
		Next ni
		cRet := Alltrim(cRet) + "\"
	Else
		CONOUT( "Fatura não encontrada: '" +  cEscr + "'-'" + cFatura +"'")
	EndIF
EndIf

RestArea(aAreaNXA)

Return cRet

