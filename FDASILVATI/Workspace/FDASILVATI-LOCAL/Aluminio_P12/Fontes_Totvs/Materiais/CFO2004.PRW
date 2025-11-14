#Include 	"CFO2004.Ch"
#Define 	VK_F12	123
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³CFO2004   ³ Autor ³Gustavo G. Rueda       ³ Data ³09.01.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza tabela 13 do SX5 com os novos CFOP's liberados pela³±±
±±³          ³P. CAT 68 de 29 de outubro de 2003.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL -> lRet = Retornando Sucesso ou Falha da funcao.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³nenhum.                                                     ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CFO2004 ()
	Local	aArea		:=	GetArea ()
	Local	lRet		:=	.T.
	Local	aTrbCfo		:=	{}
	Local	cMarca		:= 	GetMark ()
	Local	lInverte	:=	.F.
	Local	nOpca		:=	1
	Local	aObjects	:=	{}
	Local	aSize		:=	{}
	Local	aInfo		:=	{}
	Local	aPosObj		:=	{}
	Local	aCpos		:=	{}
	Local	lOk			:=	.F.
	Local	lContinua	:=	.T.
	Local	cPerg		:=	"CFOP04"
	Local	cNomeDbf	:=	""
	//
	AjustaSx1 (cPerg)
	//
	Pergunte (cPerg,.T.)
	SetKey (VK_F12, {|| Pergunte (cPerg,.T.)})
	//
	Do While (lContinua)
		//
		nOpca		:=	0
		cNomeDbf	:=	AllTrim (MV_PAR02)+".NEW"
		//
		If (Empty (MV_PAR02)) .Or. !File (cNomeDbf)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³STR0023 "Arquivo (.DBF) de cfop's 2004 a serem importados nao existe. Informa-lo correta-" ³
			//³STR0024 "mente para prosseguir com a rotina."                                              ³
			//³STR0025 "OBS: Este arquivo deve ter de no maximo 8 bytes no nome + a extensao ".DBF", "    ³
			//³STR0026 "formando um total de 12 bytes, e deve se localizar no diretorio SIGAADV. "        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			FormBatch (OemToAnsi (STR0027), {;
				OemToAnsi (STR0023), OemToAnsi (STR0024), OemToAnsi (STR0025), OemToAnsi (STR0026)},;
				{{5, .T., {|o| Pergunte (cPerg, .T.)}},;
				{ 1, .T., {|o| nOpca := 1, o:oWnd:End()}},;
				{ 2, .T., {|o| nOpca := 2, o:oWnd:End()}}})
			//
			If (nOpca<>1)
				Exit
			EndIf
		Else
			lContinua	:=	.F.
		EndIf
	EndDo
	//
	lContinua	:=	.T.
	//
	If (nOpca==1)
		aTrbCfo		:=	StruTrb (cNomeDbf)
		//
		Aadd (aObjects, {100, 100, .T., .T., .F.}) // Indica dimensoes x e y e indica que redimensiona x e y e assume que retorno sera em linha final coluna final (.F.)
		//	
		aSize	:=	MsAdvSize ()
		aInfo	:=	{aSize[1], aSize[2], aSize[3], aSize[4], 3, 3}
		aPosObj	:=	MsObjSize(aInfo,aObjects,.T.)
		//
		aCpos := {	{"RB_OK"  , 	"", OemToAnsi ("OK"),			""},;
					{"RB_CFOP",		"", OemToAnsi ("Cfop"), 		""},;
					{"RB_DESC", 	"", OemToAnsi (STR0030), 	""}}
		//
		Do While lContinua
			(aTrbCfo[1][1])->(DbGoTop ())
			//
			DEFINE MSDIALOG oDlg TITLE OemToAnsi (STR0029) From aSize[7], 0 TO aSize[6], aSize[5] OF oMainWnd PIXEL
			oMark := MsSelect():New (aTrbCfo[1][1],"RB_OK",, aCpos, @lInverte, cMarca, aPosObj[1])
			oMark:oBrowse:lHasMark := .T.
			oMark:oBrowse:lCanAllMark:=.T.
			oMark:oBrowse:bAllMark := {|| MarkAll (aTrbCfo[1][1], cMarca, @oDlg)}
			ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar (oDlg, {||lOk := .T., oDlg:End ()}, {||lOk:=.F., oDlg:End ()})
			//
			If (lOk)
				If !(AtuCfop (aTrbCfo[1][1], cMarca))
					ImpRel (aTrbCfo[1][1], cPerg)
				EndIf
				//
				Aviso (STR0002, STR0028, {"OK"})
				//
				lContinua	:=	.F.
			Else
				If (MsgYesNo (STR0001, STR0002))
					lContinua	:=	.F.
				Else
					lContinua	:=	.T.
				EndIf
			EndIf
		EndDo
		//
		Set Key VK_F12 To
		//
		(aTrbCfo[1][1])->(dbCloseArea())
		Ferase (aTrbCfo[1][3])
	EndIf
	//
	RestArea (aArea)
Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ImpRel    ³ Autor ³Gustavo G. Rueda       ³ Data ³09.01.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Relatorio de impressao das inconsistencias.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL -> lRet = .T.                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³nenhum.                                                     ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImpRel (cAlias, cPerg)
	Local 	nOpca		:=	0
	Local	lRet		:=	.T.
	//
	Titulo		:=	STR0003
	cDesc1		:=	STR0004
	cDesc2		:=	""
	cDesc3		:=	""
	Tamanho		:=	"P"
	Limite		:=	80
	cabec1		:=	""
	cabec2		:=	""
	cabec3		:=	""
	cbCont		:=	0
	cbtxt		:=	Space(10)
	m_pag		:=	1
	cString 	:=	cAlias
	lEnd		:=	.F.
	Nomeprog	:=	"CFO2004"
	wnrel		:=	Nomeprog
	nLastKey	:=	0
	aReturn 	:= {STR0005, 1, STR0006, 2, 2, 1, "", 1 }	//"Zebrado"###"Administracao"
	//                                           
	Pergunte (cPerg, .F.)
	//
	wnrel	:=	SetPrint (cString, NomeProg,, Titulo, cDesc1, cDesc2, cDesc3, .F., "", .F., Tamanho,, .F.)
	//
	If (nLastKey==27)
		Return (lRet)
	Endif
	//
	SetDefault (aReturn, cString)
	//
	If (nLastKey==27)
		Return (lRet)
	Endif
	//
	RptStatus ({|lEnd| CFOPrint (@lEnd, cAlias, Limite)}, Titulo)
	//
	If (aReturn[5]==1)
		Set Printer To 	
	   	ourspool(wnrel)
	Endif
	MS_FLUSH()
Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³AtuCfop   ³ Autor ³Gustavo G. Rueda       ³ Data ³09.01.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza Tabela SX5 de acordo com o TRB montado.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL -> lRet = .T.                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³nenhum.                                                     ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CFOPrint (lEnd, cAlias, nTam)
	Local	nMultpl	:=	0
	Local	aLay[7]
	Local	nInd	:=	1
	Local	nLin	:=	99
	Local	aAc		:=	{}
	local	nCtdReg	:=	0
	Local	lRet	:=	.T.
	//
	SetRegua ((cAlias)->(RecCount ()))
	(cAlias)->(DbGoTop ())
	//
	aLay[1]	:=	STR0007	//"+-----------------------------------------------------------------------+"
	aLay[2]	:=	STR0008	//"|                      RELATORIO DE INCONSISTENCIAS.         ########## |"
	aLay[3]	:=	STR0009	//"+-----------------------------------------------------------------------+"
	aLay[4]	:=	STR0010	//"|                                CFOP'S                                 |"
	aLay[5]	:=	STR0011	//"+-----------+-----------+-----------+-----------+-----------+-----------+"
	aLay[6]	:=	STR0012	//"| ## - #### | ## - #### | ## - #### | ## - #### | ## - #### | ## - #### |"
	aLay[7]	:=	STR0013	//"OBSERVACAO: Nao importados para a chave '13' da tabela SX5, pois os dados origem ja existem no destino."
	//	
	Do While !(cAlias)->(Eof ())
		//
		IncRegua ()
		//
		If ((cAlias)->RB_IMPORT=="N")
			If (nLin>=55)
				If (nCtdReg>1)
					FmtLin (, aLay[5],,,@nLin,,,nTam)
				EndIf
				//
				nLin	:=	1
				//
				For nInd := 1 To 5
					If (nInd==2)
						FmtLin ({StrZero (Day (dDataBase), 2)+"/"+StrZero (Month (dDataBase), 2)+"/"+StrZero (Year (dDataBase), 4)}, aLay[nInd],,,@nLin,,,nTam)
					Else
						FmtLin (, aLay[nInd],,,@nLin,,,nTam)
					EndIf
				Next (nInd)			
			EndIf
			//
			If (nMultpl==6)			
				FmtLin ({StrZero (nCtdReg-5, 2), aAc[1], StrZero (nCtdReg-4, 2), aAc[2], StrZero (nCtdReg-3, 2), aAc[3], StrZero (nCtdReg-2, 2), aAc[4], StrZero (nCtdReg-1, 2), aAc[5], StrZero (nCtdReg, 2), aAc[6]}, aLay[6],,,@nLin,,,nTam)
				//
				nMultpl	:=	0
				aAc		:=	{}
			EndIf
			aAdd (aAc, (cAlias)->RB_CFOP)
			//
			nMultpl++
			nCtdReg++
		EndIf
		//
		(cAlias)->(DbSkip ())
	EndDo
	//
	If (nMultpl>0)
		//
		For nInd := nMultpl+1 To 6
			aAdd (aAc, "----")
			nCtdReg++
		Next (nInd)			
		//
		FmtLin ({StrZero (nCtdReg-5, 2), aAc[1], StrZero (nCtdReg-4, 2), aAc[2], StrZero (nCtdReg-3, 2), aAc[3], StrZero (nCtdReg-2, 2), aAc[4], StrZero (nCtdReg-1, 2), aAc[5], StrZero (nCtdReg, 2), aAc[6]}, aLay[6],,,@nLin,,,nTam)
	EndIf
	//
	FmtLin (, aLay[5],,,@nLin,,,nTam)
	FmtLin (, aLay[7],,,@nLin,,,nTam)
Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³AtuCfop   ³ Autor ³Gustavo G. Rueda       ³ Data ³09.01.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza Tabela SX5 de acordo com o TRB montado.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL -> lRet = .T.                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³nenhum.                                                     ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AtuCfop (cAlias, cMarca)
	Local	lRet	:=	.T.
	//
	(cAlias)->(DbGoTop ())
	//
	Do While  !(cAlias)->(Eof ())
		If ((cAlias)->RB_OK==cMarca)
			If (SX5->(DbSeek (xFilial ("SX5")+"13"+(cAlias)->RB_CFOP)))
				If (MV_PAR01==1)
					RecLock ("SX5", .F.)
						SX5->X5_FILIAL	:=	xFilial ("SX5")
						SX5->X5_TABELA	:=	"13"
						SX5->X5_CHAVE	:=	(cAlias)->RB_CFOP
						SX5->X5_DESCRI	:=	Upper ((cAlias)->RB_DESC)
						SX5->X5_DESCSPA	:=	Upper ((cAlias)->RB_DESCSPA)
						SX5->X5_DESCENG	:=	Upper ((cAlias)->RB_DESCENG)
					MsUnLock ()
					//
					RecLock (cAlias, .F.)
						(cAlias)->RB_IMPORT	:=	"S"				
				Else
					lRet	:=	.F.
					//
					RecLock (cAlias, .F.)
						(cAlias)->RB_IMPORT	:=	"N"
				EndIf
			Else
				RecLock ("SX5", .T.)
					SX5->X5_FILIAL	:=	xFilial ("SX5")
					SX5->X5_TABELA	:=	"13"
					SX5->X5_CHAVE	:=	(cAlias)->RB_CFOP
					SX5->X5_DESCRI	:=	Upper ((cAlias)->RB_DESC)
					SX5->X5_DESCSPA	:=	Upper ((cAlias)->RB_DESCSPA)
					SX5->X5_DESCENG	:=	Upper ((cAlias)->RB_DESCENG)
				MsUnLock ()
				//
				RecLock (cAlias, .F.)
					(cAlias)->RB_IMPORT	:=	"S"
			EndIf
			MsUnLock ()
		EndIf
		//
		(cAlias)->(DbSkip ())
	EndDo
Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³StruTrb   ³ Autor ³Gustavo G. Rueda       ³ Data ³09.01.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta tabela de trabalho alimentada com os novos CFOP's.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL -> lRet = .T.                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³nenhum.                                                     ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MarkAll (cAlias, cMarca, oDlg)
	Local 	nReg	:=	(cAlias)->(RecNo ())
	Local	lRet	:=	.T.
	//
	(cAlias)->(DbGoTop ())
		DbEval ({|| (RecLock (cAlias, .F.), (cAlias)->RB_OK := Iif (Empty ((cAlias)->RB_OK), cMarca, " "), MsUnLock ())})
	(cAlias)->(DbGoto (nReg))
	oDlg:Refresh ()
Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³StruTrb   ³ Autor ³Gustavo G. Rueda       ³ Data ³09.01.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta tabela de trabalho alimentada com os novos CFOP's.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpA -> aRet = Retornando array com o alias e o nome da     ³±±
±±³          ³ tabela criada.                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³nenhum.                                                     ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function StruTrb (cArqTrb)
	Local	aRet		:=	{}
	Local	cAliasTrb	:=	"TRB"
	Local	cArqInd		:=	SubStr (cArqTrb, 1, At (".", cArqTrb)-1)+OrdBagExt ()
	//
	DbUseArea (.T., __LocalDriver, cArqTrb, cAliasTrb)
	IndRegua (cAliasTrb, cArqInd, "RB_CFOP")
	//	
	aAdd (aRet, {cAliasTrb, cArqTrb, cArqInd})
Return (aRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³AjustaSX1 ³ Autor ³Gustavo G. Rueda       ³ Data ³12.01.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta perguntas no SX1.                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL -> lRet = .T. ou .F.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³nenhum.                                                     ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSx1 (cPerg)
	Local	lRet		:=	.T.
	Local 	aHelpPor	:= {}
	Local 	aHelpEng	:= {}
	Local 	aHelpSpa	:= {}
	//	
	aAdd (aHelpPor, STR0015)
	aAdd (aHelpPor, STR0016)
	aAdd (aHelpPor, STR0017)
	aAdd (aHelpEng, STR0015)
	aAdd (aHelpEng, STR0016)
	aAdd (aHelpEng, STR0017)	
	aAdd (aHelpSpa, STR0015)
	aAdd (aHelpSpa, STR0016)
	aAdd (aHelpSpa, STR0017)
	//
	PutSx1 (cPerg, "01", STR0014, STR0014, STR0014, "mv_ch1", "N", 1, 0, 2, "C", "", "", "", "", "mv_par01", STR0018, STR0018, STR0018, "", STR0019, STR0019, STR0019, "", "", "", "", "", "", "", "", "", aHelpPor, aHelpEng, aHelpSpa)
    //
	aHelpPor        := {}
	aHelpEng        := {}
	aHelpSpa        := {}
	//	
	aAdd (aHelpPor, STR0021)
	aAdd (aHelpPor, STR0022)
	aAdd (aHelpEng, STR0021)
	aAdd (aHelpEng, STR0022)
	aAdd (aHelpSpa, STR0021)
	aAdd (aHelpSpa, STR0022)
	//
	PutSx1 (cPerg, "02", STR0020, STR0020, STR0020, "mv_ch2", "C", 8, 0, 0, "G", "NAOVAZIO", "", "", "", "mv_par02", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", aHelpPor, aHelpEng, aHelpSpa)	
Return (lRet)
