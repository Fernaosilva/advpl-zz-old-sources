Function Converte

Local cArqAnterior 	:= ""		// Variavel para montagem do arquivo anterior
Local cAliasA		:= ""		// Alias anterior
Local nCampos		:= 1
Local cAliasFora	:= "AH6"	// Alias que nao serao convertidos por serem novos

DbSelectArea("SX2")
DbSeek("AH")
While X2_CHAVE = "AH" .And. ! Eof()
	nCampos	:= 0
	cAlias	:= X2_CHAVE
	cAliasA := StrTran(X2_CHAVE, "AH", "OA")
	#IFDEF TOP
		cArqAnterior := AllTrim(StrTran(X2_ARQUIVO, "AH", "OA"))  
	#ELSE
		cArqAnterior := AllTrim(X2_PATH) + AllTrim(StrTran(X2_ARQUIVO, "AH", "OA"))  
	#ENDIF
	If 	! cAlias $ cAliasFora .And.;
		MsFile(cArqAnterior) .And. MsOpenDbf(.T.,, cArqAnterior, cAliasA, .F.)

		Processa({|lEnd| CdaConvAlias(cAlias, cAliasA) })

	Endif 
	DbSelectArea("SX2")
	DbSkip()
EndDo

Return .T.

Function CdaConvAlias(cAlias, cAliasA)
Local nCampos
Local cSoCampo		:= ""		// Variavel contendo somente o campo Ex. _FORNEC = OA1_FORNEC
Local cCampo		:= ""		
Local cMudaCtdo		:= 	"AH1_VIGEIN;AH1_CARTRE;AH1_SUB_LI=N1,S2;AH1_MOEDA=C1,F2;" 	+;
						"AH1_TIPOGA=Q1,V2;AH2_PRBRUT;AH2_DESCCO;AH2_ICMS;AH2_IPI"	+;
						"AH2_COFINS;AH3_TIPOMO=D1,C2;AH3_TIPOPA=Q1,V2;AH3_GERATI;"
						// Variavel contendo o campo para verificar se o conteudo foi alterado
Local cPreenche		:= "AH1_PRESTA;AH1_PAGAME;AH1_ADIAST;AH2_TIPOR;AH2_TIPOC;"
						// Variavel com campos novos criados com o conteudo a ser preenchido
Local cSoDoConteudo := "", nPosAt := 0
Local uConteudo		:= Nil		// Variavel para armazenar o conteudo a ser gravado no arquivo
Local nMudar		:= 0		// Posicao na matriz de campos a serem alterados
Local lFirst		:= .T.

ProcRegua( 	(cAliasA)->(RecCount()))

DbSelectArea(cAliasA)
While ! Eof()

    If lFirst
		IncProc("Copiando [" + X2Nome() + "]")
	Else
		IncProc()
	Endif
		
	lFirst := .F.
	DbSelectArea(cAlias)
	DbAppend()
			
	For nCampos 	:= 1 To (cAliasA)->(FCount())
		cCampo		:= (cAliasA)->(FieldName(nCampos))
		cSoCampo 	:= Subs(cCampo, 5)
		cCampo		:= cAlias + "_" + cSoCampo
		uConteudo 	:= &(cAliasA + "->" + cAliasA + "_" + cSoCampo)
		If 	! Empty(uConteudo) .And. cCampo $ cMudaCtdo
			cSoDoConteudo := Subs(cMudaCtdo, At(cCampo, cMudaCtdo))
			cSoDoConteudo := Left(cSoDoConteudo, At(";", cSoDoConteudo) - 1)
			If At("=", cSoDoConteudo) = 0
				If uConteudo = "S"
					uConteudo := "1"
				Else
					uConteudo := "2"
				Endif
			Else
				cSoDoConteudo	:= Subs(cSoDoConteudo, At("=", cSoDoConteudo) + 1)
				If (nPosAt := At(uConteudo, cSoDoConteudo)) > 0
					uConteudo := Subs(uConteudo, nPosAt + 1, 1)
				Else
					uConteudo := Len(Space(uConteudo))		// Conteudo invalido
				Endif
			Endif
		ElseIf cCampo $ cPreenche
			cSoDoConteudo := Subs(cMudaCtdo, At(cCampo, cMudaCtdo))
			cSoDoConteudo := Left(cSoDoConteudo, At(";", cSoDoConteudo) - 1)
			If At("=", cSoDoConteudo) = 0
				uConteudo := "1"
			Else
				uConteudo := Subs(cSoDoConteudo, At("=", cSoDoConteudo) + 1)
			Endif
		Endif
		Replace &(cAlias + "_" + cSoCampo) With uConteudo
	Next

// Gravacao do codigo do contrato nos arquivos que antes nao tinham

// AH3/AH4/AH5 = _CONTRA e _SEQCON
	
	If cAlias = "AH3"
		AH1->(MsSeek(xFilial("AH1") + AH3->AH3_PRODUT + 	AH3->AH3_FORNEC +;
															AH3->AH3_LOJAFO))
		Replace AH3_CONTRA With AH1->AH1_CONTRA
		Replace AH3_SEQCON With AH1->AH1_SEQCON
	ElseIf cAlias = "AH4"
		AH1->(MsSeek(xFilial("AH1") + AH4->AH4_PRODUT + 	AH4->AH4_FORNEC +;
															AH4->AH4_LOJAFO))
		Replace AH4_CONTRA With AH1->AH1_CONTRA
		Replace AH4_SEQCON With AH1->AH1_SEQCON
	ElseIf cAlias = "AH5"
		AH1->(MsSeek(xFilial("AH1") + AH5->AH5_PRODUT + 	AH5->AH5_FORNEC +;
															AH5->AH5_LOJAFO))
		Replace AH5_CONTRA With AH1->AH1_CONTRA
		Replace AH5_SEQCON With AH1->AH1_SEQCON
	Endif
			
	DbSelectArea(cAliasA)
	DbSkip()		
EndDo

Return .T.