#Include "Protheus.ch"
#Include "UpdMdtCh.ch"

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDT56
Relacionamento entre Risco e Medidas de Controle.

@author Hugo R. Pereira
@since 07/01/2013
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------
User Function UPDMDT56()

	Local cModulo := "MDT"
	Local nVersao := 1
	Local bPrepar := {|| MDT56INI() }
	Local bFinish := {|| MDT56FIM() }

	NGCriaUpd( cModulo, bPrepar, nVersao, bFinish )

Return

//---------------------------------------------------------------------
/*/{Protheus.doc} MDT56INI
Função que carrega variáveis para alteração do dicionário.

@author Hugo R. Pereira
@since 07/01/2013
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function MDT56INI()

	Local aTamFld     := {}
	Local cModoTN0    := "E"
	Local cModoUnTN0  := "E"
	Local cModoEmpTN0 := "E"

	aSX2  := {}
	aSix      := {}
	aSX3  := {}
	aSx7      := {}
	aSx9      := {}
	aSx3Alter := {}
	aHelp := {}

	// Verifica compartilhamento da tabela TN0 - Riscos
	dbSelectArea("SX2")
	dbSetOrder(1)
	If dbSeek("TN0")
		cModoTN0 := SX2->X2_MODO
		If FieldPos('X2_MODOUN') > 0
			cModoUnTN0 := SX2->X2_MODOUN
		Endif
		If FieldPos('X2_MODOEMP') > 0
			cModoEmpTN0 := SX2->X2_MODOEMP
		Endif
	EndIf

	//---------------------------
	// Preparando SX2 - Tabelas
	//---------------------------

	// TJF - Risco x Controle de Medida
	aAdd( aSX2,{ "TJF", Nil, STR0800, STR0800, STR0800, cModoTN0, "TJF_FILIAL+TJF_NUMRIS+TJF_MEDCON", cModoUnTN0, cModoEmpTN0 } ) // "Risco x Medida de Controle"

	//---------------------------
	// Preparando SIX - Indices
	//---------------------------
	aAdd( aSix, { "TJF", "1", "TJF_FILIAL+TJF_NUMRIS+TJF_MEDCON", STR0808, STR0808, STR0808, "S", "N" } ) // "Num. Risco + Medida"
	aAdd( aSix, { "TJF", "2", "TJF_FILIAL+TJF_MEDCON+TJF_NUMRIS", STR0860, STR0860, STR0860, "S", "N" } ) // "Medida + Num. Risco"

	//---------------------------
	// Preparando SX3 - Campos
	//---------------------------

	// TJF_FILIAL - Filial do Sistema

	aAdd(aSX3, {"TJF", Nil, "TJF_FILIAL", "C", 2, 0,; 									// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0111, STR0111, STR0111,;											// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Filial"
					STR0801, STR0801, STR0801,;											// Desc. Port., Desc.Esp., Desc.Ing. | ## "Filial do Sistema"
					"@!",;																// Picture
					"",;																// Valid
					X3_NAOUSADO_USADO,;												  	// Usado
					"",;																// Relacao
					"", 1, X3_NAOUSADO_RESERV, "", "",;							  		// F3, Nivel, Reserv, Check, Trigger
					"S", "N", "V", "R", "",;									  		// Propri, Browse, Visual, Context, Obrigat
					"",;																// VldUser
					"", "", "",;						 								// Box Port., Box Esp., Box Ing.
					"", "", "", "033", "",; 										 	// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 		// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	// TJF_NUMRIS - Numero do Risco

	aTamFld := TAMSX3("TN0_NUMRIS")

	aAdd(aSX3, {"TJF", Nil, "TJF_NUMRIS", "C", aTamFld[1], aTamFld[2],; 				// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0802, STR0802, STR0802,;											// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Num. Risco"
					STR0803, STR0803, STR0803,;											// Desc. Port., Desc.Esp., Desc.Ing. | ## "Numero Identifica o Risco"
					"@!",;																// Picture
					"If(!Empty(M->TJF_NUMRIS),ExistCpo('TJF',M->TJF_NUMRIS),.T.)",;		// Valid
					X3_NAOUSADO_USADO,;												  	// Usado
					"",;																// Relacao
					"TN0", 1, X3_NAOUSADO_RESERV, "", "",;							  	// F3, Nivel, Reserv, Check, Trigger
					"S", "S", "V", "R", "",;									  		// Propri, Browse, Visual, Context, Obrigat
					"",;																// VldUser
					"", "", "",;						 								// Box Port., Box Esp., Box Ing.
					"", ".F.", "", "", "",;											 	// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 		// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	// TJF_MEDCON - Controle de Medida

	aTamFld := TAMSX3("TO4_CONTRO")

	aAdd(aSX3, {"TJF", Nil, "TJF_MEDCON", "C", aTamFld[1], aTamFld[2],; 				// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0804, STR0804, STR0804,;											// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Controle"
					STR0805, STR0805, STR0805,;											// Desc. Port., Desc.Esp., Desc.Ing. | ## "Medida de Controle"
					"@!",;																// Picture
					"If(!Empty(M->TJF_MEDCON),ExistCpo('TO4',M->TJF_MEDCON),.T.)",;		// Valid
					X3_EMUSO_USADO,;												  	// Usado
					"",;																// Relacao
					"TO4", 1, X3_USADO_RESERV, "", "S",;							  	// F3, Nivel, Reserv, Check, Trigger
					"S", "S", "A", "R", "",;									  		// Propri, Browse, Visual, Context, Obrigat
					"",;																// VldUser
					"", "", "",;						 								// Box Port., Box Esp., Box Ing.
					"", "", "", "", "",;											 	// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 		// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	// TJF_DESMED - Descricao do Controle de Medida

	aTamFld := TAMSX3("TO4_NOMCTR")

	aAdd(aSX3, {"TJF", Nil, "TJF_DESMED", "C", aTamFld[1], aTamFld[2],; 				// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0041, STR0041, STR0041,;														// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Descrição"
					STR0807, STR0807, STR0807,;														// Desc. Port., Desc.Esp., Desc.Ing. | ## "Descrição Medida Controle"
					"@!",;																// Picture
					"",;																// Valid
					X3_EMUSO_USADO,;												  	// Usado
					"If(!Inclui,NGSEEK('TO4', TJF->TJF_MEDCON ,1,'TO4_NOMCTR'),'')",;	// Relacao
					"", 1, X3_USADO_RESERV, "", "",;							  		// F3, Nivel, Reserv, Check, Trigger
					"S", "S", "V", "V", "",;									  		// Propri, Browse, Visual, Context, Obrigat
					"",;																// VldUser
					"", "", "",;						 								// Box Port., Box Esp., Box Ing.
					"", "", "NGSEEK('TO4', TJF->TJF_MEDCON ,1,'TO4_NOMCTR')", "", "",;	// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 		// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	//---------------------------
	// Preparando SX7 - Gatilhos
	//---------------------------

	// TJF_MEDCON - Medida de Controle

	aAdd( aSx7, { "TJF_MEDCON", "001", "TO4->TO4_NOMCTR", "TJF_DESMED", "P", "S", "TO4", 1, "xFILIAL('TO4')+M->TJF_MEDCON", "", "S" } )

	//---------------------------
	// Preparando SX9 - Relacionamentos
	//---------------------------

	aAdd( aSX9, { "TN0", "   ", "TJF", "TN0_NUMRIS", "TJF_NUMRIS", "S", "1", "N", " ", "S", "S" } )
	aAdd( aSX9, { "TO4", "   ", "TJF", "TO4_CONTRO", "TJF_MEDCON", "S", "1", "N", " ", "S", "S" } )

	//---------------------------
	// Preparando Alteracoes
	//---------------------------

	// SX3 - Campos

	aAdd( aSx3Alter, { "TN0", "TN0_MEDCON", "X3_PROPRI", "S"                } ) // Altera propriedade para 'Microsiga'
	aAdd( aSx3Alter, { "TN0", "TN0_MEDCON", "X3_BROWSE", "N"                } ) // Altera propriedade para 'Microsiga'
	aAdd( aSx3Alter, { "TN0", "TN0_MEDCON", "X3_USADO" , X3_NAOUSADO_USADO  } ) // Define campo como 'NAOUSADO'
	aAdd( aSx3Alter, { "TN0", "TN0_MEDCON", "X3_RESERV", X3_NAOUSADO_RESERV } ) // Define campo como 'NAOUSADO'

	aAdd( aSx3Alter, { "TN0", "TN0_DESMED", "X3_PROPRI", "S"                } ) // Altera propriedade para 'Microsiga'
	aAdd( aSx3Alter, { "TN0", "TN0_DESMED", "X3_BROWSE", "N"                } ) // Altera propriedade para 'Microsiga'
	aAdd( aSx3Alter, { "TN0", "TN0_DESMED", "X3_USADO" , X3_NAOUSADO_USADO  } ) // Define campo como 'NAOUSADO'
	aAdd( aSx3Alter, { "TN0", "TN0_DESMED", "X3_RESERV", X3_NAOUSADO_RESERV } ) // Define campo como 'NAOUSADO'

	// SX7 - Gatilhos

	aAdd( aSX7Alter, { "TN0_MEDCON", "001", "X7_PROPRI", "S" } ) // Altera propriedade para 'Microsiga'

	//---------------------------
	// Preparando Help
	//---------------------------

	aAdd(aHelp,{ "TJF_FILIAL" , STR0801 + "." }) // "Filial do Sistema"
	aAdd(aHelp,{ "TJF_NUMRIS" , STR0803 + "." }) // "Numero Identifica o Risco"
	aAdd(aHelp,{ "TJF_MEDCON" , STR0806 + "." }) // "Informe a Medida de Controle para controlar/eliminar os riscos."
	aAdd(aHelp,{ "TJF_DESMED" , STR0807 + "." }) // "Descrição Medida Controle"

Return

//---------------------------------------------------------------------
/*/{Protheus.doc} MDT56FIM
Atualiza base de dados. Processo final.

@author Hugo R. Pereira
@since 07/01/2013
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function MDT56FIM()

	Local nIncTbl := 1 // Controle de Barra de Progresso

	dbSelectArea("TN0")
	dbSetOrder(1)
	dbGoTop()

	NGTotalMeter(RecCount())
	NGSetMeter(0)

	While !Eof()

		NGSetMeter(nIncTbl)

		If !Empty(TN0->TN0_MEDCON)

			dbSelectArea("TJF")
			dbSetOrder(1)
			If !dbSeek(xFilial("TJF")+TN0->TN0_NUMRIS+TN0->TN0_MEDCON)
				RecLock("TJF", .T.)
				TJF->TJF_FILIAL := TN0->TN0_FILIAL
				TJF->TJF_NUMRIS := TN0->TN0_NUMRIS
				TJF->TJF_MEDCON := TN0->TN0_MEDCON
				TJF->(MsUnlock())
			Endif

			dbSelectArea("TN0")
			RecLock("TN0", .F.)
			TN0->TN0_MEDCON := ""
			TN0->(MsUnlock())

		Endif

		nIncTbl++

		dbSelectArea("TN0")
		dbSkip()

	End

Return