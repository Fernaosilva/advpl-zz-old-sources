#Include 'Protheus.ch'

#Define CAMPO    1
#Define CONTEUDO 2

//--------------------------------------------------------------------
/*/{Protheus.doc} TURATUSX
Função de atualização da tabela

@author TOTVS Protheus
@since  22/09/2017
@version 1.0
/*/
//--------------------------------------------------------------------
Function TURATUSX()

	Local aArea       := GetArea()
	Local aAreaSX3    := SX3->(GetArea())
	Local aAreaSX2    := SX2->(GetArea())
	Local aSX2Display := {} //---	Array com campo e conteúdo do X2_DISPLAY
	Local aSX2UNQ 	  := {} //---	Array com campo e conteúdo do X2_UNICO
	Local aSX3When    := {} //---	Array que irá conter a relação dos campos e seus respectivos conteúdos de configuração para o X3_WHEN do dicionário SX3 conforme o padrão do AtuSX.
	Local aSX3Tamanho := {} //---	Array que irá conter a relação dos campos e seus respectivos conteúdos de configuração para o X3_TAMANHO do dicionário SX3 conforme o padrão do AtuSX.
	Local aSX3IniBrw  := {} //---	Array que irá conter a relação dos campos e seus respectivos conteúdos de configuração para o X3_INIBRW do dicionário SX3 conforme o padrão do AtuSX.
	Local aSX3Browse  := {} //---	Array que irá conter a relação dos campos e seus respectivos conteúdos de configuração para o X3_BROWSE do dicionário SX3 conforme o padrão do AtuSX.
	Local aSX3F3      := {} //---	Array que irá conter a relação dos campos e seus respectivos conteúdos de configuração para o X3_F3 do dicionário SX3 conforme o padrão do AtuSX.
	Local aSX3Relacao := {} //---	Array que irá conter a relação dos campos e seus respectivos conteúdos de configuração para o X3_RELACAO do dicionário SX3 conforme o padrão do AtuSx.
	Local aSX3CBox    := {} //---	Array com campo e conteúdo das propriedades X3_CBOX, X3_CBOXSPA e X3_CBOXENG
	Local aSX3Picture := {} //---	Array com campo e conteúdo do X3_PICTURE
	Local aSX3Valid   := {} //---	Array com campo e conteúdo do X3_VALID
	Local aSX3Tirar	  := {} //---   Array com campo a retirar da estrutura
	Local nInd1       := 0
	
	SX3->(DbSetOrder(2)) // X3_CAMPO

	// -------------- X2_UNICO ------------------	
	aSX2UNQ := {}
	aAdd(aSX2UNQ, {"G63", "G63_FILIAL+G63_CODIGO+G63_SEQ"})					// G63
	aAdd(aSX2UNQ, {"G64", "G64_FILIAL+G64_CODIGO+G64_ITEM+G64_TPFECH"})		// G64
	aAdd(aSX2UNQ, {"G65", "G65_FILIAL+G65_CODIGO+G65_ITEM"})				// G65
	aAdd(aSX2UNQ, {"G66", "G66_FILIAL+G66_CODIGO"})							// G66
	aAdd(aSX2UNQ, {"G67", "G67_FILIAL+G67_CODIGO+G67_SEQ+G67_TIPO+G67_TPAGRU+G67_ORDEM"}) // G67
	aAdd(aSX2UNQ, {"G68", "G68_FILIAL+G68_CODIGO+G68_ITEM+G68_SEQ"})		// G68

	// -------------- X3_CAMPO ------------------
	aSX3Tirar	  := {}	
	aAdd(aSX3Tirar, {"G63", "G63_DESC"})  // G63
	aAdd(aSX3Tirar, {"G64", "G64_TPSEG"}) // G64
	aAdd(aSX3Tirar, {"G67", "G67_TPSEG"}) // G67
	aAdd(aSX3Tirar, {"G68", "G68_TPSEG "}) // G68

	//Atualiza os dicionários para das tabelas relacionadas.......
	SX3->(dbSetOrder(1))
	SIX->(dbSetOrder(1))
	SX7->(dbSetOrder(1))
	SX9->(dbSetOrder(2))
	
	For nInd1 := 1 to Len(aSX2UNQ)
		If	SX2->(DbSeek(aSX2UNQ[nInd1, CAMPO]))
			If AllTrim(SX2->X2_UNICO) <> aSX2UNQ[nInd1, CONTEUDO]
				SX2->(RecLock("SX2",.F.))
				SX2->(dbDelete())
				SX2->(MsUnlock())
				If	SX3->(DbSeek(aSX2UNQ[nInd1, CAMPO]))
					While !SX3->(Eof()) .And. SX3->X3_ARQUIVO == aSX2UNQ[nInd1, CAMPO] 
						SX3->(RecLock("SX3",.F.))
						SX3->(dbDelete())
						SX3->(MsUnlock())
						SX3->(dbSkip())
					EndDo
				Endif
				If	SIX->(DbSeek(aSX2UNQ[nInd1, CAMPO]))
					While !SIX->(Eof()) .And. SIX->INDICE == aSX2UNQ[nInd1, CAMPO] 
						SIX->(RecLock("SIX",.F.))
						SIX->(dbDelete())
						SIX->(MsUnlock())
						SIX->(dbSkip())
					EndDo
				Endif
				If	SX7->(DbSeek(aSX2UNQ[nInd1, CAMPO]))
					While !SX7->(Eof()) .And. Left(SX7->X7_CAMPO,3) == aSX2UNQ[nInd1, CAMPO] 
						SX7->(RecLock("SX7",.F.))
						SX7->(dbDelete())
						SX7->(MsUnlock())
						SX7->(dbSkip())
					EndDo
				Endif
				If	SX9->(DbSeek(aSX2UNQ[nInd1, CAMPO]))
					While !SX9->(Eof()) .And. SX9->X9_CDOM == aSX2UNQ[nInd1, CAMPO] 
						SX9->(RecLock("SX9",.F.))
						SX9->(dbDelete())
						SX9->(MsUnlock())
						SX9->(dbSkip())
					EndDo
				Endif
			Endif
		EndIf
	Next nInd1

	SX3->(dbSetOrder(2))
	For nInd1 := 1 to Len(aSX3Tirar)
		SX3->(dbSetOrder(2))
		If	SX3->(DbSeek(aSX3Tirar[nInd1, CONTEUDO]))
			If	SX2->(DbSeek(aSX3Tirar[nInd1, CAMPO]))
				SX2->(RecLock("SX2",.F.))
				SX2->(dbDelete())
				SX2->(MsUnlock())
			Endif
			SX3->(dbSetOrder(1))
			If	SX3->(DbSeek(aSX3Tirar[nInd1, CAMPO]))
				While !SX3->(Eof()) .And. SX3->X3_ARQUIVO == aSX3Tirar[nInd1, CAMPO]
					SX3->(RecLock("SX3",.F.))
					SX3->(dbDelete())
					SX3->(MsUnlock())
					SX3->(dbSkip())
				EndDo
			Endif
			If	SIX->(DbSeek(aSX3Tirar[nInd1, CAMPO]))
				While !SIX->(Eof()) .And. SIX->INDICE == aSX3Tirar[nInd1, CAMPO] 
					SIX->(RecLock("SIX",.F.))
					SIX->(dbDelete())
					SIX->(MsUnlock())
					SIX->(dbSkip())
				EndDo
			Endif
			If	SX7->(DbSeek(aSX3Tirar[nInd1, CAMPO]))
				While !SX7->(Eof()) .And. Left(SX7->X7_CAMPO,3) == aSX3Tirar[nInd1, CAMPO] 
					SX7->(RecLock("SX7",.F.))
					SX7->(dbDelete())
					SX7->(MsUnlock())
					SX7->(dbSkip())
				EndDo
			Endif
			If	SX9->(DbSeek(aSX3Tirar[nInd1, CAMPO]))
				While !SX9->(Eof()) .And. SX9->X9_CDOM == aSX3Tirar[nInd1, CAMPO] 
					SX9->(RecLock("SX9",.F.))
					SX9->(dbDelete())
					SX9->(MsUnlock())
					SX9->(dbSkip())
				EndDo
			Endif
		EndIf
	Next nInd1

	// -------------- X3_TAMANHO ------------------	
	aSX3Tamanho := {}
	aAdd(aSX3Tamanho, {"G3M_CODMUN", 6})		// G4U
	aAdd(aSX3Tamanho, {"G64_ITEM"  , 3})
	aAdd(aSX3Tamanho, {"G68_ITEM"  , 3})
	
	//Atualiza a configuração do X3_TAMANHO do dicionário SX3 para os campos relacionados...
	For nInd1 := 1 to Len(aSX3Tamanho)
		If	SX3->(DbSeek(aSX3Tamanho[nInd1, CAMPO]))
			SX3->(RecLock("SX3",.F.))
			SX3->X3_TAMANHO := aSX3Tamanho[nInd1, CONTEUDO]
			SX3->(MsUnlock())
		EndIf
	Next nInd1
	
	// -------------- X3_BROWSER ------------------	
	aSX3Browse := {}
	aAdd(aSX3Browse, {"G3M_CODMUN", "N"})					// G3M

	//Atualiza a configuração do X3_INIBRW do dicionário SX3 para os campos relacionados...
	For nInd1 := 1 to Len(aSX3Browse)
		If	SX3->(DbSeek(aSX3Browse[nInd1, CAMPO]))
			SX3->(RecLock("SX3",.F.))
			SX3->X3_BROWSE := aSX3Browse[nInd1, CONTEUDO]
			SX3->(MsUnlock())
		EndIf
	Next nInd1
	
	// -------------- X3_RELACAO -----------------		
	aSX3Relacao := {}
	aAdd(aSX3Relacao, {"G3M_NOMMUN", "IIF(!INCLUI,Posicione('G5S', 1, XFilial('G5S')+G3M->G3M_CODMUN, 'G5S_CIDADE'),'')"})	// G3M
	aAdd(aSX3Relacao, {"G67_DSCEAD", "IIF(!INCLUI,Posicione('G3E', 1, xFilial('G3E')+G67->G67_CODEAD, 'G3E_DESCR'),'')"})	// G67
	aAdd(aSX3Relacao, {"G68_DSCGRP", "IIF(!INCLUI,Posicione('SBM', 1, xFilial('SBM')+G68->G68_CODGRP, 'BM_DESC'),'')"})	// G68

	//Atualiza a configuração do X3_RELACAO do dicionário SX3 para os campos relacionados...
	For nInd1 := 1 to Len(aSX3Relacao)
		If	SX3->(DbSeek(aSX3Relacao[nInd1, CAMPO]))
			SX3->(RecLock("SX3",.F.))
			SX3->X3_RELACAO := aSX3Relacao[nInd1, CONTEUDO]
			SX3->(MsUnlock())
		EndIf
	Next nInd1
	
	// -------------- X3_PICTURE -----------------		
	aSX3Picture := {}
	aAdd(aSX3Picture, {"G4K_NOME"  , "@!"})						// G4K
	aAdd(aSX3Picture, {"G4K_DESCR" , "@!"})						

	//Atualiza a configuração do X3_PICTURE do dicionário SX3 para os campos relacionados...
	For nInd1 := 1 To Len(aSX3Picture)
		If	SX3->(DbSeek(aSX3Picture[nInd1, CAMPO]))
			SX3->(RecLock("SX3",.F.))
			SX3->X3_PICTURE := aSX3Picture[nInd1, CONTEUDO]
			SX3->(MsUnlock())
		EndIf
	Next nInd1

	// -------------- X3_VALID -------------------		
	aSX3Valid 	:= {}
	aAdd(aSX3Valid, {"G3M_CODMUN" , "ExistCpo('G5S',FwFldGet('G3M_CODMUN'))"})	//G3M
	aAdd(aSX3Valid, {"G63_CODIGO" , ""})	//G63
	aAdd(aSX3Valid, {"G63_TIPO"   , "Pertence('1/2')"})	//G63
	aAdd(aSX3Valid, {"G64_TPFECH" , "Pertence('12345') .And. TUR18FEC()"})	//G64
	aAdd(aSX3Valid, {"G67_CODEAD" , "Vazio() .Or. (ExistCpo('G3E') .And. Tur18EAD(a))"})	//G67

	For nInd1 := 1 To Len(aSX3Valid)
		If	SX3->(DbSeek(aSX3Valid[nInd1, CAMPO]))
			SX3->(RecLock("SX3",.F.))
			SX3->X3_VALID := aSX3Valid[nInd1, CONTEUDO]
			SX3->(MsUnlock())
		EndIf
	Next nInd1

	
	// -------------- X3_WHEN --------------------	
	aSX3When  	:= {}
	aAdd(aSX3When, {"G67_CODEAD" , 'Tur18Whe()'})
	aAdd(aSX3When, {"G68_CODGRP" , 'FwFldGet("G64_RELGRP") <> "2"'})

	//Atualiza a configuração do X3_WHEN do dicionário SX3 para os campos relacionados...
	For nInd1 := 1 to Len(aSX3When)
		If	SX3->(DbSeek(aSX3When[nInd1, CAMPO]))
			SX3->(RecLock("SX3",.F.))
			SX3->X3_WHEN := aSX3When[nInd1, CONTEUDO]
			SX3->(MsUnlock())
		EndIf
	Next nInd1
	
	// -------------- X3_INIBRW ------------------		
	aSX3IniBrw  := {}
	aAdd(aSX3IniBrw,{"G67_DSCEAD", 'Posicione("G3E", 1, xFilial("G3E")+G67->G67_CODEAD, "G3E_DESCR")' })
	aAdd(aSX3IniBrw,{"G68_DSCGRP", 'Posicione("SBM", 1, xFilial("SBM")+G68->G68_CODGRP, "BM_DESC")' })

	//Atualiza a configuração do X3_INIBRW do dicionário SX3 para os campos relacionados...
	For nInd1 := 1 to Len(aSX3IniBrw)
		If	SX3->(DbSeek(aSX3IniBrw[nInd1,CAMPO]))
			SX3->(RecLock("SX3",.F.))
			SX3->X3_INIBRW := aSX3IniBrw[nInd1,CONTEUDO]
			SX3->(MsUnlock())
		EndIf
	Next nInd1

	// -------------- X3_CBOX --------------------
	aSX3CBox    := {}	
	aAdd(aSX3CBox, {"G63_TIPO"  , "1=Fatura de Venda;2=Fatura de Apuração"})	//G63
	
	//Atualiza a configuração do X3_CBOX do dicionário SX3 para os campos relacionados...
	For nInd1 := 1 To Len(aSX3CBox)
		If	SX3->(DbSeek(aSX3CBox[nInd1, CAMPO]))
			SX3->(RecLock("SX3",.F.))
			SX3->X3_CBOX := aSX3CBox[nInd1, CONTEUDO]
			SX3->(MsUnlock())
		EndIf
	Next nInd1
	
	// -------------- X3_F3 ----------------------
	aSX3F3      := {}
	aAdd(aSX3F3, {"G67_CODEAD", "G3FG67"})	//G67

	//Atualiza a configuração do X3_F3 do dicionário SX3 para os campos relacionados...
	For nInd1 := 1 to Len(aSX3F3)
		If	SX3->(DbSeek(aSX3F3[nInd1, CAMPO]))
			SX3->(RecLock("SX3",.F.))
			SX3->X3_F3 := aSX3F3[nInd1, CONTEUDO]
			SX3->(MsUnlock())
		EndIf
	Next nInd1

	// -------------- X2_DISPLAY ----------------
	aSX2Display := {}	
	aAdd(aSX2Display, {"G63","G63_CODIGO+G63_SEQ+G63_TIPO"})	//G63
	aAdd(aSX2Display, {"G64","G64_CODIGO+G64_ITEM+G64_TPFECH+G64_DESCR"})	//G64
	aAdd(aSX2Display, {"G67","G67_CODIGO+G67_SEQ"})	//G67
	aAdd(aSX2Display, {"G68","G68_CODIGO+G68_ITEM+G68_SEQ"})	//G68

	//Atualiza a configuração do X2_DISPLAY do dicionário SX3 para os campos relacionados...
	For nInd1 := 1 to Len(aSX2Display)
		If	SX2->(DbSeek(aSX2Display[nInd1, CAMPO]))
			SX2->(RecLock("SX2",.F.))
			SX2->X2_DISPLAY := aSX2Display[nInd1, CONTEUDO]
			SX2->(MsUnlock())
		EndIf
	Next nInd1
	
	// -------------- X2_UNICO ------------------	
	aSX2UNQ 	:= {}
	aAdd(aSX2UNQ, {"G63", "G63_FILIAL+G63_CODIGO+G63_SEQ"})	//G63
	aAdd(aSX2UNQ, {"G64", "G64_FILIAL+G64_CODIGO+G64_ITEM+G64_TPFECH"})	//G64
	aAdd(aSX2UNQ, {"G67", "G67_FILIAL+G67_CODIGO+G67_SEQ+G67_TIPO+G67_TPAGRU+G67_ORDEM"})	//G67
	aAdd(aSX2UNQ, {"G68", "G68_FILIAL+G68_CODIGO+G68_ITEM+G68_SEQ"})	//G68

	//Atualiza a configuração do X2_DISPLAY do dicionário SX3 para os campos relacionados...
	For nInd1 := 1 to Len(aSX2UNQ)
		If	SX2->(DbSeek(aSX2UNQ[nInd1, CAMPO]))
			SX2->(RecLock("SX2",.F.))
			SX2->X2_UNICO := aSX2UNQ[nInd1, CONTEUDO]
			SX2->(MsUnlock())
		EndIf
	Next nInd1	
	
	RestArea(aAreaSX2)
	RestArea(aAreaSX3)
	RestArea(aArea)
	
	//Liberação memória dos arrays conforme boas práticas FrameWork	
	aSize(aSX2Display,0)
	aSize(aSX2UNQ,0)
	aSize(aSX3When,0)
	aSize(aSX3Tamanho,0)
	aSize(aSX3IniBrw,0)
	aSize(aSX3Browse,0)
	aSize(aSX3F3,0)
	aSize(aSX3Relacao,0)
	aSize(aSX3CBox,0)
	aSize(aSX3Picture,0)
	aSize(aSX3Valid,0)
	aSize(aSX3Tirar,0)
		
	aSX2Display := NIL
	aSX2UNQ		:= NIL
	aSX3When	:= NIL
	aSX3Tamanho := NIL
	aSX3IniBrw	:= NIL
	aSX3Browse	:= NIL
	aSX3F3		:= NIL
	aSX3Relacao	:= NIL
	aSX3CBox	:= NIL
	aSX3Picture	:= NIL
	aSX3Valid	:= NIL
	aSX3Tirar	:= NIL
	
Return NIL