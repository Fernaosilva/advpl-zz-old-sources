Function UPBIX327( nTamFil )
	Local aSX3 := {}
	
	//
	// Tabela HQV
	//
	aAdd( aSX3, { ;
		'HQV'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'HQV_LINPRO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Linha Produt'															, ; //X3_TITULO
		'Linea produc'															, ; //X3_TITSPA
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
		'HQV'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'HQV_ISTCIA'															, ; //X3_CAMPO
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
		'HQV'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'HQV_EMPRES'															, ; //X3_CAMPO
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
		'HQV'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'HQV_FILIAL'															, ; //X3_CAMPO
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
		'HQV'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'HQV_ESTABL'															, ; //X3_CAMPO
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
		'HQV'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'HQV_FXASAL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Faixa Salari'															, ; //X3_TITULO
		'Rango salar'															, ; //X3_TITSPA
		'Salary Range'															, ; //X3_TITENG
		'Faixa Salarial'														, ; //X3_DESCRIC
		'Rango salarial'														, ; //X3_DESCSPA
		'Salary Range'															, ; //X3_DESCENG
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
		'HQV'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'HQV_MOEDA'																, ; //X3_CAMPO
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
		'HQV'																	, ; //X3_ARQUIVO
		'08'																	, ; //X3_ORDEM
		'HQV_CATSAL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Categoria Sa'															, ; //X3_TITULO
		'Categoria Sa'															, ; //X3_TITSPA
		'SalaryCatgry'															, ; //X3_TITENG
		'Categoria Salarial'													, ; //X3_DESCRIC
		'Categoria Salarial'													, ; //X3_DESCSPA
		'Salary Category'														, ; //X3_DESCENG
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
		'HQV'																	, ; //X3_ARQUIVO
		'09'																	, ; //X3_ORDEM
		'HQV_LOCALI'															, ; //X3_CAMPO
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
		'HQV'																	, ; //X3_ARQUIVO
		'10'																	, ; //X3_ORDEM
		'HQV_SINDIC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Sindicato'																, ; //X3_TITULO
		'Sindicato'																, ; //X3_TITSPA
		'Labor Union'															, ; //X3_TITENG
		'Sindicato'																, ; //X3_DESCRIC
		'Sindicato'																, ; //X3_DESCSPA
		'Labor Union'															, ; //X3_DESCENG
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
		'HQV'																	, ; //X3_ARQUIVO
		'11'																	, ; //X3_ORDEM
		'HQV_TURNO'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Turno'																	, ; //X3_TITULO
		'Turno'																	, ; //X3_TITSPA
		'Shift'																	, ; //X3_TITENG
		'Turno'																	, ; //X3_DESCRIC
		'Turno'																	, ; //X3_DESCSPA
		'Shift'																	, ; //X3_DESCENG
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
		'HQV'																	, ; //X3_ARQUIVO
		'12'																	, ; //X3_ORDEM
		'HQV_TIPMOB'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Mão de Obra'															, ; //X3_TITULO
		'Mano de obra'															, ; //X3_TITSPA
		'Work Force'															, ; //X3_TITENG
		'Mão de Obra'															, ; //X3_DESCRIC
		'Mano de obra'															, ; //X3_DESCSPA
		'Work Force'															, ; //X3_DESCENG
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
		'HQV'																	, ; //X3_ARQUIVO
		'13'																	, ; //X3_ORDEM
		'HQV_COLABR'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Colaborador'															, ; //X3_TITULO
		'Colaborador'															, ; //X3_TITSPA
		'Collaborator'															, ; //X3_TITENG
		'Colaborador'															, ; //X3_DESCRIC
		'Colaborador'															, ; //X3_DESCSPA
		'Collaborator'															, ; //X3_DESCENG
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
		'HQV'																	, ; //X3_ARQUIVO
		'14'																	, ; //X3_ORDEM
		'HQV_PLCCST'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Plan Cen Cus'															, ; //X3_TITULO
		'Plan Cen Cos'															, ; //X3_TITSPA
		'CostCntrPlan'															, ; //X3_TITENG
		'Plano Centro Custo'													, ; //X3_DESCRIC
		'Plan Centro Costo'														, ; //X3_DESCSPA
		'Cost Center Plan'														, ; //X3_DESCENG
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
		'HQV'																	, ; //X3_ARQUIVO
		'15'																	, ; //X3_ORDEM
		'HQV_CCUSTO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Centro Custo'															, ; //X3_TITULO
		'Centro Costo'															, ; //X3_TITSPA
		'Cost Center'															, ; //X3_TITENG
		'Centro de Custo'														, ; //X3_DESCRIC
		'Centro de Costo'														, ; //X3_DESCSPA
		'Cost Center'															, ; //X3_DESCENG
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
		'HQV'																	, ; //X3_ARQUIVO
		'16'																	, ; //X3_ORDEM
		'HQV_PLOTAC'															, ; //X3_CAMPO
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
		'HQV'																	, ; //X3_ARQUIVO
		'17'																	, ; //X3_ORDEM
		'HQV_ULOTAC'															, ; //X3_CAMPO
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
	
	aAdd( aSX3, { ;
		'HQV'																	, ; //X3_ARQUIVO
		'18'																	, ; //X3_ORDEM
		'HQV_UNDNEG'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Unidade Nego'															, ; //X3_TITULO
		'Unidad Negoc'															, ; //X3_TITSPA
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
		'HQV'																	, ; //X3_ARQUIVO
		'19'																	, ; //X3_ORDEM
		'HQV_INSTIT'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Instituição'															, ; //X3_TITULO
		'Institucion'															, ; //X3_TITSPA
		'Institution'															, ; //X3_TITENG
		'Instituição'															, ; //X3_DESCRIC
		'Institucion'															, ; //X3_DESCSPA
		'Institution'															, ; //X3_DESCENG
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
		'HQV'																	, ; //X3_ARQUIVO
		'20'																	, ; //X3_ORDEM
		'HQV_INSTRU'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Instrutor'																, ; //X3_TITULO
		'Instructor'															, ; //X3_TITSPA
		'Instructor'															, ; //X3_TITENG
		'Instrutor'																, ; //X3_DESCRIC
		'Instructor'															, ; //X3_DESCSPA
		'Instructor'															, ; //X3_DESCENG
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
		'HQV'																	, ; //X3_ARQUIVO
		'21'																	, ; //X3_ORDEM
		'HQV_CURSO'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Curso'																	, ; //X3_TITULO
		'Curso'																	, ; //X3_TITSPA
		'Course'																, ; //X3_TITENG
		'Curso'																	, ; //X3_DESCRIC
		'Curso'																	, ; //X3_DESCSPA
		'Course'																, ; //X3_DESCENG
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
		'HQV'																	, ; //X3_ARQUIVO
		'22'																	, ; //X3_ORDEM
		'HQV_TIPCUR'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo Curso'															, ; //X3_TITULO
		'Tipo Curso'															, ; //X3_TITSPA
		'Course Type'															, ; //X3_TITENG
		'Tipo de Curso'															, ; //X3_DESCRIC
		'Tipo de Curso'															, ; //X3_DESCSPA
		'Type of Course'														, ; //X3_DESCENG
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
		'HQV'																	, ; //X3_ARQUIVO
		'23'																	, ; //X3_ORDEM
		'HQV_REGIAO'															, ; //X3_CAMPO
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
		'HQV'																	, ; //X3_ARQUIVO
		'24'																	, ; //X3_ORDEM
		'HQV_ESTCIV'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Estado Civil'															, ; //X3_TITULO
		'Estado Civil'															, ; //X3_TITSPA
		'MaritalState'															, ; //X3_TITENG
		'Estado Civil'															, ; //X3_DESCRIC
		'Estado Civil'															, ; //X3_DESCSPA
		'Marital State'															, ; //X3_DESCENG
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
		'HQV'																	, ; //X3_ARQUIVO
		'25'																	, ; //X3_ORDEM
		'HQV_FXAETA'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Faixa Etária'															, ; //X3_TITULO
		'Rango edad'															, ; //X3_TITSPA
		'Age Range'																, ; //X3_TITENG
		'Faixa Etária'															, ; //X3_DESCRIC
		'Rango de edad'															, ; //X3_DESCSPA
		'Age Range'																, ; //X3_DESCENG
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
		'HQV'																	, ; //X3_ARQUIVO
		'26'																	, ; //X3_ORDEM
		'HQV_GRAINS'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Grau Instruç'															, ; //X3_TITULO
		'Nivel escola'															, ; //X3_TITSPA
		'EducationLvl'															, ; //X3_TITENG
		'Grau de Instrução'														, ; //X3_DESCRIC
		'Nivel escolaridad'														, ; //X3_DESCSPA
		'Educational Level'														, ; //X3_DESCENG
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
		'HQV'																	, ; //X3_ARQUIVO
		'27'																	, ; //X3_ORDEM
		'HQV_NIVHIE'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Nível Hierar'															, ; //X3_TITULO
		'Nivel jerarq'															, ; //X3_TITSPA
		'HierarchyLvl'															, ; //X3_TITENG
		'Nível Hierarquico'														, ; //X3_DESCRIC
		'Nivel jerarquico'														, ; //X3_DESCSPA
		'Hierarchy Level'														, ; //X3_DESCENG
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
		'HQV'																	, ; //X3_ARQUIVO
		'28'																	, ; //X3_ORDEM
		'HQV_RELTRB'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Relação Trab'															, ; //X3_TITULO
		'Rel. Trabajo'															, ; //X3_TITSPA
		'WorkRelation'															, ; //X3_TITENG
		'Relação Trabalho'														, ; //X3_DESCRIC
		'Relacion trabajo'														, ; //X3_DESCSPA
		'Work Relation'															, ; //X3_DESCENG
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
		'HQV'																	, ; //X3_ARQUIVO
		'29'																	, ; //X3_ORDEM
		'HQV_TPCASA'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tempo Casa'															, ; //X3_TITULO
		'Antiguedad'															, ; //X3_TITSPA
		'Company Time'															, ; //X3_TITENG
		'Tempo Casa'															, ; //X3_DESCRIC
		'Antiguedad'															, ; //X3_DESCSPA
		'Time in Company'														, ; //X3_DESCENG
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
		'HQV'																	, ; //X3_ARQUIVO
		'30'																	, ; //X3_ORDEM
		'HQV_TPCARG'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tempo Cargo'															, ; //X3_TITULO
		'Tiempo cargo'															, ; //X3_TITSPA
		'PositionTime'															, ; //X3_TITENG
		'Tempo Cargo'															, ; //X3_DESCRIC
		'Tiempo Cargo'															, ; //X3_DESCSPA
		'Time in Position'														, ; //X3_DESCENG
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
		'HQV'																	, ; //X3_ARQUIVO
		'31'																	, ; //X3_ORDEM
		'HQV_CARGO'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cargo'																	, ; //X3_TITULO
		'Cargo'																	, ; //X3_TITSPA
		'Position'																, ; //X3_TITENG
		'Cargo'																	, ; //X3_DESCRIC
		'Cargo'																	, ; //X3_DESCSPA
		'Position'																, ; //X3_DESCENG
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
		'HQV'																	, ; //X3_ARQUIVO
		'32'																	, ; //X3_ORDEM
		'HQV_SECAO'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Seção'																	, ; //X3_TITULO
		'Seccion'																, ; //X3_TITSPA
		'Sector'																, ; //X3_TITENG
		'Seção'																	, ; //X3_DESCRIC
		'Seccion'																, ; //X3_DESCSPA
		'Sector'																, ; //X3_DESCENG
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
		'HQV'																	, ; //X3_ARQUIVO
		'33'																	, ; //X3_ORDEM
		'HQV_BOLSA'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Bolsa Estudo'															, ; //X3_TITULO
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
		'HQV'																	, ; //X3_ARQUIVO
		'34'																	, ; //X3_ORDEM
		'HQV_TIPCST'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo Custo T'															, ; //X3_TITULO
		'Tipo Costo T'															, ; //X3_TITSPA
		'TrngCostType'															, ; //X3_TITENG
		'Tipo Custo Treinamento'												, ; //X3_DESCRIC
		'Tipo Costo capacitacion'												, ; //X3_DESCSPA
		'Training Cost Type'													, ; //X3_DESCENG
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
		'HQV'																	, ; //X3_ARQUIVO
		'35'																	, ; //X3_ORDEM
		'HQV_MOTTRE'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Motivo Trein'															, ; //X3_TITULO
		'Motivo capac'															, ; //X3_TITSPA
		'Trnng Motive'															, ; //X3_TITENG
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
		'HQV'																	, ; //X3_ARQUIVO
		'36'																	, ; //X3_ORDEM
		'HQV_STTREI'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Trein Conclu'															, ; //X3_TITULO
		'Capac Conclu'															, ; //X3_TITSPA
		'Training Fin'															, ; //X3_TITENG
		'Treinamento Concluído'													, ; //X3_DESCRIC
		'Capacitacion concluida'												, ; //X3_DESCSPA
		'Training Finished'														, ; //X3_DESCENG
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
		'HQV'																	, ; //X3_ARQUIVO
		'37'																	, ; //X3_ORDEM
		'HQV_DATA'																, ; //X3_CAMPO
		'D'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Dt Rea Trein'															, ; //X3_TITULO
		'Fch Rea Capa'															, ; //X3_TITSPA
		'TrainingDate'															, ; //X3_TITENG
		'Data Realiz Treinamento'												, ; //X3_DESCRIC
		'Fecha realizacion capacit'												, ; //X3_DESCSPA
		'Date of Training'														, ; //X3_DESCENG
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
		'HQV'																	, ; //X3_ARQUIVO
		'38'																	, ; //X3_ORDEM
		'HQV_VTREIN'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Treinamen'															, ; //X3_TITULO
		'Vl  Capacita'															, ; //X3_TITSPA
		'Training VI'															, ; //X3_TITENG
		'Vl Treinamento'														, ; //X3_DESCRIC
		'Vl Capacitacion'														, ; //X3_DESCSPA
		'Training VI'															, ; //X3_DESCENG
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
	// Tabela HQX
	//
	aAdd( aSX3, { ;
		'HQX'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'HQX_ISTCIA'															, ; //X3_CAMPO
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
		'HQX'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'HQX_LINPRO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Linha Produt'															, ; //X3_TITULO
		'Linea produc'															, ; //X3_TITSPA
		'Product Line'															, ; //X3_TITENG
		'Linha de Produto'														, ; //X3_DESCRIC
		'Linea de producto'														, ; //X3_DESCSPA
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
		'HQX'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'HQX_GRPEMP'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód Grp Empr'															, ; //X3_TITULO
		'Cód Grp Empr'															, ; //X3_TITSPA
		'Comp Grp Cd'															, ; //X3_TITENG
		'Grupo de Empresa - Código'												, ; //X3_DESCRIC
		'Grupo de empresa - Codigo'												, ; //X3_DESCSPA
		'Company Group - Code'													, ; //X3_DESCENG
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
		'HQX'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'HQX_CDUNEG'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Unid Negocio'															, ; //X3_TITULO
		'Unid Negocio'															, ; //X3_TITSPA
		'Bus. Unit'																, ; //X3_TITENG
		'Unidade  Negócio - Código'												, ; //X3_DESCRIC
		'Unidad de Negócio - Códig'												, ; //X3_DESCSPA
		'Business Unit - Code'													, ; //X3_DESCENG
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
		'HQX'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'HQX_CDEMPR'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Código Empre'															, ; //X3_TITULO
		'Codigo Empre'															, ; //X3_TITSPA
		'Comp. Code'															, ; //X3_TITENG
		'Empresa - Código'														, ; //X3_DESCRIC
		'Empresa - Codigo'														, ; //X3_DESCSPA
		'Company - Code'														, ; //X3_DESCENG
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
		'HQX'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'HQX_FILIAL'															, ; //X3_CAMPO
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
		'HQX'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'HQX_TPODER'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo Pod Ter'															, ; //X3_TITULO
		'Tipo Pod Ter'															, ; //X3_TITSPA
		'TP Poss. Tp'															, ; //X3_TITENG
		'Tipo Poder Terceiro'													, ; //X3_DESCRIC
		'Tipo poder tercero'													, ; //X3_DESCSPA
		'T. Party Possesion Type'												, ; //X3_DESCENG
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
		'HQX'																	, ; //X3_ARQUIVO
		'08'																	, ; //X3_ORDEM
		'HQX_CODIGO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód Tp Pod T'															, ; //X3_TITULO
		'CoTp Pod T'															, ; //X3_TITSPA
		'TP Pos Tp Cd'															, ; //X3_TITENG
		'Código Tipo Poder Terceir'												, ; //X3_DESCRIC
		'Codigo tipo poder tercero'												, ; //X3_DESCSPA
		'T.Party Possession Tp Cd'												, ; //X3_DESCENG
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
		'HQX'																	, ; //X3_ARQUIVO
		'09'																	, ; //X3_ORDEM
		'HQX_DESC'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		20																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo Poder T'															, ; //X3_TITULO
		'Tipo Poder T'															, ; //X3_TITSPA
		'TP Poss. Tp'															, ; //X3_TITENG
		'Tipo Poder Terceiro'													, ; //X3_DESCRIC
		'Tipo poder tercero'													, ; //X3_DESCSPA
		'T. Party Possesion Type'												, ; //X3_DESCENG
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
	// Tabela HQZ
	//
	aAdd( aSX3, { ;
		'HQZ'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'HQZ_LINPRO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Linha Produt'															, ; //X3_TITULO
		'Línea Prod.'															, ; //X3_TITSPA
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
		'HQZ'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'HQZ_ISTCIA'															, ; //X3_CAMPO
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
		'HQZ'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'HQZ_EMPRES'															, ; //X3_CAMPO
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
		'HQZ'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'HQZ_FILIAL'															, ; //X3_CAMPO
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
		'HQZ'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'HQZ_ESTABL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Estabelecime'															, ; //X3_TITULO
		'Establecimie'															, ; //X3_TITSPA
		'Establishm.'															, ; //X3_TITENG
		'Estabelecimento'														, ; //X3_DESCRIC
		'Establecimiento'														, ; //X3_DESCSPA
		'Establishment'															, ; //X3_DESCENG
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
		'HQZ'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'HQZ_MOEDA'																, ; //X3_CAMPO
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
		'HQZ'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'HQZ_UNDNEG'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Unid Negócio'															, ; //X3_TITULO
		'Unid Negocio'															, ; //X3_TITSPA
		'Bus. Unit'																, ; //X3_TITENG
		'Unidade de Negócio'													, ; //X3_DESCRIC
		'Unidad de negocio'														, ; //X3_DESCSPA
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
		'HQZ'																	, ; //X3_ARQUIVO
		'08'																	, ; //X3_ORDEM
		'HQZ_DEPOSI'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Depósito'																, ; //X3_TITULO
		'Deposito'																, ; //X3_TITSPA
		'Warehouse'																, ; //X3_TITENG
		'Depósito'																, ; //X3_DESCRIC
		'Deposito'																, ; //X3_DESCSPA
		'Warehouse'																, ; //X3_DESCENG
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
		'HQZ'																	, ; //X3_ARQUIVO
		'09'																	, ; //X3_ORDEM
		'HQZ_TIPITM'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo Item'																, ; //X3_TITULO
		'Tipo Item'																, ; //X3_TITSPA
		'Item Type'																, ; //X3_TITENG
		'Tipo Item'																, ; //X3_DESCRIC
		'Tipo item'																, ; //X3_DESCSPA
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
		'HQZ'																	, ; //X3_ARQUIVO
		'10'																	, ; //X3_ORDEM
		'HQZ_ITEM'																, ; //X3_CAMPO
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
		'HQZ'																	, ; //X3_ARQUIVO
		'11'																	, ; //X3_ORDEM
		'HQZ_GRPEST'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Grupo Estoqu'															, ; //X3_TITULO
		'Grupo Stock'															, ; //X3_TITSPA
		'Stock Grp'																, ; //X3_TITENG
		'Grupo de Estoque'														, ; //X3_DESCRIC
		'Grupo de stock'														, ; //X3_DESCSPA
		'Stock Group'															, ; //X3_DESCENG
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
		'HQZ'																	, ; //X3_ARQUIVO
		'12'																	, ; //X3_ORDEM
		'HQZ_FAMCOM'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Familia Come'															, ; //X3_TITULO
		'Familia Come'															, ; //X3_TITSPA
		'Bus. Family'															, ; //X3_TITENG
		'Familia Comercial'														, ; //X3_DESCRIC
		'Familia comercial'														, ; //X3_DESCSPA
		'Business Family'														, ; //X3_DESCENG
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
		'HQZ'																	, ; //X3_ARQUIVO
		'13'																	, ; //X3_ORDEM
		'HQZ_FAMMAT'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Familia Mate'															, ; //X3_TITULO
		'Familia Mate'															, ; //X3_TITSPA
		'Mat. Family'															, ; //X3_TITENG
		'Familia Material'														, ; //X3_DESCRIC
		'Familia material'														, ; //X3_DESCSPA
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
		'HQZ'																	, ; //X3_ARQUIVO
		'14'																	, ; //X3_ORDEM
		'HQZ_TPODER'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo Poder T'															, ; //X3_TITULO
		'Tipo Poder T'															, ; //X3_TITSPA
		'TP Poss. Tp'															, ; //X3_TITENG
		'Tipo Poder Terceiro'													, ; //X3_DESCRIC
		'Tipo poder tercero'													, ; //X3_DESCSPA
		'T. Party Possesion Type'												, ; //X3_DESCENG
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
		'HQZ'																	, ; //X3_ARQUIVO
		'15'																	, ; //X3_ORDEM
		'HQZ_GRPCLI'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Grupo Client'															, ; //X3_TITULO
		'Grupo Client'															, ; //X3_TITSPA
		'Cust. Group'															, ; //X3_TITENG
		'Grupo de Cliente'														, ; //X3_DESCRIC
		'Grupo de cliente'														, ; //X3_DESCSPA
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
		'HQZ'																	, ; //X3_ARQUIVO
		'16'																	, ; //X3_ORDEM
		'HQZ_CLIENT'															, ; //X3_CAMPO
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
		'HQZ'																	, ; //X3_ARQUIVO
		'17'																	, ; //X3_ORDEM
		'HQZ_GRPFOR'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Grupo Fornce'															, ; //X3_TITULO
		'Grupo Provee'															, ; //X3_TITSPA
		'Sup. Group'															, ; //X3_TITENG
		'Grupo de Fornecedor'													, ; //X3_DESCRIC
		'Grupo de proveedor'													, ; //X3_DESCSPA
		'Supplier Group'														, ; //X3_DESCENG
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
		'HQZ'																	, ; //X3_ARQUIVO
		'18'																	, ; //X3_ORDEM
		'HQZ_FORNEC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Fornecedor'															, ; //X3_TITULO
		'Proveedor'																, ; //X3_TITSPA
		'Supplier'																, ; //X3_TITENG
		'Fornecedor'															, ; //X3_DESCRIC
		'Proveedor'																, ; //X3_DESCSPA
		'Supplier'																, ; //X3_DESCENG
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
		'HQZ'																	, ; //X3_ARQUIVO
		'19'																	, ; //X3_ORDEM
		'HQZ_TIPMOV'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo Movimen'															, ; //X3_TITULO
		'Tipo Movimie'															, ; //X3_TITSPA
		'Trans. Type'															, ; //X3_TITENG
		'Tipo Movimento'														, ; //X3_DESCRIC
		'Tipo movimiento'														, ; //X3_DESCSPA
		'Transaction Type'														, ; //X3_DESCENG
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
		'HQZ'																	, ; //X3_ARQUIVO
		'20'																	, ; //X3_ORDEM
		'HQZ_NUMDOC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Número Docum'															, ; //X3_TITULO
		'Numero Docum'															, ; //X3_TITSPA
		'Doc. Number'															, ; //X3_TITENG
		'Número do Documento'													, ; //X3_DESCRIC
		'Numero del documento'													, ; //X3_DESCSPA
		'Document Number'														, ; //X3_DESCENG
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
		'HQZ'																	, ; //X3_ARQUIVO
		'21'																	, ; //X3_ORDEM
		'HQZ_SERDOC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Série do Doc'															, ; //X3_TITULO
		'Serie de Doc'															, ; //X3_TITSPA
		'Doc. Series'															, ; //X3_TITENG
		'Série do Documento'													, ; //X3_DESCRIC
		'Serie del documento'													, ; //X3_DESCSPA
		'Document Series'														, ; //X3_DESCENG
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
		'HQZ'																	, ; //X3_ARQUIVO
		'22'																	, ; //X3_ORDEM
		'HQZ_DATA'																, ; //X3_CAMPO
		'D'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Dta Mov Esto'															, ; //X3_TITULO
		'Fcha Mov Sto'															, ; //X3_TITSPA
		'Sto Mov Date'															, ; //X3_TITENG
		'Data Movimento Estoque'												, ; //X3_DESCRIC
		'Fecha movimiento stock'												, ; //X3_DESCSPA
		'Stock Movement Date'													, ; //X3_DESCENG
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
		'HQZ'																	, ; //X3_ARQUIVO
		'23'																	, ; //X3_ORDEM
		'HQZ_QTPODE'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Qtde Poder'															, ; //X3_TITULO
		'Cantd. Poder'															, ; //X3_TITSPA
		'Power Qtt'																, ; //X3_TITENG
		'Qtde Poder'															, ; //X3_DESCRIC
		'Cantidad poder'														, ; //X3_DESCSPA
		'Power Quantity'														, ; //X3_DESCENG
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
		'HQZ'																	, ; //X3_ARQUIVO
		'24'																	, ; //X3_ORDEM
		'HQZ_QDPODE'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Tempo Poder'															, ; //X3_TITULO
		'Tiempo poder'															, ; //X3_TITSPA
		'Power Time'															, ; //X3_TITENG
		'Tempo Poder'															, ; //X3_DESCRIC
		'Tiempo poder'															, ; //X3_DESCSPA
		'Power Time'															, ; //X3_DESCENG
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
		'HQZ'																	, ; //X3_ARQUIVO
		'25'																	, ; //X3_ORDEM
		'HQZ_VLPODE'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Custo Uni'															, ; //X3_TITULO
		'Vl Costo Uni'															, ; //X3_TITSPA
		'Unit Cost Vl'															, ; //X3_TITENG
		'Vl Custo Unitário'														, ; //X3_DESCRIC
		'Valor costo unitario'													, ; //X3_DESCSPA
		'Unit Cost Value'														, ; //X3_DESCENG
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
	// Tabela HJS
	//      
	aAdd( aSX3, { ;
		'HJS'																	, ; //X3_ARQUIVO
		'09'																	, ; //X3_ORDEM
		'HJS_DESC'      														, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		55																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Descrição' 															, ; //X3_TITULO
		'Descripcion'															, ; //X3_TITSPA
		'Description'															, ; //X3_TITENG
		'Descrição'						  										, ; //X3_DESCRIC
		'Descripcion'					 										, ; //X3_DESCSPA
		'Description'					 										, ; //X3_DESCENG
		''			  					 										, ; //X3_PICTURE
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
	// Tabela HJI
	//      
	aAdd( aSX3, { ;
		'HJI'																	, ; //X3_ARQUIVO
		'09'																	, ; //X3_ORDEM
		'HJI_DESC'      														, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		55																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Descrição' 															, ; //X3_TITULO
		'Descripcion'															, ; //X3_TITSPA
		'Description'															, ; //X3_TITENG
		'Descrição'						  										, ; //X3_DESCRIC
		'Descripcion'					 										, ; //X3_DESCSPA
		'Description'					 										, ; //X3_DESCENG
		''			  					 										, ; //X3_PICTURE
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