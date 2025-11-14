Function PCOSX201()

	Local aSX2 := {}
	
	//
	// Tabela HHJ
	//
	aAdd( aSX2, { ;
		'HHJ'																	, ; //X2_CHAVE
		"                                        "								, ; //X2_PATH
		'HHJ990  '																, ; //X2_ARQUIVO
		'Tabela PCO - Lançamentos'												, ; //X2_NOME
		'Tabla PCO - Asientos'													, ; //X2_NOMESPA
		'PCO Table - Entries'													, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HHJ_FILIAL+HHJ_MOEDA+HHJ_CCUSTO+HHJ_CLVL+HHJ_ITMCTB+HHJ_CTORCT+HHJ_CLORCT+HHJ_TPSALD+HHJ_OPORCT+HHJ_ENOR06+HHJ_ENOR07+HHJ_ENOR08+HHJ_ENOR09', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HHK
	//
	aAdd( aSX2, { ;
		'HHK'																	, ; //X2_CHAVE
		"                                        "								, ; //X2_PATH
		'HHK990  '																, ; //X2_ARQUIVO
		'Tabela PCO - Visão Gerencial'											, ; //X2_NOME
		'Tabla PCO - Vision de gestion'											, ; //X2_NOMESPA
		'PCO Table - Management View'											, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HHK_FILIAL+HHK_MOEDA+HHK_CCUSTO+HHK_CLVL+HHK_ITMCTB+HHK_CTORCT+HHK_CLORCT+HHK_TPSALD+HHK_OPORCT+HHK_CTGER+HHK_ENOR06+HHK_ENOR07+HHK_ENOR08+HHK_ENOR09', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HHL
	//
	aAdd( aSX2, { ;
		'HHL'																	, ; //X2_CHAVE
		"                                        "								, ; //X2_PATH
		'HHL990  '																, ; //X2_ARQUIVO
		'Tabela Dim. Conta Orçamentária'										, ; //X2_NOME
		'Tabla Dim. Cuenta presupuestar'										, ; //X2_NOMESPA
		'Budget Account Dim. Table'												, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HHL_FILIAL+HHL_CTORCT+HHL_CTORCP'										, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HHM
	//
	aAdd( aSX2, { ;
		'HHM'																	, ; //X2_CHAVE
		"                                        "								, ; //X2_PATH
		'HHM990  '																, ; //X2_ARQUIVO
		'Tabela Classe Orçamentária'											, ; //X2_NOME
		'Tabla Clase presupuestaria'											, ; //X2_NOMESPA
		'Budget Class Table'													, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HHM_FILIAL+HHM_CLORCT'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HHN
	//
	aAdd( aSX2, { ;
		'HHN'																	, ; //X2_CHAVE
		"                                        "								, ; //X2_PATH
		'HHN990  '																, ; //X2_ARQUIVO
		'Tabela Operação Orçamentária'											, ; //X2_NOME
		'Tabla Operacion presupuestaria'										, ; //X2_NOMESPA
		'Budget Operation Table'												, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HHN_FILIAL+HHN_OPORCT'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HHO
	//
	aAdd( aSX2, { ;
		'HHO'																	, ; //X2_CHAVE
		"                                        "								, ; //X2_PATH
		'HHO990  '																, ; //X2_ARQUIVO
		'Tabela Entidade Orçament. 05'											, ; //X2_NOME
		'Tabla Ente presupuestaria 05'											, ; //X2_NOMESPA
		'Budget Entity 05 Table'												, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HHO_FILIAL+HHO_ENOR05+HHO_ENOP05'										, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HHP
	//
	aAdd( aSX2, { ;
		'HHP'																	, ; //X2_CHAVE
		"                                        "								, ; //X2_PATH
		'HHP990  '																, ; //X2_ARQUIVO
		'Tabela Entid. Orçamentária 06'											, ; //X2_NOME
		'Tabla Ente presupuestaria 06'											, ; //X2_NOMESPA
		'Budget Entity 06 Table'												, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HHP_FILIAL+HHP_ENOR06+HHP_ENOP06'										, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HHQ
	//
	aAdd( aSX2, { ;
		'HHQ'																	, ; //X2_CHAVE
		"                                        "								, ; //X2_PATH
		'HHQ990  '																, ; //X2_ARQUIVO
		'Tabela Entid. Orçamentária 07'											, ; //X2_NOME
		'Tabla Ente presupuestaria 07'											, ; //X2_NOMESPA
		'Budget Entity 07 Table'												, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HHQ_FILIAL+HHQ_ENOR07+HHQ_ENOP07'										, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HHR
	//
	aAdd( aSX2, { ;
		'HHR'																	, ; //X2_CHAVE
		"                                        "								, ; //X2_PATH
		'HHR990  '																, ; //X2_ARQUIVO
		'Tabela Entidade Orçament. 08'											, ; //X2_NOME
		'Tabla Ente presupuestaria 08'											, ; //X2_NOMESPA
		'Budget Entity 08 Table'												, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HHR_FILIAL+HHR_ENOR08+HHR_ENOP08'										, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HHS
	//
	aAdd( aSX2, { ;
		'HHS'																	, ; //X2_CHAVE
		"                                        "								, ; //X2_PATH
		'HHS990  '																, ; //X2_ARQUIVO
		'Tabela Entid. Orçamentária 09'											, ; //X2_NOME
		'Tabla Ente presupuestaria 09'											, ; //X2_NOMESPA
		'Budget Entity 09 Table'												, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HHS_FILIAL+HHS_ENOR09+HHS_ENOP09'										, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HHT
	//
	aAdd( aSX2, { ;
		'HHT'																	, ; //X2_CHAVE
		"                                        "								, ; //X2_PATH
		'HHT990  '																, ; //X2_ARQUIVO
		'Tabela Tipo de Saldo'													, ; //X2_NOME
		'Tabla tipo de saldo'													, ; //X2_NOMESPA
		'Balance Type Table'													, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HHT_FILIAL+HHT_TPSALD'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HHU
	//
	aAdd( aSX2, { ;
		'HHU'																	, ; //X2_CHAVE
		"                                        "								, ; //X2_PATH
		'HHU990  '																, ; //X2_ARQUIVO
		'Tabela Visão Gerencial'												, ; //X2_NOME
		'Tabla vision de gestion'												, ; //X2_NOMESPA
		'Management View Table'													, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HHU_FILIAL+HHU_CTGER+HHU_CTGERP'										, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
Return aSX2