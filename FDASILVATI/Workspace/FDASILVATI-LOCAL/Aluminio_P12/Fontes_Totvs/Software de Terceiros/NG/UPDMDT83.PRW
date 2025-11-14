#Include "Protheus.ch"
#Include "UpdMdtCh1.ch"

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDT83
Criacao do termo Produtos Químicos.

@@author Bruno Lobo de Souza
@since 31/05/2013
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------
User Function UPDMDT83()

	Local cModulo := "MDT"
	Local nVersao := 1
	Local bPrepar := {|| MDT83INI() }

	NGCriaUpd( cModulo, bPrepar, nVersao , , )

Return

//---------------------------------------------------------------------
/*/{Protheus.doc} MDT83INI
Função que carrega variáveis para alteração do dicionário.

@author Bruno Lobo de Souza
@since 31/05/2013
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function MDT83INI()

	aSX2    := {}
	aSIX    := {}
	aSX3    := {}
	aSX7    := {}
	aSX9    := {}
	aSXB	:= {}
	aHelp   := {}

	//-------------------------------
	// Preparando SX2 - Tabelas
	//-------------------------------

	aAdd( aSX2,{ "TIE", Nil, STR0786, STR0786, STR0786, "E", "TIE_FILIAL+TIE_CODDEL" } ) // "Delegacias"
	aAdd( aSX2,{ "TIH", Nil, STR0787, STR0787, STR0787, "E", "TIH_FILIAL+TIH_CODCAI" } ) // "CAI"
	aAdd( aSX2,{ "TII", Nil, STR0788, STR0788, STR0788, "E", "TII_FILIAL+TII_CODCAI+TII_CODAMB" } ) // "Ambientes Fisicos Inspecionados"
	aAdd( aSX2,{ "TIJ", Nil, STR0789, STR0789, STR0789, "E", "TIJ_FILIAL+TIJ_CODCAI+TIJ_CODAMB+TIJ_CODFAM+TIJ_TIPMOD" } ) // "CAI X Equipamentos"
	
	//-------------------------------
	// Preparando SIX - Indices
	//-------------------------------

	// TIE - Delegacias
	aAdd( aSix, { "TIE", "1", "TIE_FILIAL+TIE_CODDEL", STR0790, STR0790, STR0790, "S", "S" } ) // "Codigo delegacia"
	
	// TIH - Certificado de Aprovação de Instalação
	aAdd( aSix, { "TIH", "1", "TIH_FILIAL+TIH_CODCAI", STR0791, STR0791, STR0791, "S", "S" } ) // "Codigo CAI"

	// TII - Ambientes Fisicos Inspecionados
	aAdd( aSix, { "TII", "1", "TII_FILIAL+TII_CODCAI+TII_CODAMB", STR0792, STR0792, STR0792, "S", "S" } ) // "CAI + Ambiente"
	
	// TIJ - CAI X Equipamentos
	aAdd( aSix, { "TIJ", "1", "TIJ_FILIAL+TIJ_CODCAI+TIJ_CODAMB+TIJ_CODFAM+TIJ_TIPMOD", STR0793, STR0793, STR0793, "S", "S" } ) // "CAI + Ambiente + Familia + Modelo"

	//-------------------------------
	// Preparando SX3 - Campos
	//-------------------------------

	// ---------------------------------------------------------------------------------------------------------------
	//                                        [ TIE - Delegacias ]
	// ---------------------------------------------------------------------------------------------------------------

	// TIE_FILIAL - Filial do Sistema

	aAdd(aSX3, {"TIE", Nil, "TIE_FILIAL", "C", 2, 0,; 										        // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0025, STR0025, STR0025,;														// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Filial"
					STR0026, STR0026, STR0026,;														// Desc. Port., Desc.Esp., Desc.Ing. | ## "Filial do Sistema"
					"@!",;																			// Picture
					"",;																			// Valid
					X3_NAOUSADO_USADO,;												  				// Usado
					"",;																			// Relacao
					"", 1, X3_NAOUSADO_RESERV, "", "",;							  					// F3, Nivel, Reserv, Check, Trigger
					"S", "N", "V", "R", "",;									  					// Propri, Browse, Visual, Context, Obrigat
					"",;																 		  	// VldUser
					"", "", "",;						 											// Box Port., Box Esp., Box Ing.
					"", "", "", "033", "",; 										 				// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 					// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	// TIE_CODDEL - Delegacia

	aAdd(aSX3, {"TIE", Nil, "TIE_CODDEL", "C", 12, 0,; 				                                // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0794, STR0794, STR0794,;														// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Cod. Deleg."
					STR0795, STR0795, STR0795,;									     				// Desc. Port., Desc.Esp., Desc.Ing. | ## "Codigo Delegacia"
					"@!",;																			// Picture
					"If(!Empty(M->TIE_CODDEL),ExistChav('TIE',M->TIE_CODDEL),.T.)",;				// Valid
					X3_NAOALTERA_USADO,;											  				// Usado
					"",;																			// Relacao
					"", 1, X3_OBRIGAT_RESERV, "", "S",;	     						  				// F3, Nivel, Reserv, Check, Trigger
					"S", "S", "A", "R", X3_OBRIGATORIO,;									  		// Propri, Browse, Visual, Context, Obrigat
					"",;																 		  	// VldUser
					"", "", "",;						 											// Box Port., Box Esp., Box Ing.
					"", "", "", "", "",;        											 		// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 					// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	// TIE_NOME - Nome da Delegacia

	aAdd(aSX3, {"TIE", Nil, "TIE_NOME", "C", 60, 0,; 				                                // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0796, STR0796, STR0796,;											  			// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Nome Deleg."
					STR0797, STR0797, STR0797,;														// Desc. Port., Desc.Esp., Desc.Ing. | ## "Nome Delegacia"
					"@!",;															  				// Picture
					"",;                                                            				// Valid
					X3_EMUSO_USADO,;												  				// Usado
					"",;			                                                                // Relacao
					"", 1, X3_OBRIGAT_RESERV, "", "",;							  					// F3, Nivel, Reserv, Check, Trigger
					"S", "S", "A", "R", X3_OBRIGATORIO,;						  					// Propri, Browse, Visual, Context, Obrigat
					"",;										    								// VldUser
					"", "", "",;						 											// Box Port., Box Esp., Box Ing.
					"", "", "", "", "",;		                                                    // PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 					// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	// TIE_ENTDEL - Entidade Delegacia

	aAdd(aSX3, {"TIE", Nil, "TIE_ENTDEL", "C", 40, 0,;      				                        // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0798, STR0798, STR0798,;														// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Entidade"
					STR0799, STR0799, STR0799,;														// Desc. Port., Desc.Esp., Desc.Ing. | ## "Entidade Delegacia"
					"@!",;																			// Picture
					"",;	                                                        	            // Valid
					X3_EMUSO_USADO,;												  				// Usado
					"",;																			// Relacao
					"", 1, X3_USADO_RESERV, "", "S",;    							  				// F3, Nivel, Reserv, Check, Trigger
					"S", "S", "A", "R", "",;					  			  						// Propri, Browse, Visual, Context, Obrigat
					"",;																 		  	// VldUser
					"", "", "",;						 											// Box Port., Box Esp., Box Ing.
					"", "", "", "", "",;											 				// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 					// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	
	// ---------------------------------------------------------------------------------------------------------------
	//                                 [ TIH - Certificado de Aprovação de Instalação ]
	// ---------------------------------------------------------------------------------------------------------------

	// TIH_FILIAL - Filial do Sistema

	aAdd(aSX3, {"TIH", Nil, "TIH_FILIAL", "C", 2, 0,; 										        // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0025, STR0025, STR0025,;														// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Filial"
					STR0026, STR0026, STR0026,;														// Desc. Port., Desc.Esp., Desc.Ing. | ## "Filial do Sistema"
					"@!",;																			// Picture
					"",;																			// Valid
					X3_NAOUSADO_USADO,;												  				// Usado
					"",;																			// Relacao
					"", 1, X3_NAOUSADO_RESERV, "", "",;							  					// F3, Nivel, Reserv, Check, Trigger
					"S", "N", "V", "R", "",;									  					// Propri, Browse, Visual, Context, Obrigat
					"",;																 		  	// VldUser
					"", "", "",;						 											// Box Port., Box Esp., Box Ing.
					"", "", "", "033", "",; 										 				// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 					// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	// TIH_CODCAI - Codigo CAI

	aAdd(aSX3, {"TIH", Nil, "TIH_CODCAI", "C", 12, 0,; 				                                // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0791, STR0791, STR0791,;														// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Codigo CAI"
					STR0791, STR0791, STR0791,;														// Desc. Port., Desc.Esp., Desc.Ing. | ## "Codigo CAI"
					"@!",;																			// Picture
					"If(!Empty(M->TIH_CODCAI),ExistChav('TIH',M->TIH_CODCAI),.T.)",;	            // Valid
					X3_NAOALTERA_USADO,;											  				// Usado
					"",;																			// Relacao
					"", 1, X3_OBRIGAT_RESERV, "", "S",;  							  				// F3, Nivel, Reserv, Check, Trigger
					"S", "S", "A", "R", X3_OBRIGATORIO,;									  		// Propri, Browse, Visual, Context, Obrigat
					"",;																 		  	// VldUser
					"", "", "",;						 											// Box Port., Box Esp., Box Ing.
					"", "", "", "", "",;											 				// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 					// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
					
	aAdd(aSX3, {"TIH", Nil, "TIH_DESCAI", "C", 40, 0,; 				                                // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0801, STR0801, STR0801,;  													// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Desc. CAI"
					STR0802, STR0802, STR0802,;														// Desc. Port., Desc.Esp., Desc.Ing. | ## "Descrição CAI"
					"@!",;																			// Picture
					"",;                                                            	            // Valid
					X3_EMUSO_USADO,;												  				// Usado
					"",;																			// Relacao
					"", 1, X3_OBRIGAT_RESERV, "", "S",;  							  				// F3, Nivel, Reserv, Check, Trigger
					"S", "S", "A", "R", X3_OBRIGATORIO,;									  		// Propri, Browse, Visual, Context, Obrigat
					"",;																 		  	// VldUser
					"", "", "",;						 											// Box Port., Box Esp., Box Ing.
					"", "", "", "", "",;											 				// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 					// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	// TIH_CODDEL - Codigo da Delegacia

	aAdd(aSX3, {"TIH", Nil, "TIH_CODDEL", "C", 12, 0,; 				                                // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0794, STR0794, STR0794,;														// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Cod. Deleg."
					STR0795, STR0795, STR0795,;														// Desc. Port., Desc.Esp., Desc.Ing. | ## "Codigo Delegacia"
					"@!",;															  				// Picture
					"If(!Empty(M->TIH_CODDEL),ExistCpo('TIE',M->TIH_CODDEL),.T.)",;					// Valid
					X3_EMUSO_USADO,;												  				// Usado
					"",;                                                            		        // Relacao
					"TIE", 1, X3_USADO_RESERV, "", "",;							  					// F3, Nivel, Reserv, Check, Trigger
					"S", "S", "A", "R", "",;									  					// Propri, Browse, Visual, Context, Obrigat
					"",;																			// VldUser
					"", "", "",;						 											// Box Port., Box Esp., Box Ing.
					"", "", "", "", "",;                                            	            // PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 					// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	// TIH_CNAE - CNAE

	aAdd(aSX3, {"TIH", Nil, "TIH_CNAE", "C", 12, 0,;                    				            // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0803, STR0803, STR0803,;														// Tit. Port., Tit.Esp., Tit.Ing.    | ## "CNAE"
					STR0803, STR0803, STR0803,;														// Desc. Port., Desc.Esp., Desc.Ing. | ## "CNAE"
					"@!",;																			// Picture
					"If(!Empty(M->TIH_CNAE),ExistCpo('TOE',M->TIH_CNAE),.T.)",;						// Valid
					X3_EMUSO_USADO,;												  				// Usado
					"",;																			// Relacao
					"TOE", 1, X3_OBRIGAT_RESERV, "", "S",;							  				// F3, Nivel, Reserv, Check, Trigger
					"S", "S", "A", "R", X3_OBRIGATORIO,;									  		// Propri, Browse, Visual, Context, Obrigat
					"",;																 		  	// VldUser
					"", "", "",;						 											// Box Port., Box Esp., Box Ing.
					"", "", "", "", "",;	            										 	// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 					// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	// TIH_QTDFUN - Quantidade de Funcionários

	aAdd(aSX3, {"TIH", Nil, "TIH_QTDFUN", "N", 6, 0,;                   				            // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0804, STR0804, STR0804,;														// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Qtd. Func."
					STR0805, STR0805, STR0805,;														// Desc. Port., Desc.Esp., Desc.Ing. | ## "Qtd. Funcionários"
					"@E 999999",;   												  				// Picture
					"Positivo()",;																	// Valid
					X3_EMUSO_USADO,;												  				// Usado
					"",;			        														// Relacao
					"", 1, X3_USADO_RESERV, "", "",;							  					// F3, Nivel, Reserv, Check, Trigger
					"S", "S", "A", "R", "",;									  					// Propri, Browse, Visual, Context, Obrigat
					"",;																			// VldUser
					"", "", "",;						 											// Box Port., Box Esp., Box Ing.
					"", "", "", "", "",;		            										// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 					// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
	
	// TIH_MASMAI - Masculino Maiores
					
	aAdd(aSX3, {"TIH", Nil, "TIH_MASMAI", "N", 6, 0,;                   				            // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0806, STR0806, STR0806,;														// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Mas. Maiores"
					STR0807, STR0807, STR0807,;														// Desc. Port., Desc.Esp., Desc.Ing. | ## "Masculino Maiores"
					"@E 999999",;													  				// Picture
					"Positivo()",;																	// Valid
					X3_EMUSO_USADO,;												  				// Usado
					"",;			       														    // Relacao
					"", 1, X3_USADO_RESERV, "", "",;							  					// F3, Nivel, Reserv, Check, Trigger
					"S", "S", "A", "R", "",;									  					// Propri, Browse, Visual, Context, Obrigat
					"",;																			// VldUser
					"", "", "",;						 											// Box Port., Box Esp., Box Ing.
					"", "", "", "", "",;                                          		            // PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 					// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
                                                                                                                                             
	// TIH_MASMEN - Masculino Menores
					
	aAdd(aSX3, {"TIH", Nil, "TIH_MASMEN", "N", 6, 0,;                   				            // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0808, STR0808, STR0808,;														// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Mas. Menores"
					STR0809, STR0809, STR0809,;														// Desc. Port., Desc.Esp., Desc.Ing. | ## "Masculino Menores"
					"@E 999999",;													  				// Picture
					"Positivo()",;																	// Valid
					X3_EMUSO_USADO,;												  				// Usado
					"",;																	        // Relacao
					"", 1, X3_USADO_RESERV, "", "",;							  					// F3, Nivel, Reserv, Check, Trigger
					"S", "S", "A", "R", "",;									  					// Propri, Browse, Visual, Context, Obrigat
					"",;																			// VldUser
					"", "", "",;						 											// Box Port., Box Esp., Box Ing.
					"", "", "", "", "",;                                        		            // PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 					// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
					
	// TIH_FEMMAI - Feminino Maiores
					
	aAdd(aSX3, {"TIH", Nil, "TIH_FEMMAI", "N", 6, 0,;                   				            // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0810, STR0810, STR0810,;														// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Fem. Maiores"
					STR0811, STR0811, STR0811,;														// Desc. Port., Desc.Esp., Desc.Ing. | ## "Feminino Maiores"
					"@E 999999",;													  				// Picture
					"Positivo()",;																	// Valid
					X3_EMUSO_USADO,;												  				// Usado
					"",;																	        // Relacao
					"", 1, X3_USADO_RESERV, "", "",;							  					// F3, Nivel, Reserv, Check, Trigger
					"S", "S", "A", "R", "",;									  					// Propri, Browse, Visual, Context, Obrigat
					"",;																			// VldUser
					"", "", "",;						 											// Box Port., Box Esp., Box Ing.
					"", "", "", "", "",;												            // PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 					// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
					
	// TIH_FEMMEN - Feminino Menores
					
	aAdd(aSX3, {"TIH", Nil, "TIH_FEMMEN", "N", 6, 0,;                   				            // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0812, STR0812, STR0812,;														// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Fem. Menores"
					STR0813, STR0813, STR0813,;														// Desc. Port., Desc.Esp., Desc.Ing. | ## "Feminino Menores"
					"@E 999999",;													  				// Picture
					"",;																			// Valid
					X3_EMUSO_USADO,;												  				// Usado
					"",;																	        // Relacao
					"", 1, X3_USADO_RESERV, "", "",;							  					// F3, Nivel, Reserv, Check, Trigger
					"S", "S", "A", "R", "",;									  					// Propri, Browse, Visual, Context, Obrigat
					"",;																			// VldUser
					"", "", "",;						 											// Box Port., Box Esp., Box Ing.
					"", "", "", "", "",;												            // PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 					// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
					
	// TIH_TERRES - Termo Responsabilidade
					
	aAdd(aSX3, {"TIH", Nil, "TIH_TERRES", "C", 6, 0,;                   				            // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0814, STR0814, STR0814,;														// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Termo Respon"
					STR0815, STR0815, STR0815,;														// Desc. Port., Desc.Esp., Desc.Ing. | ## "Termo Responsabilidade"
					"@!",;															  				// Picture
					"If(!Empty(M->TIH_TERRES),ExistCpo('TMZ',M->TIH_TERRES),.T.)",;  				// Valid
					X3_EMUSO_USADO,;												  				// Usado
					"",;																	        // Relacao
					"TMZ", 1, X3_USADO_RESERV, "", "",;							  					// F3, Nivel, Reserv, Check, Trigger
					"S", "S", "A", "R", "",;									  					// Propri, Browse, Visual, Context, Obrigat
					"",;																			// VldUser
					"", "", "",;						 											// Box Port., Box Esp., Box Ing.
					"", "", "", "", "",;												            // PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 					// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
					
	// TIH_PERMAX - Período Máximo
					
	aAdd(aSX3, {"TIH", Nil, "TIH_PERMAX", "N", 2, 0,;                   	    		            // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0816, STR0816, STR0816,;									    				// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Per. Maximo"
					STR0817, STR0817, STR0817,;	            							            // Desc. Port., Desc.Esp., Desc.Ing. | ## "Período Máximo"
					"@E 99",;														  				// Picture
					"Positivo()",;																	// Valid
					X3_EMUSO_USADO,;												  				// Usado
					"",;																	        // Relacao
					"", 1, X3_USADO_RESERV, "", "",;							  					// F3, Nivel, Reserv, Check, Trigger
					"S", "S", "A", "R", "",;									  					// Propri, Browse, Visual, Context, Obrigat
					"",;																			// VldUser
					"", "", "",;						 											// Box Port., Box Esp., Box Ing.
					"", "", "", "", "",;		           											// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 					// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
	
	// TIH_INFONR - Memo
					
	aAdd( aSX3 , { "TIH", Nil, "TIH_INFONR", "M", 10, 0,;											// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
                    STR0818, STR0818, STR0818,;														// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Info NR02"
			        STR0818, STR0818, STR0818,;														// Desc. Port., Desc.Esp., Desc.Ing. | ## "Informações NR02"
			        "", ;																			// Picture
			        "", ;																			// Valid
			        X3_EMUSO_USADO,;																// Usado
			        "IF(INCLUI,'',MSMM(TIH->TIH_MMSYP,80))",;										// Relacao
			        "", 1, X3_USADO_RESERV, "", "",;							  					// F3, Nivel, Reserv, Check, Trigger
					"S", "N", "V", "V", "",;									  					// Propri, Browse, Visual, Context, Obrigat
					"",;																			// VldUser
					"", "", "",;						 											// Box Port., Box Esp., Box Ing.
					"", "", "", "", "",;		           											// PictVar, When,Ini BRW, GRP SXG, Folder
					"", "", "", "", "", ""}) 									 					// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
					
	// "TIH_MMSYP" - Codigo SYP do Memo
					
	aAdd( aSX3 , { "TIH", Nil, "TIH_MMSYP", "C", 06, 0,;											// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
                    STR0819, STR0819, STR0819,;														// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Cod SYP"
			        STR0820, STR0820, STR0820,;														// Desc. Port., Desc.Esp., Desc.Ing. | ## "Informações NR02"
			        "@!", ;																			// Picture
			        "", ;																			// Valid
			        X3_NAOUSADO_USADO,;																// Usado
			        "",;																			// Relacao
			        "", 1, X3_NAOUSADO_RESERV, "", "",;							  					// F3, Nivel, Reserv, Check, Trigger
					"S", "N", "V", "R", "",;									  					// Propri, Browse, Visual, Context, Obrigat
					"",;																			// VldUser
					"", "", "",;						 											// Box Port., Box Esp., Box Ing.
					"", "", "", "", "",;		           											// PictVar, When,Ini BRW, GRP SXG, Folder
					"", "", "", "", "", ""}) 									 					// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
      			    
	// ---------------------------------------------------------------------------------------------------------------
	//                                        [ TII - Ambientes Físicos Inspecionados ]
	// ---------------------------------------------------------------------------------------------------------------

	// TII_FILIAL - Filial do Sistema

	aAdd(aSX3, {"TII", Nil, "TII_FILIAL", "C", 2, 0,; 										        // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0025, STR0025, STR0025,;														// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Filial"
					STR0026, STR0026, STR0026,;														// Desc. Port., Desc.Esp., Desc.Ing. | ## "Filial do Sistema"
					"@!",;																			// Picture
					"",;																			// Valid
					X3_NAOUSADO_USADO,;												  				// Usado
					"",;																			// Relacao
					"", 1, X3_NAOUSADO_RESERV, "", "",;							  					// F3, Nivel, Reserv, Check, Trigger
					"S", "N", "V", "R", "",;									  					// Propri, Browse, Visual, Context, Obrigat
					"",;																 		  	// VldUser
					"", "", "",;						 											// Box Port., Box Esp., Box Ing.
					"", "", "", "033", "",; 										 				// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 					// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	// TII_CODCAI - Codigo/Número CAI

	aAdd(aSX3, {"TII", Nil, "TII_CODCAI", "C", 12, 0,;                              				// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0791, STR0791, STR0791,;														// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Codigo CAI"
					STR0791, STR0791, STR0791,;														// Desc. Port., Desc.Esp., Desc.Ing. | ## "Codigo CAI"
					"@!",;																			// Picture
					"If(!Empty(M->TII_CODCAI),ExistCpo('TIH',M->TII_CODCAI),.T.)",;																			// Valid
					X3_EMUSO_USADO,;												  				// Usado
					"",;																			// Relacao
					"TIH", 1, X3_OBRIGAT_RESERV, "", "S",;							  				// F3, Nivel, Reserv, Check, Trigger
					"S", "S", "A", "R", X3_OBRIGATORIO,;									  		// Propri, Browse, Visual, Context, Obrigat
					"",;																 		  	// VldUser
					"", "", "",;						 											// Box Port., Box Esp., Box Ing.
					"", "", "", "", "",;											 				// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 					// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	// TII_CODAMB - Codigo Ambiente Físico

	aAdd(aSX3, {"TII", Nil, "TII_CODAMB", "C", 6, 0,;			                                    // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0821, STR0821, STR0821,;														// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Amb. Físico"
					STR0822, STR0822, STR0822,;  													// Desc. Port., Desc.Esp., Desc.Ing. | ## "Codigo Ambiente Físico"
					"@!",;															  				// Picture
					"If(!Empty(M->TII_CODAMB),ExistCpo('TNE',M->TII_CODAMB),.T.)",;					// Valid
					X3_EMUSO_USADO,;												  				// Usado
					"If(Inclui,'',TII->TII_CODAMB)",;	                                            // Relacao
					"TNE", 1, X3_USADO_RESERV, "", "S",;						  					// F3, Nivel, Reserv, Check, Trigger
					"S", "S", "A", "R", "",;									  					// Propri, Browse, Visual, Context, Obrigat
					"",;																			// VldUser
					"", "", "",;						 											// Box Port., Box Esp., Box Ing.
					"", "", "", "", "",;								                            // PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 					// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
					
	aAdd(aSX3, {"TII", Nil, "TII_NOMAMB", "C", 40, 0,;			                                    // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0823, STR0823, STR0823,;  									 				// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Nome Amb."
					STR0824, STR0824, STR0824,; 											        // Desc. Port., Desc.Esp., Desc.Ing. | ## "Nome Ambiente Físico"
					"@!",;															  				// Picture
					"",;																			// Valid
					X3_EMUSO_USADO,;												  				// Usado
					"Posicione('TNE',1,xFilial('TNE')+TII->TII_CODAMB,'TNE_NOME')",;                // Relacao
					"TNE", 1, X3_USADO_RESERV, "", "",;							  					// F3, Nivel, Reserv, Check, Trigger
					"S", "S", "V", "V", "",;									  					// Propri, Browse, Visual, Context, Obrigat
					"",;																			// VldUser
					"", "", "",;						 											// Box Port., Box Esp., Box Ing.
					"", "", "Posicione('TNE',1,xFilial('TNE')+TII->TII_CODAMB,'TNE_NOME')", "", "",;// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 					// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	// TII_QUESTI - Questionário

	aAdd(aSX3, {"TII", Nil, "TII_QUESTI", "C", 6, 0,; 	            			                    // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0825, STR0825, STR0825,;						        						// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Questionário"
					STR0826, STR0826, STR0826,;														// Desc. Port., Desc.Esp., Desc.Ing. | ## "Questionário Inspeção"
					"@!",;															  				// Picture
					"If(!Empty(M->TII_QUESTI),ExistCpo('TJ2',M->TII_QUESTI),.T.)",;					// Valid
					X3_EMUSO_USADO,;												  				// Usado
					"",;	                                                                    	// Relacao
					"TJ2", 1, X3_USADO_RESERV, "", "",;							  					// F3, Nivel, Reserv, Check, Trigger
					"S", "S", "A", "R", "",;									  					// Propri, Browse, Visual, Context, Obrigat
					"",;																			// VldUser
					"", "", "",;						 											// Box Port., Box Esp., Box Ing.
					"", "", "", "", "",;	                                                        // PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 					// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
					
	// ---------------------------------------------------------------------------------------------------------------
	//                                        [ TIJ - CAI X Equipamentos ]
	// ---------------------------------------------------------------------------------------------------------------
									
	// TIJ_FILIAL - Filial do Sistema

	aAdd(aSX3, {"TIJ", Nil, "TIJ_FILIAL", "C", 2, 0,; 										        // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0025, STR0025, STR0025,;														// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Filial"
					STR0026, STR0026, STR0026,;														// Desc. Port., Desc.Esp., Desc.Ing. | ## "Filial do Sistema"
					"@!",;																			// Picture
					"",;																			// Valid
					X3_NAOUSADO_USADO,;												  				// Usado
					"",;																			// Relacao
					"", 1, X3_NAOUSADO_RESERV, "", "",;							  					// F3, Nivel, Reserv, Check, Trigger
					"S", "N", "V", "R", "",;									  					// Propri, Browse, Visual, Context, Obrigat
					"",;																 		  	// VldUser
					"", "", "",;						 											// Box Port., Box Esp., Box Ing.
					"", "", "", "033", "",; 										 				// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 					// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	// TIJ_CODCAI - Codigo/Número CAI

	aAdd(aSX3, {"TIJ", Nil, "TIJ_CODCAI", "C", 12, 0,;                              				// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0791, STR0791, STR0791,;				   										// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Codigo CAI"
					STR0791, STR0791, STR0791,;														// Desc. Port., Desc.Esp., Desc.Ing. | ## "Codigo CAI"
					"@!",;																			// Picture
					"If(!Empty(M->TIJ_CODCAI),ExistCpo('TIH',M->TIJ_CODCAI),.T.)",;					// Valid
					X3_EMUSO_USADO,;												  				// Usado
					"",;																			// Relacao
					"TIH", 1, X3_OBRIGAT_RESERV, "", "S",;							  				// F3, Nivel, Reserv, Check, Trigger
					"S", "S", "A", "R", X3_OBRIGATORIO,;									  		// Propri, Browse, Visual, Context, Obrigat
					"",;																 		  	// VldUser
					"", "", "",;						 											// Box Port., Box Esp., Box Ing.
					"", "", "", "", "",;											 				// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 					// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra                
					
	// TIJ_CODAMB - Codigo Ambiente Físico

	aAdd(aSX3, {"TIJ", Nil, "TIJ_CODAMB", "C", 6, 0,;			                                    // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0821, STR0821, STR0821,;														// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Amb. Físico"
					STR0822, STR0822, STR0822,;  													// Desc. Port., Desc.Esp., Desc.Ing. | ## "Codigo Ambiente Físico"
					"@!",;															  				// Picture
					"If(!Empty(M->TIJ_CODAMB),ExistCpo('TNE',M->TIJ_CODAMB) .And. MDT871SXB(M->TIJ_CODAMB),.T.)",; // Valid
					X3_EMUSO_USADO,;												  				// Usado
					"",;								                                            // Relacao
					"TNETIJ", 1, X3_USADO_RESERV, "", "S",;						  					// F3, Nivel, Reserv, Check, Trigger
					"S", "S", "A", "R", "",;									  					// Propri, Browse, Visual, Context, Obrigat
					"",;																			// VldUser
					"", "", "",;						 											// Box Port., Box Esp., Box Ing.
					"", "", "", "", "",;								                            // PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 					// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
					
	aAdd(aSX3, {"TIJ", Nil, "TIJ_NOMAMB", "C", 40, 0,;			                                    // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0823, STR0823, STR0823,; 			    									// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Nome Amb."
					STR0824, STR0824, STR0824,;												        // Desc. Port., Desc.Esp., Desc.Ing. | ## "Nome Ambiente Físico"
					"@!",;															  				// Picture
					"",;																			// Valid
					X3_EMUSO_USADO,;												  				// Usado
					"Posicione('TNE',1,xFilial('TNE')+TIJ->TIJ_CODAMB,'TNE_NOME')",;                // Relacao
					"TNETIJ", 1, X3_USADO_RESERV, "", "",;							  				// F3, Nivel, Reserv, Check, Trigger
					"S", "S", "V", "V", "",;									  					// Propri, Browse, Visual, Context, Obrigat
					"",;																			// VldUser
					"", "", "",;						 											// Box Port., Box Esp., Box Ing.
					"", "", "Posicione('TNE',1,xFilial('TNE')+TIJ->TIJ_CODAMB,'TNE_NOME')", "", "",;// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 					// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
						                                                                                                                                         
	// TIJ_CODFAM - Codigo da Família

	aAdd(aSX3, {"TIJ", Nil, "TIJ_CODFAM", "C", 6, 0,;			                                    // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0827, STR0827, STR0827,;           											// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Família"
					STR0828, STR0828, STR0828,; 							                        // Desc. Port., Desc.Esp., Desc.Ing. | ## "Codigo Família"
					"@!",;															  				// Picture
					"If(!Empty(M->TIJ_CODFAM),ExistCpo('ST6',M->TIJ_CODFAM),.T.)",;					// Valid
					X3_EMUSO_USADO,;												  				// Usado
					"",;								                                            // Relacao
					"ST6", 1, X3_USADO_RESERV, "", "S",;						  					// F3, Nivel, Reserv, Check, Trigger
					"S", "S", "A", "R", "",;									  					// Propri, Browse, Visual, Context, Obrigat
					"",;																			// VldUser
					"", "", "",;						 											// Box Port., Box Esp., Box Ing.
					"", "", "", "", "",;								                            // PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 					// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
					
	aAdd(aSX3, {"TIJ", Nil, "TIJ_NOMFAM", "C", 40, 0,;			                                    // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0829, STR0829, STR0829,;           											// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Nome Família"
					STR0830, STR0830, STR0830,; 					                                // Desc. Port., Desc.Esp., Desc.Ing. | ## "Nome Família"
					"@!",;															  				// Picture
					"",;					                                                        // Valid
					X3_EMUSO_USADO,;												  				// Usado
					"Posicione('ST6',1,xFilial('ST6')+TIJ->TIJ_CODFAM,'T6_NOME')",;                 // Relacao
					"ST6", 1, X3_USADO_RESERV, "", "",;							  					// F3, Nivel, Reserv, Check, Trigger
					"S", "S", "V", "V", "",;									  					// Propri, Browse, Visual, Context, Obrigat
					"",;																			// VldUser
					"", "", "",;						 											// Box Port., Box Esp., Box Ing.
					"", "", "Posicione('ST6',1,xFilial('ST6')+TIJ->TIJ_CODFAM,'T6_NOME')", "", "",; // PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 					// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
					
	// TIJ_TIPMOD - Tipo / Modelo

	aAdd(aSX3, {"TIJ", Nil, "TIJ_TIPMOD", "C", 10, 0,;			                                    // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0831, STR0831, STR0831,;           											// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Tipo/Modelo"
					STR0832, STR0832, STR0832,; 										            // Desc. Port., Desc.Esp., Desc.Ing. | ## "Codigo Tipo/Modelo"
					"@!",;															  				// Picture
					"If(!Empty(M->TIJ_TIPMOD),ExistCpo('TQR',M->TIJ_TIPMOD),.T.)",;					// Valid
					X3_EMUSO_USADO,;												  				// Usado
					"",;                                        								    // Relacao
					"TQR", 1, X3_USADO_RESERV, "", "S",;						  					// F3, Nivel, Reserv, Check, Trigger
					"S", "S", "A", "R", "",;									  					// Propri, Browse, Visual, Context, Obrigat
					"",;																			// VldUser
					"", "", "",;						 											// Box Port., Box Esp., Box Ing.
					"", "", "", "", "",;                         								    // PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 					// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
					
	aAdd(aSX3, {"TIJ", Nil, "TIJ_DESMOD", "C", 20, 0,;			                                    // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0833, STR0833, STR0833,;  					         						// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Tipo/Modelo"
					STR0834, STR0834, STR0834,; 												    // Desc. Port., Desc.Esp., Desc.Ing. | ## "Codigo Tipo/Modelo"
					"@!",;															  				// Picture
					"",;																			// Valid
					X3_EMUSO_USADO,;												  				// Usado
					"Posicione('TQR',1,xFilial('TQR')+TIJ->TIJ_TIPMOD,'TQR_DESMOD')",;              // Relacao
					"", 1, X3_USADO_RESERV, "", "",;							  					// F3, Nivel, Reserv, Check, Trigger
					"S", "S", "V", "V", "",;									  					// Propri, Browse, Visual, Context, Obrigat
					"",;																			// VldUser
					"", "", "",;						 											// Box Port., Box Esp., Box Ing.
					"", "", "Posicione('TQR',1,xFilial('TQR')+TIJ->TIJ_TIPMOD,'TQR_DESMOD')", "", "",;// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 					// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
	
	//---------------------------
	// Preparando SX7 - Gatilhos
	//---------------------------

	// TII - Ambientes Fisicos Inspecionados

	aAdd( aSx7, { "TII_CODAMB", "001", "TNE->TNE_NOME", "TII_NOMAMB", "P", "S", "TNE", 1, "xFilial('TNE')+M->TII_CODAMB", "", "S" } )
	
	// TIJ - CAI x Equipamentos

	aAdd( aSx7, { "TIJ_CODAMB", "001", "TNE->TNE_NOME"  , "TIJ_NOMAMB", "P", "S", "TNE", 1, "xFilial('TNE')+M->TIJ_CODAMB", "", "S" } )
	aAdd( aSx7, { "TIJ_CODFAM", "001", "ST6->T6_NOME"   , "TIJ_NOMFAM", "P", "S", "ST6", 1, "xFilial('ST6')+M->TIJ_CODFAM", "", "S" } )
	aAdd( aSx7, { "TIJ_TIPMOD", "001", "TQR->TQR_DESMOD", "TIJ_DESMOD", "P", "S", "TQR", 1, "xFilial('TQR')+M->TIJ_TIPMOD", "", "S" } )

	//----------------------------------
	// Preparando SX9 - Relacionamentos	
	//----------------------------------

	// TIH - CAI Certificado de Aprovação de Inspeção

	aAdd( aSX9, { "TIE", "   ", "TIH", "TIE_CODDEL", "TIH_CODDEL", "S", "1", "N", " ", "S", "S" } ) // Delegacias
	aAdd( aSX9, { "TOE", "   ", "TIH", "TOE_CNAE", "TIH_CNAE", "S", "1", "N", " ", "S", "S" } ) // CNAE
	
	// TII - Ambientes Fisicos Inspecionados

	aAdd( aSX9, { "TNE", "   ", "TII", "TNE_CODAMB", "TII_CODAMB", "S", "1", "N", " ", "S", "S" } ) // Ambiente Físico
	aAdd( aSX9, { "TIH", "   ", "TII", "TIH_CODCAI", "TII_CODCAI", "S", "1", "N", " ", "S", "S" } ) // CAI
	aAdd( aSX9, { "TJ2", "   ", "TII", "TJ2_QUESTI", "TII_QUESTI", "S", "1", "N", " ", "S", "S" } ) // Questionario

	// TIJ - CAI x Equipamentos

	aAdd( aSX9, { "TNE", "   ", "TIJ", "TNE_CODAMB", "TIJ_CODAMB", "S", "1", "N", " ", "S", "S" } ) // Ambiente Físico
	aAdd( aSX9, { "TIH", "   ", "TIJ", "TIH_CODCAI", "TIJ_CODCAI", "S", "1", "N", " ", "S", "S" } ) // CAI
	aAdd( aSX9, { "ST6", "   ", "TIJ", "T6_CODFAMI", "TIJ_CODFAM", "S", "1", "N", " ", "S", "S" } ) // Familia
	aAdd( aSX9, { "TQR", "   ", "TIJ", "TQR_TIPMOD", "TIJ_TIPMOD", "S", "1", "N", " ", "S", "S" } ) // Modelo
	
	
	//------------------------------------
	// Preparando SXB - Consultas Padroes
	//------------------------------------

	// TIE - Delegacias
	
	cAliasSxb := PadR( "TIE", Len(SXB->XB_ALIAS) )
	aAdd( aSxb, {cAliasSxb, "1", "01", "DB", STR0786, STR0786, STR0786, "TIE"              } ) // "Delegacias"
	aAdd( aSxb, {cAliasSxb, "2", "01", "01", STR0194, STR0194, STR0194, "  "               } ) // "Codigo"
	aAdd( aSxb, {cAliasSxb, "2", "02", "02", STR0529, STR0529, STR0529, "  "               } ) // "Descrição"
	aAdd( aSxb, {cAliasSxb, "3", "01", "01", STR0190, STR0190, STR0190, "01"               } ) // "Cadastra Novo"'
	aAdd( aSxb, {cAliasSxb, "4", "01", "01", STR0835, STR0835, STR0835, "TIE_CODDEL"       } ) // "Delegacia"
	aAdd( aSxb, {cAliasSxb, "4", "01", "02", STR0836, STR0836, STR0836, "TIE_NOME"         } ) // "Nome"
	aAdd( aSxb, {cAliasSxb, "5", "01", " " , " "    , " "    , " "    , "TIE->TIE_CODDEL"  } )
	
	// TIH - Certificado de Aprovação de Instalação
	
	cAliasSxb := PadR( "TIH", Len(SXB->XB_ALIAS) )
	aAdd( aSxb, {cAliasSxb, "1", "01", "DB", STR0787, STR0787, STR0787, "TIH"              } ) // "CAI"
	aAdd( aSxb, {cAliasSxb, "2", "01", "01", STR0194, STR0194, STR0194, "  "               } ) // "Codigo"
	aAdd( aSxb, {cAliasSxb, "2", "02", "02", STR0529, STR0529, STR0529, "  "               } ) // "Descrição"
	aAdd( aSxb, {cAliasSxb, "4", "01", "01", STR0791, STR0791, STR0791, "TIH_CODCAI"       } ) // "CAI"
	aAdd( aSxb, {cAliasSxb, "4", "01", "02", STR0801, STR0801, STR0801, "TIH_DESCAI"       } ) // "Desc CAI"'
	aAdd( aSxb, {cAliasSxb, "5", "01", " " , " "    , " "    , " "    , "TIH->TIH_CODCAI"  } )
    
	aArea := GetArea()
	cAliasSxb := PadR( "TNETIJ" , Len(SXB->XB_ALIAS) )
	dbSelectArea( "SXB" )	
	dbSetOrder( 1 )
	dbSeek( "TNE" )
	While SXB->( !Eof() ) .And. AllTrim( SXB->XB_ALIAS ) == "TNE"
		aAdd( aSxb, { cAliasSxb , SXB->XB_TIPO , SXB->XB_SEQ , SXB->XB_COLUNA , SXB->XB_DESCRI , SXB->XB_DESCSPA , SXB->XB_DESCENG , SXB->XB_CONTEM } )
		SXB->( dbSkip() )
	End
	aAdd( aSxb, { cAliasSxb , "6" , "01" , " " , " " , " " , " " , "MDT871SXB()" } )
	RestArea( aArea )
	
	//-------------------------------
	// Preparando Help
	//-------------------------------

	// TIE - Delegacias

	aAdd(aHelp,{ "TIE_FILIAL" , STR0026 + "." }) // "Filial do Sistema"
	aAdd(aHelp,{ "TIE_CODDEL" , STR0837 + "." }) // "Código da delegacia"
	aAdd(aHelp,{ "TIE_NOME"   , STR0838 + "." }) // "Nome da delegacia"
	aAdd(aHelp,{ "TIE_ENTDEL" , STR0839 + "." }) // "Entidade Delegacia. Ex: DRT - Delegacia Regional do Trabalho ou DTM - Delegacia do Trabalho Marítimo"

	// TIH - CAI

	aAdd(aHelp,{ "TIH_FILIAL" , STR0026 + "." }) // "Filial do Sistema"
	aAdd(aHelp,{ "TIH_CODCAI" , STR0840 + "." }) // "Código do Certificado de Aprovação e Inspeção"
	aAdd(aHelp,{ "TIH_DESCAI" , STR0855 + "." }) // "Descrição do Certificado de Aprovação e Inspeção"
	aAdd(aHelp,{ "TIH_CODDEL" , STR0837 + "." }) // "Codigo da delegacia"
	aAdd(aHelp,{ "TIH_CNAE"   , STR0841 + "." }) // "Código da Atividade Economica"
	aAdd(aHelp,{ "TIH_QTDFUN" , STR0842 + "." }) // "Quantidade total dos funcionários"
	aAdd(aHelp,{ "TIH_MASMAI" , STR0843 + "." }) // "Quantidade de funcionários masculinos maiores de 18 anos"
	aAdd(aHelp,{ "TIH_MASMEN" , STR0844 + "." }) // "Quantidade de funcionários masculinos menores de 18 anos"
	aAdd(aHelp,{ "TIH_FEMMAI" , STR0845 + "." }) // "Quantidade de funcionários femininos maiores de 18 anos"
	aAdd(aHelp,{ "TIH_FEMMEN" , STR0846 + "." }) // "Quantidade de funcionários femininos menores de 18 anos"
	aAdd(aHelp,{ "TIH_TERRES" , STR0847 + "." }) // "Termo de responsabilidade"
	aAdd(aHelp,{ "TIH_PERMAX" , STR0848 + "." }) // "Quantidade de anos estimados para operação de inspeção"
	aAdd(aHelp,{ "TIH_INFONR" , STR0853 + "." }) // "Descricão dos ambientes e equipamentos segundo a NR02"
	aAdd(aHelp,{ "TIH_MMSYP"  , STR0854 + "." }) // "Codigo da descrição do item 2 do CAI"
	
	// TII - Ambientes Fisicos Inspecionados

	aAdd(aHelp,{ "TII_FILIAL" , STR0026 + "." }) // "Filial do Sistema"
	aAdd(aHelp,{ "TII_CODCAI" , STR0840 + "." }) // "Código do Certificado de Aprovação e Inspeção"
	aAdd(aHelp,{ "TII_CODAMB" , STR0849 + "." }) // "Código do ambiente fisico"
	aAdd(aHelp,{ "TII_NOMAMB" , STR0800 + "." }) // "Nome do ambiente fisico"
	aAdd(aHelp,{ "TII_QUESTI" , STR0850 + "." }) // "Codigo do questionario"
	                                
	// TIJ - CAI X Equipamentos
	
	aAdd(aHelp,{ "TIJ_FILIAL" , STR0026 + "." }) // "Filial do Sistema"
	aAdd(aHelp,{ "TIJ_CODCAI" , STR0840 + "." }) // "Código do Certificado de Aprovação e Inspeção"
	aAdd(aHelp,{ "TIJ_CODAMB" , STR0849 + "." }) // "Código do ambiente fisico"
	aAdd(aHelp,{ "TIJ_NOMAMB" , STR0800 + "." }) // "Nome do ambiente fisico"
	aAdd(aHelp,{ "TIJ_CODFAM" , STR0851 + "." }) // "Codigo da familia do equipamento"
	aAdd(aHelp,{ "TIJ_NOMFAM" , STR0893 + "." }) // "Nome da familia do equipamento"
	aAdd(aHelp,{ "TIJ_TIPMOD" , STR0852 + "." }) // "Codigo do modelo do equipamento"
	aAdd(aHelp,{ "TIJ_DESMOD" , STR0894 + "." }) // "Descrição do modelo do equipamento"
	
Return