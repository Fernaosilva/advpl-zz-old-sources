function PCOSIX01() 

	Local aSIX := {}
	
	//
	// Tabela HHJ
	//
	aAdd( aSIX, { ;
		'HHJ'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HHJ_FILIAL+HHJ_EMPRES'													, ; //CHAVE
		'Empresa'																, ; //DESCRICAO
		'Empresa'																, ; //DESCSPA
		'Company'																, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//
	// Tabela HHK
	//
	aAdd( aSIX, { ;
		'HHK'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HHK_FILIAL+HHK_ESTABL+HHK_EMPRES'										, ; //CHAVE
		'Estabelec. + Empresa'													, ; //DESCRICAO
		'Establec + Empresa'													, ; //DESCSPA
		'Establishm. + Company'													, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//
	// Tabela HHL
	//
	aAdd( aSIX, { ;
		'HHL'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HHL_FILIAL+HHL_CTORCT'													, ; //CHAVE
		'Conta Orçam.'															, ; //DESCRICAO
		'Cuenta presu'															, ; //DESCSPA
		'Bud. Account'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//
	// Tabela HHM
	//
	aAdd( aSIX, { ;
		'HHM'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HHM_FILIAL+HHM_CLORCT'													, ; //CHAVE
		'Classe Orçam'															, ; //DESCRICAO
		'Clase presup'															, ; //DESCSPA
		'Bud. Class'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//
	// Tabela HHN
	//
	aAdd( aSIX, { ;
		'HHN'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HHN_FILIAL+HHN_OPORCT'													, ; //CHAVE
		'Oper Orçamen'															, ; //DESCRICAO
		'Oper.Presupu'															, ; //DESCSPA
		'Budget Oper.'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//
	// Tabela HHO
	//
	aAdd( aSIX, { ;
		'HHO'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HHO_FILIAL+HHO_ENOR05'													, ; //CHAVE
		'Ent Orçam 05'															, ; //DESCRICAO
		'Ent Presup 0'															, ; //DESCSPA
		'Bud. Ent. 05'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//
	// Tabela HHP
	//
	aAdd( aSIX, { ;
		'HHP'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HHP_FILIAL+HHP_ENOR06'													, ; //CHAVE
		'Ent Orçam 06'															, ; //DESCRICAO
		'Ent Presup 0'															, ; //DESCSPA
		'Bud. Ent. 06'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//
	// Tabela HHQ
	//
	aAdd( aSIX, { ;
		'HHQ'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HHQ_FILIAL+HHQ_ENOR07'													, ; //CHAVE
		'Entid Orç 07'															, ; //DESCRICAO
		'Ente Pres 07'															, ; //DESCSPA
		'Bud. Ent. 07'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//
	// Tabela HHR
	//
	aAdd( aSIX, { ;
		'HHR'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HHR_FILIAL+HHR_ENOR08'													, ; //CHAVE
		'Ent. Orç. 08'															, ; //DESCRICAO
		'Ent. Prin 08'															, ; //DESCSPA
		'Bud. Ent. 08'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//
	// Tabela HHS
	//
	aAdd( aSIX, { ;
		'HHS'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HHS_FILIAL+HHS_ENOR09'													, ; //CHAVE
		'Ent. Orç 09'															, ; //DESCRICAO
		'Ent. Prin 09'															, ; //DESCSPA
		'Bud. Ent. 09'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//
	// Tabela HHT
	//
	aAdd( aSIX, { ;
		'HHT'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HHT_FILIAL+HHT_TPSALD'													, ; //CHAVE
		'Tipo de Sald'															, ; //DESCRICAO
		'Tipo de sald'															, ; //DESCSPA
		'Balance Type'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//
	// Tabela HHU
	//
	aAdd( aSIX, { ;
		'HHU'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HHU_FILIAL+HHU_CTGER'													, ; //CHAVE
		'Conta Gerenc'															, ; //DESCRICAO
		'Cueta Gestio'															, ; //DESCSPA
		'Mng. Account'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
Return aSIX