#Include 'Protheus.ch' 
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ UpdWms10 | Autor ³ Microsiga S/A           ³Data³20.10.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao das tabelas do WMS para implementar o novo     ³±±
±±³          ³ conceito de finalizar Separacao/Reabastec. com quantidade  ³±±
±±³          ³ inferior a gerada na Exec. de Servicos WMS                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
//--------------------------------------------------------------------
// Função de update de dicionários para compatibilização
//--------------------------------------------------------------------
Function WMSU0010()
Local aRet := { {}, {}, {}, {}, {}, {}, {}, {}, {}, {} }

//-- ESTRUTURA DO ARRAY aRET:
//-- aRet[01] - Array com os dados SX2
//-- aRet[02] - Array com os dados SIX
//-- aRet[03] - Array com os dados SX3
//-- aRet[04] - Array com os dados SX5
//-- aRet[05] - Array com os dados SX7
//-- aRet[06] - Array com os dados SX9
//-- aRet[07] - Array com os dados SXA
//-- aRet[08] - Array com os dados SXB
//-- aRet[09] - Array com os dados SX6
//-- aRet[10] - Array com as rotina pós Update

//aRet[01] := UpdAtuSX2()
//aRet[02] := UpdAtuSIX()
aRet[03] := UpdAtuSX3()
//aRet[04] := UpdAtuSX5()
//aRet[05] := UpdAtuSX7()
//aRet[06] := UpdAtuSX9()
//aRet[07] := UpdAtuSXA()
//aRet[08] := UpdAtuSXB()
aRet[09] := UpdAtuSX6()
aRet[10] := UpdAtuRot()

Return( aRet )

//--------------------------------------------------------------------
// Função de validação do update de dicionários para compatibilização
//--------------------------------------------------------------------
Static Function UpdGetInfo()
Local aRet := {}

	//-- ESTRUTURA DO ARRAY aRET:
	//-- aRet[01] - (C) Nome da Function
	//-- aRet[02] - (C) Descritivo do Update
	//-- aRet[03] - (C) Numero do Chamado
	//-- aRet[04] - (C) Update pré-requisito
	//-- aRet[05] - (A) Array contendo o Help
	AAdd( aRet, 'WMSU0010')
	AAdd( aRet, 'Finalizar separação quantidade menor OS')
	AAdd( aRet, 'Sem Chamado')
	AAdd( aRet, '')
	AAdd( aRet, {;
					 {"Criação do campo DB_QTDORI",;
					  "Criação do campo DCF_QTDORI",;
					  "Criação do parâmetro MV_WMSFSEP"};
					})
Return (aRet)

//--------------------------------------------------------------------
// Função de processamento da gravação do SX3 - Campos
//--------------------------------------------------------------------
Static Function UpdAtuSX3()
Local aSX3    := {}
Local n1Cnt   := 0
Local lRet    := .F.
Local cReserv := ''
Local cUsado  := ''
Local cOrdem  := ''
Local lWmsNew := SuperGetMv("MV_WMSNEW",.F.,.F.)

	DbSelectArea('SX3')
	SX3->(DbSetOrder(2))
	
	//-- Pesquisa um campo existente para gravar o Reserv e o Usado
	If SX3->(MsSeek('B5_SERVSAI'))
		For n1Cnt := 1 To SX3->(FCount())
			If 'X3_RESERV' $ SX3->(FieldName(n1Cnt))
				cReserv := SX3->(FieldGet(n1Cnt))
			EndIf
			If 'X3_USADO'  $ SX3->(FieldName(n1Cnt))
				cUsado  := SX3->(FieldGet(n1Cnt))
			EndIf
		Next
	EndIf
	
	//-- Obtem a ordem do novo campo do arquivo SDB
	// Somente quando não for novo WMS
	If !lWmsNew
		lRet := .F.
		SX3->(DbSetOrder(1))
		SX3->(MsSeek('SDBZZ',.T.))
		SX3->(DbSkip(-1))
		If SX3->(!Eof()) .And. SX3->X3_ARQUIVO=='SDB'
			cOrdem := Soma1(SX3->X3_ORDEM)
			lRet := .T.
		EndIf
		If lRet
			aAdd(aSX3,{ 'SDB',;                 //Arquivo
							cOrdem,;                //Ordem
							'DB_QTDORI',;           //Campo
							'N',;                   //Tipo
							12,;                    //Tamanho
							2,;                     //Decimal
							'Qtd Original',;        //Titulo
							'Ctd Original',;        //Titulo SPA
							'Original Qty',;        //Titulo ENG
							'Quantidade Original WMS',;//Descricao
							'Cantidad Original WMS',;  //Descricao SPA
							'Original Quantity WMS',;  //Descricao ENG
							'@E 999,999.999.99',;      //Picture
							'',;                    //VALID
							cUsado,;                //USADO
							'',;                    //RELACAO
							'',;                    //F3
							1,;                     //NIVEL
							cReserv,;               //RESERV
							'',;                    //CHECK
							'',;                    //TRIGGER
							'S',;                   //PROPRI
							'N',;                   //BROWSE
							'V',;                   //VISUAL
							'R',;                   //CONTEXT
							'',;                    //OBRIGAT
							'',;                    //VLDUSER
							'',;                    //CBOX
							'',;                    //CBOX SPA
							'',;                    //CBOX ENG
							'',;                    //PICTVAR
							'',;                    //WHEN
							'',;                    //INIBRW
							'',;                    //SXG
							'',;                    //FOLDER
							'N'})                   //PYME
		EndIf
	EndIf
	
	//-- Obtem a ordem do novo campo do arquivo DCF
	lRet := .F.
	SX3->(DbSetOrder(1))
	SX3->(MsSeek('DCFZZ',.T.))
	SX3->(DbSkip(-1))
	If SX3->(!Eof()) .And. SX3->X3_ARQUIVO=='DCF'
		cOrdem := Soma1(SX3->X3_ORDEM)
		lRet := .T.
	EndIf
	If lRet
		aAdd(aSX3,{ 'DCF',;                 //Arquivo
						cOrdem,;                //Ordem
						'DCF_QTDORI',;          //Campo
						'N',;                   //Tipo
						12,;                    //Tamanho
						2,;                     //Decimal
						'Qtd Original',;        //Titulo
						'Ctd Original',;        //Titulo SPA
						'Original Qty',;        //Titulo ENG
						'Quantidade Original WMS',;//Descricao
						'Cantidad Original WMS',;  //Descricao SPA
						'Original Quantity WMS',;  //Descricao ENG
						'@E 999,999.999.99',;      //Picture
						'',;                    //VALID
						cUsado,;                //USADO
						'',;                    //RELACAO
						'',;                    //F3
						1,;                     //NIVEL
						cReserv,;               //RESERV
						'',;                    //CHECK
						'',;                    //TRIGGER
						'S',;                   //PROPRI
						'N',;                   //BROWSE
						'V',;                   //VISUAL
						'R',;                   //CONTEXT
						'',;                    //OBRIGAT
						'',;                    //VLDUSER
						'',;                    //CBOX
						'',;                    //CBOX SPA
						'',;                    //CBOX ENG
						'',;                    //PICTVAR
						'',;                    //WHEN
						'',;                    //INIBRW
						'',;                    //SXG
						'',;                    //FOLDER
						'N'})                   //PYME
	EndIf
Return (aSX3)

//--------------------------------------------------------------------
// Função de processamento da gravação do SX6 - Parâmetros
//--------------------------------------------------------------------
Static Function UpdAtuSX6()
Local aSX6   := {}

	AAdd(aSx6,{ '  ',;
					'MV_WMSFSEP',;
					'L',;
					'Permite finalizar Separac. / Reabast. RF (CTRL+F)',;
					'Permite finalizar Separación / Reabastecimiento RF',;
					'Allows to finalize separation / Replenishment RF',;
					'',;
					'',;
					'',;
					'',;
					'',;
					'',;
					'F',;
					'F',;
					'F',;
					'S',;
					'N'})

Return (aSX6)

//--------------------------------------------------------------------
// Função de processamento de rotinas customizadas de atualização
//--------------------------------------------------------------------
Static Function UpdAtuRot()
Local aRot := {}

	aAdd( aRot, {|| UpdAtuHlp()})

Return (aRot)

//--------------------------------------------------------------------
// Função para atualização do HELP do campo DCF_QTDORI
//--------------------------------------------------------------------
Static Function UpdAtuHlp()
Local aHlpPor := {}
Local aHlpEng := {}
Local aHlpSpa := {}
Local cTexto  := ""
Local lWmsNew := SuperGetMv("MV_WMSNEW",.F.,.F.)

	oProcess:IncRegua2( "Atualizando help do campo DB_QTDORI e DCF_QTDORI ..." )
	
	//-- Atualizacao dos Helps
	aHlpPor := {"Quantidade original da O.S. WMS ","se ocorrer finalização a menor",   "(coletores radiofrequência)."}
	aHlpSpa := {"Cantidad original OS WMS ",       "si está ultimando el más bajo",    " (colectores de radio)."}
	aHlpEng := {"Quantity original OS WMS ",       "if there is finalizing the lowest"," (radio collectors)."}
	If !lWmsNew
		PutHelp("PDB_QTDORI",aHlpPor,aHlpEng,aHlpSpa,.T.)
	EndIf
	PutHelp("PDCF_QTDORI",aHlpPor,aHlpEng,aHlpSpa,.T.)
	
	cTexto := "Atualizado o help dos campos DB_QTDORI e DCF_QTDORI"
Return (cTexto)
