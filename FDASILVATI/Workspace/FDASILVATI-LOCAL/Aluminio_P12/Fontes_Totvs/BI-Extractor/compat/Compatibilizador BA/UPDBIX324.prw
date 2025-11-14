Function UPBIX324( nTamFil ) 
	Local aSX3 := {}	
	
	//
	// Tabela HLK
	//
	aAdd( aSX3, { ;
		'HLK'																	, ; //X3_ARQUIVO
		'20'																	, ; //X3_ORDEM
		'HLK_VPAGAR'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl a Pagar'															, ; //X3_TITULO
		'Vlr por paga'															, ; //X3_TITSPA
		'Amount Paybl'															, ; //X3_TITENG
		'Vl a Pagar'															, ; //X3_DESCRIC
		'Vlr por Pagar'															, ; //X3_DESCSPA
		'Amount Payable'														, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLK'																	, ; //X3_ARQUIVO
		'21'																	, ; //X3_ORDEM
		'HLK_GRPFOR'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Grupo Fornec'															, ; //X3_TITULO
		'Grupo Provee'															, ; //X3_TITSPA
		'Supplr Group'															, ; //X3_TITENG
		'Grupo de Fornecedor'													, ; //X3_DESCRIC
		'Grupo de Proveedor'													, ; //X3_DESCSPA
		'Group of Supplier'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLK'																	, ; //X3_ARQUIVO
		'22'																	, ; //X3_ORDEM
		'HLK_VSUBCT'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Subs Cart'															, ; //X3_TITULO
		'Vl Sus Cart'															, ; //X3_TITSPA
		'VI Backlog R'															, ; //X3_TITENG
		'Vl Substituição Carteira'												, ; //X3_DESCRIC
		'Vl Sustitucion Cartera'												, ; //X3_DESCSPA
		'VI Backlog Replacement'												, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	//
	// Tabela HLL
	//
	aAdd( aSX3, { ;
		'HLL'																	, ; //X3_ARQUIVO
		'20'																	, ; //X3_ORDEM
		'HLL_VRECEB'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl a Receber'															, ; //X3_TITULO
		'Vl a Recibir'															, ; //X3_TITSPA
		'Vl Receivabl'															, ; //X3_TITENG
		'Vl a Receber'															, ; //X3_DESCRIC
		'Vl a Recibir'															, ; //X3_DESCSPA
		'Vl Receivable'															, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLL'																	, ; //X3_ARQUIVO
		'22'																	, ; //X3_ORDEM
		'HLL_GRPCLI'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Grupo Client'															, ; //X3_TITULO
		'Grupo Client'															, ; //X3_TITSPA
		'Customer Grp'															, ; //X3_TITENG
		'Grupo de Cliente'														, ; //X3_DESCRIC
		'Grupo de Cliente'														, ; //X3_DESCSPA
		'Group of Customer'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLL'																	, ; //X3_ARQUIVO
		'23'																	, ; //X3_ORDEM
		'HLL_VSUBCT'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Subs Cart'															, ; //X3_TITULO
		'Vl Sust Cart'															, ; //X3_TITSPA
		'VI Backlog R'															, ; //X3_TITENG
		'Vl Substituição Carteira'												, ; //X3_DESCRIC
		'Vl Sustitucion Cartera'												, ; //X3_DESCSPA
		'VI Backlog Replacement'												, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	//
	// Tabela HLM
	//
	aAdd( aSX3, { ;
		'HLM'																	, ; //X3_ARQUIVO
		'30'																	, ; //X3_ORDEM
		'HLM_QHTREI'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Qt Horas'																, ; //X3_TITULO
		'Ct Horas'																, ; //X3_TITSPA
		'Nmb Hours'																, ; //X3_TITENG
		'Qtd Horas de Treinamento'												, ; //X3_DESCRIC
		'Ctd Horas de Capacitacion'												, ; //X3_DESCSPA
		'Training Nmb Hours'													, ; //X3_DESCENG
		'@E 99,999,999,999.9999'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLM'																	, ; //X3_ARQUIVO
		'31'																	, ; //X3_ORDEM
		'HLM_VTREIN'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Trein'																, ; //X3_TITULO
		'Vl Capac'																, ; //X3_TITSPA
		'Train. Vl'																, ; //X3_TITENG
		'Valor do Treinamento'													, ; //X3_DESCRIC
		'Valor de Capacitacion'													, ; //X3_DESCSPA
		'Training Value'														, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLM'																	, ; //X3_ARQUIVO
		'34'																	, ; //X3_ORDEM
		'HLM_SECAO'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Seção'																	, ; //X3_TITULO
		'Seccion'																, ; //X3_TITSPA
		'Section'																, ; //X3_TITENG
		'Seção'																	, ; //X3_DESCRIC
		'Seccion'																, ; //X3_DESCSPA
		'Section'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLM'																	, ; //X3_ARQUIVO
		'35'																	, ; //X3_ORDEM
		'HLM_LOCALI'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Localidade'															, ; //X3_TITULO
		'Ubicacion'																, ; //X3_TITSPA
		'Location'																, ; //X3_TITENG
		'Localidade'															, ; //X3_DESCRIC
		'Ubicacion'																, ; //X3_DESCSPA
		'Location'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLM'																	, ; //X3_ARQUIVO
		'36'																	, ; //X3_ORDEM
		'HLM_PLOTAC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Plano Lotaçã'															, ; //X3_TITULO
		'Plan capacid'															, ; //X3_TITSPA
		'CapacityPlan'															, ; //X3_TITENG
		'Plano Lotação'															, ; //X3_DESCRIC
		'Plan capacidad'														, ; //X3_DESCSPA
		'Capacity Plan'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLM'																	, ; //X3_ARQUIVO
		'37'																	, ; //X3_ORDEM
		'HLM_ULOTAC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Unidade Lota'															, ; //X3_TITULO
		'Unidad capac'															, ; //X3_TITSPA
		'CapacityUnit'															, ; //X3_TITENG
		'Unidade Lotação'														, ; //X3_DESCRIC
		'Unidad capacidad'														, ; //X3_DESCSPA
		'Capacity Unit'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLM'																	, ; //X3_ARQUIVO
		'38'																	, ; //X3_ORDEM
		'HLM_BOLSA'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Bolsa de Est'															, ; //X3_TITULO
		'Beca'																	, ; //X3_TITSPA
		'Scholarship'															, ; //X3_TITENG
		'Bolsa de Estudo'														, ; //X3_DESCRIC
		'Beca'																	, ; //X3_DESCSPA
		'Scholarship'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLM'																	, ; //X3_ARQUIVO
		'39'																	, ; //X3_ORDEM
		'HLM_MOTTRE'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Motivo Trein'															, ; //X3_TITULO
		'Motivo capac'															, ; //X3_TITSPA
		'TraingMotive'															, ; //X3_TITENG
		'Motivo Treinamento'													, ; //X3_DESCRIC
		'Motivo capacitacion'													, ; //X3_DESCSPA
		'Training Motive'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLM'																	, ; //X3_ARQUIVO
		'40'																	, ; //X3_ORDEM
		'HLM_VINVEP'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Inve Empr'															, ; //X3_TITULO
		'Vl Inve Empr'															, ; //X3_TITSPA
		'CompInv.VI'															, ; //X3_TITENG
		'Vl Investimento Empresa'												, ; //X3_DESCRIC
		'Vl Inversion Empresa'													, ; //X3_DESCSPA
		'Company Investment VI'													, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLM'																	, ; //X3_ARQUIVO
		'41'																	, ; //X3_ORDEM
		'HLM_VINVCL'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Invest Co'															, ; //X3_TITULO
		'Vl Inver Col'															, ; //X3_TITSPA
		'CollabInv.VI'															, ; //X3_TITENG
		'Vl Investimento Colaborad'												, ; //X3_DESCRIC
		'Vl Inversion Colaborad'												, ; //X3_DESCSPA
		'CollaboratorInvestment VI'												, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLM'																	, ; //X3_ARQUIVO
		'42'																	, ; //X3_ORDEM
		'HLM_DBOLSA'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Qtde Dias Bo'															, ; //X3_TITULO
		'Ctd Dias Bec'															, ; //X3_TITSPA
		'SchlrshpDays'															, ; //X3_TITENG
		'Qtde Dias Bolsa Estudo'												, ; //X3_DESCRIC
		'Ctd Dias Beca'															, ; //X3_DESCSPA
		'How Many Scholarship Days'												, ; //X3_DESCENG
		'@E 99,999,999,999.9999'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLM'																	, ; //X3_ARQUIVO
		'43'																	, ; //X3_ORDEM
		'HLM_QBOLSA'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Qtde Colab B'															, ; //X3_TITULO
		'Ctd Colab'																, ; //X3_TITSPA
		'ScCollbtrQty'															, ; //X3_TITENG
		'Qtde Colaboradores Bolsis'												, ; //X3_DESCRIC
		'Ctd Colaboradores Becario'												, ; //X3_DESCSPA
		'SchlrshpRecipntCollabrQty'												, ; //X3_DESCENG
		'@E 99,999,999,999.9999'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	//
	// Tabela HLO
	//
	aAdd( aSX3, { ;
		'HLO'																	, ; //X3_ARQUIVO
		'26'																	, ; //X3_ORDEM
		'HLO_QBCOHR'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Qt Horas'																, ; //X3_TITULO
		'Cant Hrs'																, ; //X3_TITSPA
		'Amt Hours'																, ; //X3_TITENG
		'Quantidade de Horas'													, ; //X3_DESCRIC
		'Cantidad de Horas'														, ; //X3_DESCSPA
		'Hours Amount'															, ; //X3_DESCENG
		'@E 99,999,999,999.9999'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLO'																	, ; //X3_ARQUIVO
		'27'																	, ; //X3_ORDEM
		'HLO_VBCOHR'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Horas'																, ; //X3_TITULO
		'Vl Horas'																, ; //X3_TITSPA
		'Hours Vl'																, ; //X3_TITENG
		'Valor das Horas'														, ; //X3_DESCRIC
		'Valor de las Horas'													, ; //X3_DESCSPA
		'Hours Value'															, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLO'																	, ; //X3_ARQUIVO
		'29'																	, ; //X3_ORDEM
		'HLO_SECAO'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Seção'																	, ; //X3_TITULO
		'Seccion'																, ; //X3_TITSPA
		'Section'																, ; //X3_TITENG
		'Seção'																	, ; //X3_DESCRIC
		'Seccion'																, ; //X3_DESCSPA
		'Section'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLO'																	, ; //X3_ARQUIVO
		'30'																	, ; //X3_ORDEM
		'HLO_LOCALI'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Localidade'															, ; //X3_TITULO
		'Ubicacion'																, ; //X3_TITSPA
		'Location'																, ; //X3_TITENG
		'Localidade'															, ; //X3_DESCRIC
		'Ubicacion'																, ; //X3_DESCSPA
		'Location'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLO'																	, ; //X3_ARQUIVO
		'31'																	, ; //X3_ORDEM
		'HLO_PRESRV'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Prestador Se'															, ; //X3_TITULO
		'Prestador Se'															, ; //X3_TITSPA
		'ServicProvdr'															, ; //X3_TITENG
		'Prestador Serviço'														, ; //X3_DESCRIC
		'Prestador Servicio'													, ; //X3_DESCSPA
		'Service Provider'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLO'																	, ; //X3_ARQUIVO
		'32'																	, ; //X3_ORDEM
		'HLO_PLOTAC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Plano Lotaçã'															, ; //X3_TITULO
		'Plan capacid'															, ; //X3_TITSPA
		'CapacityPlan'															, ; //X3_TITENG
		'Plano Lotação'															, ; //X3_DESCRIC
		'Plan capacidad'														, ; //X3_DESCSPA
		'Capacity Plan'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLO'																	, ; //X3_ARQUIVO
		'33'																	, ; //X3_ORDEM
		'HLO_ULOTAC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Unidade Lota'															, ; //X3_TITULO
		'Unidad Capac'															, ; //X3_TITSPA
		'CapacityUnit'															, ; //X3_TITENG
		'Unidade Lotação'														, ; //X3_DESCRIC
		'Unidad capacidad'														, ; //X3_DESCSPA
		'Capacity Unit'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	//
	// Tabela HLP
	//
	aAdd( aSX3, { ;
		'HLP'																	, ; //X3_ARQUIVO
		'28'																	, ; //X3_ORDEM
		'HLP_QHRPRV'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Qt Hr Prev'															, ; //X3_TITULO
		'Cant Hr Prev'															, ; //X3_TITSPA
		'Est. Hr. Amt'															, ; //X3_TITENG
		'Qt Horas Previstas'													, ; //X3_DESCRIC
		'Cant Hrs Previstas'													, ; //X3_DESCSPA
		'Estimated Hour Amt'													, ; //X3_DESCENG
		'@E 99,999,999,999.9999'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLP'																	, ; //X3_ARQUIVO
		'29'																	, ; //X3_ORDEM
		'HLP_QHREXT'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Qt Hr Extra'															, ; //X3_TITULO
		'Cant Hr Extr'															, ; //X3_TITSPA
		'Overtime Amt'															, ; //X3_TITENG
		'Qt Horas Extras'														, ; //X3_DESCRIC
		'Cant Hrs Extras'														, ; //X3_DESCSPA
		'Overtime Quantity'														, ; //X3_DESCENG
		'@E 99,999,999,999.9999'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLP'																	, ; //X3_ARQUIVO
		'30'																	, ; //X3_ORDEM
		'HLP_VHREXT'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Hr Extras'															, ; //X3_TITULO
		'Vl Hr Extras'															, ; //X3_TITSPA
		'Overtime Vl'															, ; //X3_TITENG
		'Vl Horas Extras'														, ; //X3_DESCRIC
		'Vl Horas Extras'														, ; //X3_DESCSPA
		'Overtime Vl'															, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLP'																	, ; //X3_ARQUIVO
		'31'																	, ; //X3_ORDEM
		'HLP_QHRTRB'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Qt Hr Trab'															, ; //X3_TITULO
		'Cant Hr Trab'															, ; //X3_TITSPA
		'Wrk Hr Qty'															, ; //X3_TITENG
		'Qt Horas Trabalhadas'													, ; //X3_DESCRIC
		'Cant Hr Trabajadas'													, ; //X3_DESCSPA
		'Worked Hours Quantity'													, ; //X3_DESCENG
		'@E 99,999,999,999.9999'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLP'																	, ; //X3_ARQUIVO
		'32'																	, ; //X3_ORDEM
		'HLP_VHRTRB'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Hr Trab'															, ; //X3_TITULO
		'Vl Hr Trab'															, ; //X3_TITSPA
		'Work. Hrs Vl'															, ; //X3_TITENG
		'Vl Horas Trabalhadas'													, ; //X3_DESCRIC
		'Vl Horas Trabajadas'													, ; //X3_DESCSPA
		'Worked Hours Vl'														, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLP'																	, ; //X3_ARQUIVO
		'33'																	, ; //X3_ORDEM
		'HLP_VENCEM'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Enc Emp'															, ; //X3_TITULO
		'Vl Carg Emp'															, ; //X3_TITSPA
		'Comp Fees Vl'															, ; //X3_TITENG
		'Vl Encargos Empresa'													, ; //X3_DESCRIC
		'Vl Cargos Empresa'														, ; //X3_DESCSPA
		'Company Fees Vl'														, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLP'																	, ; //X3_ARQUIVO
		'34'																	, ; //X3_ORDEM
		'HLP_VENCCB'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Enc Colab'															, ; //X3_TITULO
		'Vl Carg Cola'															, ; //X3_TITSPA
		'Emp Char Vl'															, ; //X3_TITENG
		'Vl Encargos Colaborador'												, ; //X3_DESCRIC
		'Vl Cargos Colaborador'													, ; //X3_DESCSPA
		'Employee Charge Vl.'													, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLP'																	, ; //X3_ARQUIVO
		'35'																	, ; //X3_ORDEM
		'HLP_VBENEM'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Ben Emp'															, ; //X3_TITULO
		'Vl Ben Emp'															, ; //X3_TITSPA
		'Co. Ben. Vl.'															, ; //X3_TITENG
		'Vl Benefícios Empresa'													, ; //X3_DESCRIC
		'Vl Beneficios Empresa'													, ; //X3_DESCSPA
		'Company Benef Vl'														, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLP'																	, ; //X3_ARQUIVO
		'36'																	, ; //X3_ORDEM
		'HLP_VBENCB'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Ben Colab'															, ; //X3_TITULO
		'Vl Ben Colab'															, ; //X3_TITSPA
		'Empl. Ben Vl'															, ; //X3_TITENG
		'Vl Benefícios Colaborador'												, ; //X3_DESCRIC
		'Vl Beneficios Colaborador'												, ; //X3_DESCSPA
		'Employee Benefits Vl.'													, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLP'																	, ; //X3_ARQUIVO
		'37'																	, ; //X3_ORDEM
		'HLP_VFLHPG'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Folha Pag'															, ; //X3_TITULO
		'Vl Plan Hab'															, ; //X3_TITSPA
		'Payroll Vl'															, ; //X3_TITENG
		'Vl Folha Pagamento'													, ; //X3_DESCRIC
		'Vl Planilla Haberes'													, ; //X3_DESCSPA
		'Payroll Vl'															, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLP'																	, ; //X3_ARQUIVO
		'38'																	, ; //X3_ORDEM
		'HLP_VEVESP'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Evt Esp'															, ; //X3_TITULO
		'Vl Evt Esp'															, ; //X3_TITSPA
		'Spec Evt Vl'															, ; //X3_TITENG
		'Vl Eventos Especiais'													, ; //X3_DESCRIC
		'Vl Eventos Especiales'													, ; //X3_DESCSPA
		'Special Event Vl.'														, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLP'																	, ; //X3_ARQUIVO
		'40'																	, ; //X3_ORDEM
		'HLP_VDESFP'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Desc FPag'															, ; //X3_TITULO
		'Vl Desc P Ha'															, ; //X3_TITSPA
		'Vl Desc FPag'															, ; //X3_TITENG
		'Vl Desc Folha Pagamento'												, ; //X3_DESCRIC
		'Vl Desc Planilla Haberes'												, ; //X3_DESCSPA
		'Payroll Deduction Vl.'													, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLP'																	, ; //X3_ARQUIVO
		'43'																	, ; //X3_ORDEM
		'HLP_SECAO'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Seção'																	, ; //X3_TITULO
		'Seccion'																, ; //X3_TITSPA
		'Section'																, ; //X3_TITENG
		'Seção'																	, ; //X3_DESCRIC
		'Seccion'																, ; //X3_DESCSPA
		'Section'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLP'																	, ; //X3_ARQUIVO
		'44'																	, ; //X3_ORDEM
		'HLP_LOCALI'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Localidade'															, ; //X3_TITULO
		'Ubicacion'																, ; //X3_TITSPA
		'Location'																, ; //X3_TITENG
		'Localidade'															, ; //X3_DESCRIC
		'Ubicacion'																, ; //X3_DESCSPA
		'Location'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLP'																	, ; //X3_ARQUIVO
		'45'																	, ; //X3_ORDEM
		'HLP_PRESRV'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Prestador Se'															, ; //X3_TITULO
		'Prestador Se'															, ; //X3_TITSPA
		'ServcProvder'															, ; //X3_TITENG
		'Prestador Serviço'														, ; //X3_DESCRIC
		'Prestador Servicio'													, ; //X3_DESCSPA
		'Service Provider'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLP'																	, ; //X3_ARQUIVO
		'46'																	, ; //X3_ORDEM
		'HLP_PLOTAC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Plano Lotaçã'															, ; //X3_TITULO
		'Plan capacid'															, ; //X3_TITSPA
		'CapacityPlan'															, ; //X3_TITENG
		'Plano Lotação'															, ; //X3_DESCRIC
		'Plan capacidad'														, ; //X3_DESCSPA
		'Capacity Plan'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLP'																	, ; //X3_ARQUIVO
		'47'																	, ; //X3_ORDEM
		'HLP_ULOTAC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Unidade Lota'															, ; //X3_TITULO
		'Unidad capac'															, ; //X3_TITSPA
		'CapacityUnit'															, ; //X3_TITENG
		'Unidade Lotação'														, ; //X3_DESCRIC
		'Unidad capacidad'														, ; //X3_DESCSPA
		'Capacity Unit'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	//
	// Tabela HLQ
	//
	aAdd( aSX3, { ;
		'HLQ'																	, ; //X3_ARQUIVO
		'31'																	, ; //X3_ORDEM
		'HLQ_VCBDEM'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl C Bruto D'															, ; //X3_TITULO
		'Vl C Bruto D'															, ; //X3_TITSPA
		'Tr G Cost Vl'															, ; //X3_TITENG
		'Vl Custo Bruto Demissão'												, ; //X3_DESCRIC
		'Vl Costo Bruto Despido'												, ; //X3_DESCSPA
		'Dismissal Gross Cost Vl.'												, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLQ'																	, ; //X3_ARQUIVO
		'32'																	, ; //X3_ORDEM
		'HLQ_VCLDEM'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl C Liq Dem'															, ; //X3_TITULO
		'Vl C Net Des'															, ; //X3_TITSPA
		'Tr N Cost Vl'															, ; //X3_TITENG
		'Vl Custo Liquido Demissão'												, ; //X3_DESCRIC
		'Vl Costo Neto Despido'													, ; //X3_DESCSPA
		'Dismissal Net Cost Vl.'												, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLQ'																	, ; //X3_ARQUIVO
		'36'																	, ; //X3_ORDEM
		'HLQ_QHRPRV'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Qt Hr Prev'															, ; //X3_TITULO
		'Cant Hr Prev'															, ; //X3_TITSPA
		'Fors. No. Hr'															, ; //X3_TITENG
		'Qtde Hr Previstas'														, ; //X3_DESCRIC
		'Cant Hrs Previstas'													, ; //X3_DESCSPA
		'Forseen Number of Hours'												, ; //X3_DESCENG
		'@E 99,999,999,999.9999'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLQ'																	, ; //X3_ARQUIVO
		'38'																	, ; //X3_ORDEM
		'HLQ_QDFAVC'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Qt F Vencer'															, ; //X3_TITULO
		'Cant V Vence'															, ; //X3_TITSPA
		'Qty V Expire'															, ; //X3_TITENG
		'Qtd Dias Fer a Vencer'													, ; //X3_DESCRIC
		'Cant Dias Vac a Vencer'												, ; //X3_DESCSPA
		'Qty Vac Days to Expire'												, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLQ'																	, ; //X3_ARQUIVO
		'39'																	, ; //X3_ORDEM
		'HLQ_QDFVCD'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Qt F Vencida'															, ; //X3_TITULO
		'Cant V Venc'															, ; //X3_TITSPA
		'Qt V Expired'															, ; //X3_TITENG
		'Qt Dias Fer Vencidas'													, ; //X3_DESCRIC
		'Cant Dias Vac Vencidas'												, ; //X3_DESCSPA
		'Qty Vac Days Expired'													, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLQ'																	, ; //X3_ARQUIVO
		'40'																	, ; //X3_ORDEM
		'HLQ_QDFERI'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Qt Dias Fer'															, ; //X3_TITULO
		'Cant Dias Va'															, ; //X3_TITSPA
		'Qty Vc Days'															, ; //X3_TITENG
		'Qtde Dias de Férias'													, ; //X3_DESCRIC
		'Cant Dias Vacaciones'													, ; //X3_DESCSPA
		'Vacation Days Number'													, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLQ'																	, ; //X3_ARQUIVO
		'41'																	, ; //X3_ORDEM
		'HLQ_QHRAFT'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Qt Hor Afast'															, ; //X3_TITULO
		'Cant Hr Lic'															, ; //X3_TITSPA
		'Qty Hr Leave'															, ; //X3_TITENG
		'Qtde Horas Afastamento'												, ; //X3_DESCRIC
		'Cant Horas Licencia'													, ; //X3_DESCSPA
		'Number of Hours on Leave'												, ; //X3_DESCENG
		'@E 99,999,999,999.9999'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLQ'																	, ; //X3_ARQUIVO
		'42'																	, ; //X3_ORDEM
		'HLQ_VAMSAL'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Aum Sal'															, ; //X3_TITULO
		'Vl Aum Sal'															, ; //X3_TITSPA
		'Sal.Rais. Vl'															, ; //X3_TITENG
		'Vl Aumento Salarial'													, ; //X3_DESCRIC
		'Vl Aumento Salarial'													, ; //X3_DESCSPA
		'Salary Raise Vl.'														, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLQ'																	, ; //X3_ARQUIVO
		'45'																	, ; //X3_ORDEM
		'HLQ_SECAO'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Seção'																	, ; //X3_TITULO
		'Seccion'																, ; //X3_TITSPA
		'Section'																, ; //X3_TITENG
		'Seção'																	, ; //X3_DESCRIC
		'Seccion'																, ; //X3_DESCSPA
		'Section'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLQ'																	, ; //X3_ARQUIVO
		'46'																	, ; //X3_ORDEM
		'HLQ_ABSENT'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Absenteísmo'															, ; //X3_TITULO
		'Absentismo'															, ; //X3_TITSPA
		'absenteeism'															, ; //X3_TITENG
		'Absenteísmo'															, ; //X3_DESCRIC
		'Absentismo'															, ; //X3_DESCSPA
		'absenteeism'															, ; //X3_DESCENG
		'@E 99,999,999,999.9999'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLQ'																	, ; //X3_ARQUIVO
		'47'																	, ; //X3_ORDEM
		'HLQ_VLABST'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vlr Calc Abs'															, ; //X3_TITULO
		'Vlr Calc Abs'															, ; //X3_TITSPA
		'CalcAbstmVal'															, ; //X3_TITENG
		'Valor Calculado Absenteís'												, ; //X3_DESCRIC
		'Vl Calculado Absentismo'												, ; //X3_DESCSPA
		'CalculatedAbsenteeismValu'												, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLQ'																	, ; //X3_ARQUIVO
		'48'																	, ; //X3_ORDEM
		'HLQ_PRESRV'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Prestador Se'															, ; //X3_TITULO
		'Prestador Se'															, ; //X3_TITSPA
		'ServcProvidr'															, ; //X3_TITENG
		'Prestador Serviço'														, ; //X3_DESCRIC
		'Prestador Servicio'													, ; //X3_DESCSPA
		'Service Provider'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLQ'																	, ; //X3_ARQUIVO
		'49'																	, ; //X3_ORDEM
		'HLQ_PLOTAC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Plano Lotaçã'															, ; //X3_TITULO
		'Plan capac'															, ; //X3_TITSPA
		'CapacityPlan'															, ; //X3_TITENG
		'Plano Lotação'															, ; //X3_DESCRIC
		'Plan capacidad'														, ; //X3_DESCSPA
		'Capacity Plan'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLQ'																	, ; //X3_ARQUIVO
		'50'																	, ; //X3_ORDEM
		'HLQ_ULOTAC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Unidade Lota'															, ; //X3_TITULO
		'Unidad capac'															, ; //X3_TITSPA
		'CapacityUnit'															, ; //X3_TITENG
		'Unidade Lotação'														, ; //X3_DESCRIC
		'Unidad capacidad'														, ; //X3_DESCSPA
		'Capacity Unit'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLQ'																	, ; //X3_ARQUIVO
		'51'																	, ; //X3_ORDEM
		'HLQ_LOCALI'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Localidade'															, ; //X3_TITULO
		'Ubicacion'																, ; //X3_TITSPA
		'Location'																, ; //X3_TITENG
		'Localidade'															, ; //X3_DESCRIC
		'Ubicacion'																, ; //X3_DESCSPA
		'Location'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLQ'																	, ; //X3_ARQUIVO
		'52'																	, ; //X3_ORDEM
		'HLQ_QTRANL'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		4																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Qtde Tran Lo'															, ; //X3_TITULO
		'Ctd Tran Ubi'															, ; //X3_TITSPA
		'LoctQtyTrnsf'															, ; //X3_TITENG
		'Qtde Transferência Locali'												, ; //X3_DESCRIC
		'Ctd Transferencia ubicaci'												, ; //X3_DESCSPA
		'Loca. Transfer Quantity'												, ; //X3_DESCENG
		'@E 9,999'																, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	//
	// Tabela HLR
	//
	aAdd( aSX3, { ;
		'HLR'																	, ; //X3_ARQUIVO
		'19'																	, ; //X3_ORDEM
		'HLR_QCONSU'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Qtde Consumi'															, ; //X3_TITULO
		'Ctd Consumid'															, ; //X3_TITSPA
		'Consum. Amt'															, ; //X3_TITENG
		'Qtde Consumida'														, ; //X3_DESCRIC
		'Ctd Consumida'															, ; //X3_DESCSPA
		'Consumed Amount'														, ; //X3_DESCENG
		'@E 99,999,999,999.9999'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLR'																	, ; //X3_ARQUIVO
		'20'																	, ; //X3_ORDEM
		'HLR_VCONMP'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vlr. MP'																, ; //X3_TITULO
		'Vlr. MP'																, ; //X3_TITSPA
		'RM Vl'																	, ; //X3_TITENG
		'Vlr Matéria Prima'														, ; //X3_DESCRIC
		'Vlr Materia Prima'														, ; //X3_DESCSPA
		'Raw Material Value'													, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLR'																	, ; //X3_ARQUIVO
		'21'																	, ; //X3_ORDEM
		'HLR_QCSFMT'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Qtd. FM'																, ; //X3_TITULO
		'Ctd. FM'																, ; //X3_TITSPA
		'FM Amt'																, ; //X3_TITENG
		'Qtde Consumida UN FM'													, ; //X3_DESCRIC
		'Ctd Consumida UN FM'													, ; //X3_DESCSPA
		'Consumed UN FM Amt'													, ; //X3_DESCENG
		'@E 99,999,999,999.9999'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLR'																	, ; //X3_ARQUIVO
		'22'																	, ; //X3_ORDEM
		'HLR_QCSFCM'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Qtd. FC'																, ; //X3_TITULO
		'Ctd. FC'																, ; //X3_TITSPA
		'FC Amt'																, ; //X3_TITENG
		'Qtde Consumida UN FC'													, ; //X3_DESCRIC
		'Ctd Consumida UN FC'													, ; //X3_DESCSPA
		'Consumed UN FC Amt'													, ; //X3_DESCENG
		'@E 99,999,999,999.9999'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLR'																	, ; //X3_ARQUIVO
		'23'																	, ; //X3_ORDEM
		'HLR_PEDIDO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		12																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Núm Pedido'															, ; //X3_TITULO
		'Num Pedido'															, ; //X3_TITSPA
		'Order Number'															, ; //X3_TITENG
		'Número do Pedido'														, ; //X3_DESCRIC
		'Numero de Pedido'														, ; //X3_DESCSPA
		'Order Number'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLR'																	, ; //X3_ARQUIVO
		'24'																	, ; //X3_ORDEM
		'HLR_SEQCIA'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Sequência Or'															, ; //X3_TITULO
		'Secuen. Ord.'															, ; //X3_TITSPA
		'Order Seq'																, ; //X3_TITENG
		'Sequência da Ordem'													, ; //X3_DESCRIC
		'Secuencia de la Orden'													, ; //X3_DESCSPA
		'Order Sequence'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLR'																	, ; //X3_ARQUIVO
		'25'																	, ; //X3_ORDEM
		'HLR_ORDEM'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		13																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Ordem Produç'															, ; //X3_TITULO
		'Orden Produc'															, ; //X3_TITSPA
		'Prod. Order'															, ; //X3_TITENG
		'Ordem de Produção'														, ; //X3_DESCRIC
		'Orden de Produccion'													, ; //X3_DESCSPA
		'Production Order'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLR'																	, ; //X3_ARQUIVO
		'26'																	, ; //X3_ORDEM
		'HLR_TIPSOB'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		30																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo Sobra'															, ; //X3_TITULO
		'Tipo Sobra'															, ; //X3_TITSPA
		'Surplus Type'															, ; //X3_TITENG
		'Tipo de Sobra'															, ; //X3_DESCRIC
		'Tipo de Sobra'															, ; //X3_DESCSPA
		'Surplus Type'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLR'																	, ; //X3_ARQUIVO
		'27'																	, ; //X3_ORDEM
		'HLR_TIPITM'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo Item'																, ; //X3_TITULO
		'Tipo Item'																, ; //X3_TITSPA
		'Item Type'																, ; //X3_TITENG
		'Tipo Item'																, ; //X3_DESCRIC
		'Tipo Item'																, ; //X3_DESCSPA
		'Item Type'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLR'																	, ; //X3_ARQUIVO
		'28'																	, ; //X3_ORDEM
		'HLR_LINHAP'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Linha Produç'															, ; //X3_TITULO
		'Linea Produc'															, ; //X3_TITSPA
		'Prod. Line'															, ; //X3_TITENG
		'Linha de Produção'														, ; //X3_DESCRIC
		'Linea de Produccion'													, ; //X3_DESCSPA
		'Production Line'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLR'																	, ; //X3_ARQUIVO
		'29'																	, ; //X3_ORDEM
		'HLR_REFER'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Referência'															, ; //X3_TITULO
		'Referencia'															, ; //X3_TITSPA
		'Reference'																, ; //X3_TITENG
		'Referência'															, ; //X3_DESCRIC
		'Referencia'															, ; //X3_DESCSPA
		'Reference'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	//
	// Tabela HLS
	//
	aAdd( aSX3, { ;
		'HLS'																	, ; //X3_ARQUIVO
		'10'																	, ; //X3_ORDEM
		'HLS_VCUSTO'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Custo'																, ; //X3_TITULO
		'Vl Costo'																, ; //X3_TITSPA
		'Cost Value'															, ; //X3_TITENG
		'Vl Custo'																, ; //X3_DESCRIC
		'Vl Costo'																, ; //X3_DESCSPA
		'Cost Value'															, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLS'																	, ; //X3_ARQUIVO
		'11'																	, ; //X3_ORDEM
		'HLS_VCSPRV'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Csto Prev'															, ; //X3_TITULO
		'Vl Csto Prev'															, ; //X3_TITSPA
		'For. Cost Vl'															, ; //X3_TITENG
		'Vl Custo Previsto'														, ; //X3_DESCRIC
		'Vl Costo Previsto'														, ; //X3_DESCSPA
		'Forecast Cost Value'													, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLS'																	, ; //X3_ARQUIVO
		'12'																	, ; //X3_ORDEM
		'HLS_VCSTOT'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Custo Tot'															, ; //X3_TITULO
		'Vl Costo To'															, ; //X3_TITSPA
		'Tot Cost Vl'															, ; //X3_TITENG
		'Vl Custo Total'														, ; //X3_DESCRIC
		'Vl Costo Total'														, ; //X3_DESCSPA
		'Total Cost Value'														, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLS'																	, ; //X3_ARQUIVO
		'13'																	, ; //X3_ORDEM
		'HLS_VCSPAD'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Custo Pad'															, ; //X3_TITULO
		'Vl Costo Est'															, ; //X3_TITSPA
		'Std Cost Vl'															, ; //X3_TITENG
		'Vl Custo Padrão'														, ; //X3_DESCRIC
		'Vl Costo Estandar'														, ; //X3_DESCSPA
		'Standard Cost Value'													, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLS'																	, ; //X3_ARQUIVO
		'14'																	, ; //X3_ORDEM
		'HLS_QHRPRO'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Qtd Hrs Prod'															, ; //X3_TITULO
		'Ctd Hrs Pro'															, ; //X3_TITSPA
		'Qty Prod Hr'															, ; //X3_TITENG
		'Qtde de Horas Produzidas'												, ; //X3_DESCRIC
		'Ctd de Horas Producidas'												, ; //X3_DESCSPA
		'Quantity of Producing Hou'												, ; //X3_DESCENG
		'@E 99,999,999,999.9999'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLS'																	, ; //X3_ARQUIVO
		'15'																	, ; //X3_ORDEM
		'HLS_QHRDSP'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Qtd Hrs Disp'															, ; //X3_TITULO
		'Ctd Hrs Disp'															, ; //X3_TITSPA
		'Qty Avail Hr'															, ; //X3_TITENG
		'Qtde Horas Disponiveis'												, ; //X3_DESCRIC
		'Ctd Horas Disponibles'													, ; //X3_DESCSPA
		'Quantity of Availa. Hours'												, ; //X3_DESCENG
		'@E 99,999,999,999.9999'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLS'																	, ; //X3_ARQUIVO
		'16'																	, ; //X3_ORDEM
		'HLS_QHRPAD'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Qtd Hrs Padr'															, ; //X3_TITULO
		'Ctd Hrs Est'															, ; //X3_TITSPA
		'Std Hr Qty.'															, ; //X3_TITENG
		'Qtde Horas Padrão'														, ; //X3_DESCRIC
		'Ctd Horas Estandar'													, ; //X3_DESCSPA
		'Standard Hours Quantity'												, ; //X3_DESCENG
		'@E 99,999,999,999.9999'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLS'																	, ; //X3_ARQUIVO
		'18'																	, ; //X3_ORDEM
		'HLS_QHRREP'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Qtde Hs Repo'															, ; //X3_TITULO
		'Ctd Hs Repo'															, ; //X3_TITSPA
		'ReprtHrsQty.'															, ; //X3_TITENG
		'Qtde Horas Reportadas'													, ; //X3_DESCRIC
		'Ctd Horas Reportadas'													, ; //X3_DESCSPA
		'Number of Reported Hours'												, ; //X3_DESCENG
		'@E 99,999,999,999.9999'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	//
	// Tabela HLT
	//
	aAdd( aSX3, { ;
		'HLT'																	, ; //X3_ARQUIVO
		'19'																	, ; //X3_ORDEM
		'HLT_QHRGFP'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Qtd. Horas'															, ; //X3_TITULO
		'Cant Horas'															, ; //X3_TITSPA
		'# of Hours'															, ; //X3_TITENG
		'Qtde Horas GGF Padrao.'												, ; //X3_DESCRIC
		'Cant Horas GGF Estandar'												, ; //X3_DESCSPA
		'Default GGF # of Hours'												, ; //X3_DESCENG
		'@E 99,999,999,999.9999'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLT'																	, ; //X3_ARQUIVO
		'20'																	, ; //X3_ORDEM
		'HLT_VCSGFP'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vlr. Custo'															, ; //X3_TITULO
		'Val Costo'																, ; //X3_TITSPA
		'Cost Value'															, ; //X3_TITENG
		'Vl Custo GGF Padrao.'													, ; //X3_DESCRIC
		'Val Costo GGF Estandar'												, ; //X3_DESCSPA
		'Default GGF Cost Value'												, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLT'																	, ; //X3_ARQUIVO
		'22'																	, ; //X3_ORDEM
		'HLT_TIPITM'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo Item'																, ; //X3_TITULO
		'Tipo Item'																, ; //X3_TITSPA
		'Item Type'																, ; //X3_TITENG
		'Tipo Item'																, ; //X3_DESCRIC
		'Tipo Item'																, ; //X3_DESCSPA
		'Item Type'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLT'																	, ; //X3_ARQUIVO
		'23'																	, ; //X3_ORDEM
		'HLT_LINHAP'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Linha Produç'															, ; //X3_TITULO
		'Linea Produc'															, ; //X3_TITSPA
		'Prod. Line'															, ; //X3_TITENG
		'Linha de Produção'														, ; //X3_DESCRIC
		'Linea de Produccion'													, ; //X3_DESCSPA
		'Production Line'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLT'																	, ; //X3_ARQUIVO
		'24'																	, ; //X3_ORDEM
		'HLT_REFER'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Referência'															, ; //X3_TITULO
		'Referencia'															, ; //X3_TITSPA
		'Reference'																, ; //X3_TITENG
		'Referência'															, ; //X3_DESCRIC
		'Referencia'															, ; //X3_DESCSPA
		'Reference'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLT'																	, ; //X3_ARQUIVO
		'25'																	, ; //X3_ORDEM
		'HLT_PEDIDO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		12																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Número Pedid'															, ; //X3_TITULO
		'Numero Pedid'															, ; //X3_TITSPA
		'Order Number'															, ; //X3_TITENG
		'Número do Pedido'														, ; //X3_DESCRIC
		'Numero de Pedido'														, ; //X3_DESCSPA
		'Order Number'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLT'																	, ; //X3_ARQUIVO
		'26'																	, ; //X3_ORDEM
		'HLT_SEQCIA'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Sequência Or'															, ; //X3_TITULO
		'Secuen. Ord.'															, ; //X3_TITSPA
		'Order Seq'																, ; //X3_TITENG
		'Sequência da Ordem'													, ; //X3_DESCRIC
		'Secuencia de la Orden'													, ; //X3_DESCSPA
		'Order Sequence'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLT'																	, ; //X3_ARQUIVO
		'27'																	, ; //X3_ORDEM
		'HLT_ORDEM'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		13																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Ordem Produç'															, ; //X3_TITULO
		'Orden Produc'															, ; //X3_TITSPA
		'Prod. Order'															, ; //X3_TITENG
		'Ordem de Produção'														, ; //X3_DESCRIC
		'Orden de Produccion'													, ; //X3_DESCSPA
		'Production Order'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	//
	// Tabela HLU
	//
	aAdd( aSX3, { ;
		'HLU'																	, ; //X3_ARQUIVO
		'17'																	, ; //X3_ORDEM
		'HLU_QPROGR'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Qtde Program'															, ; //X3_TITULO
		'Ctd Program'															, ; //X3_TITSPA
		'Sched. Amt.'															, ; //X3_TITENG
		'Qtde Programada'														, ; //X3_DESCRIC
		'Ctd Programada'														, ; //X3_DESCSPA
		'Scheduled Amount'														, ; //X3_DESCENG
		'@E 99,999,999,999.9999'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLU'																	, ; //X3_ARQUIVO
		'19'																	, ; //X3_ORDEM
		'HLU_QPGFMT'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Qtd Progr FM'															, ; //X3_TITULO
		'Ctd Prog FM'															, ; //X3_TITSPA
		'Sch MF Amt'															, ; //X3_TITENG
		'Qtde Programada Fam Mat'												, ; //X3_DESCRIC
		'Ctd Programada Fam Mat'												, ; //X3_DESCSPA
		'Scheduled Mat Fam Amt'													, ; //X3_DESCENG
		'@E 99,999,999,999.9999'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLU'																	, ; //X3_ARQUIVO
		'20'																	, ; //X3_ORDEM
		'HLU_QPGFCM'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Qtd Progr FC'															, ; //X3_TITULO
		'Ctd Prog FC'															, ; //X3_TITSPA
		'Sch BF Amt'															, ; //X3_TITENG
		'Qtde Programada Fam Com'												, ; //X3_DESCRIC
		'Ctd Programada Fam Com'												, ; //X3_DESCSPA
		'Scheduled Bus Fam Amt'													, ; //X3_DESCENG
		'@E 99,999,999,999.9999'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLU'																	, ; //X3_ARQUIVO
		'21'																	, ; //X3_ORDEM
		'HLU_VGGFPG'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Vl GGF Progr'															, ; //X3_TITULO
		'Vl GGF Progr'															, ; //X3_TITSPA
		'Sch GGF Vl'															, ; //X3_TITENG
		'Vl GGF Programado'														, ; //X3_DESCRIC
		'Vl GGF Programado'														, ; //X3_DESCSPA
		'Scheduled GGF Vl'														, ; //X3_DESCENG
		'@E 99,999,999,999.9999'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLU'																	, ; //X3_ARQUIVO
		'22'																	, ; //X3_ORDEM
		'HLU_VPROGR'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Vl Programad'															, ; //X3_TITULO
		'Vl Programad'															, ; //X3_TITSPA
		'Scheduled Vl'															, ; //X3_TITENG
		'Vl Programado'															, ; //X3_DESCRIC
		'Vl Programado'															, ; //X3_DESCSPA
		'Scheduled Vl'															, ; //X3_DESCENG
		'@E 99,999,999,999.9999'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLU'																	, ; //X3_ARQUIVO
		'23'																	, ; //X3_ORDEM
		'HLU_VMATPG'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Vl Mat Progr'															, ; //X3_TITULO
		'Vl Mat Progr'															, ; //X3_TITSPA
		'Sch Mat Vl'															, ; //X3_TITENG
		'Vl Material Programado'												, ; //X3_DESCRIC
		'Vl Material Programado'												, ; //X3_DESCSPA
		'Scheduled Material Vl'													, ; //X3_DESCENG
		'@E 99,999,999,999.9999'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLU'																	, ; //X3_ARQUIVO
		'24'																	, ; //X3_ORDEM
		'HLU_VMOBPG'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Vl MOB Progr'															, ; //X3_TITULO
		'Vl MOB Progr'															, ; //X3_TITSPA
		'Sch MOB Vl'															, ; //X3_TITENG
		'Vl Mão-de-Obra Programado'												, ; //X3_DESCRIC
		'Vl Mano de Obra Programad'												, ; //X3_DESCSPA
		'Scheduled Labor Vl'													, ; //X3_DESCENG
		'@E 99,999,999,999.9999'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLU'																	, ; //X3_ARQUIVO
		'25'																	, ; //X3_ORDEM
		'HLU_QORDPG'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Qtd Ord Prog'															, ; //X3_TITULO
		'Ctd Ord Prog'															, ; //X3_TITSPA
		'Sch Ord Amt'															, ; //X3_TITENG
		'Qtde Ordem Programada'													, ; //X3_DESCRIC
		'Ctd Orden Programada'													, ; //X3_DESCSPA
		'Scheduled Order Amt'													, ; //X3_DESCENG
		'@E 99,999,999,999.9999'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLU'																	, ; //X3_ARQUIVO
		'27'																	, ; //X3_ORDEM
		'HLU_TIPITM'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo Item'																, ; //X3_TITULO
		'Tipo Item'																, ; //X3_TITSPA
		'Item Type'																, ; //X3_TITENG
		'Tipo Item'																, ; //X3_DESCRIC
		'Tipo Item'																, ; //X3_DESCSPA
		'Item Type'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLU'																	, ; //X3_ARQUIVO
		'28'																	, ; //X3_ORDEM
		'HLU_LINHAP'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Linha Produç'															, ; //X3_TITULO
		'Linea Produc'															, ; //X3_TITSPA
		'Prod. Line'															, ; //X3_TITENG
		'Linha de Produção'														, ; //X3_DESCRIC
		'Linea de Produccion'													, ; //X3_DESCSPA
		'Production Line'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLU'																	, ; //X3_ARQUIVO
		'29'																	, ; //X3_ORDEM
		'HLU_TIPPRD'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tip Produção'															, ; //X3_TITULO
		'Tip Producci'															, ; //X3_TITSPA
		'Prod. Type'															, ; //X3_TITENG
		'Tipo Produção'															, ; //X3_DESCRIC
		'Tipo Produccion'														, ; //X3_DESCSPA
		'Production Type'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLU'																	, ; //X3_ARQUIVO
		'30'																	, ; //X3_ORDEM
		'HLU_REFER'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Referência'															, ; //X3_TITULO
		'Referencia'															, ; //X3_TITSPA
		'Reference'																, ; //X3_TITENG
		'Referência'															, ; //X3_DESCRIC
		'Referencia'															, ; //X3_DESCSPA
		'Reference'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLU'																	, ; //X3_ARQUIVO
		'31'																	, ; //X3_ORDEM
		'HLU_PEDIDO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		12																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Número Pedid'															, ; //X3_TITULO
		'Numero Pedid'															, ; //X3_TITSPA
		'Order Number'															, ; //X3_TITENG
		'Número do Pedido'														, ; //X3_DESCRIC
		'Numero de Pedido'														, ; //X3_DESCSPA
		'Order Number'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLU'																	, ; //X3_ARQUIVO
		'32'																	, ; //X3_ORDEM
		'HLU_PRIORI'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Priori Ordem'															, ; //X3_TITULO
		'Prior Orden'															, ; //X3_TITSPA
		'Order Prior.'															, ; //X3_TITENG
		'Prioridade da Ordem'													, ; //X3_DESCRIC
		'Prioridad de Orden'													, ; //X3_DESCSPA
		'Order Priority'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLU'																	, ; //X3_ARQUIVO
		'33'																	, ; //X3_ORDEM
		'HLU_SEQCIA'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Sequência Or'															, ; //X3_TITULO
		'Secuen. Ord.'															, ; //X3_TITSPA
		'Order Seq'																, ; //X3_TITENG
		'Sequência da Ordem'													, ; //X3_DESCRIC
		'Secuencia de la Orden'													, ; //X3_DESCSPA
		'Order Sequence'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	//
	// Tabela HLV
	//
	aAdd( aSX3, { ;
		'HLV'																	, ; //X3_ARQUIVO
		'19'																	, ; //X3_ORDEM
		'HLV_QPRPDR'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Qtde Padrão'															, ; //X3_TITULO
		'Ctd Estandar'															, ; //X3_TITSPA
		'Stand.Amount'															, ; //X3_TITENG
		'Qtde Padrão'															, ; //X3_DESCRIC
		'Ctd Estandar'															, ; //X3_DESCSPA
		'Standard Amount'														, ; //X3_DESCENG
		'@E 99,999,999,999.9999'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLV'																	, ; //X3_ARQUIVO
		'20'																	, ; //X3_ORDEM
		'HLV_VPRPDR'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Padrão'																, ; //X3_TITULO
		'Vl Estandar'															, ; //X3_TITSPA
		'Stand. Value'															, ; //X3_TITENG
		'Vl Padrão'																, ; //X3_DESCRIC
		'Vl Estandar'															, ; //X3_DESCSPA
		'Stand. Value'															, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLV'																	, ; //X3_ARQUIVO
		'21'																	, ; //X3_ORDEM
		'HLV_QPDFCM'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Qtd FC'																, ; //X3_TITULO
		'Cant FC'																, ; //X3_TITSPA
		'FC Amt'																, ; //X3_TITENG
		'Qtde Padrao UN FC'														, ; //X3_DESCRIC
		'Ctd Estandar UN FC'													, ; //X3_DESCSPA
		'UN FC Stand. Amount'													, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLV'																	, ; //X3_ARQUIVO
		'22'																	, ; //X3_ORDEM
		'HLV_QPDFMT'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Qtd FM'																, ; //X3_TITULO
		'Cant FM'																, ; //X3_TITSPA
		'FM Amt'																, ; //X3_TITENG
		'Qtd FM'																, ; //X3_DESCRIC
		'Cant FM'																, ; //X3_DESCSPA
		'FM Amt.'																, ; //X3_DESCENG
		'@E 99,999,999,999.9999'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLV'																	, ; //X3_ARQUIVO
		'23'																	, ; //X3_ORDEM
		'HLV_PEDIDO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		12																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Número Pedid'															, ; //X3_TITULO
		'Numero Pedid'															, ; //X3_TITSPA
		'Order Number'															, ; //X3_TITENG
		'Número do Pedido'														, ; //X3_DESCRIC
		'Numero de Pedido'														, ; //X3_DESCSPA
		'Order Number'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLV'																	, ; //X3_ARQUIVO
		'24'																	, ; //X3_ORDEM
		'HLV_SEQCIA'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Sequência Or'															, ; //X3_TITULO
		'Secuen. Ord.'															, ; //X3_TITSPA
		'Order Seq'																, ; //X3_TITENG
		'Sequência da Ordem'													, ; //X3_DESCRIC
		'Secuencia de la Orden'													, ; //X3_DESCSPA
		'Order Sequence'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLV'																	, ; //X3_ARQUIVO
		'25'																	, ; //X3_ORDEM
		'HLV_ORDEM'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		13																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Ordem Produç'															, ; //X3_TITULO
		'Orden Produc'															, ; //X3_TITSPA
		'Prod. Order'															, ; //X3_TITENG
		'Ordem de Produção'														, ; //X3_DESCRIC
		'Orden de Produccion'													, ; //X3_DESCSPA
		'Production Order'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLV'																	, ; //X3_ARQUIVO
		'26'																	, ; //X3_ORDEM
		'HLV_OPERA'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Operação'																, ; //X3_TITULO
		'Operacion'																, ; //X3_TITSPA
		'Operation'																, ; //X3_TITENG
		'Operação'																, ; //X3_DESCRIC
		'Operacion'																, ; //X3_DESCSPA
		'Operation'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLV'																	, ; //X3_ARQUIVO
		'27'																	, ; //X3_ORDEM
		'HLV_REFER'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Referência'															, ; //X3_TITULO
		'Referencia'															, ; //X3_TITSPA
		'Reference'																, ; //X3_TITENG
		'Referência'															, ; //X3_DESCRIC
		'Referencia'															, ; //X3_DESCSPA
		'Reference'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLV'																	, ; //X3_ARQUIVO
		'28'																	, ; //X3_ORDEM
		'HLV_TIPSOB'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		30																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo  Sobra'															, ; //X3_TITULO
		'Tipo  Sobra'															, ; //X3_TITSPA
		'Surplus Type'															, ; //X3_TITENG
		'Tipo de Sobra'															, ; //X3_DESCRIC
		'Tipo de Sobra'															, ; //X3_DESCSPA
		'Surplus Type'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLV'																	, ; //X3_ARQUIVO
		'29'																	, ; //X3_ORDEM
		'HLV_TIPITM'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo Item'																, ; //X3_TITULO
		'Tipo Item'																, ; //X3_TITSPA
		'Item Type'																, ; //X3_TITENG
		'Tipo Item'																, ; //X3_DESCRIC
		'Tipo Item'																, ; //X3_DESCSPA
		'Item Type'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLV'																	, ; //X3_ARQUIVO
		'30'																	, ; //X3_ORDEM
		'HLV_LINHAP'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Linha Produç'															, ; //X3_TITULO
		'Linea Produc'															, ; //X3_TITSPA
		'Prod. Line'															, ; //X3_TITENG
		'Linha de Produção'														, ; //X3_DESCRIC
		'Linea de Produccion'													, ; //X3_DESCSPA
		'Production Line'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	//
	// Tabela HLW
	//
	aAdd( aSX3, { ;
		'HLW'																	, ; //X3_ARQUIVO
		'21'																	, ; //X3_ORDEM
		'HLW_QHRGFC'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Qtd. Horas'															, ; //X3_TITULO
		'Cant Horas'															, ; //X3_TITSPA
		'# of Hours'															, ; //X3_TITENG
		'Qtde Horas GGF Carteira'												, ; //X3_DESCRIC
		'Cant Horas GGF Cartera'												, ; //X3_DESCSPA
		'GGF Portfolio # of Hours'												, ; //X3_DESCENG
		'@E 99,999,999,999.9999'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLW'																	, ; //X3_ARQUIVO
		'22'																	, ; //X3_ORDEM
		'HLW_VCSGFC'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Valor'																	, ; //X3_TITULO
		'Valor'																	, ; //X3_TITSPA
		'Value'																	, ; //X3_TITENG
		'Vl Custo GGF Carteira'													, ; //X3_DESCRIC
		'Val Costo GGF Cartera'													, ; //X3_DESCSPA
		'GGF Portfolio Cost Value'												, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLW'																	, ; //X3_ARQUIVO
		'24'																	, ; //X3_ORDEM
		'HLW_TIPITM'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo Item'																, ; //X3_TITULO
		'Tipo Item'																, ; //X3_TITSPA
		'Item Type'																, ; //X3_TITENG
		'Tipo Item'																, ; //X3_DESCRIC
		'Tipo Item'																, ; //X3_DESCSPA
		'Item Type'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLW'																	, ; //X3_ARQUIVO
		'25'																	, ; //X3_ORDEM
		'HLW_LINHAP'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Linha Produç'															, ; //X3_TITULO
		'Linea Produc'															, ; //X3_TITSPA
		'Prod. Line'															, ; //X3_TITENG
		'Linha de Produção'														, ; //X3_DESCRIC
		'Linea de produccion'													, ; //X3_DESCSPA
		'Production Line'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLW'																	, ; //X3_ARQUIVO
		'26'																	, ; //X3_ORDEM
		'HLW_REFER'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Referência'															, ; //X3_TITULO
		'Referencia'															, ; //X3_TITSPA
		'Reference'																, ; //X3_TITENG
		'Referência'															, ; //X3_DESCRIC
		'Referencia'															, ; //X3_DESCSPA
		'Reference'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLW'																	, ; //X3_ARQUIVO
		'27'																	, ; //X3_ORDEM
		'HLW_PEDIDO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		12																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Número Pedid'															, ; //X3_TITULO
		'Numero Pedid'															, ; //X3_TITSPA
		'Order Number'															, ; //X3_TITENG
		'Número do Pedido'														, ; //X3_DESCRIC
		'Numero de pedido'														, ; //X3_DESCSPA
		'Order Number'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLW'																	, ; //X3_ARQUIVO
		'28'																	, ; //X3_ORDEM
		'HLW_SEQCIA'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Sequência Or'															, ; //X3_TITULO
		'Secuen. Ord.'															, ; //X3_TITSPA
		'Order Seq'																, ; //X3_TITENG
		'Sequência da Ordem'													, ; //X3_DESCRIC
		'Secuencia de la Orden'													, ; //X3_DESCSPA
		'Order Sequence'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLW'																	, ; //X3_ARQUIVO
		'29'																	, ; //X3_ORDEM
		'HLW_ORDEM'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		13																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Ordem Produç'															, ; //X3_TITULO
		'Orden Produc'															, ; //X3_TITSPA
		'Prod. Order'															, ; //X3_TITENG
		'Ordem de Produção'														, ; //X3_DESCRIC
		'Orden de Produccion'													, ; //X3_DESCSPA
		'Production Order'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	//
	// Tabela HLX
	//
	aAdd( aSX3, { ;
		'HLX'																	, ; //X3_ARQUIVO
		'19'																	, ; //X3_ORDEM
		'HLX_QHRMOP'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Qtd. Horas'															, ; //X3_TITULO
		'Cant Horas'															, ; //X3_TITSPA
		'# of Hours'															, ; //X3_TITENG
		'Qtde Horas MOB Padrao'													, ; //X3_DESCRIC
		'Cant Horas MOB Estandar'												, ; //X3_DESCSPA
		'Default MOB # of Hours'												, ; //X3_DESCENG
		'@E 99,999,999,999.9999'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLX'																	, ; //X3_ARQUIVO
		'20'																	, ; //X3_ORDEM
		'HLX_VCSMOP'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vlr. Custo'															, ; //X3_TITULO
		'Val Costo'																, ; //X3_TITSPA
		'Cost Value'															, ; //X3_TITENG
		'Vl Custo MOB Padrao'													, ; //X3_DESCRIC
		'Val Costo MOB Estandar'												, ; //X3_DESCSPA
		'Default MOB Cost Value'												, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLX'																	, ; //X3_ARQUIVO
		'22'																	, ; //X3_ORDEM
		'HLX_TIPITM'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo Item'																, ; //X3_TITULO
		'Tipo Item'																, ; //X3_TITSPA
		'Item Type'																, ; //X3_TITENG
		'Tipo Item'																, ; //X3_DESCRIC
		'Tipo Item'																, ; //X3_DESCSPA
		'Item Type'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLX'																	, ; //X3_ARQUIVO
		'23'																	, ; //X3_ORDEM
		'HLX_LINHAP'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Linha Produç'															, ; //X3_TITULO
		'Linea Produc'															, ; //X3_TITSPA
		'Prod. Line'															, ; //X3_TITENG
		'Linha de Produção'														, ; //X3_DESCRIC
		'Linea de produccion'													, ; //X3_DESCSPA
		'Production Line'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLX'																	, ; //X3_ARQUIVO
		'24'																	, ; //X3_ORDEM
		'HLX_REFER'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Referência'															, ; //X3_TITULO
		'Referencia'															, ; //X3_TITSPA
		'Reference'																, ; //X3_TITENG
		'Referência'															, ; //X3_DESCRIC
		'Referencia'															, ; //X3_DESCSPA
		'Reference'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLX'																	, ; //X3_ARQUIVO
		'25'																	, ; //X3_ORDEM
		'HLX_MOBDIR'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo Mão Obr'															, ; //X3_TITULO
		'Tipo Mano Ob'															, ; //X3_TITSPA
		'Labor Type'															, ; //X3_TITENG
		'Tipo Mão de Obra'														, ; //X3_DESCRIC
		'Tipo Mano de Obra'														, ; //X3_DESCSPA
		'Labor Type'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLX'																	, ; //X3_ARQUIVO
		'26'																	, ; //X3_ORDEM
		'HLX_ORDEM'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		13																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Ordem Produç'															, ; //X3_TITULO
		'Orden Produc'															, ; //X3_TITSPA
		'Prod. Order'															, ; //X3_TITENG
		'Ordem de Produção'														, ; //X3_DESCRIC
		'Orden de produccion'													, ; //X3_DESCSPA
		'Production Order'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLX'																	, ; //X3_ARQUIVO
		'27'																	, ; //X3_ORDEM
		'HLX_PEDIDO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		12																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Número Pedid'															, ; //X3_TITULO
		'Numero Pedid'															, ; //X3_TITSPA
		'Order Number'															, ; //X3_TITENG
		'Número do Pedido'														, ; //X3_DESCRIC
		'Numero de pedido'														, ; //X3_DESCSPA
		'Order Number'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLX'																	, ; //X3_ARQUIVO
		'28'																	, ; //X3_ORDEM
		'HLX_SEQCIA'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Sequência Or'															, ; //X3_TITULO
		'Secuen. Ord.'															, ; //X3_TITSPA
		'Order Seq'																, ; //X3_TITENG
		'Sequência da Ordem'													, ; //X3_DESCRIC
		'Secuencia de la Orden'													, ; //X3_DESCSPA
		'Order Sequence'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	//
	// Tabela HLY
	//
	aAdd( aSX3, { ;
		'HLY'																	, ; //X3_ARQUIVO
		'20'																	, ; //X3_ORDEM
		'HLY_QCARTE'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Qtd Carteia'															, ; //X3_TITULO
		'Ctd Cartera'															, ; //X3_TITSPA
		'Port. Amt.'															, ; //X3_TITENG
		'Qtde Carteira'															, ; //X3_DESCRIC
		'Ctd Cartera'															, ; //X3_DESCSPA
		'Portfolio Amount'														, ; //X3_DESCENG
		'@E 99,999,999,999.9999'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLY'																	, ; //X3_ARQUIVO
		'21'																	, ; //X3_ORDEM
		'HLY_VCTPRD'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl. Mat.'																, ; //X3_TITULO
		'Vl. Mat.'																, ; //X3_TITSPA
		'Mat. Vl.'																, ; //X3_TITENG
		'Vl. Mat. Prod. Cart.'													, ; //X3_DESCRIC
		'Vl. Mat. Prod. Cart.'													, ; //X3_DESCSPA
		'Port. Prod. Mat. Vl.'													, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLY'																	, ; //X3_ARQUIVO
		'22'																	, ; //X3_ORDEM
		'HLY_QCTFCM'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Qtd Cart FC'															, ; //X3_TITULO
		'Ctd Cart FC'															, ; //X3_TITSPA
		'FC Port Amt'															, ; //X3_TITENG
		'Qtde Carteira UN FC'													, ; //X3_DESCRIC
		'Ctd Cartera UN FC'														, ; //X3_DESCSPA
		'UN FC Portfolio Amount'												, ; //X3_DESCENG
		'@E 99,999,999,999.9999'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLY'																	, ; //X3_ARQUIVO
		'23'																	, ; //X3_ORDEM
		'HLY_QCTFMT'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Qrd Cart FM'															, ; //X3_TITULO
		'Ctd Cart FM'															, ; //X3_TITSPA
		'FM Cart Amt'															, ; //X3_TITENG
		'Qtde Carteira UN FM'													, ; //X3_DESCRIC
		'Ctd Cartera UN FM'														, ; //X3_DESCSPA
		'UN FM Portfolio Amount'												, ; //X3_DESCENG
		'@E 99,999,999,999.9999'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLY'																	, ; //X3_ARQUIVO
		'24'																	, ; //X3_ORDEM
		'HLY_VCTMOB'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vlr Cart MOB'															, ; //X3_TITULO
		'Vlr Cart MOB'															, ; //X3_TITSPA
		'MOB Port Vl'															, ; //X3_TITENG
		'Vl Carteira MOB Produção'												, ; //X3_DESCRIC
		'Vl Cartera MOB Produccion'												, ; //X3_DESCSPA
		'Production MOB Portf. Vl'												, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLY'																	, ; //X3_ARQUIVO
		'25'																	, ; //X3_ORDEM
		'HLY_VCTGGF'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vlr Cart GGF'															, ; //X3_TITULO
		'Vlr Cart GGF'															, ; //X3_TITSPA
		'GGF Port Vl'															, ; //X3_TITENG
		'Vl Carteira GGF Produção'												, ; //X3_DESCRIC
		'Vl Cartera GGF Produccion'												, ; //X3_DESCSPA
		'Production GGF Portf. Vl'												, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLY'																	, ; //X3_ARQUIVO
		'26'																	, ; //X3_ORDEM
		'HLY_QCTODP'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Qtde Ordens'															, ; //X3_TITULO
		'Ctd Ordenes'															, ; //X3_TITSPA
		'Order Amt'																, ; //X3_TITENG
		'Qtde Ordens Produção Cart'												, ; //X3_DESCRIC
		'Ctd Ord. Produccion Carte'												, ; //X3_DESCSPA
		'Port Production Order Amt'												, ; //X3_DESCENG
		'@E 99,999,999,999.9999'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLY'																	, ; //X3_ARQUIVO
		'28'																	, ; //X3_ORDEM
		'HLY_TIPITM'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo Item'																, ; //X3_TITULO
		'Tipo Item'																, ; //X3_TITSPA
		'Item Type'																, ; //X3_TITENG
		'Tipo Item'																, ; //X3_DESCRIC
		'Tipo Item'																, ; //X3_DESCSPA
		'Item Type'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLY'																	, ; //X3_ARQUIVO
		'29'																	, ; //X3_ORDEM
		'HLY_LINHAP'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Linha Produç'															, ; //X3_TITULO
		'Linea Produc'															, ; //X3_TITSPA
		'Prod. Line'															, ; //X3_TITENG
		'Linha de Produção'														, ; //X3_DESCRIC
		'Linea de produccion'													, ; //X3_DESCSPA
		'Production Line'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLY'																	, ; //X3_ARQUIVO
		'30'																	, ; //X3_ORDEM
		'HLY_TIPPRD'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo Produçã'															, ; //X3_TITULO
		'Tipo Produc.'															, ; //X3_TITSPA
		'Prod. Type'															, ; //X3_TITENG
		'Tipo Produção'															, ; //X3_DESCRIC
		'Tipo produccion'														, ; //X3_DESCSPA
		'Production Type'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLY'																	, ; //X3_ARQUIVO
		'31'																	, ; //X3_ORDEM
		'HLY_REFER'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Referência'															, ; //X3_TITULO
		'Referencia'															, ; //X3_TITSPA
		'Reference'																, ; //X3_TITENG
		'Referência'															, ; //X3_DESCRIC
		'Referencia'															, ; //X3_DESCSPA
		'Reference'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLY'																	, ; //X3_ARQUIVO
		'32'																	, ; //X3_ORDEM
		'HLY_PEDIDO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		12																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Número Pedid'															, ; //X3_TITULO
		'Numero Pedid'															, ; //X3_TITSPA
		'Order Number'															, ; //X3_TITENG
		'Número do Pedido'														, ; //X3_DESCRIC
		'Numero de pedido'														, ; //X3_DESCSPA
		'Order Number'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLY'																	, ; //X3_ARQUIVO
		'33'																	, ; //X3_ORDEM
		'HLY_SEQCIA'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Sequência Or'															, ; //X3_TITULO
		'Secuen. Ord.'															, ; //X3_TITSPA
		'Order Seq'																, ; //X3_TITENG
		'Sequência da Ordem'													, ; //X3_DESCRIC
		'Secuencia de la Orden'													, ; //X3_DESCSPA
		'Order Sequence'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLY'																	, ; //X3_ARQUIVO
		'34'																	, ; //X3_ORDEM
		'HLY_PRIORI'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Priori Ordem'															, ; //X3_TITULO
		'Priori Orden'															, ; //X3_TITSPA
		'Order Priori'															, ; //X3_TITENG
		'Prioridade da Ordem'													, ; //X3_DESCRIC
		'Prioridad de Orden'													, ; //X3_DESCSPA
		'Order Priority'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	//
	// Tabela HLZ
	//
	aAdd( aSX3, { ;
		'HLZ'																	, ; //X3_ARQUIVO
		'21'																	, ; //X3_ORDEM
		'HLZ_QCARTE'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Qtde em Cart'															, ; //X3_TITULO
		'Ctd en Cart'															, ; //X3_TITSPA
		'Amt in Port'															, ; //X3_TITENG
		'Qtde em Carteira'														, ; //X3_DESCRIC
		'Ctd en Cartera'														, ; //X3_DESCSPA
		'Amount in Portfolio'													, ; //X3_DESCENG
		'@E 99,999,999,999.9999'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLZ'																	, ; //X3_ARQUIVO
		'22'																	, ; //X3_ORDEM
		'HLZ_VCRTMP'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Cart MP'															, ; //X3_TITULO
		'Vl Cart MP'															, ; //X3_TITSPA
		'RM Port Vl'															, ; //X3_TITENG
		'Vl Carteira Matéria Prima'												, ; //X3_DESCRIC
		'Vl Cartera Materia Prima'												, ; //X3_DESCSPA
		'Raw Material Portfolio Vl'												, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLZ'																	, ; //X3_ARQUIVO
		'23'																	, ; //X3_ORDEM
		'HLZ_QCRFMT'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Qtd FM'																, ; //X3_TITULO
		'Ctd FM'																, ; //X3_TITSPA
		'FM Amt'																, ; //X3_TITENG
		'Qtde Carteira UN FM'													, ; //X3_DESCRIC
		'Ctd Cartera UN FM'														, ; //X3_DESCSPA
		'Amt. UN FM Portfolio'													, ; //X3_DESCENG
		'@E 99,999,999,999.9999'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLZ'																	, ; //X3_ARQUIVO
		'24'																	, ; //X3_ORDEM
		'HLZ_QCRFCM'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Qtd FC'																, ; //X3_TITULO
		'Ctd FC'																, ; //X3_TITSPA
		'FC Amt'																, ; //X3_TITENG
		'Qtde Carteira UN FC'													, ; //X3_DESCRIC
		'Ctd Cartera UN FC'														, ; //X3_DESCSPA
		'Amt. UN FC Portfolio'													, ; //X3_DESCENG
		'@E 99,999,999,999.9999'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLZ'																	, ; //X3_ARQUIVO
		'25'																	, ; //X3_ORDEM
		'HLZ_PEDIDO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		12																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Número Pedid'															, ; //X3_TITULO
		'Numero Pedid'															, ; //X3_TITSPA
		'Order Number'															, ; //X3_TITENG
		'Número do Pedido'														, ; //X3_DESCRIC
		'Numero de pedido'														, ; //X3_DESCSPA
		'Order Number'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLZ'																	, ; //X3_ARQUIVO
		'26'																	, ; //X3_ORDEM
		'HLZ_SEQCIA'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Sequência Or'															, ; //X3_TITULO
		'Secuen. Ord.'															, ; //X3_TITSPA
		'Order Seq'																, ; //X3_TITENG
		'Sequência da Ordem'													, ; //X3_DESCRIC
		'Secuencia de la Orden'													, ; //X3_DESCSPA
		'Order Sequence'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLZ'																	, ; //X3_ARQUIVO
		'27'																	, ; //X3_ORDEM
		'HLZ_ORDEM'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		13																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Ordem Produç'															, ; //X3_TITULO
		'Orden Produc'															, ; //X3_TITSPA
		'Prod. Order'															, ; //X3_TITENG
		'Ordem de Produção'														, ; //X3_DESCRIC
		'Orden de produccion'													, ; //X3_DESCSPA
		'Production Order'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLZ'																	, ; //X3_ARQUIVO
		'28'																	, ; //X3_ORDEM
		'HLZ_OPERA'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Operação'																, ; //X3_TITULO
		'Operacion'																, ; //X3_TITSPA
		'Operation'																, ; //X3_TITENG
		'Operação'																, ; //X3_DESCRIC
		'Operacion'																, ; //X3_DESCSPA
		'Operation'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLZ'																	, ; //X3_ARQUIVO
		'29'																	, ; //X3_ORDEM
		'HLZ_REFER'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Referência'															, ; //X3_TITULO
		'Referencia'															, ; //X3_TITSPA
		'Reference'																, ; //X3_TITENG
		'Referência'															, ; //X3_DESCRIC
		'Referencia'															, ; //X3_DESCSPA
		'Reference'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLZ'																	, ; //X3_ARQUIVO
		'30'																	, ; //X3_ORDEM
		'HLZ_TIPSOB'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		30																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo Sobra'															, ; //X3_TITULO
		'Tipo Sobra'															, ; //X3_TITSPA
		'Surplus Type'															, ; //X3_TITENG
		'Tipo de Sobra'															, ; //X3_DESCRIC
		'Tipo de sobra'															, ; //X3_DESCSPA
		'Surplus Type'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLZ'																	, ; //X3_ARQUIVO
		'31'																	, ; //X3_ORDEM
		'HLZ_TIPITM'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo Item'																, ; //X3_TITULO
		'Tipo Item'																, ; //X3_TITSPA
		'Item Type'																, ; //X3_TITENG
		'Tipo Item'																, ; //X3_DESCRIC
		'Tipo Item'																, ; //X3_DESCSPA
		'Item Type'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HLZ'																	, ; //X3_ARQUIVO
		'32'																	, ; //X3_ORDEM
		'HLZ_LINHAP'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Linha Produç'															, ; //X3_TITULO
		'Linea Produc'															, ; //X3_TITSPA
		'Prod. Line'															, ; //X3_TITENG
		'Linha de Produção'														, ; //X3_DESCRIC
		'Linea de produccion'													, ; //X3_DESCSPA
		'Production Line'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	//
	// Tabela HQ0
	//
	aAdd( aSX3, { ;
		'HQ0'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'HQ0_ISTCIA'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Instancia'																, ; //X3_TITULO
		'Instancia'																, ; //X3_TITSPA
		'Instance'																, ; //X3_TITENG
		'Instancia'																, ; //X3_DESCRIC
		'Instancia'																, ; //X3_DESCSPA
		'Instance'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ0'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'HQ0_LINPRO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Linha Produt'															, ; //X3_TITULO
		'Linea Produc'															, ; //X3_TITSPA
		'Product Line'															, ; //X3_TITENG
		'Linha de Produto'														, ; //X3_DESCRIC
		'Linea de Producto'														, ; //X3_DESCSPA
		'Product Line'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ0'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'HQ0_GRPEMP'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód Grp Empr'															, ; //X3_TITULO
		'Cod Grp Empr'															, ; //X3_TITSPA
		'CompGrpCode'															, ; //X3_TITENG
		'CódigoGrupo de Empresa'												, ; //X3_DESCRIC
		'CodigoGrupo de Empresa'												, ; //X3_DESCSPA
		'Company Group Code'													, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ0'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'HQ0_CDUNEG'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód Unid Neg'															, ; //X3_TITULO
		'Cód Unid Neg'															, ; //X3_TITSPA
		'BusUnitCode'															, ; //X3_TITENG
		'Código Unidade de Negócio'												, ; //X3_DESCRIC
		'Codigo Unidad de Negocio'												, ; //X3_DESCSPA
		'Business Unit Code'													, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ0'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'HQ0_CDEMPR'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód Empresa'															, ; //X3_TITULO
		'Cód Empresa'															, ; //X3_TITSPA
		'Company Code'															, ; //X3_TITENG
		'Código Empresa'														, ; //X3_DESCRIC
		'Código Empresa'														, ; //X3_DESCSPA
		'Company Code'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ0'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'HQ0_FILIAL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		nTamFil																	, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Filial'																, ; //X3_TITULO
		'Sucursal'																, ; //X3_TITSPA
		'Branch'																, ; //X3_TITENG
		'Filial'																, ; //X3_DESCRIC
		'Sucursal'																, ; //X3_DESCSPA
		'Branch'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		'033'																	, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ0'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'HQ0_SECAO'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Seção'																	, ; //X3_TITULO
		'Seccion'																, ; //X3_TITSPA
		'Section'																, ; //X3_TITENG
		'Seção'																	, ; //X3_DESCRIC
		'Seccion'																, ; //X3_DESCSPA
		'Section'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ0'																	, ; //X3_ARQUIVO
		'08'																	, ; //X3_ORDEM
		'HQ0_CODIGO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		35																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód Seção'																, ; //X3_TITULO
		'Cód Seccion'															, ; //X3_TITSPA
		'Section Code'															, ; //X3_TITENG
		'Código Seção'															, ; //X3_DESCRIC
		'Código Seccion'														, ; //X3_DESCSPA
		'Section Code'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ0'																	, ; //X3_ARQUIVO
		'09'																	, ; //X3_ORDEM
		'HQ0_DESC'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		60																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Desc Seção'															, ; //X3_TITULO
		'Desc Seccion'															, ; //X3_TITSPA
		'SectionDescr'															, ; //X3_TITENG
		'Descrição Seção'														, ; //X3_DESCRIC
		'Descrição Seccion'														, ; //X3_DESCSPA
		'Section Description'													, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	//
	// Tabela HQ1
	//
	aAdd( aSX3, { ;
		'HQ1'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'HQ1_ISTCIA'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Instancia'																, ; //X3_TITULO
		'Instancia'																, ; //X3_TITSPA
		'Instance'																, ; //X3_TITENG
		'Instancia'																, ; //X3_DESCRIC
		'Instancia'																, ; //X3_DESCSPA
		'Instance'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ1'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'HQ1_LINPRO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Linha Produt'															, ; //X3_TITULO
		'Linea Produc'															, ; //X3_TITSPA
		'ProductLine'															, ; //X3_TITENG
		'Linha de Produto'														, ; //X3_DESCRIC
		'Linea de Producto'														, ; //X3_DESCSPA
		'Product Line'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ1'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'HQ1_GRPEMP'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód Grp Empr'															, ; //X3_TITULO
		'Cod Grp Empr'															, ; //X3_TITSPA
		'CompGrpCode'															, ; //X3_TITENG
		'Código Grupo Empresa'													, ; //X3_DESCRIC
		'Codigo Grupo Empresa'													, ; //X3_DESCSPA
		'Company Group Code'													, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ1'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'HQ1_CDUNEG'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód Unid Neg'															, ; //X3_TITULO
		'Cód Unid Neg'															, ; //X3_TITSPA
		'BusUnitCode'															, ; //X3_TITENG
		'Código Unidade de Negócio'												, ; //X3_DESCRIC
		'Codigo Unidad de Negocio'												, ; //X3_DESCSPA
		'Business Unit Code'													, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ1'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'HQ1_CDEMPR'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód Empresa'															, ; //X3_TITULO
		'Cód Empresa'															, ; //X3_TITSPA
		'CompanyCode'															, ; //X3_TITENG
		'Código Empresa'														, ; //X3_DESCRIC
		'Código Empresa'														, ; //X3_DESCSPA
		'Company Code'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ1'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'HQ1_FILIAL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		nTamFil																	, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Filial'																, ; //X3_TITULO
		'Sucursal'																, ; //X3_TITSPA
		'Branch'																, ; //X3_TITENG
		'Filial'																, ; //X3_DESCRIC
		'Sucursal'																, ; //X3_DESCSPA
		'Branch'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		'033'																	, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ1'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'HQ1_UNORCA'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Unidade Orça'															, ; //X3_TITULO
		'Unidad Presu'															, ; //X3_TITSPA
		'Budget Unit'															, ; //X3_TITENG
		'Unidade Orçamentária'													, ; //X3_DESCRIC
		'Unidad Presupuesto'													, ; //X3_DESCSPA
		'Budget Unit'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ1'																	, ; //X3_ARQUIVO
		'08'																	, ; //X3_ORDEM
		'HQ1_CODIGO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód Unid Orç'															, ; //X3_TITULO
		'Cod Unid Pre'															, ; //X3_TITSPA
		'BdgtUnitCode'															, ; //X3_TITENG
		'Cód Unidade Orçamentária'												, ; //X3_DESCRIC
		'Cod Unidad Presupuesto'												, ; //X3_DESCSPA
		'Budget Unit Code'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ1'																	, ; //X3_ARQUIVO
		'09'																	, ; //X3_ORDEM
		'HQ1_DESC'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Des Uni Orça'															, ; //X3_TITULO
		'Des Uni Pres'															, ; //X3_TITSPA
		'BdgtUntDscrp'															, ; //X3_TITENG
		'Desc Unidade Orçamentária'												, ; //X3_DESCRIC
		'Desc Unidad Presupuesto'												, ; //X3_DESCSPA
		'Budget Unit Description'												, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	//
	// Tabela HQ2
	//
	aAdd( aSX3, { ;
		'HQ2'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'HQ2_LINPRO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Linha Produt'															, ; //X3_TITULO
		'Linea Produc'															, ; //X3_TITSPA
		'Product Line'															, ; //X3_TITENG
		'Linha de Produto'														, ; //X3_DESCRIC
		'Linea de Producto'														, ; //X3_DESCSPA
		'Product Line'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ2'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'HQ2_ISTCIA'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Instância'																, ; //X3_TITULO
		'Instancia'																, ; //X3_TITSPA
		'Instance'																, ; //X3_TITENG
		'Instância'																, ; //X3_DESCRIC
		'Instancia'																, ; //X3_DESCSPA
		'Instance'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ2'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'HQ2_EMPRES'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Empresa'																, ; //X3_TITULO
		'Empresa'																, ; //X3_TITSPA
		'Company'																, ; //X3_TITENG
		'Empresa'																, ; //X3_DESCRIC
		'Empresa'																, ; //X3_DESCSPA
		'Company'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ2'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'HQ2_FILIAL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		nTamFil																	, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Filial'																, ; //X3_TITULO
		'Sucursal'																, ; //X3_TITSPA
		'Branch'																, ; //X3_TITENG
		'Filial'																, ; //X3_DESCRIC
		'Sucursal'																, ; //X3_DESCSPA
		'Branch'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		'033'																	, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ2'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'HQ2_ESTABL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Estabelecime'															, ; //X3_TITULO
		'Establecimie'															, ; //X3_TITSPA
		'Shop'																	, ; //X3_TITENG
		'Estabelecimento'														, ; //X3_DESCRIC
		'Establecimiento'														, ; //X3_DESCSPA
		'Shop'																	, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ2'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'HQ2_CANALV'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Canal de Ven'															, ; //X3_TITULO
		'Canal de Ven'															, ; //X3_TITSPA
		'SalesChannel'															, ; //X3_TITENG
		'Canal de Venda'														, ; //X3_DESCRIC
		'Canal de Venta'														, ; //X3_DESCSPA
		'Sales Channel'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ2'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'HQ2_REGCOM'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Região Com'															, ; //X3_TITULO
		'Region Com'															, ; //X3_TITSPA
		'Trade Region'															, ; //X3_TITENG
		'Região Comercial'														, ; //X3_DESCRIC
		'RegionComercial'														, ; //X3_DESCSPA
		'Trade Region'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ2'																	, ; //X3_ARQUIVO
		'08'																	, ; //X3_ORDEM
		'HQ2_MICREG'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Microrregião'															, ; //X3_TITULO
		'Microrregion'															, ; //X3_TITSPA
		'Microregion'															, ; //X3_TITENG
		'Microrregião'															, ; //X3_DESCRIC
		'Microrregion'															, ; //X3_DESCSPA
		'Microregion'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ2'																	, ; //X3_ARQUIVO
		'09'																	, ; //X3_ORDEM
		'HQ2_TRANSP'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Transportado'															, ; //X3_TITULO
		'Transportado'															, ; //X3_TITSPA
		'Carrier'																, ; //X3_TITENG
		'Transportadora'														, ; //X3_DESCRIC
		'Transportadora'														, ; //X3_DESCSPA
		'Carrier'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ2'																	, ; //X3_ARQUIVO
		'10'																	, ; //X3_ORDEM
		'HQ2_REPRES'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Representant'															, ; //X3_TITULO
		'Representant'															, ; //X3_TITSPA
		'Rep'																	, ; //X3_TITENG
		'Representante'															, ; //X3_DESCRIC
		'Representante'															, ; //X3_DESCSPA
		'Representative'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ2'																	, ; //X3_ARQUIVO
		'11'																	, ; //X3_ORDEM
		'HQ2_NATOPR'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Natureza Ope'															, ; //X3_TITULO
		'Modalidad Op'															, ; //X3_TITSPA
		'OpertnNature'															, ; //X3_TITENG
		'Natureza de Operação'													, ; //X3_DESCRIC
		'Modalidad de Operacion'												, ; //X3_DESCSPA
		'Nature of Operation'													, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ2'																	, ; //X3_ARQUIVO
		'12'																	, ; //X3_ORDEM
		'HQ2_CFOP'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'CFOP'																	, ; //X3_TITULO
		'CFOP'																	, ; //X3_TITSPA
		'CFOP'																	, ; //X3_TITENG
		'CFOP'																	, ; //X3_DESCRIC
		'CFOP'																	, ; //X3_DESCSPA
		'CFOP'																	, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ2'																	, ; //X3_ARQUIVO
		'13'																	, ; //X3_ORDEM
		'HQ2_ITEM'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Item'																	, ; //X3_TITULO
		'Item'																	, ; //X3_TITSPA
		'Item'																	, ; //X3_TITENG
		'Item'																	, ; //X3_DESCRIC
		'Item'																	, ; //X3_DESCSPA
		'Item'																	, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ2'																	, ; //X3_ARQUIVO
		'14'																	, ; //X3_ORDEM
		'HQ2_FAMCOM'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Familia Come'															, ; //X3_TITULO
		'Familia Come'															, ; //X3_TITSPA
		'Trade Family'															, ; //X3_TITENG
		'Familia Comercial'														, ; //X3_DESCRIC
		'Familia Comercial'														, ; //X3_DESCSPA
		'Trade Family'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ2'																	, ; //X3_ARQUIVO
		'15'																	, ; //X3_ORDEM
		'HQ2_FAMMAT'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Familia Mate'															, ; //X3_TITULO
		'Familia Mate'															, ; //X3_TITSPA
		'Material Fam'															, ; //X3_TITENG
		'Familia Material'														, ; //X3_DESCRIC
		'Familia Material'														, ; //X3_DESCSPA
		'Material Family'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ2'																	, ; //X3_ARQUIVO
		'16'																	, ; //X3_ORDEM
		'HQ2_GRPEST'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Grupo Estoqu'															, ; //X3_TITULO
		'Grupo Stock'															, ; //X3_TITSPA
		'InventrGroup'															, ; //X3_TITENG
		'Grupo de Estoque'														, ; //X3_DESCRIC
		'Grupo de Stock'														, ; //X3_DESCSPA
		'Group of Inventory'													, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ2'																	, ; //X3_ARQUIVO
		'17'																	, ; //X3_ORDEM
		'HQ2_PRDUTO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Produto Come'															, ; //X3_TITULO
		'Producto Com'															, ; //X3_TITSPA
		'Trade Prodct'															, ; //X3_TITENG
		'Produto Comercial'														, ; //X3_DESCRIC
		'Producto Comercial'													, ; //X3_DESCSPA
		'Trade Product'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ2'																	, ; //X3_ARQUIVO
		'18'																	, ; //X3_ORDEM
		'HQ2_REFER'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Referência'															, ; //X3_TITULO
		'Referencia'															, ; //X3_TITSPA
		'Reference'																, ; //X3_TITENG
		'Referência'															, ; //X3_DESCRIC
		'Referencia'															, ; //X3_DESCSPA
		'Reference'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ2'																	, ; //X3_ARQUIVO
		'19'																	, ; //X3_ORDEM
		'HQ2_CONDPG'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cond Pagamnt'															, ; //X3_TITULO
		'Cond Pago'																, ; //X3_TITSPA
		'Payment Term'															, ; //X3_TITENG
		'Condição de Pagamento'													, ; //X3_DESCRIC
		'Condicion de Pago'														, ; //X3_DESCSPA
		'Payment Term'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ2'																	, ; //X3_ARQUIVO
		'20'																	, ; //X3_ORDEM
		'HQ2_SEQINF'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Seq Item Not'															, ; //X3_TITULO
		'Sec Item Fac'															, ; //X3_TITSPA
		'Item Seq Inv'															, ; //X3_TITENG
		'Sequência do Item na Nota'												, ; //X3_DESCRIC
		'Secuencia de Item en Fact'												, ; //X3_DESCSPA
		'Item Sequence in Invoice'												, ; //X3_DESCENG
		''      																, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ2'																	, ; //X3_ARQUIVO
		'21'																	, ; //X3_ORDEM
		'HQ2_GRPCLI'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Grupo Client'															, ; //X3_TITULO
		'Grupo Client'															, ; //X3_TITSPA
		'CustomrGroup'															, ; //X3_TITENG
		'Grupo de Cliente'														, ; //X3_DESCRIC
		'Grupo de Cliente'														, ; //X3_DESCSPA
		'Group of Customer'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ2'																	, ; //X3_ARQUIVO
		'22'																	, ; //X3_ORDEM
		'HQ2_CLIENT'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cliente'																, ; //X3_TITULO
		'Cliente'																, ; //X3_TITSPA
		'Customer'																, ; //X3_TITENG
		'Cliente'																, ; //X3_DESCRIC
		'Cliente'																, ; //X3_DESCSPA
		'Customer'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ2'																	, ; //X3_ARQUIVO
		'23'																	, ; //X3_ORDEM
		'HQ2_REGIAO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Região'																, ; //X3_TITULO
		'Region'																, ; //X3_TITSPA
		'Region'																, ; //X3_TITENG
		'Região'																, ; //X3_DESCRIC
		'Region'																, ; //X3_DESCSPA
		'Region'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ2'																	, ; //X3_ARQUIVO
		'24'																	, ; //X3_ORDEM
		'HQ2_MOEDA'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Moeda'																	, ; //X3_TITULO
		'Moneda'																, ; //X3_TITSPA
		'Currency'																, ; //X3_TITENG
		'Moeda'																	, ; //X3_DESCRIC
		'Moneda'																, ; //X3_DESCSPA
		'Currency'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ2'																	, ; //X3_ARQUIVO
		'25'																	, ; //X3_ORDEM
		'HQ2_UNDNEG'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Unid Negocio'															, ; //X3_TITULO
		'Unid Negocio'															, ; //X3_TITSPA
		'BusinessUnit'															, ; //X3_TITENG
		'Unidade de Negócio'													, ; //X3_DESCRIC
		'Unidad de Negocio'														, ; //X3_DESCSPA
		'Business Unit'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ2'																	, ; //X3_ARQUIVO
		'26'																	, ; //X3_ORDEM
		'HQ2_SERNF'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Série da NF'															, ; //X3_TITULO
		'Serie Factur'															, ; //X3_TITSPA
		'FI Series'																, ; //X3_TITENG
		'Série da Nota Fiscal'													, ; //X3_DESCRIC
		'Serie de la Factura'													, ; //X3_DESCSPA
		'Series of Fiscal Invoice'												, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ2'																	, ; //X3_ARQUIVO
		'27'																	, ; //X3_ORDEM
		'HQ2_NUMNF'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		35																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Núm da NF'																, ; //X3_TITULO
		'Num Factura'															, ; //X3_TITSPA
		'FI Number'																, ; //X3_TITENG
		'Número da Nota Fiscal'													, ; //X3_DESCRIC
		'Numero de la Factura'													, ; //X3_DESCSPA
		'Fiscal Invoice Number'													, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ2'																	, ; //X3_ARQUIVO
		'28'																	, ; //X3_ORDEM
		'HQ2_NPREXP'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		20																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Núm Proc Exp'															, ; //X3_TITULO
		'Num Proc Exp'															, ; //X3_TITSPA
		'ExpProcess #'															, ; //X3_TITENG
		'Número Processo Exportaçã'												, ; //X3_DESCRIC
		'Num Proceso Exportacion'												, ; //X3_DESCSPA
		'Export Process Number'													, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ2'																	, ; //X3_ARQUIVO
		'29'																	, ; //X3_ORDEM
		'HQ2_FORNTI'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Transp Inter'															, ; //X3_TITULO
		'Transp Inter'															, ; //X3_TITSPA
		'IntrntlTrnsp'															, ; //X3_TITENG
		'Transporta  Internacional'												, ; //X3_DESCRIC
		'Transporta  Internacional'												, ; //X3_DESCSPA
		'International Transport'												, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ2'																	, ; //X3_ARQUIVO
		'30'																	, ; //X3_ORDEM
		'HQ2_FORNAC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Agente Carga'															, ; //X3_TITULO
		'Agente Carga'															, ; //X3_TITSPA
		'Load Agent'															, ; //X3_TITENG
		'Agente Carga'															, ; //X3_DESCRIC
		'Agente Carga'															, ; //X3_DESCSPA
		'Load Agent'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ2'																	, ; //X3_ARQUIVO
		'31'																	, ; //X3_ORDEM
		'HQ2_FORNDP'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Despachante'															, ; //X3_TITULO
		'Tramitador'															, ; //X3_TITSPA
		'FrwdngAgent'															, ; //X3_TITENG
		'Despachante'															, ; //X3_DESCRIC
		'Tramitador'															, ; //X3_DESCSPA
		'Forwarding Agent'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ2'																	, ; //X3_ARQUIVO
		'32'																	, ; //X3_ORDEM
		'HQ2_FORNSG'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Seguradora'															, ; //X3_TITULO
		'Aseguradora'															, ; //X3_TITSPA
		'InsurnceComp'															, ; //X3_TITENG
		'Seguradora'															, ; //X3_DESCRIC
		'Aseguradora'															, ; //X3_DESCSPA
		'Insurance Company'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ2'																	, ; //X3_ARQUIVO
		'33'																	, ; //X3_ORDEM
		'HQ2_SITEXP'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Situação Exp'															, ; //X3_TITULO
		'Situacion Ex'															, ; //X3_TITSPA
		'ExportStatus'															, ; //X3_TITENG
		'Situação Exportação'													, ; //X3_DESCRIC
		'Situacion Exportacion'													, ; //X3_DESCSPA
		'Export Status'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ2'																	, ; //X3_ARQUIVO
		'34'																	, ; //X3_ORDEM
		'HQ2_VIATRA'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Via Transpor'															, ; //X3_TITULO
		'Via Transpor'															, ; //X3_TITSPA
		'ViaTransport'															, ; //X3_TITENG
		'Via Transporte'														, ; //X3_DESCRIC
		'Via Transporte'														, ; //X3_DESCSPA
		'Via Transport'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ2'																	, ; //X3_ARQUIVO
		'35'																	, ; //X3_ORDEM
		'HQ2_PEDIDO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		12																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Núm Ped Vend'															, ; //X3_TITULO
		'Num Ped Vent'															, ; //X3_TITSPA
		'SalesOrder #'															, ; //X3_TITENG
		'Número do Pedido de Venda'												, ; //X3_DESCRIC
		'Numero de Pedido de Venta'												, ; //X3_DESCSPA
		'Number of Sales Order'													, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ2'																	, ; //X3_ARQUIVO
		'36'																	, ; //X3_ORDEM
		'HQ2_INCOTR'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Incoterm'																, ; //X3_TITULO
		'Incoterm'																, ; //X3_TITSPA
		'Incoterm'																, ; //X3_TITENG
		'Incoterm'																, ; //X3_DESCRIC
		'Incoterm'																, ; //X3_DESCSPA
		'Incoterm'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ2'																	, ; //X3_ARQUIVO
		'37'																	, ; //X3_ORDEM
		'HQ2_NATEXP'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Natu Exporta'															, ; //X3_TITULO
		'Mod. Exporta'															, ; //X3_TITSPA
		'ExportNature'															, ; //X3_TITENG
		'Natureza Exportação'													, ; //X3_DESCRIC
		'Modalidad Exportacion'													, ; //X3_DESCSPA
		'Nature of Export'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ2'																	, ; //X3_ARQUIVO
		'38'																	, ; //X3_ORDEM
		'HQ2_SEQIPE'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Seq Item Ped'															, ; //X3_TITULO
		'Sec Item Ped'															, ; //X3_TITSPA
		'Ord Item Seq'															, ; //X3_TITENG
		'Sequência Item no Pedido'												, ; //X3_DESCRIC
		'Secuencia Item en Pedido'												, ; //X3_DESCSPA
		'Item Sequence in Order'												, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ2'																	, ; //X3_ARQUIVO
		'39'																	, ; //X3_ORDEM
		'HQ2_ITINER'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Itinerário'															, ; //X3_TITULO
		'Itinerario'															, ; //X3_TITSPA
		'Route'																	, ; //X3_TITENG
		'Itinerário'															, ; //X3_DESCRIC
		'Itinerario'															, ; //X3_DESCSPA
		'Route'																	, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ2'																	, ; //X3_ARQUIVO
		'40'																	, ; //X3_ORDEM
		'HQ2_DATA'																, ; //X3_CAMPO
		'D'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Data Emis NF'															, ; //X3_TITULO
		'Fch Emis Fac'															, ; //X3_TITSPA
		'FI IssueDate'															, ; //X3_TITENG
		'Data de Emissão da Nota'												, ; //X3_DESCRIC
		'Fecha de Emision Factura'												, ; //X3_DESCSPA
		'Invoice Issue Date'													, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ2'																	, ; //X3_ARQUIVO
		'41'																	, ; //X3_ORDEM
		'HQ2_DTEXPP'															, ; //X3_CAMPO
		'D'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Dt Impl Expo'															, ; //X3_TITULO
		'Fc Impl Expo'															, ; //X3_TITSPA
		'Exp Impl Dt'															, ; //X3_TITENG
		'Data Implantação Exportaç'												, ; //X3_DESCRIC
		'Fecha Implantacion Expor'												, ; //X3_DESCSPA
		'Exp Implementation Date'												, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ2'																	, ; //X3_ARQUIVO
		'42'																	, ; //X3_ORDEM
		'HQ2_DTEMBA'															, ; //X3_CAMPO
		'D'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Data Embarqu'															, ; //X3_TITULO
		'Fch Embarque'															, ; //X3_TITSPA
		'ShipmentDate'															, ; //X3_TITENG
		'Data de Embarque'														, ; //X3_DESCRIC
		'Fecha de Embarque'														, ; //X3_DESCSPA
		'Date of Shipment'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ2'																	, ; //X3_ARQUIVO
		'43'																	, ; //X3_ORDEM
		'HQ2_QTPESL'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Peso Líquido'															, ; //X3_TITULO
		'Peso Neto'																, ; //X3_TITSPA
		'Net Weight'															, ; //X3_TITENG
		'Peso Líquido'															, ; //X3_DESCRIC
		'Peso Neto'																, ; //X3_DESCSPA
		'Net Weight'															, ; //X3_DESCENG
		'@E 99,999,999,999.9999'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ2'																	, ; //X3_ARQUIVO
		'44'																	, ; //X3_ORDEM
		'HQ2_QTPESB'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Peso Bruto'															, ; //X3_TITULO
		'Peso Bruto'															, ; //X3_TITSPA
		'Gross Weight'															, ; //X3_TITENG
		'Peso Bruto'															, ; //X3_DESCRIC
		'Peso Bruto'															, ; //X3_DESCSPA
		'Gross Weight'															, ; //X3_DESCENG
		'@E 99,999,999,999.9999'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ2'																	, ; //X3_ARQUIVO
		'45'																	, ; //X3_ORDEM
		'HQ2_VLULIQ'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Uni Líqui'															, ; //X3_TITULO
		'Vl Uni Neto'															, ; //X3_TITSPA
		'Net Unit Vl'															, ; //X3_TITENG
		'Vl Unitário Líquido'													, ; //X3_DESCRIC
		'Valor Unitario Neto'													, ; //X3_DESCSPA
		'Net Unit Value'														, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ2'																	, ; //X3_ARQUIVO
		'46'																	, ; //X3_ORDEM
		'HQ2_VLUORI'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Unit Orig'															, ; //X3_TITULO
		'Vl Unit Orig'															, ; //X3_TITSPA
		'VI Orig Unit'															, ; //X3_TITENG
		'Vl Unitário Original'													, ; //X3_DESCRIC
		'Vl Unitario Original'													, ; //X3_DESCSPA
		'Vl Original Unit'														, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ2'																	, ; //X3_ARQUIVO
		'47'																	, ; //X3_ORDEM
		'HQ2_QFATIT'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Qtde Fat Itm'															, ; //X3_TITULO
		'Ctd Fact Ite'															, ; //X3_TITSPA
		'ItemInvcdQty'															, ; //X3_TITENG
		'Qtde Faturada Item'													, ; //X3_DESCRIC
		'Ctd Facturada Item'													, ; //X3_DESCSPA
		'Item Invoiced Quantity'												, ; //X3_DESCENG
		'@E 99,999,999,999.9999'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ2'																	, ; //X3_ARQUIVO
		'48'																	, ; //X3_ORDEM
		'HQ2_VLTOTP'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Total Pro'															, ; //X3_TITULO
		'Vl Total Pro'															, ; //X3_TITSPA
		'VI Proc Amt'															, ; //X3_TITENG
		'Vl Total do Processo'													, ; //X3_DESCRIC
		'Vl Total del Proceso'													, ; //X3_DESCSPA
		'Vl Process Amount'														, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ2'																	, ; //X3_ARQUIVO
		'49'																	, ; //X3_ORDEM
		'HQ2_VDESEX'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Desc Expo'															, ; //X3_TITULO
		'Vl Desc Expo'															, ; //X3_TITSPA
		'VI Exp Disc'															, ; //X3_TITENG
		'Vl Desconto Exportação'												, ; //X3_DESCRIC
		'Vl Descuento Exportacion'												, ; //X3_DESCSPA
		'Vl Export Discount'													, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ2'																	, ; //X3_ARQUIVO
		'50'																	, ; //X3_ORDEM
		'HQ2_VDESPD'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Despe Dir'															, ; //X3_TITULO
		'Vl Gasto Dir'															, ; //X3_TITSPA
		'VI Dir Expn'															, ; //X3_TITENG
		'Vl Despesa Direta'														, ; //X3_DESCRIC
		'Vl Gasto Directo'														, ; //X3_DESCSPA
		'VI Direct Expense'														, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ2'																	, ; //X3_ARQUIVO
		'51'																	, ; //X3_ORDEM
		'HQ2_VDESPI'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Despe Ind'															, ; //X3_TITULO
		'Vl Gasto Ind'															, ; //X3_TITSPA
		'VI IndirExpn'															, ; //X3_TITENG
		'Vl Despesa Indireta'													, ; //X3_DESCRIC
		'Vl Gasto Indirecto'													, ; //X3_DESCSPA
		'VI Indirect Expense'													, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ2'																	, ; //X3_ARQUIVO
		'52'																	, ; //X3_ORDEM
		'HQ2_VLLIQP'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Líq Proce'															, ; //X3_TITULO
		'Vl Net Proce'															, ; //X3_TITSPA
		'VI Proc Net'															, ; //X3_TITENG
		'Vl Líquido do Processo'												, ; //X3_DESCRIC
		'Valor Neto del Proceso'												, ; //X3_DESCSPA
		'VI Process Net'														, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ2'																	, ; //X3_ARQUIVO
		'53'																	, ; //X3_ORDEM
		'HQ2_VDSEXT'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Despe Ext'															, ; //X3_TITULO
		'Vl Gasto Ext'															, ; //X3_TITSPA
		'VI Ext Expn'															, ; //X3_TITENG
		'Vl Despesa Extra'														, ; //X3_DESCRIC
		'Vl Gasto Extra'														, ; //X3_DESCSPA
		'Vl Extra Expenses'														, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	//
	// Tabela HQ3
	//
	aAdd( aSX3, { ;
		'HQ3'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'HQ3_LINPRO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Linha Produt'															, ; //X3_TITULO
		'Linea Produc'															, ; //X3_TITSPA
		'Product Line'															, ; //X3_TITENG
		'Linha de Produto'														, ; //X3_DESCRIC
		'Linea de Producto'														, ; //X3_DESCSPA
		'Product Line'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ3'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'HQ3_ISTCIA'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Instância'																, ; //X3_TITULO
		'Instancia'																, ; //X3_TITSPA
		'Instance'																, ; //X3_TITENG
		'Instância'																, ; //X3_DESCRIC
		'Instancia'																, ; //X3_DESCSPA
		'Instance'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ3'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'HQ3_EMPRES'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Empresa'																, ; //X3_TITULO
		'Empresa'																, ; //X3_TITSPA
		'Company'																, ; //X3_TITENG
		'Empresa'																, ; //X3_DESCRIC
		'Empresa'																, ; //X3_DESCSPA
		'Company'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ3'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'HQ3_FILIAL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		nTamFil																	, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Filial'																, ; //X3_TITULO
		'Sucursal'																, ; //X3_TITSPA
		'Branch'																, ; //X3_TITENG
		'Filial'																, ; //X3_DESCRIC
		'Sucursal'																, ; //X3_DESCSPA
		'Branch'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		'033'																	, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ3'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'HQ3_ESTABL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Estabelecime'															, ; //X3_TITULO
		'Establecimie'															, ; //X3_TITSPA
		'Shop'																	, ; //X3_TITENG
		'Estabelecimento'														, ; //X3_DESCRIC
		'Establecimiento'														, ; //X3_DESCSPA
		'Shop'																	, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ3'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'HQ3_GRPCLI'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Grupo Client'															, ; //X3_TITULO
		'Grupo Client'															, ; //X3_TITSPA
		'CustmrGroup'															, ; //X3_TITENG
		'Grupo de Cliente'														, ; //X3_DESCRIC
		'Grupo de Cliente'														, ; //X3_DESCSPA
		'Customer Group'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ3'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'HQ3_CLIENT'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cliente'																, ; //X3_TITULO
		'Cliente'																, ; //X3_TITSPA
		'Customer'																, ; //X3_TITENG
		'Cliente'																, ; //X3_DESCRIC
		'Cliente'																, ; //X3_DESCSPA
		'Customer'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ3'																	, ; //X3_ARQUIVO
		'08'																	, ; //X3_ORDEM
		'HQ3_REGIAO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Região'																, ; //X3_TITULO
		'Region'																, ; //X3_TITSPA
		'Region'																, ; //X3_TITENG
		'Região'																, ; //X3_DESCRIC
		'Region'																, ; //X3_DESCSPA
		'Region'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ3'																	, ; //X3_ARQUIVO
		'09'																	, ; //X3_ORDEM
		'HQ3_MOEDA'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Moeda'																	, ; //X3_TITULO
		'Moneda'																, ; //X3_TITSPA
		'Currency'																, ; //X3_TITENG
		'Moeda'																	, ; //X3_DESCRIC
		'Moneda'																, ; //X3_DESCSPA
		'Currency'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ3'																	, ; //X3_ARQUIVO
		'10'																	, ; //X3_ORDEM
		'HQ3_NPREXP'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		20																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Núm Proc Exp'															, ; //X3_TITULO
		'Num Proc Exp'															, ; //X3_TITSPA
		'ExpProcess#'															, ; //X3_TITENG
		'Número Processo Exportaçã'												, ; //X3_DESCRIC
		'Num.  Proceso Exportacion'												, ; //X3_DESCSPA
		'Export Process Number'													, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ3'																	, ; //X3_ARQUIVO
		'11'																	, ; //X3_ORDEM
		'HQ3_SITEXP'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Situação Exp'															, ; //X3_TITULO
		'Situac Expor'															, ; //X3_TITSPA
		'ExprtSituatn'															, ; //X3_TITENG
		'Situação Exportação'													, ; //X3_DESCRIC
		'Situacion Exportacion'													, ; //X3_DESCSPA
		'Export Situation'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ3'																	, ; //X3_ARQUIVO
		'12'																	, ; //X3_ORDEM
		'HQ3_FORNTI'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Transp Inter'															, ; //X3_TITULO
		'Transp Inter'															, ; //X3_TITSPA
		'InterCarrier'															, ; //X3_TITENG
		'Transportadora Internac'												, ; //X3_DESCRIC
		'Transportadora Internac'												, ; //X3_DESCSPA
		'International Carrier'													, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ3'																	, ; //X3_ARQUIVO
		'13'																	, ; //X3_ORDEM
		'HQ3_FORNAC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Agente Carga'															, ; //X3_TITULO
		'Agente Carga'															, ; //X3_TITSPA
		'Load Agent'															, ; //X3_TITENG
		'Agente Carga'															, ; //X3_DESCRIC
		'Agente Carga'															, ; //X3_DESCSPA
		'Load Agent'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ3'																	, ; //X3_ARQUIVO
		'14'																	, ; //X3_ORDEM
		'HQ3_FORNDP'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Despachante'															, ; //X3_TITULO
		'Tramitador'															, ; //X3_TITSPA
		'ForwrdngAgnt'															, ; //X3_TITENG
		'Despachante'															, ; //X3_DESCRIC
		'Tramitador'															, ; //X3_DESCSPA
		'Forwarding Agent'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ3'																	, ; //X3_ARQUIVO
		'15'																	, ; //X3_ORDEM
		'HQ3_FORNSG'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Seguradora'															, ; //X3_TITULO
		'Aseguradora'															, ; //X3_TITSPA
		'Insurance Co'															, ; //X3_TITENG
		'Seguradora'															, ; //X3_DESCRIC
		'Aseguradora'															, ; //X3_DESCSPA
		'Insurance Company'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HQ3'																	, ; //X3_ARQUIVO
		'16'																	, ; //X3_ORDEM
		'HQ3_INCOTR'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Incoterm'																, ; //X3_TITULO
		'Incoterm'																, ; //X3_TITSPA
		'Incoterm'																, ; //X3_TITENG
		'Incoterm'																, ; //X3_DESCRIC
		'Incoterm'																, ; //X3_DESCSPA
		'Incoterm'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME

Return aSX3