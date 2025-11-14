#Include "Protheus.ch"
#Include "UpdMdtCh.ch"

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDT58
Criacao do termo Produtos Químicos.

@author Hugo R. Pereira
@since 07/01/2013
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------
User Function UPDMDT58()

	Local cModulo := "MDT"
	Local nVersao := 1
	Local bPrepar := {|| MDT58INI() }
	Local bVerEmp := {|| MDT58VER() }

	NGCriaUpd( cModulo, bPrepar, nVersao , , bVerEmp )

Return

//---------------------------------------------------------------------
/*/{Protheus.doc} MDT58INI
Função que carrega variáveis para alteração do dicionário.

@author Hugo R. Pereira
@since 07/01/2013
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function MDT58INI()

	Local aTamFld  := {}

	aSX2      := {}
	aSix      := {}
	aSX3      := {}
	aSx7      := {}
	aSX9      := {}
	aSx3Alter := {}
	aHelp     := {}

	//-------------------------------
	// Preparando SX2 - Tabelas
	//-------------------------------

	aAdd( aSX2,{ "TJB", Nil, STR0819, STR0819, STR0819, "E", "TJB_FILIAL+TJB_CODPRO"            } ) // "Produto Químico"
	aAdd( aSX2,{ "TJC", Nil, STR0820, STR0820, STR0820, "E", "TJC_FILIAL+TJC_AGENTE+TJC_CODPRO" } ) // "Agentes x Produtos Químicos"
	aAdd( aSX2,{ "TJD", Nil, STR0821, STR0821, STR0821, "E", "TJD_FILIAL+TJD_NUMRIS+TJD_CODPRO" } ) // "Riscos x Produtos Químicos"

	//-------------------------------
	// Preparando SIX - Indices
	//-------------------------------

	// TJB - Produto Quimico

	aAdd( aSix, { "TJB", "1", "TJB_FILIAL+TJB_CODPRO"           , STR0822, STR0822, STR0822, "S", "N" } ) // "Produto"

	// TJC - Agente x Produto Quimico

	aAdd( aSix, { "TJC", "1", "TJC_FILIAL+TJC_AGENTE+TJC_CODPRO", STR0823, STR0823, STR0823, "S", "N" } ) // "Agente + Produto"
	aAdd( aSix, { "TJC", "2", "TJC_FILIAL+TJC_CODPRO+TJC_AGENTE", STR0853, STR0853, STR0853, "S", "N" } ) // "Produto + Agente"

	// TJD - Risco x Produto Quimico

	aAdd( aSix, { "TJD", "1", "TJD_FILIAL+TJD_NUMRIS+TJD_CODPRO", STR0824, STR0824, STR0824, "S", "N" } ) // "Risco + Produto"
	aAdd( aSix, { "TJD", "2", "TJD_FILIAL+TJD_CODPRO+TJD_NUMRIS", STR0854, STR0854, STR0854, "S", "N" } ) // "Produto + Risco"

	//-------------------------------
	// Preparando SX3 - Campos
	//-------------------------------

	// ---------------------------------------------------------------------------------------------------------------
	//                                        [ TJB - Produto Quimico ]
	// ---------------------------------------------------------------------------------------------------------------

	// TJB_FILIAL - Filial do Sistema

	aAdd(aSX3, {"TJB", Nil, "TJB_FILIAL", "C", 2, 0,; 										// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0111, STR0111, STR0111,;														// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Filial"
					STR0801, STR0801, STR0801,;														// Desc. Port., Desc.Esp., Desc.Ing. | ## "Filial do Sistema"
					"@!",;																					// Picture
					"",;																						// Valid
					X3_NAOUSADO_USADO,;												  					// Usado
					"",;																						// Relacao
					"", 1, X3_NAOUSADO_RESERV, "", "",;							  					// F3, Nivel, Reserv, Check, Trigger
					"S", "N", "V", "R", "",;									  						// Propri, Browse, Visual, Context, Obrigat
					"",;																 		  				// VldUser
					"", "", "",;						 													// Box Port., Box Esp., Box Ing.
					"", "", "", "033", "",; 										 					// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 						// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	// TJB_CODPRO - Produto

	aTamFld := TAMSX3("B1_COD")

	aAdd(aSX3, {"TJB", Nil, "TJB_CODPRO", "C", aTamFld[1], aTamFld[2],; 				// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0822, STR0822, STR0822,;														// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Produto"
					STR0825, STR0825, STR0825,;														// Desc. Port., Desc.Esp., Desc.Ing. | ## "Código do Produto Químico"
					"@!",;																					// Picture
					"MDT183VPRD()",;																		// Valid
					X3_EMUSO_USADO,;												  						// Usado
					"",;																						// Relacao
					"SB1", 1, X3_OBRIGAT_RESERV, "", "S",;							  				// F3, Nivel, Reserv, Check, Trigger
					"S", "S", "A", "R", X3_OBRIGATORIO,;									  		// Propri, Browse, Visual, Context, Obrigat
					"",;																 		  				// VldUser
					"", "", "",;						 													// Box Port., Box Esp., Box Ing.
					"", "Inclui", "", "030", "",;											 			// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 						// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	// TJB_DESPRO - Descricao do Produto

	aTamFld := TAMSX3("B1_DESC")

	aAdd(aSX3, {"TJB", Nil, "TJB_DESPRO", "C", aTamFld[1], aTamFld[2],; 				// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0826, STR0826, STR0826,;											  			// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Desc. Prod."
					STR0827, STR0827, STR0827,;														// Desc. Port., Desc.Esp., Desc.Ing. | ## "Descrição do Produto"
					"@!",;															  						// Picture
					"",;																						// Valid
					X3_EMUSO_USADO,;												  						// Usado
					"If(!Inclui,NGSEEK('SB1', TJB->TJB_CODPRO, 1,'B1_DESC'),'')",;			// Relacao
					"", 1, X3_USADO_RESERV, "", "",;							  						// F3, Nivel, Reserv, Check, Trigger
					"S", "S", "V", "V", "",;									  						// Propri, Browse, Visual, Context, Obrigat
					"",;																						// VldUser
					"", "", "",;						 											  		// Box Port., Box Esp., Box Ing.
					"", "", "NGSEEK('SB1', TJB->TJB_CODPRO, 1,'B1_DESC')", "", "",;		// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 						// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	// TJB_MEDCON - Controle de Medida

	aTamFld := TAMSX3("TO4_CONTRO")

	aAdd(aSX3, {"TJB", Nil, "TJB_MEDCON", "C", aTamFld[1], aTamFld[2],; 				// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0828, STR0828, STR0828,;														// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Proteção"
					STR0829, STR0829, STR0829,;														// Desc. Port., Desc.Esp., Desc.Ing. | ## "Medidas de Proteção"
					"@!",;																					// Picture
					"If(!Empty(M->TJB_MEDCON),ExistCpo('TO4',M->TJB_MEDCON),.T.)",;		// Valid
					X3_EMUSO_USADO,;												  						// Usado
					"",;																						// Relacao
					"TO4", 1, X3_USADO_RESERV, "", "S",;							  				// F3, Nivel, Reserv, Check, Trigger
					"S", "S", "A", "R", "",;					  			  							// Propri, Browse, Visual, Context, Obrigat
					"",;																 		  				// VldUser
					"", "", "",;						 													// Box Port., Box Esp., Box Ing.
					"", "", "", "", "",;											 						// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 						// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	// TJB_DESMED - Descricao do Controle de Medida

	aTamFld := TAMSX3("TO4_NOMCTR")

	aAdd(aSX3, {"TJB", Nil, "TJB_DESMED", "C", aTamFld[1], aTamFld[2],; 				// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0806, STR0806, STR0806,;														// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Med.Control"
					STR0807, STR0807, STR0807,;								  						// Desc. Port., Desc.Esp., Desc.Ing. | ## "Nome Medida Controle"
					"@!",;															  						// Picture
					"",;																						// Valid
					X3_EMUSO_USADO,;												  						// Usado
					"If(!Inclui,NGSEEK('TO4', TJB->TJB_MEDCON, 1,'TO4_NOMCTR'),'')",;		// Relacao
					"", 1, X3_USADO_RESERV, "", "",;							  						// F3, Nivel, Reserv, Check, Trigger
					"S", "S", "V", "V", "",;									  						// Propri, Browse, Visual, Context, Obrigat
					"",;																						// VldUser
					"", "", "",;						 											  		// Box Port., Box Esp., Box Ing.
					"", "", "NGSEEK('TO4', TJB->TJB_MEDCON, 1,'TO4_NOMCTR')", "", "",;	// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 						// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	// TJB_PLANO - Plano Emergencial

	aTamFld := TAMSX3("TJK_CODPLA")

	aAdd(aSX3, {"TJB", Nil, "TJB_PLANO", "C", aTamFld[1], aTamFld[2],; 					// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0830, STR0830, STR0830,;												  		// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Emergência"
					STR0831, STR0831, STR0831,;														// Desc. Port., Desc.Esp., Desc.Ing. | ## "Plano de Emergência"
					"@!",;																		  			// Picture
					"If(!Empty(M->TJB_PLANO),ExistCpo('TJK',M->TJB_PLANO),.T.)",;			// Valid
					X3_EMUSO_USADO,;												  						// Usado
					"",;																						// Relacao
					"TJK", 1, X3_USADO_RESERV, "", "S",;						  				  	// F3, Nivel, Reserv, Check, Trigger
					"S", "S", "A", "R", "",;					  										// Propri, Browse, Visual, Context, Obrigat
					"",;																 		  				// VldUser
					"", "", "",;						 													// Box Port., Box Esp., Box Ing.
					"", "", "", "", "",;																	// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 						// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	// TJB_DESPLA - Descricao do Plano Emergencial

	aTamFld := TAMSX3("TJK_DESPLA")

	aAdd(aSX3, {"TJB", Nil, "TJB_DESPLA", "C", aTamFld[1], aTamFld[2],; 				// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0832, STR0832, STR0832,;											  			// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Desc. Plano"
					STR0172, STR0172, STR0172,;														// Desc. Port., Desc.Esp., Desc.Ing. | ## "Descrição do Plano"
					"@!",;															  						// Picture
					"",;																						// Valid
					X3_EMUSO_USADO,;												  						// Usado
					"If(!Inclui,NGSEEK('TJK', TJB->TJB_PLANO, 1,'TJK_DESPLA'),'')",;		// Relacao
					"", 1, X3_USADO_RESERV, "", "",;							  						// F3, Nivel, Reserv, Check, Trigger
					"S", "S", "V", "V", "",;									  						// Propri, Browse, Visual, Context, Obrigat
					"",;																						// VldUser
					"", "", "",;						 											  		// Box Port., Box Esp., Box Ing.
					"", "", "NGSEEK('TJK', TJB->TJB_PLANO, 1,'TJK_DESPLA')", "", "",;		// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 						// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	// TJB_CURSO - Curso

	aTamFld := TAMSX3("RA1_CURSO")

	aAdd(aSX3, {"TJB", Nil, "TJB_CURSO", "C", aTamFld[1], aTamFld[2],; 					// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0108, STR0108, STR0108,;											  			// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Curso"
					STR0833, STR0833, STR0833,;										  				// Desc. Port., Desc.Esp., Desc.Ing. | ## "Código do Curso"
					"@!",;																					// Picture
					"If(!Empty(M->TJB_CURSO),ExistCpo('RA1',M->TJB_CURSO),.T.)",;			// Valid
					X3_EMUSO_USADO,;												  						// Usado
					"",;																						// Relacao
					"RA1", 1, X3_USADO_RESERV, "", "S",;						  					// F3, Nivel, Reserv, Check, Trigger
					"S", "S", "A", "R", "",;					  			  							// Propri, Browse, Visual, Context, Obrigat
					"",;																 		  				// VldUser
					"", "", "",;						 													// Box Port., Box Esp., Box Ing.
					"", "", "", "", "",;											 						// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 						// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	// TJB_DESCUR - Descricao do Curso

	aTamFld := TAMSX3("RA1_DESC")

	aAdd(aSX3, {"TJB", Nil, "TJB_DESCUR", "C", aTamFld[1], aTamFld[2],; 				// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0109, STR0109, STR0109,;														// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Desc. Curso"
					STR0834, STR0834, STR0834,;														// Desc. Port., Desc.Esp., Desc.Ing. | ## "Descrição do Curso"
					"@!",;															  						// Picture
					"",;																						// Valid
					X3_EMUSO_USADO,;												  						// Usado
					"If(!Inclui,NGSEEK('RA1', TJB->TJB_CURSO, 1,'RA1_DESC'),'')",;			// Relacao
					"", 1, X3_USADO_RESERV, "", "",;							  						// F3, Nivel, Reserv, Check, Trigger
					"S", "S", "V", "V", "",;									  						// Propri, Browse, Visual, Context, Obrigat
					"",;																						// VldUser
					"", "", "",;						 											  		// Box Port., Box Esp., Box Ing.
					"", "", "NGSEEK('RA1', TJB->TJB_CURSO, 1,'RA1_DESC')", "", "",;		// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 						// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	// TJB_RISCOS - Riscos

	aAdd(aSX3, {"TJB", Nil, "TJB_RISCOS", "C", 80, 0,; 										// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0835, STR0835, STR0835,;														// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Riscos"
					STR0836, STR0836, STR0836,;														// Desc. Port., Desc.Esp., Desc.Ing. | ## "Riscos à Saúde"
					"",;																						// Picture
					"",;																						// Valid
					X3_EMUSO_USADO,;												  						// Usado
					"",;																						// Relacao
					"", 1, X3_USADO_RESERV, "", "",;							  						// F3, Nivel, Reserv, Check, Trigger
					"S", "N", "A", "R", "",;									  			  			// Propri, Browse, Visual, Context, Obrigat
					"",;																 		  				// VldUser
					"", "", "",;						 													// Box Port., Box Esp., Box Ing.
					"", "", "", "", "",;											 						// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 						// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	// TJB_CARACT - Caracteristicas

	aAdd(aSX3, {"TJB", Nil, "TJB_CARACT", "C", 80, 0,; 										// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0837, STR0837, STR0837,;														// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Característ."
					STR0838, STR0838, STR0838,;														// Desc. Port., Desc.Esp., Desc.Ing. | ## "Característ. do Produto"
					"",;																						// Picture
					"",;																						// Valid
					X3_EMUSO_USADO,;												  						// Usado
					"",;																						// Relacao
					"", 1, X3_USADO_RESERV, "", "",;							  						// F3, Nivel, Reserv, Check, Trigger
					"S", "N", "A", "R", "",;									  			  			// Propri, Browse, Visual, Context, Obrigat
					"",;																 		  				// VldUser
					"", "", "",;						 													// Box Port., Box Esp., Box Ing.
					"", "", "", "", "",;											 						// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 						// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	// TJB_PRCATI - Princípio Ativo

	aAdd(aSX3, {"TJB", Nil, "TJB_PRCATI", "C", 40, 0,; 										// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0857, STR0857, STR0857,;														// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Princ. Ativo"
					STR0858, STR0858, STR0858,;														// Desc. Port., Desc.Esp., Desc.Ing. | ## "Princípio Ativo"
					"",;																				  		// Picture
					"",;																						// Valid
					X3_EMUSO_USADO,;												  						// Usado
					"",;																						// Relacao
					"", 1, X3_USADO_RESERV, "", "",;							  						// F3, Nivel, Reserv, Check, Trigger
					"S", "N", "A", "R", "",;									  			  			// Propri, Browse, Visual, Context, Obrigat
					"",;																 		  				// VldUser
					"", "", "",;						 													// Box Port., Box Esp., Box Ing.
					"", "", "", "", "",;											 						// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 						// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	// TJB_ESTOCA - Estocagem

	aAdd(aSX3, {"TJB", Nil, "TJB_ESTOCA", "C", 80, 0,; 										// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0839, STR0839, STR0839,;														// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Estocagem"
					STR0840, STR0840, STR0840,;					  									// Desc. Port., Desc.Esp., Desc.Ing. | ## "Condições de estocagem"
					"",;																						// Picture
					"",;																						// Valid
					X3_EMUSO_USADO,;												  						// Usado
					"",;																						// Relacao
					"", 1, X3_USADO_RESERV, "", "",;							  						// F3, Nivel, Reserv, Check, Trigger
					"S", "N", "A", "R", "",;									  			  			// Propri, Browse, Visual, Context, Obrigat
					"",;																 		  				// VldUser
					"", "", "",;						 													// Box Port., Box Esp., Box Ing.
					"", "", "", "", "",;											 						// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 						// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	// TJB_DESCAR - Descarte

	aAdd(aSX3, {"TJB", Nil, "TJB_DESCAR", "C", 80, 0,; 										// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0841, STR0841, STR0841,;														// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Descarte"
					STR0842, STR0842, STR0842,;									  					// Desc. Port., Desc.Esp., Desc.Ing. | ## "Sistema de Descarte"
					"",;																						// Picture
					"",;																						// Valid
					X3_EMUSO_USADO,;												  						// Usado
					"",;																						// Relacao
					"", 1, X3_USADO_RESERV, "", "",;							  						// F3, Nivel, Reserv, Check, Trigger
					"S", "N", "A", "R", "",;									  			  			// Propri, Browse, Visual, Context, Obrigat
					"",;																 		  				// VldUser
					"", "", "",;						 													// Box Port., Box Esp., Box Ing.
					"", "", "", "", "",;											 						// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 						// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	// TJB_TRANSP - Transporte

	aAdd(aSX3, {"TJB", Nil, "TJB_TRANSP", "C", 80, 0,; 										// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0843, STR0843, STR0843,;												  		// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Transporte"
					STR0844, STR0844, STR0844,;							  							// Desc. Port., Desc.Esp., Desc.Ing. | ## "Condições de Transporte"
					"",;																						// Picture
					"",;	  																					// Valid
					X3_EMUSO_USADO,;												  						// Usado
					"",;																						// Relacao
					"", 1, X3_USADO_RESERV, "", "",;							  						// F3, Nivel, Reserv, Check, Trigger
					"S", "N", "A", "R", "",;									  			  			// Propri, Browse, Visual, Context, Obrigat
					"",;																 		  				// VldUser
					"", "", "",;						 													// Box Port., Box Esp., Box Ing.
					"", "", "", "", "",;											 						// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 						// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	// TJB_LOCAL - Local de Uso

	aAdd(aSX3, {"TJB", Nil, "TJB_LOCAL", "C", 40, 0,; 										// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0855, STR0855, STR0855,;														// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Local Uso"
					STR0856, STR0856, STR0856,;														// Desc. Port., Desc.Esp., Desc.Ing. | ## "Local de Uso"
					"",;																				  		// Picture
					"",;																						// Valid
					X3_EMUSO_USADO,;												  						// Usado
					"",;																						// Relacao
					"", 1, X3_USADO_RESERV, "", "",;							  						// F3, Nivel, Reserv, Check, Trigger
					"S", "N", "A", "R", "",;									  			  			// Propri, Browse, Visual, Context, Obrigat
					"",;																 		  				// VldUser
					"", "", "",;						 													// Box Port., Box Esp., Box Ing.
					"", "", "", "", "",;											 						// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 						// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	// TJB_CONSUM - Consumo

	aAdd(aSX3, {"TJB", Nil, "TJB_CONSUM", "N", 12, 2,; 										// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0845, STR0845, STR0845,;														// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Consumo"
					STR0846, STR0846, STR0846,;														// Desc. Port., Desc.Esp., Desc.Ing. | ## "Consumo Anual"
					"999,999,999.99",;																	// Picture
					"Positivo()",;														// Valid
					X3_EMUSO_USADO,;												  						// Usado
					"",;																						// Relacao
					"", 1, X3_USADO_RESERV, "", "",;							  						// F3, Nivel, Reserv, Check, Trigger
					"S", "N", "A", "R", "",;									  			  			// Propri, Browse, Visual, Context, Obrigat
					"",;																 		  				// VldUser
					"", "", "",;						 													// Box Port., Box Esp., Box Ing.
					"", "", "", "", "",;											 						// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 						// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	// ---------------------------------------------------------------------------------------------------------------
	//                                        [ TJC - Agente x Produto Quimico ]
	// ---------------------------------------------------------------------------------------------------------------

	// TJC_FILIAL - Filial do Sistema

	aAdd(aSX3, {"TJC", Nil, "TJC_FILIAL", "C", 2, 0,; 										// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0111, STR0111, STR0111,;														// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Filial"
					STR0801, STR0801, STR0801,;														// Desc. Port., Desc.Esp., Desc.Ing. | ## "Filial do Sistema"
					"@!",;																					// Picture
					"",;																						// Valid
					X3_NAOUSADO_USADO,;												  					// Usado
					"",;																						// Relacao
					"", 1, X3_NAOUSADO_RESERV, "", "",;							  					// F3, Nivel, Reserv, Check, Trigger
					"S", "N", "V", "R", "",;									  						// Propri, Browse, Visual, Context, Obrigat
					"",;																 		  				// VldUser
					"", "", "",;						 													// Box Port., Box Esp., Box Ing.
					"", "", "", "033", "",; 										 					// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 						// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	// TJC_AGENTE - Agente

	aTamFld := TAMSX3("TMA_AGENTE")

	aAdd(aSX3, {"TJC", Nil, "TJC_AGENTE", "C", aTamFld[1], aTamFld[2],; 				// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0847, STR0847, STR0847,;														// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Agente"
					STR0848, STR0848, STR0848,;														// Desc. Port., Desc.Esp., Desc.Ing. | ## "Código do Agente"
					"@!",;																					// Picture
					"If(!Empty(M->TJC_AGENTE),ExistCpo('TMA',M->TJC_AGENTE),.T.)",;		// Valid
					X3_EMUSO_USADO,;												  						// Usado
					"",;																						// Relacao
					"TMA", 1, X3_OBRIGAT_RESERV, "", "S",;							  				// F3, Nivel, Reserv, Check, Trigger
					"S", "S", "A", "R", X3_OBRIGATORIO,;									  		// Propri, Browse, Visual, Context, Obrigat
					"",;																 		  				// VldUser
					"", "", "",;						 													// Box Port., Box Esp., Box Ing.
					"", "", "", "", "",;											 						// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 						// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	// TJC_DESAGE - Descricao do Agente

	aTamFld := TAMSX3("TMA_NOMAGE")

	aAdd(aSX3, {"TJC", Nil, "TJC_DESAGE", "C", aTamFld[1], aTamFld[2],; 				// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0849, STR0849, STR0849,;														// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Desc. Agente"
					STR0850, STR0850, STR0850,;								  						// Desc. Port., Desc.Esp., Desc.Ing. | ## "Descrição do Agente"
					"@!",;															  						// Picture
					"",;																						// Valid
					X3_EMUSO_USADO,;												  						// Usado
					"If(!Inclui,NGSEEK('TMA', TJC->TJC_AGENTE, 1,'TMA_NOMAGE'),'')",;		// Relacao
					"", 1, X3_USADO_RESERV, "", "",;							  						// F3, Nivel, Reserv, Check, Trigger
					"S", "S", "V", "V", "",;									  						// Propri, Browse, Visual, Context, Obrigat
					"",;																						// VldUser
					"", "", "",;						 											  		// Box Port., Box Esp., Box Ing.
					"", "", "NGSEEK('TMA', TJC->TJC_AGENTE, 1,'TMA_NOMAGE')", "", "",;	// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 						// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	// TJC_CODPRO - Produto

	aTamFld := TAMSX3("B1_COD")

	aAdd(aSX3, {"TJC", Nil, "TJC_CODPRO", "C", aTamFld[1], aTamFld[2],; 				// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0822, STR0822, STR0822,;														// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Produto"
					STR0825, STR0825, STR0825,;														// Desc. Port., Desc.Esp., Desc.Ing. | ## "Código do Produto Químico"
					"@!",;																					// Picture
					"MDT182EXPQ(M->TJC_CODPRO)",;	 													// Valid
					X3_EMUSO_USADO,;												  						// Usado
					"",;																						// Relacao
					"TJB", 1, X3_OBRIGAT_RESERV, "", "S",;							  				// F3, Nivel, Reserv, Check, Trigger
					"S", "S", "A", "R", X3_OBRIGATORIO,;									  		// Propri, Browse, Visual, Context, Obrigat
					"",;																 		  				// VldUser
					"", "", "",;						 													// Box Port., Box Esp., Box Ing.
					"", "MDT182WHPR()", "", "030", "",;											 	// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 						// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	// TJC_DESPRO - Descricao do Produto

	aTamFld := TAMSX3("B1_DESC")

	aAdd(aSX3, {"TJC", Nil, "TJC_DESPRO", "C", aTamFld[1], aTamFld[2],; 				// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0826, STR0826, STR0826,;														// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Desc. Prod."
					STR0827, STR0827, STR0827,;														// Desc. Port., Desc.Esp., Desc.Ing. | ## "Descrição do Produto"
					"@!",;															  						// Picture
					"",;																						// Valid
					X3_EMUSO_USADO,;												  						// Usado
					"If(!Inclui,NGSEEK('SB1', TJC->TJC_CODPRO, 1,'B1_DESC'),'')",;			// Relacao
					"", 1, X3_USADO_RESERV, "", "",;							  						// F3, Nivel, Reserv, Check, Trigger
					"S", "S", "V", "V", "",;									  						// Propri, Browse, Visual, Context, Obrigat
					"",;																						// VldUser
					"", "", "",;						 											  		// Box Port., Box Esp., Box Ing.
					"", "", "NGSEEK('SB1', TJC->TJC_CODPRO, 1,'B1_DESC')", "", "",;		// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 						// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	// ---------------------------------------------------------------------------------------------------------------
	//                                        [ TJD - Risco x Produto Quimico ]
	// ---------------------------------------------------------------------------------------------------------------

	// TJD_FILIAL - Filial do Sistema

	aAdd(aSX3, {"TJD", Nil, "TJD_FILIAL", "C", 2, 0,; 										// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0111, STR0111, STR0111,;														// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Filial"
					STR0801, STR0801, STR0801,;														// Desc. Port., Desc.Esp., Desc.Ing. | ## "Filial do Sistema"
					"@!",;																					// Picture
					"",;																						// Valid
					X3_NAOUSADO_USADO,;												  					// Usado
					"",;																						// Relacao
					"", 1, X3_NAOUSADO_RESERV, "", "",;							  					// F3, Nivel, Reserv, Check, Trigger
					"S", "N", "V", "R", "",;									  						// Propri, Browse, Visual, Context, Obrigat
					"",;																 		  				// VldUser
					"", "", "",;						 													// Box Port., Box Esp., Box Ing.
					"", "", "", "033", "",; 										 					// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 						// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	// TJD_NUMRIS - Risco

	aTamFld := TAMSX3("TN0_NUMRIS")

	aAdd(aSX3, {"TJD", Nil, "TJD_NUMRIS", "C", aTamFld[1], aTamFld[2],; 				// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0851, STR0851, STR0851,;														// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Risco"
					STR0852, STR0852, STR0852,;														// Desc. Port., Desc.Esp., Desc.Ing. | ## "Número do Risco"
					"@!",;																					// Picture
					"If(!Empty(M->TJD_NUMRIS),MDT180VRIS(M->TJD_NUMRIS),.T.)",;				// Valid
					X3_EMUSO_USADO,;												  						// Usado
					"",;																						// Relacao
					"TN0", 1, X3_OBRIGAT_RESERV, "", "S",;							  				// F3, Nivel, Reserv, Check, Trigger
					"S", "S", "A", "R", X3_OBRIGATORIO,;									  		// Propri, Browse, Visual, Context, Obrigat
					"",;																 		  				// VldUser
					"", "", "",;						 													// Box Port., Box Esp., Box Ing.
					"", "", "", "", "",;											 						// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 						// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	// TJD_AGENTE - Codigo Agente

	aTamFld := TAMSX3("TMA_AGENTE")

	aAdd(aSX3, {"TJD", Nil, "TJD_AGENTE", "C", aTamFld[1], aTamFld[2],; 				// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0847, STR0847, STR0847,;														// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Agente"
					STR0848, STR0848, STR0848,;														// Desc. Port., Desc.Esp., Desc.Ing. | ## "Código do Agente"
					"@!",;															  						// Picture
					"",;																						// Valid
					X3_EMUSO_USADO,;												  						// Usado
					"If(!Inclui,MDT180RRIS(TJD->TJD_NUMRIS),'')",;								// Relacao
					"", 1, X3_USADO_RESERV, "", "",;							  						// F3, Nivel, Reserv, Check, Trigger
					"S", "S", "V", "V", "",;									  						// Propri, Browse, Visual, Context, Obrigat
					"",;																						// VldUser
					"", "", "",;						 											  		// Box Port., Box Esp., Box Ing.
					"", "", "MDT180RRIS(TJD->TJD_NUMRIS)", "", "",;								// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 						// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	// TJD_DESAGE - Descricao Agente

	aTamFld := TAMSX3("TMA_NOMAGE")

	aAdd(aSX3, {"TJD", Nil, "TJD_DESAGE", "C", aTamFld[1], aTamFld[2],; 				// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0849, STR0849, STR0849,;														// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Desc. Agente"
					STR0850, STR0850, STR0850,;														// Desc. Port., Desc.Esp., Desc.Ing. | ## "Descrição do Agente"
					"@!",;															  						// Picture
					"",;																						// Valid
					X3_EMUSO_USADO,;												  						// Usado
					"If(!Inclui,NGSEEK('TMA', TJD->TJD_AGENTE, 1,'TMA_NOMAGE'),'')",;		// Relacao
					"", 1, X3_USADO_RESERV, "", "",;							  						// F3, Nivel, Reserv, Check, Trigger
					"S", "S", "V", "V", "",;									  						// Propri, Browse, Visual, Context, Obrigat
					"",;																						// VldUser
					"", "", "",;						 											  		// Box Port., Box Esp., Box Ing.
					"", "", "NGSEEK('TMA', TJD->TJD_AGENTE, 1,'TMA_NOMAGE')", "", "",;	// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 						// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	// TJD_CODPRO - Produto

	aTamFld := TAMSX3("B1_COD")

	aAdd(aSX3, {"TJD", Nil, "TJD_CODPRO", "C", aTamFld[1], aTamFld[2],; 				// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0822, STR0822, STR0822,;														// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Produto"
					STR0825, STR0825, STR0825,;														// Desc. Port., Desc.Esp., Desc.Ing. | ## "Código do Produto Químico"
					"@!",;																					// Picture
					"MDT182EXPQ(M->TJD_CODPRO)",;														// Valid
					X3_EMUSO_USADO,;												  						// Usado
					"",;																						// Relacao
					"TJB", 1, X3_OBRIGAT_RESERV, "", "S",;							  				// F3, Nivel, Reserv, Check, Trigger
					"S", "S", "A", "R", X3_OBRIGATORIO,;									  		// Propri, Browse, Visual, Context, Obrigat
					"",;																 		  				// VldUser
					"", "", "",;						 													// Box Port., Box Esp., Box Ing.
					"", "", "", "030", "",;											 					// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 						// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	// TJD_DESPRO - Descricao do Controle de Medida

	aTamFld := TAMSX3("B1_DESC")

	aAdd(aSX3, {"TJD", Nil, "TJD_DESPRO", "C", aTamFld[1], aTamFld[2],; 				// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0826, STR0826, STR0826,;											  			// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Desc. Prod."
					STR0827, STR0827, STR0827,;								  						// Desc. Port., Desc.Esp., Desc.Ing. | ## "Descrição do Produto"
					"@!",;															  						// Picture
					"",;																						// Valid
					X3_EMUSO_USADO,;												  						// Usado
					"If(!Inclui,NGSEEK('SB1', TJD->TJD_CODPRO, 1,'B1_DESC'),'')",;			// Relacao
					"", 1, X3_USADO_RESERV, "", "",;							  						// F3, Nivel, Reserv, Check, Trigger
					"S", "S", "V", "V", "",;									  						// Propri, Browse, Visual, Context, Obrigat
					"",;																						// VldUser
					"", "", "",;						 											  		// Box Port., Box Esp., Box Ing.
					"", "", "NGSEEK('SB1', TJD->TJD_CODPRO, 1,'B1_DESC')", "", "",;		// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 						// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	//-------------------------------
	// Preparando SX7 - Gatilhos
	//-------------------------------

	// TJB - Produto Quimico

	aAdd( aSx7, { "TJB_CODPRO", "001", "SB1->B1_DESC"   , "TJB_DESPRO", "P", "S", "SB1", 1, "xFilial('SB1')+M->TJB_CODPRO", "", "S" } )
	aAdd( aSx7, { "TJB_MEDCON", "001", "TO4->TO4_NOMCTR", "TJB_DESMED", "P", "S", "TO4", 1, "xFilial('TO4')+M->TJB_MEDCON", "", "S" } )
	aAdd( aSx7, { "TJB_PLANO" , "001", "TJK->TJK_DESPLA", "TJB_DESPLA", "P", "S", "TJK", 1, "xFilial('TJK')+M->TJB_PLANO" , "", "S" } )
	aAdd( aSx7, { "TJB_CURSO" , "001", "RA1->RA1_DESC"  , "TJB_DESCUR", "P", "S", "RA1", 1, "xFilial('RA1')+M->TJB_CURSO" , "", "S" } )

	// TJC - Agente x Produto Quimico

	aAdd( aSx7, { "TJC_AGENTE", "001", "TMA->TMA_NOMAGE", "TJC_DESAGE", "P", "S", "TMA", 1, "xFilial('TMA')+M->TJC_AGENTE", "", "S" } )
	aAdd( aSx7, { "TJC_CODPRO", "001", "SB1->B1_DESC"   , "TJC_DESPRO", "P", "S", "SB1", 1, "xFilial('SB1')+M->TJC_CODPRO", "", "S" } )

	// TJD - Risco x Produto Quimico

	aAdd( aSx7, { "TJD_NUMRIS", "001", "TN0->TN0_AGENTE", "TJD_AGENTE", "P", "S", "TN0", 1, "xFilial('TN0')+M->TJD_NUMRIS", "", "S" } )
	aAdd( aSx7, { "TJD_AGENTE", "001", "TMA->TMA_NOMAGE", "TJD_DESAGE", "P", "S", "TMA", 1, "xFilial('TMA')+M->TJD_AGENTE", "", "S" } )
	aAdd( aSx7, { "TJD_CODPRO", "001", "SB1->B1_DESC"   , "TJD_DESPRO", "P", "S", "SB1", 1, "xFilial('SB1')+M->TJD_CODPRO", "", "S" } )

	//-------------------------------
	// Preparando SX9 - Relacionamentos
	//-------------------------------

	// TJB - Produto Quimico

	aAdd( aSX9, { "SB1", "   ", "TJB", "B1_COD"    , "TJB_CODPRO", "S", "1", "N", " ", "S", "S" } ) // Produtos
	aAdd( aSX9, { "TO4", "   ", "TJB", "TO4_CONTRO", "TJB_MEDCON", "S", "1", "N", " ", "S", "S" } ) // Medidas de Controle
	aAdd( aSX9, { "TJK", "   ", "TJB", "TJK_CODPLA", "TJB_PLANO" , "S", "1", "N", " ", "S", "S" } ) // Plano Emergencial
	aAdd( aSX9, { "RA1", "   ", "TJB", "RA1_CURSO" , "TJB_CURSO" , "S", "1", "N", " ", "S", "S" } ) // Treinamento

	// TJC - Agente x Produto Quimico

	aAdd( aSX9, { "TJB", "   ", "TJC", "TJB_CODPRO", "TJC_CODPRO", "S", "1", "N", " ", "S", "S" } ) // Agentes
	aAdd( aSX9, { "TMA", "   ", "TJC", "TMA_AGENTE", "TJC_AGENTE", "S", "1", "N", " ", "S", "S" } ) // Agentes

	// TJD - Risco x Produto Quimico

	aAdd( aSX9, { "TJB", "   ", "TJC", "TJB_CODPRO", "TJD_CODPRO", "S", "1", "N", " ", "S", "S" } ) // Agentes
	aAdd( aSX9, { "TN0", "   ", "TJD", "TN0_NUMRIS", "TJD_NUMRIS", "S", "1", "N", " ", "S", "S" } ) // Riscos

	//-------------------------------
	// Preparando SX9 - Consultas Padroes
	//-------------------------------

	// TJB - Produto Quimico

	aAdd(aSxb,{"TJB   ", "1", "01", "DB", STR0859 , STR0859 , STR0859 , "TJB"            }) // "Prod. Quimicos"
	aAdd(aSxb,{"TJB   ", "2", "01", "01", STR0822 , STR0822	, STR0822 , "  "             }) // "Produto"
	aAdd(aSxb,{"TJB   ", "2", "02", "02", STR0826 , STR0826 , STR0826 , "  "             }) // "Desc. Prod."
	aAdd(aSxb,{"TJB   ", "3", "01", "01", STR0099 , STR0099 , STR0099 , "01"             }) // "Cadastra Novo"
	aAdd(aSxb,{"TJB   ", "4", "01", "01", STR0822 , STR0822	, STR0822 , "TJB_CODPRO"     }) // "Produto"
	aAdd(aSxb,{"TJB   ", "4", "01", "02", STR0826 , STR0826 , STR0826 , "NGSEEK('SB1', TJB->TJB_CODPRO, 1,'B1_DESC')"}) // "Desc. Produto"
	aAdd(aSxb,{"TJB   ", "4", "02", "01", STR0826 , STR0826 , STR0826 , "NGSEEK('SB1', TJB->TJB_CODPRO, 1,'B1_DESC')"}) // "Desc. Produto"
	aAdd(aSxb,{"TJB   ", "4", "02", "02", STR0822 , STR0822 , STR0822 , "TJB_CODPRO"     }) // "Produto"
	aAdd(aSxb,{"TJB   ", "5", "01", " " , " "	     , " "	   ," "      , "TJB->TJB_CODPRO"})

	//-------------------------------
	// Preparando Help
	//-------------------------------

	// TJB - Produto Quimico

	aAdd(aHelp,{ "TJB_FILIAL" , STR0801 + "." }) // "Filial do Sistema"
	aAdd(aHelp,{ "TJB_CODPRO" , STR0825 + "." }) // "Código do produto químico"
	aAdd(aHelp,{ "TJB_DESPRO" , STR0827 + "." }) // "Descrição do Produto"
	aAdd(aHelp,{ "TJB_MEDCON" , STR0829 + "." }) // "Medidas de Proteção"
	aAdd(aHelp,{ "TJB_DESMED" , STR0807 + "." }) // "Nome Medida Controle"
	aAdd(aHelp,{ "TJB_PLANO"  , STR0831 + "." }) // "Plano de Emergência"
	aAdd(aHelp,{ "TJB_DESPLA" , STR0172 + "." }) // "Descrição do Plano"
	aAdd(aHelp,{ "TJB_CURSO"  , STR0833 + "." }) // "Código do Curso"
	aAdd(aHelp,{ "TJB_DESCUR" , STR0834 + "." }) // "Descrição do Curso"
	aAdd(aHelp,{ "TJB_RISCOS" , STR0836 + "." }) // "Riscos à Saúde"
	aAdd(aHelp,{ "TJB_CARACT" , STR0838 + "." }) // "Característ. do Produto"
	aAdd(aHelp,{ "TJB_PRCATI" , STR0858 + "." }) // "Princípio Ativo"
	aAdd(aHelp,{ "TJB_ESTOCA" , STR0840 + "." }) // "Condições de estocagem"
	aAdd(aHelp,{ "TJB_DESCAR" , STR0842 + "." }) // "Sistema de Descarte"
	aAdd(aHelp,{ "TJB_TRANSP" , STR0844 + "." }) // "Condições de Transporte"
	aAdd(aHelp,{ "TJB_LOCAL"  , STR0856 + "." }) // "Local de Uso"
	aAdd(aHelp,{ "TJB_CONSUM" , STR0846 + "." }) // "Consumo Anual"

	// TJC - Agente x Produto Quimico

	aAdd(aHelp,{ "TJC_FILIAL" , STR0801 + "." }) // "Filial do Sistema"
	aAdd(aHelp,{ "TJC_AGENTE" , STR0848 + "." }) // "Código do Agente"
	aAdd(aHelp,{ "TJC_DESAGE" , STR0850 + "." }) // "Descrição do Agente"
	aAdd(aHelp,{ "TJC_CODPRO" , STR0825 + "." }) // "Código do produto químico"
	aAdd(aHelp,{ "TJC_DESPRO" , STR0827 + "." }) // "Descrição do Produto"

	// TJD - Risco x Produto Quimico

	aAdd(aHelp,{ "TJD_FILIAL" , STR0801 + "." }) // "Filial do Sistema"
	aAdd(aHelp,{ "TJD_NUMRIS" , STR0852 + "." }) // "Número do Risco"
	aAdd(aHelp,{ "TJD_AGENTE" , STR0848 + "." }) // "Código do Agente"
	aAdd(aHelp,{ "TJD_DESAGE" , STR0850 + "." }) // "Descrição do Agente"
	aAdd(aHelp,{ "TJD_CODPRO" , STR0825 + "." }) // "Código do produto químico"
	aAdd(aHelp,{ "TJD_DESPRO" , STR0827 + "." }) // "Descrição do Produto"

Return

//---------------------------------------------------------------------
/*/{Protheus.doc} MDT58VER
Verifica se e possivel realizar a atualizacao na empresa em questao.

@author Hugo R. Pereira
@since 05/06/2012
@version MP11
@return Boolean - Define se e possivel aplicar o update na empresa em questao.
/*/
//---------------------------------------------------------------------
Static Function MDT58VER()

	If !AliasInDic("TJK")
		NGUpdObserv(STR0664 + " UPDMDT38." + CRLF + ;	// "Para utilizar este processo é necessário executar a função "
						STR0665 + " TDGQ95", .F.) 				// "Para mais informações consulte o Boletim Técnico de código:"###"NÃO CONFORMIDADE"
		Return .F.
	Endif

Return .T.