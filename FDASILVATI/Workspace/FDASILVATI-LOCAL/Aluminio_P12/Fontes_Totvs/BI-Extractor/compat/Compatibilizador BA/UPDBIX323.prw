Function UPBIX323( nTamFil )
	Local aSX3 := {}

	//
	// Tabela HL2
	//
	aAdd( aSX3, { ;
		'HL2'																	, ; //X3_ARQUIVO
		'24'																	, ; //X3_ORDEM
		'HL2_VFATOT'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Fatur. Total'															, ; //X3_TITULO
		'Factur Total'															, ; //X3_TITSPA
		'Total Invoic'															, ; //X3_TITENG
		'Valor Faturamento Total'												, ; //X3_DESCRIC
		'Valor Facturacion Total'												, ; //X3_DESCSPA
		'Total Invoicing Value'													, ; //X3_DESCENG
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
		'HL2'																	, ; //X3_ARQUIVO
		'25'																	, ; //X3_ORDEM
		'HL2_VCMFAT'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Comissao Fat'															, ; //X3_TITULO
		'Comis Total'															, ; //X3_TITSPA
		'InvCommissio'															, ; //X3_TITENG
		'Valor Comissão Faturament'												, ; //X3_DESCRIC
		'Valor Comision Facturac'												, ; //X3_DESCSPA
		'Invoicing Commission Valu'												, ; //X3_DESCENG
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
		'HL2'																	, ; //X3_ARQUIVO
		'26'																	, ; //X3_ORDEM
		'HL2_VLCSFT'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Custo Fatur.'															, ; //X3_TITULO
		'Costo Fact'															, ; //X3_TITSPA
		'Invcng Cost'															, ; //X3_TITENG
		'Valor Custo Faturamento'												, ; //X3_DESCRIC
		'Valor Costo Facturacion'												, ; //X3_DESCSPA
		'Invoicing Cost Value'													, ; //X3_DESCENG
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
		'HL2'																	, ; //X3_ARQUIVO
		'30'																	, ; //X3_ORDEM
		'HL2_VFRTNF'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Frete NF'																, ; //X3_TITULO
		'Flete Fact'															, ; //X3_TITSPA
		'FN Freight'															, ; //X3_TITENG
		'Valor Frete NF'														, ; //X3_DESCRIC
		'Valor Flete Fact'														, ; //X3_DESCSPA
		'Fiscal Invoice Freight'												, ; //X3_DESCENG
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
		'HL2'																	, ; //X3_ARQUIVO
		'32'																	, ; //X3_ORDEM
		'HL2_VFATME'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Fatur. Merc.'															, ; //X3_TITULO
		'Fact Merc'																, ; //X3_TITSPA
		'Invcng Goods'															, ; //X3_TITENG
		'Faturamento Mercadoria'												, ; //X3_DESCRIC
		'Facturacion Mercaderia'												, ; //X3_DESCSPA
		'Invoicing of Goods'													, ; //X3_DESCENG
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
		'HL2'																	, ; //X3_ARQUIVO
		'33'																	, ; //X3_ORDEM
		'HL2_VFATLQ'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Fatur. Liqud'															, ; //X3_TITULO
		'Fact Neta'																, ; //X3_TITSPA
		'NetInvoicing'															, ; //X3_TITENG
		'Faturmaneto Líquido'													, ; //X3_DESCRIC
		'Facturacion Neta'														, ; //X3_DESCSPA
		'Net Invoicing'															, ; //X3_DESCENG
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
		'HL2'																	, ; //X3_ARQUIVO
		'34'																	, ; //X3_ORDEM
		'HL2_VPISFT'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'PIS Faturam.'															, ; //X3_TITULO
		'PIS Fact'																, ; //X3_TITSPA
		'PIS Invoicng'															, ; //X3_TITENG
		'PIS do Faturamento'													, ; //X3_DESCRIC
		'PIS de Facturacion'													, ; //X3_DESCSPA
		'PIS of Invoicing'														, ; //X3_DESCENG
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
		'HL2'																	, ; //X3_ARQUIVO
		'35'																	, ; //X3_ORDEM
		'HL2_VCOFIN'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'COFINS Fatur'															, ; //X3_TITULO
		'COFINS Fact'															, ; //X3_TITSPA
		'COFINS Invcg'															, ; //X3_TITENG
		'COFINS do Faturamento'													, ; //X3_DESCRIC
		'COFINS de Facturacion'													, ; //X3_DESCSPA
		'COFINS of Invoicing'													, ; //X3_DESCENG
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
		'HL2'																	, ; //X3_ARQUIVO
		'36'																	, ; //X3_ORDEM
		'HL2_QFATIT'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Qtde Item'																, ; //X3_TITULO
		'Cant Item'																, ; //X3_TITSPA
		'Item Qty.'																, ; //X3_TITENG
		'Qtde de Item Faturada'													, ; //X3_DESCRIC
		'Cant de Item Facturada'												, ; //X3_DESCSPA
		'Invoiced Item Qty.'													, ; //X3_DESCENG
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
		'HL2'																	, ; //X3_ARQUIVO
		'37'																	, ; //X3_ORDEM
		'HL2_VISSFT'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'ISS Faturam.'															, ; //X3_TITULO
		'ISS Fact'																, ; //X3_TITSPA
		'ISS Invoicng'															, ; //X3_TITENG
		'ISS do Faturamento'													, ; //X3_DESCRIC
		'ISS de Facturacion'													, ; //X3_DESCSPA
		'ISS of Invoicing'														, ; //X3_DESCENG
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
		'HL2'																	, ; //X3_ARQUIVO
		'39'																	, ; //X3_ORDEM
		'HL2_QFATFC'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Qtde. Fat.'															, ; //X3_TITULO
		'Ctde.Fact.'															, ; //X3_TITSPA
		'Inv.Am.'																, ; //X3_TITENG
		'Qtde. Fat. Fam. Com.'													, ; //X3_DESCRIC
		'Ctde. Fact. Fam. Com.'													, ; //X3_DESCSPA
		'Invoiced Amount Trade Fam'												, ; //X3_DESCENG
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
		'HL2'																	, ; //X3_ARQUIVO
		'40'																	, ; //X3_ORDEM
		'HL2_QFATFM'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Qtde. Fat.'															, ; //X3_TITULO
		'Ctde.Fact.'															, ; //X3_TITSPA
		'Inv. Amnt.'															, ; //X3_TITENG
		'Qtde. Fat. Fam. Mat.'													, ; //X3_DESCRIC
		'Ctde. Fact. Fam. Mat.'													, ; //X3_DESCSPA
		'Inv. Amnt. Mat. Fam.'													, ; //X3_DESCENG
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
		'HL2'																	, ; //X3_ARQUIVO
		'41'																	, ; //X3_ORDEM
		'HL2_TABPCO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tab.de Preço'															, ; //X3_TITULO
		'Tab. Precio'															, ; //X3_TITSPA
		'Price Table'															, ; //X3_TITENG
		'Tabela de Preço'														, ; //X3_DESCRIC
		'Tabla de Precio'														, ; //X3_DESCSPA
		'Price Table'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HL2'																	, ; //X3_ARQUIVO
		'42'																	, ; //X3_ORDEM
		'HL2_CANALV'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Canal de Ven'															, ; //X3_TITULO
		'Canal de Ven'															, ; //X3_TITSPA
		'SalesChannel'															, ; //X3_TITENG
		'Canal de Venda'														, ; //X3_DESCRIC
		'Canal de Venta'														, ; //X3_DESCSPA
		'Sales Channel'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HL2'																	, ; //X3_ARQUIVO
		'43'																	, ; //X3_ORDEM
		'HL2_ROTA'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Rota'																	, ; //X3_TITULO
		'Ruta'																	, ; //X3_TITSPA
		'Route'																	, ; //X3_TITENG
		'Rota'																	, ; //X3_DESCRIC
		'Ruta'																	, ; //X3_DESCSPA
		'Route'																	, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HL2'																	, ; //X3_ARQUIVO
		'44'																	, ; //X3_ORDEM
		'HL2_REGCOM'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Região Com'															, ; //X3_TITULO
		'Region Com'															, ; //X3_TITSPA
		'Comml.Region'															, ; //X3_TITENG
		'Região Comercial'														, ; //X3_DESCRIC
		'Region Comercial'														, ; //X3_DESCSPA
		'Commercial Region'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HL2'																	, ; //X3_ARQUIVO
		'45'																	, ; //X3_ORDEM
		'HL2_MICREG'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Microrregião'															, ; //X3_TITULO
		'Microrregion'															, ; //X3_TITSPA
		'Microregion'															, ; //X3_TITENG
		'Microrregião'															, ; //X3_DESCRIC
		'Microrregion'															, ; //X3_DESCSPA
		'Microregion'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HL2'																	, ; //X3_ARQUIVO
		'46'																	, ; //X3_ORDEM
		'HL2_REFER'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Referência'															, ; //X3_TITULO
		'Referencia'															, ; //X3_TITSPA
		'Reference'																, ; //X3_TITENG
		'Referência'															, ; //X3_DESCRIC
		'Referencia'															, ; //X3_DESCSPA
		'Reference'																, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HL2'																	, ; //X3_ARQUIVO
		'47'																	, ; //X3_ORDEM
		'HL2_NMITNF'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Número Item'															, ; //X3_TITULO
		'Numero Item'															, ; //X3_TITSPA
		'Item Number'															, ; //X3_TITENG
		'Número do Item'														, ; //X3_DESCRIC
		'Numero de Item'														, ; //X3_DESCSPA
		'Item Number'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HL2'																	, ; //X3_ARQUIVO
		'48'																	, ; //X3_ORDEM
		'HL2_VICMSS'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl ICMS Subs'															, ; //X3_TITULO
		'Vl ICMS Sus'															, ; //X3_TITSPA
		'Vl ICMS Subs'															, ; //X3_TITENG
		'Vl ICMS Subst Faturamento'												, ; //X3_DESCRIC
		'Vl ICMS Sust Facturacion'												, ; //X3_DESCSPA
		'Vl ICMS Invoicing Subst.'												, ; //X3_DESCENG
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
		'HL2'																	, ; //X3_ARQUIVO
		'49'																	, ; //X3_ORDEM
		'HL2_VLDESF'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Desconto'															, ; //X3_TITULO
		'Vl Descuento'															, ; //X3_TITSPA
		'Vl Discount'															, ; //X3_TITENG
		'Vl Desconto Faturamento'												, ; //X3_DESCRIC
		'Vl Descuento Facturacion'												, ; //X3_DESCSPA
		'Vl Invoicing Discount'													, ; //X3_DESCENG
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
		'HL2'																	, ; //X3_ARQUIVO
		'50'																	, ; //X3_ORDEM
		'HL2_VLIRFF'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl IRF Fatur'															, ; //X3_TITULO
		'Vl IRF Factu'															, ; //X3_TITSPA
		'Vl IRF Inv'															, ; //X3_TITENG
		'Vl IRF Faturamento'													, ; //X3_DESCRIC
		'Vl IRF Facturacion'													, ; //X3_DESCSPA
		'Vl IRF Invoicing'														, ; //X3_DESCENG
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
		'HL2'																	, ; //X3_ARQUIVO
		'51'																	, ; //X3_ORDEM
		'HL2_VINSSF'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl INSS Fatu'															, ; //X3_TITULO
		'Vl INSS Fact'															, ; //X3_TITSPA
		'Vl INSS Inv'															, ; //X3_TITENG
		'Vl INSS Faturamento'													, ; //X3_DESCRIC
		'Vl INSS Facturacion'													, ; //X3_DESCSPA
		'Vl INSS Invoicing'														, ; //X3_DESCENG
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
		'HL2'																	, ; //X3_ARQUIVO
		'52'																	, ; //X3_ORDEM
		'HL2_FGERDP'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Itm Gera Dup'															, ; //X3_TITULO
		'Itm Ger Dup'															, ; //X3_TITSPA
		'GenCopyItem'															, ; //X3_TITENG
		'Item Gera Duplicata?'													, ; //X3_DESCRIC
		'¿Item Genera Duplicata?'												, ; //X3_DESCSPA
		'Generate Copy Item?'													, ; //X3_DESCENG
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
		'HL2'																	, ; //X3_ARQUIVO
		'53'																	, ; //X3_ORDEM
		'HL2_DTSANF'															, ; //X3_CAMPO
		'D'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Dat Saída NF'															, ; //X3_TITULO
		'Fch Sal Fact'															, ; //X3_TITSPA
		'FI OutflowDt'															, ; //X3_TITENG
		'Data de Saída da NF'													, ; //X3_DESCRIC
		'Fecha Salida de Factura'												, ; //X3_DESCSPA
		'Fiscal Inv. Outflow Date'												, ; //X3_DESCENG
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
		'HL2'																	, ; //X3_ARQUIVO
		'54'																	, ; //X3_ORDEM
		'HL2_QPRZDP'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Qtde Prazo D'															, ; //X3_TITULO
		'Ctd PlazoFac'															, ; //X3_TITSPA
		'CopyDueDtQty'															, ; //X3_TITENG
		'Qtde Prazo Duplicata'													, ; //X3_DESCRIC
		'Ctd Plazo Fact. Credito'												, ; //X3_DESCSPA
		'Copy Due Date Quantity'												, ; //X3_DESCENG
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
		'HL2'																	, ; //X3_ARQUIVO
		'55'																	, ; //X3_ORDEM
		'HL2_TPFRET'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		3																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo de Fret'															, ; //X3_TITULO
		'Tipo de Flet'															, ; //X3_TITSPA
		'Freight Type'															, ; //X3_TITENG
		'Tipo de Frete'															, ; //X3_DESCRIC
		'Tipo de Flete'															, ; //X3_DESCSPA
		'Freight Type'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HL2'																	, ; //X3_ARQUIVO
		'56'																	, ; //X3_ORDEM
		'HL2_TPNOTA'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		20																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo de Nota'															, ; //X3_TITULO
		'Tipo de Fact'															, ; //X3_TITSPA
		'FiscInv.Type'															, ; //X3_TITENG
		'Tipo de Nota Fiscal'													, ; //X3_DESCRIC
		'Tipo de Factura'														, ; //X3_DESCSPA
		'Fiscal Invoice Type'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HL2'																	, ; //X3_ARQUIVO
		'57'																	, ; //X3_ORDEM
		'HL2_QTPESL'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Peso Liquido'															, ; //X3_TITULO
		'Peso Neto'																, ; //X3_TITSPA
		'Net Weight'															, ; //X3_TITENG
		'Peso Liquido'															, ; //X3_DESCRIC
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
		'HL2'																	, ; //X3_ARQUIVO
		'58'																	, ; //X3_ORDEM
		'HL2_QTPESB'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Peso Bruto'															, ; //X3_TITULO
		'Peso Bruto'															, ; //X3_TITSPA
		'GrossWeight'															, ; //X3_TITENG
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
		'HL2'																	, ; //X3_ARQUIVO
		'59'																	, ; //X3_ORDEM
		'HL2_TRARED'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Transportado'															, ; //X3_TITULO
		'Transportado'															, ; //X3_TITSPA
		'Carrier'																, ; //X3_TITENG
		'Transportadora Redespacho'												, ; //X3_DESCRIC
		'Transportadora Redespacho'												, ; //X3_DESCSPA
		'Redispatch Carrier'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HL2'																	, ; //X3_ARQUIVO
		'60'																	, ; //X3_ORDEM
		'HL2_FBXEST'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Itm Baixa Es'															, ; //X3_TITULO
		'Itm Baja Sto'															, ; //X3_TITSPA
		'WrtoffInvItm'															, ; //X3_TITENG
		'Item Baixa Estoque?'													, ; //X3_DESCRIC
		'¿tem Baja Stock?'														, ; //X3_DESCSPA
		'Write-off Inventory Item?'												, ; //X3_DESCENG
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
		'HL2'																	, ; //X3_ARQUIVO
		'61'																	, ; //X3_ORDEM
		'HL2_TPCPIT'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		20																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo de Item'															, ; //X3_TITULO
		'Tipo de Item'															, ; //X3_TITSPA
		'Item Type'																, ; //X3_TITENG
		'Tipo de Item da NF'													, ; //X3_DESCRIC
		'Tipo de Item de Factura'												, ; //X3_DESCSPA
		'Fiscal Invoice Item Type'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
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
	// Tabela HL3
	//
	aAdd( aSX3, { ;
		'HL3'																	, ; //X3_ARQUIVO
		'27'																	, ; //X3_ORDEM
		'HL3_QCARFC'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Qtde. Cart.'															, ; //X3_TITULO
		'Ctde. Cart.'															, ; //X3_TITSPA
		'Portf. Amt.'															, ; //X3_TITENG
		'Qtde. Cart. Fam. Com.'													, ; //X3_DESCRIC
		'Ctde. Cart. Fam. Com.'													, ; //X3_DESCSPA
		'Bus. Fam. Portf. Amt'													, ; //X3_DESCENG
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
		'HL3'																	, ; //X3_ARQUIVO
		'28'																	, ; //X3_ORDEM
		'HL3_QCARFM'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Qtde. Cart.'															, ; //X3_TITULO
		'Ctde. Cart.'															, ; //X3_TITSPA
		'Portf. Amt.'															, ; //X3_TITENG
		'Qtde. Cart. Fam. Mat.'													, ; //X3_DESCRIC
		'Ctde. Cart. Fam. Mat.'													, ; //X3_DESCSPA
		'Mat. Fam. Portf. Amt'													, ; //X3_DESCENG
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
		'HL3'																	, ; //X3_ARQUIVO
		'29'																	, ; //X3_ORDEM
		'HL3_ROTA'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Rota'																	, ; //X3_TITULO
		'Ruta'																	, ; //X3_TITSPA
		'Route'																	, ; //X3_TITENG
		'Rota'																	, ; //X3_DESCRIC
		'Ruta'																	, ; //X3_DESCSPA
		'Route'																	, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HL3'																	, ; //X3_ARQUIVO
		'30'																	, ; //X3_ORDEM
		'HL3_CANALV'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Canal de Ven'															, ; //X3_TITULO
		'Canal  Venta'															, ; //X3_TITSPA
		'SalesChannel'															, ; //X3_TITENG
		'Canal de Venda'														, ; //X3_DESCRIC
		'Canal de Venta'														, ; //X3_DESCSPA
		'Sales Channel'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HL3'																	, ; //X3_ARQUIVO
		'31'																	, ; //X3_ORDEM
		'HL3_REGCOM'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Região Com'															, ; //X3_TITULO
		'RegionCom'																, ; //X3_TITSPA
		'Comml.Region'															, ; //X3_TITENG
		'Região Comercial'														, ; //X3_DESCRIC
		'Region Comercial'														, ; //X3_DESCSPA
		'Commercial Region'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HL3'																	, ; //X3_ARQUIVO
		'32'																	, ; //X3_ORDEM
		'HL3_MICREG'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Microrregião'															, ; //X3_TITULO
		'Microrregion'															, ; //X3_TITSPA
		'Microregion'															, ; //X3_TITENG
		'Microrregião'															, ; //X3_DESCRIC
		'Microrregion'															, ; //X3_DESCSPA
		'Microregion'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HL3'																	, ; //X3_ARQUIVO
		'33'																	, ; //X3_ORDEM
		'HL3_TABPCO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tab.de Preco'															, ; //X3_TITULO
		'Tab. Precio'															, ; //X3_TITSPA
		'Price Table'															, ; //X3_TITENG
		'Tabela de Preco'														, ; //X3_DESCRIC
		'Tabla de Precio'														, ; //X3_DESCSPA
		'Price Table'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HL3'																	, ; //X3_ARQUIVO
		'34'																	, ; //X3_ORDEM
		'HL3_REFER'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Referência'															, ; //X3_TITULO
		'Referencia'															, ; //X3_TITSPA
		'Reference'																, ; //X3_TITENG
		'Referência'															, ; //X3_DESCRIC
		'Referencia'															, ; //X3_DESCSPA
		'Reference'																, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HL3'																	, ; //X3_ARQUIVO
		'35'																	, ; //X3_ORDEM
		'HL3_NMITVD'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Núm do Item'															, ; //X3_TITULO
		'Num de Item'															, ; //X3_TITSPA
		'Item Number'															, ; //X3_TITENG
		'Número do Item'														, ; //X3_DESCRIC
		'Numero de Item'														, ; //X3_DESCSPA
		'Item Number'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HL3'																	, ; //X3_ARQUIVO
		'36'																	, ; //X3_ORDEM
		'HL3_NMPRIO'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		4																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Priorida Ped'															, ; //X3_TITULO
		'Priorida Ped'															, ; //X3_TITSPA
		'OrderPriorty'															, ; //X3_TITENG
		'Prioridade do Pedido'													, ; //X3_DESCRIC
		'Prioridad del Pedido'													, ; //X3_DESCSPA
		'Priority of Order'														, ; //X3_DESCENG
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
	
	aAdd( aSX3, { ;
		'HL3'																	, ; //X3_ARQUIVO
		'37'																	, ; //X3_ORDEM
		'HL3_TRARED'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Transp Redes'															, ; //X3_TITULO
		'Transp Redes'															, ; //X3_TITSPA
		'RedspCarrier'															, ; //X3_TITENG
		'Transportadora Redespacho'												, ; //X3_DESCRIC
		'Transportadora Redespacho'												, ; //X3_DESCSPA
		'Redispatch Carrier'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HL3'																	, ; //X3_ARQUIVO
		'38'																	, ; //X3_ORDEM
		'HL3_STPEDV'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		20																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Situacao Ped'															, ; //X3_TITULO
		'Situac Pedid'															, ; //X3_TITSPA
		'OrderSituatn'															, ; //X3_TITENG
		'Situação do Pedido'													, ; //X3_DESCRIC
		'Situacion del Pedido'													, ; //X3_DESCSPA
		'Order Situation'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HL3'																	, ; //X3_ARQUIVO
		'39'																	, ; //X3_ORDEM
		'HL3_STITPV'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		20																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Sit Item Ped'															, ; //X3_TITULO
		'Sit Item Ped'															, ; //X3_TITSPA
		'OrderItemSit'															, ; //X3_TITENG
		'Situação do Item do Pedid'												, ; //X3_DESCRIC
		'Situacion Item del Pedido'												, ; //X3_DESCSPA
		'Order Item Situation'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HL3'																	, ; //X3_ARQUIVO
		'40'																	, ; //X3_ORDEM
		'HL3_TPCPIT'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		20																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo de Item'															, ; //X3_TITULO
		'Tipo de Item'															, ; //X3_TITSPA
		'Item Type'																, ; //X3_TITENG
		'Tipo de Item do Pedido'												, ; //X3_DESCRIC
		'Tipo de Item del Pedido'												, ; //X3_DESCSPA
		'Order Item Type'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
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
	// Tabela HL4
	//
	aAdd( aSX3, { ;
		'HL4'																	, ; //X3_ARQUIVO
		'26'																	, ; //X3_ORDEM
		'HL4_VVENDA'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Venda Tot'															, ; //X3_TITULO
		'Vl Venta Tot'															, ; //X3_TITSPA
		'Tot Sales Vl'															, ; //X3_TITENG
		'Vl da Venda Total'														, ; //X3_DESCRIC
		'Vl Venta Total'														, ; //X3_DESCSPA
		'Total Sales Value'														, ; //X3_DESCENG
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
		'HL4'																	, ; //X3_ARQUIVO
		'27'																	, ; //X3_ORDEM
		'HL4_QVENDA'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Qtde Vendida'															, ; //X3_TITULO
		'Ctd.Vendida'															, ; //X3_TITSPA
		'Amt Sold'																, ; //X3_TITENG
		'Qtde Vendida'															, ; //X3_DESCRIC
		'Ctd. Vendida'															, ; //X3_DESCSPA
		'Amt Sold'																, ; //X3_DESCENG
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
		'HL4'																	, ; //X3_ARQUIVO
		'28'																	, ; //X3_ORDEM
		'HL4_VIMPVD'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Impostos'															, ; //X3_TITULO
		'Vl Impuesto'															, ; //X3_TITSPA
		'Taxes Value'															, ; //X3_TITENG
		'Vl Impostos Venda'														, ; //X3_DESCRIC
		'Vl Impuestos Venta'													, ; //X3_DESCSPA
		'Sales Taxes Value'														, ; //X3_DESCENG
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
		'HL4'																	, ; //X3_ARQUIVO
		'29'																	, ; //X3_ORDEM
		'HL4_VVMERC'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Vnd Merc'															, ; //X3_TITULO
		'Vl Vnt Merc'															, ; //X3_TITSPA
		'Gds Sls Vl'															, ; //X3_TITENG
		'Vl Venda Mercadoria'													, ; //X3_DESCRIC
		'Vl Venta Mercaderia'													, ; //X3_DESCSPA
		'Goods Sales Vl'														, ; //X3_DESCENG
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
		'HL4'																	, ; //X3_ARQUIVO
		'30'																	, ; //X3_ORDEM
		'HL4_VVNDLQ'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Venda Líq'															, ; //X3_TITULO
		'Vl Venta Net'															, ; //X3_TITSPA
		'Net Sls Vl'															, ; //X3_TITENG
		'Vl Venda Líquida'														, ; //X3_DESCRIC
		'Vl Venta Neta'															, ; //X3_DESCSPA
		'Net Sales Value'														, ; //X3_DESCENG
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
		'HL4'																	, ; //X3_ARQUIVO
		'31'																	, ; //X3_ORDEM
		'HL4_QVENFC'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Qtde. Vend.'															, ; //X3_TITULO
		'Ctd. Vend.'															, ; //X3_TITSPA
		'Sold Amt'																, ; //X3_TITENG
		'Qtde. Vend. Fam. Com.'													, ; //X3_DESCRIC
		'Ctd. Vend. Fam. Com.'													, ; //X3_DESCSPA
		'Sold Bus. Fam. Amt'													, ; //X3_DESCENG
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
		'HL4'																	, ; //X3_ARQUIVO
		'32'																	, ; //X3_ORDEM
		'HL4_QVENFM'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Qtde. Vend.'															, ; //X3_TITULO
		'Ctd. Vend.'															, ; //X3_TITSPA
		'Sold Amt'																, ; //X3_TITENG
		'Qtde. Vend. Fam. Mat.'													, ; //X3_DESCRIC
		'Ctd. Vend. Fam. Mat.'													, ; //X3_DESCSPA
		'Sold Mat. Fam. Amt'													, ; //X3_DESCENG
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
		'HL4'																	, ; //X3_ARQUIVO
		'33'																	, ; //X3_ORDEM
		'HL4_CANALV'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Canal de Ven'															, ; //X3_TITULO
		'Canal de Ven'															, ; //X3_TITSPA
		'SalesChannel'															, ; //X3_TITENG
		'Canal de Venda'														, ; //X3_DESCRIC
		'Canal de Venta'														, ; //X3_DESCSPA
		'Sales Channel'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HL4'																	, ; //X3_ARQUIVO
		'34'																	, ; //X3_ORDEM
		'HL4_REGCOM'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Região Com'															, ; //X3_TITULO
		'Region Com'															, ; //X3_TITSPA
		'Comm.Region'															, ; //X3_TITENG
		'Região Comercial'														, ; //X3_DESCRIC
		'Region Comercial'														, ; //X3_DESCSPA
		'Commercial Region'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HL4'																	, ; //X3_ARQUIVO
		'35'																	, ; //X3_ORDEM
		'HL4_MICREG'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Microrregião'															, ; //X3_TITULO
		'Microrregion'															, ; //X3_TITSPA
		'Microregion'															, ; //X3_TITENG
		'Microrregião'															, ; //X3_DESCRIC
		'Microrregion'															, ; //X3_DESCSPA
		'Microregion'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HL4'																	, ; //X3_ARQUIVO
		'36'																	, ; //X3_ORDEM
		'HL4_ROTA'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Rota'																	, ; //X3_TITULO
		'Ruta'																	, ; //X3_TITSPA
		'Route'																	, ; //X3_TITENG
		'Rota'																	, ; //X3_DESCRIC
		'Ruta'																	, ; //X3_DESCSPA
		'Route'																	, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HL4'																	, ; //X3_ARQUIVO
		'37'																	, ; //X3_ORDEM
		'HL4_TABPCO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tab.de Preço'															, ; //X3_TITULO
		'Tab. Precio'															, ; //X3_TITSPA
		'Price Table'															, ; //X3_TITENG
		'Tabela de Preço'														, ; //X3_DESCRIC
		'Tabla de Precio'														, ; //X3_DESCSPA
		'Price Table'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HL4'																	, ; //X3_ARQUIVO
		'38'																	, ; //X3_ORDEM
		'HL4_REFER'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Referência'															, ; //X3_TITULO
		'Referencia'															, ; //X3_TITSPA
		'Reference'																, ; //X3_TITENG
		'Referência'															, ; //X3_DESCRIC
		'Referencia'															, ; //X3_DESCSPA
		'Reference'																, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HL4'																	, ; //X3_ARQUIVO
		'39'																	, ; //X3_ORDEM
		'HL4_NMITVD'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Núm do Item'															, ; //X3_TITULO
		'Num de Item'															, ; //X3_TITSPA
		'Item Number'															, ; //X3_TITENG
		'Número do Item'														, ; //X3_DESCRIC
		'Numero de Item'														, ; //X3_DESCSPA
		'Item Number'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HL4'																	, ; //X3_ARQUIVO
		'40'																	, ; //X3_ORDEM
		'HL4_VLDESV'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Des Venda'															, ; //X3_TITULO
		'Vl Des Venta'															, ; //X3_TITSPA
		'Vl Sales Dis'															, ; //X3_TITENG
		'Vl Desconto Venda'														, ; //X3_DESCRIC
		'Vl Descuento Venta'													, ; //X3_DESCSPA
		'Vl Sales Discount'														, ; //X3_DESCENG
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
		'HL4'																	, ; //X3_ARQUIVO
		'41'																	, ; //X3_ORDEM
		'HL4_NMPRIO'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		4																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Priorida Ped'															, ; //X3_TITULO
		'Priorida Ped'															, ; //X3_TITSPA
		'OrdrPriority'															, ; //X3_TITENG
		'Prioridade do Pedido'													, ; //X3_DESCRIC
		'Prioridad del Pedido'													, ; //X3_DESCSPA
		'Priority of Order'														, ; //X3_DESCENG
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
	
	aAdd( aSX3, { ;
		'HL4'																	, ; //X3_ARQUIVO
		'42'																	, ; //X3_ORDEM
		'HL4_TRARED'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Transp Redes'															, ; //X3_TITULO
		'Transp Redes'															, ; //X3_TITSPA
		'RdsptchCarr'															, ; //X3_TITENG
		'Transportadora Redespacho'												, ; //X3_DESCRIC
		'Transportadora Redespacho'												, ; //X3_DESCSPA
		'Redispatch Carrier'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HL4'																	, ; //X3_ARQUIVO
		'43'																	, ; //X3_ORDEM
		'HL4_STPEDV'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		20																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Situa Cred'															, ; //X3_TITULO
		'Situa Cred'															, ; //X3_TITSPA
		'OrdrSituatin'															, ; //X3_TITENG
		'Situação do Pedido'													, ; //X3_DESCRIC
		'Situacion del Pedido'													, ; //X3_DESCSPA
		'Order Situation'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HL4'																	, ; //X3_ARQUIVO
		'44'																	, ; //X3_ORDEM
		'HL4_STITPV'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		20																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Sit Item Ped'															, ; //X3_TITULO
		'Sit Item Ped'															, ; //X3_TITSPA
		'OrdItmSitn'															, ; //X3_TITENG
		'Situação do Item do Pedid'												, ; //X3_DESCRIC
		'Situacion Item de Pedido'												, ; //X3_DESCSPA
		'Order Item Situation'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HL4'																	, ; //X3_ARQUIVO
		'45'																	, ; //X3_ORDEM
		'HL4_TPCPIT'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		20																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo de Item'															, ; //X3_TITULO
		'Tipo de Item'															, ; //X3_TITSPA
		'Item Type'																, ; //X3_TITENG
		'Tipo de Item do Pedido'												, ; //X3_DESCRIC
		'Tipo de Item del Pedido'												, ; //X3_DESCSPA
		'Order Item Type'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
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
	// Tabela HL5
	//
	aAdd( aSX3, { ;
		'HL5'																	, ; //X3_ARQUIVO
		'17'																	, ; //X3_ORDEM
		'HL5_VCOTAP'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Cotas Prvsts'															, ; //X3_TITULO
		'Cuotas Prvst'															, ; //X3_TITSPA
		'Antic.Quotas'															, ; //X3_TITENG
		'Cotas Previstas'														, ; //X3_DESCRIC
		'Cuotas Previstas'														, ; //X3_DESCSPA
		'Anticipated Quotas'													, ; //X3_DESCENG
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
		'HL5'																	, ; //X3_ARQUIVO
		'18'																	, ; //X3_ORDEM
		'HL5_VCOTRP'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Cts Real Ped'															, ; //X3_TITULO
		'Cts Real Ped'															, ; //X3_TITSPA
		'Ord Per Qt'															, ; //X3_TITENG
		'Cotas Realizadas Pedidas'												, ; //X3_DESCRIC
		'Cuotas Realizadas Pedidas'												, ; //X3_DESCSPA
		'Ordered Performed Quotas'												, ; //X3_DESCENG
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
		'HL5'																	, ; //X3_ARQUIVO
		'19'																	, ; //X3_ORDEM
		'HL5_VCOTRF'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Cts Real Fat'															, ; //X3_TITULO
		'Cts Real Fat'															, ; //X3_TITSPA
		'Inv Per Quot'															, ; //X3_TITENG
		'Cota Realizada Faturada'												, ; //X3_DESCRIC
		'Cuota Realizada Facturada'												, ; //X3_DESCSPA
		'Invoiced Performed Quotas'												, ; //X3_DESCENG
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
		'HL5'																	, ; //X3_ARQUIVO
		'20'																	, ; //X3_ORDEM
		'HL5_VPRCMP'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Prç Mdio Prv'															, ; //X3_TITULO
		'Prc Prmd Pre'															, ; //X3_TITSPA
		'Est Aver Prc'															, ; //X3_TITENG
		'Vlr Preço Médio Previsto'												, ; //X3_DESCRIC
		'Vlr Precio Promedio Previ'												, ; //X3_DESCSPA
		'Estimated Average Price'												, ; //X3_DESCENG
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
		'HL5'																	, ; //X3_ARQUIVO
		'21'																	, ; //X3_ORDEM
		'HL5_QUOTID'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		12																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Ident Quota'															, ; //X3_TITULO
		'Ident Cuota'															, ; //X3_TITSPA
		'QuotaIdentif'															, ; //X3_TITENG
		'Identificador da Quota'												, ; //X3_DESCRIC
		'Identificador de Cuota'												, ; //X3_DESCSPA
		'Identifier of Quota'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HL5'																	, ; //X3_ARQUIVO
		'22'																	, ; //X3_ORDEM
		'HL5_REGCOM'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Região Com'															, ; //X3_TITULO
		'Region Com'															, ; //X3_TITSPA
		'Trade Region'															, ; //X3_TITENG
		'Região Comercial'														, ; //X3_DESCRIC
		'Region Comercial'														, ; //X3_DESCSPA
		'Trade Region'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HL5'																	, ; //X3_ARQUIVO
		'23'																	, ; //X3_ORDEM
		'HL5_MICREG'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Microrregião'															, ; //X3_TITULO
		'Microrregion'															, ; //X3_TITSPA
		'Microregion'															, ; //X3_TITENG
		'Microrregião'															, ; //X3_DESCRIC
		'Microrregion'															, ; //X3_DESCSPA
		'Microregion'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HL5'																	, ; //X3_ARQUIVO
		'24'																	, ; //X3_ORDEM
		'HL5_CANALV'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Canal de Ven'															, ; //X3_TITULO
		'Canal de Ven'															, ; //X3_TITSPA
		'SalesChannel'															, ; //X3_TITENG
		'Canal de Venda'														, ; //X3_DESCRIC
		'Canal de Venta'														, ; //X3_DESCSPA
		'Sales Channel'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HL5'																	, ; //X3_ARQUIVO
		'25'																	, ; //X3_ORDEM
		'HL5_REFER'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Referência'															, ; //X3_TITULO
		'Referencia'															, ; //X3_TITSPA
		'Reference'																, ; //X3_TITENG
		'Referência'															, ; //X3_DESCRIC
		'Referencia'															, ; //X3_DESCSPA
		'Reference'																, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HL5'																	, ; //X3_ARQUIVO
		'26'																	, ; //X3_ORDEM
		'HL5_VCOTCP'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Cotas Canc P'															, ; //X3_TITULO
		'Cuotas An.Pe'															, ; //X3_TITSPA
		'Ord.Canc.Quo'															, ; //X3_TITENG
		'Cotas Canceladas Pedidas'												, ; //X3_DESCRIC
		'Cuotas Anuladas Pedidas'												, ; //X3_DESCSPA
		'Ordered Cancelled Quotas'												, ; //X3_DESCENG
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
		'HL5'																	, ; //X3_ARQUIVO
		'27'																	, ; //X3_ORDEM
		'HL5_VCOTCF'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Cotas Canc F'															, ; //X3_TITULO
		'Cuotas An Fa'															, ; //X3_TITSPA
		'Bil.Canc.Quo'															, ; //X3_TITENG
		'Cotas Canceladas Faturada'												, ; //X3_DESCRIC
		'Cuotas Anuladas Factura'												, ; //X3_DESCSPA
		'Billed Cancelled Quotas'												, ; //X3_DESCENG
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
		'HL5'																	, ; //X3_ARQUIVO
		'28'																	, ; //X3_ORDEM
		'HL5_VCOSUS'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Cotas Suspen'															, ; //X3_TITULO
		'Cuotas Suspe'															, ; //X3_TITSPA
		'Susp. Quotas'															, ; //X3_TITENG
		'Cotas Suspensas'														, ; //X3_DESCRIC
		'Cuotas Suspendidas'													, ; //X3_DESCSPA
		'Suspended Quotas'														, ; //X3_DESCENG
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
		'HL5'																	, ; //X3_ARQUIVO
		'29'																	, ; //X3_ORDEM
		'HL5_VCOREP'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Cotas Reprov'															, ; //X3_TITULO
		'Cuotas Repro'															, ; //X3_TITSPA
		'Reje. Quotas'															, ; //X3_TITENG
		'Cotas Reprovadas'														, ; //X3_DESCRIC
		'Cuotas Reprobadas'														, ; //X3_DESCSPA
		'Rejected Quotas'														, ; //X3_DESCENG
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
	// Tabela HL6
	//
	aAdd( aSX3, { ;
		'HL6'																	, ; //X3_ARQUIVO
		'22'																	, ; //X3_ORDEM
		'HL6_QDEVIT'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Qtd Dev Item'															, ; //X3_TITULO
		'Ctd Dev Item'															, ; //X3_TITSPA
		'Item Ret Amt'															, ; //X3_TITENG
		'Quantidade Devolvida Item'												, ; //X3_DESCRIC
		'Cantidad Devuelta Item'												, ; //X3_DESCSPA
		'Item Return Amount'													, ; //X3_DESCENG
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
		'HL6'																	, ; //X3_ARQUIVO
		'23'																	, ; //X3_ORDEM
		'HL6_VDEVTO'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Dev Total'															, ; //X3_TITULO
		'Vl Dev Total'															, ; //X3_TITSPA
		'Total Ret Vl'															, ; //X3_TITENG
		'Valor Devolução Total'													, ; //X3_DESCRIC
		'Valor Devolucion Total'												, ; //X3_DESCSPA
		'Total Return Value'													, ; //X3_DESCENG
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
		'HL6'																	, ; //X3_ARQUIVO
		'24'																	, ; //X3_ORDEM
		'HL6_VICMSD'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl ICMS Dev'															, ; //X3_TITULO
		'Vl ICMS Dev'															, ; //X3_TITSPA
		'ICMS Ret Vl'															, ; //X3_TITENG
		'Valor ICMS Devolução'													, ; //X3_DESCRIC
		'Valor ICMS Devolucion'													, ; //X3_DESCSPA
		'ICMS Return Value'														, ; //X3_DESCENG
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
		'HL6'																	, ; //X3_ARQUIVO
		'25'																	, ; //X3_ORDEM
		'HL6_VIPIDV'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl IPI Devol'															, ; //X3_TITULO
		'Vl IPI Devol'															, ; //X3_TITSPA
		'IPI Ret Vl'															, ; //X3_TITENG
		'Valor IPI Devolução'													, ; //X3_DESCRIC
		'Valor IPI Devolucion'													, ; //X3_DESCSPA
		'IPI Return Value'														, ; //X3_DESCENG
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
		'HL6'																	, ; //X3_ARQUIVO
		'26'																	, ; //X3_ORDEM
		'HL6_VDEVLQ'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Devol Liq'															, ; //X3_TITULO
		'Vl Devol Net'															, ; //X3_TITSPA
		'Net Ret Vl'															, ; //X3_TITENG
		'Valor Devolução Líquida'												, ; //X3_DESCRIC
		'Valor Devolucion Neta'													, ; //X3_DESCSPA
		'Net Return Value'														, ; //X3_DESCENG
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
		'HL6'																	, ; //X3_ARQUIVO
		'27'																	, ; //X3_ORDEM
		'HL6_VDEVME'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Dev Merc'															, ; //X3_TITULO
		'Vl Dev Merc'															, ; //X3_TITSPA
		'Good Ret Vl'															, ; //X3_TITENG
		'Vlr Devolução Mercadoria'												, ; //X3_DESCRIC
		'Vlr Devolucion Mercaderia'												, ; //X3_DESCSPA
		'Good Return Value'														, ; //X3_DESCENG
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
		'HL6'																	, ; //X3_ARQUIVO
		'28'																	, ; //X3_ORDEM
		'HL6_VPISDV'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl PIS Devol'															, ; //X3_TITULO
		'Vl PIS Devol'															, ; //X3_TITSPA
		'PIS Ret Vl'															, ; //X3_TITENG
		'Valor PIS Devolução'													, ; //X3_DESCRIC
		'Valor PIS Devolucion'													, ; //X3_DESCSPA
		'PIS Return Value'														, ; //X3_DESCENG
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
		'HL6'																	, ; //X3_ARQUIVO
		'29'																	, ; //X3_ORDEM
		'HL6_VCOFID'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'COFINS Devol'															, ; //X3_TITULO
		'COFINS Devol'															, ; //X3_TITSPA
		'COFINS Ret'															, ; //X3_TITENG
		'Valor COFINS Devolução'												, ; //X3_DESCRIC
		'Valor COFINS Devolucion'												, ; //X3_DESCSPA
		'COFINS Return Value'													, ; //X3_DESCENG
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
		'HL6'																	, ; //X3_ARQUIVO
		'30'																	, ; //X3_ORDEM
		'HL6_VCSTDV'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Custo Dev'															, ; //X3_TITULO
		'Vl Costo Dev'															, ; //X3_TITSPA
		'Ret Cost Vl'															, ; //X3_TITENG
		'Valor Custo Devolução'													, ; //X3_DESCRIC
		'Valor Costo Devolucion'												, ; //X3_DESCSPA
		'Value of Return Cost'													, ; //X3_DESCENG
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
		'HL6'																	, ; //X3_ARQUIVO
		'35'																	, ; //X3_ORDEM
		'HL6_QDEVFC'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Qtde. Dev.'															, ; //X3_TITULO
		'Ctd. Dev.'																, ; //X3_TITSPA
		'Ret. Amt'																, ; //X3_TITENG
		'Qtde. Dev. Fam. Com.'													, ; //X3_DESCRIC
		'Ctd. Dev. Fam. Com.'													, ; //X3_DESCSPA
		'Ret. Bus. Fam. Amt'													, ; //X3_DESCENG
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
		'HL6'																	, ; //X3_ARQUIVO
		'36'																	, ; //X3_ORDEM
		'HL6_QDEVFM'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Qtde. Dev.'															, ; //X3_TITULO
		'Ctd. Dev.'																, ; //X3_TITSPA
		'Ret. Amt'																, ; //X3_TITENG
		'Qtde. Dev. Fam. Mat.'													, ; //X3_DESCRIC
		'Ctd. Dev. Fam. Mat.'													, ; //X3_DESCSPA
		'Ret. Mat. Fam. Amt'													, ; //X3_DESCENG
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
		'HL6'																	, ; //X3_ARQUIVO
		'37'																	, ; //X3_ORDEM
		'HL6_ROTA'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Rota'																	, ; //X3_TITULO
		'Ruta'																	, ; //X3_TITSPA
		'Route'																	, ; //X3_TITENG
		'Rota'																	, ; //X3_DESCRIC
		'Ruta'																	, ; //X3_DESCSPA
		'Route'																	, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HL6'																	, ; //X3_ARQUIVO
		'38'																	, ; //X3_ORDEM
		'HL6_CANALV'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Canal de Ven'															, ; //X3_TITULO
		'Canal de Ven'															, ; //X3_TITSPA
		'SalesChannel'															, ; //X3_TITENG
		'Canal de Venda'														, ; //X3_DESCRIC
		'Canal de Venta'														, ; //X3_DESCSPA
		'Sales Channel'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HL6'																	, ; //X3_ARQUIVO
		'39'																	, ; //X3_ORDEM
		'HL6_REGCOM'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Região Com'															, ; //X3_TITULO
		'Region Com'															, ; //X3_TITSPA
		'Trade Region'															, ; //X3_TITENG
		'Região Comercial'														, ; //X3_DESCRIC
		'Region Comercial'														, ; //X3_DESCSPA
		'Trade Region'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HL6'																	, ; //X3_ARQUIVO
		'40'																	, ; //X3_ORDEM
		'HL6_MICREG'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Microrregião'															, ; //X3_TITULO
		'Microrregion'															, ; //X3_TITSPA
		'Microregion'															, ; //X3_TITENG
		'Microrregião'															, ; //X3_DESCRIC
		'Microrregion'															, ; //X3_DESCSPA
		'Microregion'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HL6'																	, ; //X3_ARQUIVO
		'41'																	, ; //X3_ORDEM
		'HL6_SEQDEV'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Núm Item Doc'															, ; //X3_TITULO
		'Num Item Doc'															, ; //X3_TITSPA
		'Doc Item Nr'															, ; //X3_TITENG
		'Número do Item do Documen'												, ; //X3_DESCRIC
		'Numero de Item de Doc.'												, ; //X3_DESCSPA
		'Document Item Number'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HL6'																	, ; //X3_ARQUIVO
		'42'																	, ; //X3_ORDEM
		'HL6_SEQNF'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		12																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Núm Item NF'															, ; //X3_TITULO
		'Num Item Fac'															, ; //X3_TITSPA
		'Inv. Item Nr'															, ; //X3_TITENG
		'Número do Item da NF'													, ; //X3_DESCRIC
		'Numero de Item de Fac'													, ; //X3_DESCSPA
		'Invoice Item Number'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HL6'																	, ; //X3_ARQUIVO
		'43'																	, ; //X3_ORDEM
		'HL6_REFER'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Referência'															, ; //X3_TITULO
		'Referencia'															, ; //X3_TITSPA
		'Reference'																, ; //X3_TITENG
		'Referência'															, ; //X3_DESCRIC
		'Referencia'															, ; //X3_DESCSPA
		'Reference'																, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HL6'																	, ; //X3_ARQUIVO
		'44'																	, ; //X3_ORDEM
		'HL6_VICMSS'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl ICMS Sb D'															, ; //X3_TITULO
		'Vl ICMS Sb D'															, ; //X3_TITSPA
		'VI ICMS R Su'															, ; //X3_TITENG
		'Vl ICMS Subst Devolução'												, ; //X3_DESCRIC
		'Vl ICMS Sust Devolucion'												, ; //X3_DESCSPA
		'VI ICMS Return Substituti'												, ; //X3_DESCENG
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
		'HL6'																	, ; //X3_ARQUIVO
		'45'																	, ; //X3_ORDEM
		'HL6_VDESDV'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Desc Dev'															, ; //X3_TITULO
		'Vl Desc Dev'															, ; //X3_TITSPA
		'VI Ret Disco'															, ; //X3_TITENG
		'Vl Desconto Devolução'													, ; //X3_DESCRIC
		'Vl Descuento Devolucion'												, ; //X3_DESCSPA
		'VI Return Discount'													, ; //X3_DESCENG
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
		'HL6'																	, ; //X3_ARQUIVO
		'46'																	, ; //X3_ORDEM
		'HL6_VINSSD'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl INSS Devo'															, ; //X3_TITULO
		'Vl INSS Devo'															, ; //X3_TITSPA
		'VI NSS Ret.'															, ; //X3_TITENG
		'Vl INSS Devolução'														, ; //X3_DESCRIC
		'Vl INSS Devolucion'													, ; //X3_DESCSPA
		'VI INSS Return'														, ; //X3_DESCENG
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
	// Tabela HL7
	//
	aAdd( aSX3, { ;
		'HL7'																	, ; //X3_ARQUIVO
		'33'																	, ; //X3_ORDEM
		'HL7_CANALV'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Canal de Ven'															, ; //X3_TITULO
		'Canal de Ven'															, ; //X3_TITSPA
		'SalesChannel'															, ; //X3_TITENG
		'Canal de Venda'														, ; //X3_DESCRIC
		'Canal de Venta'														, ; //X3_DESCSPA
		'Sales Channel'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HL7'																	, ; //X3_ARQUIVO
		'34'																	, ; //X3_ORDEM
		'HL7_REGCOM'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Região Com'															, ; //X3_TITULO
		'Region Com'															, ; //X3_TITSPA
		'Trade Region'															, ; //X3_TITENG
		'Região Comercial'														, ; //X3_DESCRIC
		'Region Comercial'														, ; //X3_DESCSPA
		'Trade Region'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HL7'																	, ; //X3_ARQUIVO
		'35'																	, ; //X3_ORDEM
		'HL7_MICREG'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Microrregião'															, ; //X3_TITULO
		'Microrregion'															, ; //X3_TITSPA
		'Microregion'															, ; //X3_TITENG
		'Microrregião'															, ; //X3_DESCRIC
		'Microrregion'															, ; //X3_DESCSPA
		'Microregion'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HL7'																	, ; //X3_ARQUIVO
		'36'																	, ; //X3_ORDEM
		'HL7_ROTA'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Rota'																	, ; //X3_TITULO
		'Ruta'																	, ; //X3_TITSPA
		'Route'																	, ; //X3_TITENG
		'Rota'																	, ; //X3_DESCRIC
		'Ruta'																	, ; //X3_DESCSPA
		'Route'																	, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HL7'																	, ; //X3_ARQUIVO
		'37'																	, ; //X3_ORDEM
		'HL7_REFER'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Referência'															, ; //X3_TITULO
		'Referencia'															, ; //X3_TITSPA
		'Reference'																, ; //X3_TITENG
		'Referência'															, ; //X3_DESCRIC
		'Referencia'															, ; //X3_DESCSPA
		'Reference'																, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HL7'																	, ; //X3_ARQUIVO
		'38'																	, ; //X3_ORDEM
		'HL7_NMITEN'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Núm do Item'															, ; //X3_TITULO
		'Num de Item'															, ; //X3_TITSPA
		'Item Number'															, ; //X3_TITENG
		'Número do Item'														, ; //X3_DESCRIC
		'Numero de Item'														, ; //X3_DESCSPA
		'Item Number'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HL7'																	, ; //X3_ARQUIVO
		'39'																	, ; //X3_ORDEM
		'HL7_NMPRIO'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		4																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Priorida Ped'															, ; //X3_TITULO
		'Priorida Ped'															, ; //X3_TITSPA
		'OrdrPriority'															, ; //X3_TITENG
		'Prioridade do Pedido'													, ; //X3_DESCRIC
		'Prioridad de Pedido'													, ; //X3_DESCSPA
		'Priority of Order'														, ; //X3_DESCENG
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
	
	aAdd( aSX3, { ;
		'HL7'																	, ; //X3_ARQUIVO
		'40'																	, ; //X3_ORDEM
		'HL7_TRARED'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Transp Redes'															, ; //X3_TITULO
		'Transp Redes'															, ; //X3_TITSPA
		'RedspCarrier'															, ; //X3_TITENG
		'Transportadora Redespacho'												, ; //X3_DESCRIC
		'Transportadora Redespacho'												, ; //X3_DESCSPA
		'Redispatch Carrier'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HL7'																	, ; //X3_ARQUIVO
		'41'																	, ; //X3_ORDEM
		'HL7_STPEDV'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		20																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Situação Ped'															, ; //X3_TITULO
		'Situac. Pedi'															, ; //X3_TITSPA
		'Order Status'															, ; //X3_TITENG
		'Situação do Pedido'													, ; //X3_DESCRIC
		'Situacion de Pedido'													, ; //X3_DESCSPA
		'Status of Order'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HL7'																	, ; //X3_ARQUIVO
		'42'																	, ; //X3_ORDEM
		'HL7_STITPV'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		20																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Sit Item Ped'															, ; //X3_TITULO
		'Sit Item Ped'															, ; //X3_TITSPA
		'Pur.ItemStat'															, ; //X3_TITENG
		'Situação do Item do Pedid'												, ; //X3_DESCRIC
		'Situacion de Item Pedido'												, ; //X3_DESCSPA
		'Purchase Item Status'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HL7'																	, ; //X3_ARQUIVO
		'43'																	, ; //X3_ORDEM
		'HL7_TPCPIT'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		20																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo de Item'															, ; //X3_TITULO
		'Tipo de Item'															, ; //X3_TITSPA
		'Item Type'																, ; //X3_TITENG
		'Tipo de Item do Pedido'												, ; //X3_DESCRIC
		'Tipo de Item de Pedido'												, ; //X3_DESCSPA
		'Purchase Item Type'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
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
	// Tabela HL9
	//
	aAdd( aSX3, { ;
		'HL9'																	, ; //X3_ARQUIVO
		'12'																	, ; //X3_ORDEM
		'HL9_VCTBRL'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Contábil'															, ; //X3_TITULO
		'Vl Contable'															, ; //X3_TITSPA
		'Ledger Vl.'															, ; //X3_TITENG
		'Vl Contábil Real'														, ; //X3_DESCRIC
		'Vl Contable Real'														, ; //X3_DESCSPA
		'Real Ledger Vl.'														, ; //X3_DESCENG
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
		'HL9'																	, ; //X3_ARQUIVO
		'13'																	, ; //X3_ORDEM
		'HL9_VSDINI'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Saldo Ini'															, ; //X3_TITULO
		'Vl Saldo Ini'															, ; //X3_TITSPA
		'Init Bal. Vl'															, ; //X3_TITENG
		'Vl Saldo Inicial Real'													, ; //X3_DESCRIC
		'Vl Saldo Inicial Real'													, ; //X3_DESCSPA
		'Real Initial Balance Vl.'												, ; //X3_DESCENG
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
		'HL9'																	, ; //X3_ARQUIVO
		'14'																	, ; //X3_ORDEM
		'HL9_VDREAL'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Débito Re'															, ; //X3_TITULO
		'Vl Debito Re'															, ; //X3_TITSPA
		'Real Deb. Vl'															, ; //X3_TITENG
		'Vl Débito Real'														, ; //X3_DESCRIC
		'Vl Debito Real'														, ; //X3_DESCSPA
		'Real Debit Vl.'														, ; //X3_DESCENG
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
		'HL9'																	, ; //X3_ARQUIVO
		'15'																	, ; //X3_ORDEM
		'HL9_VCREAL'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Crédito R'															, ; //X3_TITULO
		'Vl Credito R'															, ; //X3_TITSPA
		'Real Cred. V'															, ; //X3_TITENG
		'Vl Crédito Real'														, ; //X3_DESCRIC
		'Vl Credito Real'														, ; //X3_DESCSPA
		'Real Credit Vl.'														, ; //X3_DESCENG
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
		'HL9'																	, ; //X3_ARQUIVO
		'16'																	, ; //X3_ORDEM
		'HL9_VSDFIN'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Saldo'																, ; //X3_TITULO
		'Vl Saldo'																, ; //X3_TITSPA
		'Balance Vl'															, ; //X3_TITENG
		'Vl Saldo Final Real'													, ; //X3_DESCRIC
		'Vl Saldo Final Real'													, ; //X3_DESCSPA
		'Real Final Balance Vl.'												, ; //X3_DESCENG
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
		'HL9'																	, ; //X3_ARQUIVO
		'18'																	, ; //X3_ORDEM
		'HL9_CNARIO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cenário Cont'															, ; //X3_TITULO
		'Esce. Contab'															, ; //X3_TITSPA
		'AcctScenario'															, ; //X3_TITENG
		'Cenário Contábil'														, ; //X3_DESCRIC
		'Escenario Contable'													, ; //X3_DESCSPA
		'Accounting Scenario'													, ; //X3_DESCENG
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
		'HL9'																	, ; //X3_ARQUIVO
		'19'																	, ; //X3_ORDEM
		'HL9_UNIORG'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Unid Organiz'															, ; //X3_TITULO
		'Unid Organiz'															, ; //X3_TITSPA
		'OrgnztnlUnit'															, ; //X3_TITENG
		'Unidade Organizacional'												, ; //X3_DESCRIC
		'Unidad Organizacional'													, ; //X3_DESCSPA
		'Organizational Unit'													, ; //X3_DESCENG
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
		'HL9'																	, ; //X3_ARQUIVO
		'20'																	, ; //X3_ORDEM
		'HL9_PROJET'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Projeto'																, ; //X3_TITULO
		'Proyecto'																, ; //X3_TITSPA
		'Project'																, ; //X3_TITENG
		'Projeto'																, ; //X3_DESCRIC
		'Proyecto'																, ; //X3_DESCSPA
		'Project'																, ; //X3_DESCENG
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
		'HL9'																	, ; //X3_ARQUIVO
		'21'																	, ; //X3_ORDEM
		'HL9_VAPURA'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Apura Res'															, ; //X3_TITULO
		'Vl Calc. Res'															, ; //X3_TITSPA
		'VI Res.Calc.'															, ; //X3_TITENG
		'Vl Apuração Resultado'													, ; //X3_DESCRIC
		'Vl Calculo Resultado'													, ; //X3_DESCSPA
		'Vl Result Calculation'													, ; //X3_DESCENG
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
		'HL9'																	, ; //X3_ARQUIVO
		'22'																	, ; //X3_ORDEM
		'HL9_ITMCTB'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Item Contábi'															, ; //X3_TITULO
		'Item Contabl'															, ; //X3_TITSPA
		'Acc. Item'																, ; //X3_TITENG
		'Item Contábil'															, ; //X3_DESCRIC
		'Item Contable'															, ; //X3_DESCSPA
		'Accounting Item'														, ; //X3_DESCENG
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
		'N'																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'HL9'																	, ; //X3_ARQUIVO
		'23'																	, ; //X3_ORDEM
		'HL9_CLVL'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Classe Valor'															, ; //X3_TITULO
		'Clase Valor'															, ; //X3_TITSPA
		'Value Class'															, ; //X3_TITENG
		'Classe Valor'															, ; //X3_DESCRIC
		'Clase Valor'															, ; //X3_DESCSPA
		'Value Class'															, ; //X3_DESCENG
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
	// Tabela HLA
	//
	aAdd( aSX3, { ;
		'HLA'																	, ; //X3_ARQUIVO
		'11'																	, ; //X3_ORDEM
		'HLA_VRLMES'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Valor Mensal'															, ; //X3_TITULO
		'Val. Mensual'															, ; //X3_TITSPA
		'Monthly Vl'															, ; //X3_TITENG
		'Vl Realizado Mensal'													, ; //X3_DESCRIC
		'Vl Realizado Mensual'													, ; //X3_DESCSPA
		'Monthly Perf Vl'														, ; //X3_DESCENG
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
		'HLA'																	, ; //X3_ARQUIVO
		'12'																	, ; //X3_ORDEM
		'HLA_VRLMSA'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Valor Acum'															, ; //X3_TITULO
		'Valor Acum'															, ; //X3_TITSPA
		'Accr Vl'																, ; //X3_TITENG
		'Vl Realizado Mensal Acumu'												, ; //X3_DESCRIC
		'Vl Realizado Mensual Acum'												, ; //X3_DESCSPA
		'Acc Month Perf Vl'														, ; //X3_DESCENG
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
		'HLA'																	, ; //X3_ARQUIVO
		'14'																	, ; //X3_ORDEM
		'HLA_CNARIO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cenário Cont'															, ; //X3_TITULO
		'Esc. Contab'															, ; //X3_TITSPA
		'AcctScenario'															, ; //X3_TITENG
		'Cenário Contábil'														, ; //X3_DESCRIC
		'Escenario Contable'													, ; //X3_DESCSPA
		'Accounting Scenario'													, ; //X3_DESCENG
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
		'HLA'																	, ; //X3_ARQUIVO
		'15'																	, ; //X3_ORDEM
		'HLA_UNIORG'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Unid Organiz'															, ; //X3_TITULO
		'Unid Organiz'															, ; //X3_TITSPA
		'OrgnztnlUnit'															, ; //X3_TITENG
		'Unidade Organizacional'												, ; //X3_DESCRIC
		'Unidad Organizacional'													, ; //X3_DESCSPA
		'Organizational Unit'													, ; //X3_DESCENG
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
		'HLA'																	, ; //X3_ARQUIVO
		'16'																	, ; //X3_ORDEM
		'HLA_PROJET'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Projeto'																, ; //X3_TITULO
		'Proyecto'																, ; //X3_TITSPA
		'Project'																, ; //X3_TITENG
		'Projeto'																, ; //X3_DESCRIC
		'Proyecto'																, ; //X3_DESCSPA
		'Project'																, ; //X3_DESCENG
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
	// Tabela HLC
	//
	aAdd( aSX3, { ;
		'HLC'																	, ; //X3_ARQUIVO
		'12'																	, ; //X3_ORDEM
		'HLC_VORCAD'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Orçado'																, ; //X3_TITULO
		'Vl Presup'																, ; //X3_TITSPA
		'Budget Vl'																, ; //X3_TITENG
		'Vl Orçado'																, ; //X3_DESCRIC
		'Vl Presupuestado'														, ; //X3_DESCSPA
		'Budgeted Vl'															, ; //X3_DESCENG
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
		'HLC'																	, ; //X3_ARQUIVO
		'13'																	, ; //X3_ORDEM
		'HLC_VEMPEN'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Empenhado'															, ; //X3_TITULO
		'Vl Reservado'															, ; //X3_TITSPA
		'Pledged Vl'															, ; //X3_TITENG
		'Vl Empenhado'															, ; //X3_DESCRIC
		'Vl Reservado'															, ; //X3_DESCSPA
		'Pledged Vl.'															, ; //X3_DESCENG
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
		'HLC'																	, ; //X3_ARQUIVO
		'15'																	, ; //X3_ORDEM
		'HLC_CNORCA'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cenário Orça'															, ; //X3_TITULO
		'Escena Pres.'															, ; //X3_TITSPA
		'BudgetScenar'															, ; //X3_TITENG
		'Cenário Orçamentário'													, ; //X3_DESCRIC
		'Escenario de Presupuesto'												, ; //X3_DESCSPA
		'Budget Scenario'														, ; //X3_DESCENG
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
		'HLC'																	, ; //X3_ARQUIVO
		'16'																	, ; //X3_ORDEM
		'HLC_UNORCA'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Unidade Orça'															, ; //X3_TITULO
		'Unidad Pres.'															, ; //X3_TITSPA
		'Budget Unit'															, ; //X3_TITENG
		'Unidade Orçamentária'													, ; //X3_DESCRIC
		'Unidad de Presupuesto'													, ; //X3_DESCSPA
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
		'HLC'																	, ; //X3_ARQUIVO
		'17'																	, ; //X3_ORDEM
		'HLC_SQORCA'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Seq Orçament'															, ; //X3_TITULO
		'Sec. Presup.'															, ; //X3_TITSPA
		'BudgetSequnc'															, ; //X3_TITENG
		'Sequência Orçamento'													, ; //X3_DESCRIC
		'Secuencia Presupuesto'													, ; //X3_DESCSPA
		'Budget Sequence'														, ; //X3_DESCENG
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
		'HLC'																	, ; //X3_ARQUIVO
		'18'																	, ; //X3_ORDEM
		'HLC_VSORCA'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Versão Orçam'															, ; //X3_TITULO
		'Version Pres'															, ; //X3_TITSPA
		'Budget Versn'															, ; //X3_TITENG
		'Versão Orçamento'														, ; //X3_DESCRIC
		'Version Presupuesto'													, ; //X3_DESCSPA
		'Budget Version'														, ; //X3_DESCENG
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
		'HLC'																	, ; //X3_ARQUIVO
		'19'																	, ; //X3_ORDEM
		'HLC_UNIORG'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Unid Organiz'															, ; //X3_TITULO
		'Unid Organiz'															, ; //X3_TITSPA
		'OrgnztnlUnit'															, ; //X3_TITENG
		'Unidade Organizacional'												, ; //X3_DESCRIC
		'Unidad Organizacional'													, ; //X3_DESCSPA
		'Organizational Unit'													, ; //X3_DESCENG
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
		'HLC'																	, ; //X3_ARQUIVO
		'20'																	, ; //X3_ORDEM
		'HLC_PROJET'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Projeto'																, ; //X3_TITULO
		'Proyecto'																, ; //X3_TITSPA
		'Project'																, ; //X3_TITENG
		'Projeto'																, ; //X3_DESCRIC
		'Proyecto'																, ; //X3_DESCSPA
		'Project'																, ; //X3_DESCENG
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
		'HLC'																	, ; //X3_ARQUIVO
		'21'																	, ; //X3_ORDEM
		'HLC_CNARIO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cenário Cont'															, ; //X3_TITULO
		'Escena Cnt'															, ; //X3_TITSPA
		'AcctScenario'															, ; //X3_TITENG
		'Cenário Contábil'														, ; //X3_DESCRIC
		'Escenario Contable'													, ; //X3_DESCSPA
		'Accounting Scenario'													, ; //X3_DESCENG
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
		'HLC'																	, ; //X3_ARQUIVO
		'22'																	, ; //X3_ORDEM
		'HLC_VCTBRL'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Contá Rea'															, ; //X3_TITULO
		'Vl Conta Rea'															, ; //X3_TITSPA
		'R.Ledger VI'															, ; //X3_TITENG
		'Vl Contábil Real'														, ; //X3_DESCRIC
		'Vl Contable Real'														, ; //X3_DESCSPA
		'Real Ledger VI'														, ; //X3_DESCENG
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
		'HLC'																	, ; //X3_ARQUIVO
		'23'																	, ; //X3_ORDEM
		'HLC_CLVL'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Classe Valor'															, ; //X3_TITULO
		'Clase Valor'															, ; //X3_TITSPA
		'Value Class'															, ; //X3_TITENG
		'Classe Valor'															, ; //X3_DESCRIC
		'Clase Valor'															, ; //X3_DESCSPA
		'Value Class'															, ; //X3_DESCENG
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
		'HLC'																	, ; //X3_ARQUIVO
		'24'																	, ; //X3_ORDEM
		'HLC_ITMCTB'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Item Contábi'															, ; //X3_TITULO
		'Item Contabl'															, ; //X3_TITSPA
		'Acc. Item'																, ; //X3_TITENG
		'Item Contábil'															, ; //X3_DESCRIC
		'Item Contable'															, ; //X3_DESCSPA
		'Accounting Item'														, ; //X3_DESCENG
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
	// Tabela HLD
	//
	aAdd( aSX3, { ;
		'HLD'																	, ; //X3_ARQUIVO
		'18'																	, ; //X3_ORDEM
		'HLD_VCOMPR'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Comprado'															, ; //X3_TITULO
		'Vl Comprado'															, ; //X3_TITSPA
		'Purchased Vl'															, ; //X3_TITENG
		'Vl Comprado'															, ; //X3_DESCRIC
		'Vl Comprado'															, ; //X3_DESCSPA
		'Purchased Vl'															, ; //X3_DESCENG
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
		'HLD'																	, ; //X3_ARQUIVO
		'19'																	, ; //X3_ORDEM
		'HLD_VVECTO'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Venciment'															, ; //X3_TITULO
		'Vl Vencimien'															, ; //X3_TITSPA
		'Exp. Vl'																, ; //X3_TITENG
		'Vl Vencimento'															, ; //X3_DESCRIC
		'Vl Vencimiento'														, ; //X3_DESCSPA
		'Expiration Vl'															, ; //X3_DESCENG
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
		'HLD'																	, ; //X3_ARQUIVO
		'21'																	, ; //X3_ORDEM
		'HLD_GRPFOR'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Grupo Fornec'															, ; //X3_TITULO
		'Grupo Prov.'															, ; //X3_TITSPA
		'Supplier Grp'															, ; //X3_TITENG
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
		'HLD'																	, ; //X3_ARQUIVO
		'22'																	, ; //X3_ORDEM
		'HLD_VSUBVC'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Subs Venc'															, ; //X3_TITULO
		'Vl Sus Venc'															, ; //X3_TITSPA
		'VI Subs Due'															, ; //X3_TITENG
		'Vl Substituição Venciment'												, ; //X3_DESCRIC
		'Vl Sustituc. Vencimiento'												, ; //X3_DESCSPA
		'Vl Substituition Due Date'												, ; //X3_DESCENG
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
	// Tabela HLE
	//
	aAdd( aSX3, { ;
		'HLE'																	, ; //X3_ARQUIVO
		'19'																	, ; //X3_ORDEM
		'HLE_VFATUR'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Faturado'															, ; //X3_TITULO
		'Val Facturad'															, ; //X3_TITSPA
		'Invcd Value'															, ; //X3_TITENG
		'Vl Faturado'															, ; //X3_DESCRIC
		'Val Facturado'															, ; //X3_DESCSPA
		'Invoiced Value'														, ; //X3_DESCENG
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
		'HLE'																	, ; //X3_ARQUIVO
		'21'																	, ; //X3_ORDEM
		'HLE_VVECTO'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Venciment'															, ; //X3_TITULO
		'Val Vto'																, ; //X3_TITSPA
		'Due Date Val'															, ; //X3_TITENG
		'Vl Vencimento'															, ; //X3_DESCRIC
		'Val Vencimiento'														, ; //X3_DESCSPA
		'Due Date Value'														, ; //X3_DESCENG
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
		'HLE'																	, ; //X3_ARQUIVO
		'22'																	, ; //X3_ORDEM
		'HLE_GRPCLI'															, ; //X3_CAMPO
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
		'HLE'																	, ; //X3_ARQUIVO
		'23'																	, ; //X3_ORDEM
		'HLE_VSUBVC'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Subs Venc'															, ; //X3_TITULO
		'Vl Sus Venc'															, ; //X3_TITSPA
		'VI Subs Due'															, ; //X3_TITENG
		'Vl Substituição Venciment'												, ; //X3_DESCRIC
		'Vl Sustituc Vencimiento'												, ; //X3_DESCSPA
		'Vl Substituition Due Date'												, ; //X3_DESCENG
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
	// Tabela HLF
	//
	aAdd( aSX3, { ;
		'HLF'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'HLF_LINPRO'															, ; //X3_CAMPO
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
		'HLF'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'HLF_ISTCIA'															, ; //X3_CAMPO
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
		'HLF'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'HLF_EMPRES'															, ; //X3_CAMPO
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
		'HLF'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'HLF_FILIAL'															, ; //X3_CAMPO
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
		'HLF'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'HLF_ESTABL'															, ; //X3_CAMPO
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
		'HLF'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'HLF_GRAINS'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Grau Instruç'															, ; //X3_TITULO
		'Grado Instr'															, ; //X3_TITSPA
		'EducatnLevel'															, ; //X3_TITENG
		'Grau de Instrução'														, ; //X3_DESCRIC
		'Grado de Instruccion'													, ; //X3_DESCSPA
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
		'HLF'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'HLF_NIVHIE'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Nível Hierar'															, ; //X3_TITULO
		'Nivel Jerarq'															, ; //X3_TITSPA
		'HierarchLevl'															, ; //X3_TITENG
		'Nível Hierarquico'														, ; //X3_DESCRIC
		'Nivel Jerarquico'														, ; //X3_DESCSPA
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
		'HLF'																	, ; //X3_ARQUIVO
		'08'																	, ; //X3_ORDEM
		'HLF_SINDIC'															, ; //X3_CAMPO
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
		'HLF'																	, ; //X3_ARQUIVO
		'09'																	, ; //X3_ORDEM
		'HLF_SITCLB'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Situa Colabo'															, ; //X3_TITULO
		'Situa Colabo'															, ; //X3_TITSPA
		'CollabStatus'															, ; //X3_TITENG
		'Situação Colaborador'													, ; //X3_DESCRIC
		'Situacion Colaborador'													, ; //X3_DESCSPA
		'Collaborator Status'													, ; //X3_DESCENG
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
		'HLF'																	, ; //X3_ARQUIVO
		'10'																	, ; //X3_ORDEM
		'HLF_TPCASA'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tempo Casa'															, ; //X3_TITULO
		'Tiempo Casa'															, ; //X3_TITSPA
		'Company Time'															, ; //X3_TITENG
		'Tempo Casa'															, ; //X3_DESCRIC
		'Tiempo Casa'															, ; //X3_DESCSPA
		'Time at Company'														, ; //X3_DESCENG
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
		'HLF'																	, ; //X3_ARQUIVO
		'11'																	, ; //X3_ORDEM
		'HLF_TPCARG'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tempo Cargo'															, ; //X3_TITULO
		'Tiempo Cargo'															, ; //X3_TITSPA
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
		'HLF'																	, ; //X3_ARQUIVO
		'12'																	, ; //X3_ORDEM
		'HLF_SECAO'																, ; //X3_CAMPO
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
		'HLF'																	, ; //X3_ARQUIVO
		'13'																	, ; //X3_ORDEM
		'HLF_DTPROC'															, ; //X3_CAMPO
		'D'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Dt Aber Proc'															, ; //X3_TITULO
		'Fc Aper Proc'															, ; //X3_TITSPA
		'FilAdmProc'															, ; //X3_TITENG
		'Data Abertura do Processo'												, ; //X3_DESCRIC
		'Fecha Apertura de Proceso'												, ; //X3_DESCSPA
		'Fill Adm  Proceedings Dat'												, ; //X3_DESCENG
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
		'HLF'																	, ; //X3_ARQUIVO
		'14'																	, ; //X3_ORDEM
		'HLF_DTFIMP'															, ; //X3_CAMPO
		'D'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Dt Ence Proc'															, ; //X3_TITULO
		'Fch FIn Proc'															, ; //X3_TITSPA
		'ProcClosngDt'															, ; //X3_TITENG
		'Data Encerramento Process'												, ; //X3_DESCRIC
		'Fecha finalizacion proces'												, ; //X3_DESCSPA
		'Process Closing Date'													, ; //X3_DESCENG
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
		'HLF'																	, ; //X3_ARQUIVO
		'15'																	, ; //X3_ORDEM
		'HLF_DATA'																, ; //X3_CAMPO
		'D'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Data Reclama'															, ; //X3_TITULO
		'Fecha Reclam'															, ; //X3_TITSPA
		'Complnt Date'															, ; //X3_TITENG
		'Data da Reclamação'													, ; //X3_DESCRIC
		'Fecha de Reclamacion'													, ; //X3_DESCSPA
		'Date of Complaint'														, ; //X3_DESCENG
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
		'HLF'																	, ; //X3_ARQUIVO
		'16'																	, ; //X3_ORDEM
		'HLF_NUMPRC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		30																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Núm Processo'															, ; //X3_TITULO
		'Num Proceso'															, ; //X3_TITSPA
		'Process #'																, ; //X3_TITENG
		'Número Processo'														, ; //X3_DESCRIC
		'Numero Proceso'														, ; //X3_DESCSPA
		'Process Number'														, ; //X3_DESCENG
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
		'HLF'																	, ; //X3_ARQUIVO
		'17'																	, ; //X3_ORDEM
		'HLF_QTRECL'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Qtde Reclama'															, ; //X3_TITULO
		'Ctd Reclama'															, ; //X3_TITSPA
		'Complaints'															, ; //X3_TITENG
		'Qtde Reclamações'														, ; //X3_DESCRIC
		'Ctd Reclamaciones'														, ; //X3_DESCSPA
		'Quantity of Complaints'												, ; //X3_DESCENG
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
		'HLF'																	, ; //X3_ARQUIVO
		'28'																	, ; //X3_ORDEM
		'HLF_COLREC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Reclamante'															, ; //X3_TITULO
		'Reclamante'															, ; //X3_TITSPA
		'Claimant'																, ; //X3_TITENG
		'Reclamante'															, ; //X3_DESCRIC
		'Reclamante'															, ; //X3_DESCSPA
		'Claimant'																, ; //X3_DESCENG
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
	// Tabela HLG
	//
	aAdd( aSX3, { ;
		'HLG'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'HLG_LINPRO'															, ; //X3_CAMPO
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
		'HLG'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'HLG_ISTCIA'															, ; //X3_CAMPO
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
		'HLG'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'HLG_EMPRES'															, ; //X3_CAMPO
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
		'HLG'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'HLG_FILIAL'															, ; //X3_CAMPO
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
		'HLG'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'HLG_ESTABL'															, ; //X3_CAMPO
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
		'HLG'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'HLG_COLABR'															, ; //X3_CAMPO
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
		'HLG'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'HLG_GRAINS'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Grau Instruç'															, ; //X3_TITULO
		'Grado Instr'															, ; //X3_TITSPA
		'EducatnLevel'															, ; //X3_TITENG
		'Grau de Instrução'														, ; //X3_DESCRIC
		'Grado de Instruccion'													, ; //X3_DESCSPA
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
		'HLG'																	, ; //X3_ARQUIVO
		'08'																	, ; //X3_ORDEM
		'HLG_NIVHIE'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Nível Hierar'															, ; //X3_TITULO
		'Nivel Jerarq'															, ; //X3_TITSPA
		'HierarchLevl'															, ; //X3_TITENG
		'Nível Hierarquico'														, ; //X3_DESCRIC
		'Nivel Jerarquico'														, ; //X3_DESCSPA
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
		'HLG'																	, ; //X3_ARQUIVO
		'09'																	, ; //X3_ORDEM
		'HLG_SINDIC'															, ; //X3_CAMPO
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
		'HLG'																	, ; //X3_ARQUIVO
		'10'																	, ; //X3_ORDEM
		'HLG_SECAO'																, ; //X3_CAMPO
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
		'HLG'																	, ; //X3_ARQUIVO
		'11'																	, ; //X3_ORDEM
		'HLG_DATA'																, ; //X3_CAMPO
		'D'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Dt Aber  Req'															, ; //X3_TITULO
		'Fc Aper Soli'															, ; //X3_TITSPA
		'FilAdmReq'																, ; //X3_TITENG
		'Data de Abertura Requisiç'												, ; //X3_DESCRIC
		'Fecha Apertura Solicitud'												, ; //X3_DESCSPA
		'Fil Adm Requisition Date'												, ; //X3_DESCENG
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
		'HLG'																	, ; //X3_ARQUIVO
		'12'																	, ; //X3_ORDEM
		'HLG_DTPREV'															, ; //X3_CAMPO
		'D'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Data Previst'															, ; //X3_TITULO
		'Fecha Previs'															, ; //X3_TITSPA
		'EstimateDate'															, ; //X3_TITENG
		'Data Prevista'															, ; //X3_DESCRIC
		'Fecha Prevista'														, ; //X3_DESCSPA
		'Estimated Date'														, ; //X3_DESCENG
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
		'HLG'																	, ; //X3_ARQUIVO
		'13'																	, ; //X3_ORDEM
		'HLG_QTDIAC'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Qtde Dias Co'															, ; //X3_TITULO
		'Ctd Dias Con'															, ; //X3_TITSPA
		'Am.Day.Contr'															, ; //X3_TITENG
		'Qtde de Dias para Contrat'												, ; //X3_DESCRIC
		'Ctd de Dias para Contrato'												, ; //X3_DESCSPA
		'Amount of days for Contra'												, ; //X3_DESCENG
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
		'HLG'																	, ; //X3_ARQUIVO
		'14'																	, ; //X3_ORDEM
		'HLG_VLSAL'																, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Valor Salári'															, ; //X3_TITULO
		'Valor Sueldo'															, ; //X3_TITSPA
		'Salary Value'															, ; //X3_TITENG
		'Valor Salário'															, ; //X3_DESCRIC
		'Valor Sueldo'															, ; //X3_DESCSPA
		'Salary Value'															, ; //X3_DESCENG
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
		'HLG'																	, ; //X3_ARQUIVO
		'15'																	, ; //X3_ORDEM
		'HLG_STAREQ'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Status Requi'															, ; //X3_TITULO
		'Estatus Soli'															, ; //X3_TITSPA
		'ReqstnStatus'															, ; //X3_TITENG
		'Status Requisição'														, ; //X3_DESCRIC
		'Estatus Solicitud'														, ; //X3_DESCSPA
		'Requisiton Status'														, ; //X3_DESCENG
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
		'HLG'																	, ; //X3_ARQUIVO
		'16'																	, ; //X3_ORDEM
		'HLG_TIPREQ'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo Requisi'															, ; //X3_TITULO
		'Tipo Solicit'															, ; //X3_TITSPA
		'RequistnType'															, ; //X3_TITENG
		'Tipo Requisição'														, ; //X3_DESCRIC
		'Tipo Solicitud'														, ; //X3_DESCSPA
		'Requisition Type'														, ; //X3_DESCENG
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
		'HLG'																	, ; //X3_ARQUIVO
		'17'																	, ; //X3_ORDEM
		'HLG_NUMREQ'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Número Requi'															, ; //X3_TITULO
		'Numero Solic'															, ; //X3_TITSPA
		'Requisition#'															, ; //X3_TITENG
		'Número da Requisição'													, ; //X3_DESCRIC
		'Numero de Solicitud'													, ; //X3_DESCSPA
		'Number of Requisition'													, ; //X3_DESCENG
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
		'HLG'																	, ; //X3_ARQUIVO
		'18'																	, ; //X3_ORDEM
		'HLG_QPOTDV'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Pot Desenvol'															, ; //X3_TITULO
		'Pot Desarrol'															, ; //X3_TITSPA
		'DvlpmtPotntl'															, ; //X3_TITENG
		'Potencial Desenvolvimento'												, ; //X3_DESCRIC
		'Potencial Desarrollo'													, ; //X3_DESCSPA
		'Development Potential'													, ; //X3_DESCENG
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
		'HLG'																	, ; //X3_ARQUIVO
		'29'																	, ; //X3_ORDEM
		'HLG_DTABRQ'															, ; //X3_CAMPO
		'D'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Dt Abert Req'															, ; //X3_TITULO
		'Fc Apert Req'															, ; //X3_TITSPA
		'Req Open. Dt'															, ; //X3_TITENG
		'Data Abertura Requisição'												, ; //X3_DESCRIC
		'Fecha Apertura Requis.'												, ; //X3_DESCSPA
		'Request Opening Date'													, ; //X3_DESCENG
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
		'HLG'																	, ; //X3_ARQUIVO
		'30'																	, ; //X3_ORDEM
		'HLG_MOEDA'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Moeda'																	, ; //X3_TITULO
		'Moneda'																, ; //X3_TITSPA
		'Currency'																, ; //X3_TITENG
		'Chave Moeda'															, ; //X3_DESCRIC
		'Clave Moneda'															, ; //X3_DESCSPA
		'Currency Key'															, ; //X3_DESCENG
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
	// Tabela HLH
	//
	aAdd( aSX3, { ;
		'HLH'																	, ; //X3_ARQUIVO
		'19'																	, ; //X3_ORDEM
		'HLH_VPRENT'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Prev Entr'															, ; //X3_TITULO
		'Vl Prev Entr'															, ; //X3_TITSPA
		'ForecstInflo'															, ; //X3_TITENG
		'Vl Previsto Entrada'													, ; //X3_DESCRIC
		'Vl Previsto Entrada'													, ; //X3_DESCSPA
		'Forecasted Inflow Value'												, ; //X3_DESCENG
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
		'HLH'																	, ; //X3_ARQUIVO
		'20'																	, ; //X3_ORDEM
		'HLH_VPRSAI'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Prev Saíd'															, ; //X3_TITULO
		'Vl Prev Sali'															, ; //X3_TITSPA
		'ForecstOutfl'															, ; //X3_TITENG
		'Vl Previsto Saída'														, ; //X3_DESCRIC
		'Vl Previsto Salida'													, ; //X3_DESCSPA
		'Forecasted Outflow Value'												, ; //X3_DESCENG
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
		'HLH'																	, ; //X3_ARQUIVO
		'21'																	, ; //X3_ORDEM
		'HLH_UCF'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Und Contr Fi'															, ; //X3_TITULO
		'Und Contr Fi'															, ; //X3_TITSPA
		'FinlCntrlUni'															, ; //X3_TITENG
		'Unidade Controle Financei'												, ; //X3_DESCRIC
		'Unidad Control Financiero'												, ; //X3_DESCSPA
		'Financial Control Unit'												, ; //X3_DESCENG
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
		'HLH'																	, ; //X3_ARQUIVO
		'22'																	, ; //X3_ORDEM
		'HLH_TFXFIN'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo Flxo Fi'															, ; //X3_TITULO
		'Tipo Fljo Fi'															, ; //X3_TITSPA
		'Cash Flow Tp'															, ; //X3_TITENG
		'Tipo Fluxo Financeiro'													, ; //X3_DESCRIC
		'Tipo Flujo Financiero'													, ; //X3_DESCSPA
		'Financial Flux Type'													, ; //X3_DESCENG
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
		'HLH'																	, ; //X3_ARQUIVO
		'23'																	, ; //X3_ORDEM
		'HLH_GRPCLI'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Grupo Client'															, ; //X3_TITULO
		'Grupo Client'															, ; //X3_TITSPA
		'Customer Grp'															, ; //X3_TITENG
		'Grupo de Cliente'														, ; //X3_DESCRIC
		'Grupo de Cliente'														, ; //X3_DESCSPA
		'Group of Custome'														, ; //X3_DESCENG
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
		'HLH'																	, ; //X3_ARQUIVO
		'24'																	, ; //X3_ORDEM
		'HLH_GRPFOR'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Grupo Fornec'															, ; //X3_TITULO
		'Grupo Prov.'															, ; //X3_TITSPA
		'Supplier Grp'															, ; //X3_TITENG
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
		'HLH'																	, ; //X3_ARQUIVO
		'25'																	, ; //X3_ORDEM
		'HLH_TPTRCX'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tp Trans Cai'															, ; //X3_TITULO
		'Tp Trans Caj'															, ; //X3_TITSPA
		'Cash Tran Tp'															, ; //X3_TITENG
		'Tipo Transação de Caixa -'												, ; //X3_DESCRIC
		'Tipo Transaccion de Caja'												, ; //X3_DESCSPA
		'Cash Transaction Type'													, ; //X3_DESCENG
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
		'HLH'																	, ; //X3_ARQUIVO
		'26'																	, ; //X3_ORDEM
		'HLH_SQFLCX'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		4																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Seq Fluxo'																, ; //X3_TITULO
		'Sec Flujo'																, ; //X3_TITSPA
		'CashflowSeqn'															, ; //X3_TITENG
		'Sequência Fluxo Caixa'													, ; //X3_DESCRIC
		'Secuencia Flujo Caja'													, ; //X3_DESCSPA
		'Cashflow Sequence'														, ; //X3_DESCENG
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
	
	aAdd( aSX3, { ;
		'HLH'																	, ; //X3_ARQUIVO
		'27'																	, ; //X3_ORDEM
		'HLH_FLUCXA'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Fluxo Caixa'															, ; //X3_TITULO
		'Flujo Caja'															, ; //X3_TITSPA
		'Cashflow'																, ; //X3_TITENG
		'Fluxo de Caixa'														, ; //X3_DESCRIC
		'Flujo de Caja'															, ; //X3_DESCSPA
		'Cashflow'																, ; //X3_DESCENG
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
	// Tabela HLI
	//
	aAdd( aSX3, { ;
		'HLI'																	, ; //X3_ARQUIVO
		'17'																	, ; //X3_ORDEM
		'HLI_VDESCR'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Desconto'															, ; //X3_TITULO
		'Vl Descuento'															, ; //X3_TITSPA
		'Disc Vl'																, ; //X3_TITENG
		'Vl do Desconto Recebido'												, ; //X3_DESCRIC
		'Vl Descuento Recibido'													, ; //X3_DESCSPA
		'Received Disc. Vl'														, ; //X3_DESCENG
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
		'HLI'																	, ; //X3_ARQUIVO
		'18'																	, ; //X3_ORDEM
		'HLI_VJUPAG'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Juros Pag'															, ; //X3_TITULO
		'Vl Inter. Pg'															, ; //X3_TITSPA
		'Vl Int Paid'															, ; //X3_TITENG
		'Vl dos Juros Pagos'													, ; //X3_DESCRIC
		'Vl de Interes Pagado'													, ; //X3_DESCSPA
		'Vl Interest Paid'														, ; //X3_DESCENG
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
		'HLI'																	, ; //X3_ARQUIVO
		'19'																	, ; //X3_ORDEM
		'HLI_VPAGO'																, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Pago'																, ; //X3_TITULO
		'Vl Pago'																, ; //X3_TITSPA
		'Paid Vl'																, ; //X3_TITENG
		'Vl Pago'																, ; //X3_DESCRIC
		'Vl Pagado'																, ; //X3_DESCSPA
		'Paid Value'															, ; //X3_DESCENG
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
		'HLI'																	, ; //X3_ARQUIVO
		'23'																	, ; //X3_ORDEM
		'HLI_GRPFOR'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Grupo Fornec'															, ; //X3_TITULO
		'Grupo Prov.'															, ; //X3_TITSPA
		'Supplier Grp'															, ; //X3_TITENG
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
		'HLI'																	, ; //X3_ARQUIVO
		'24'																	, ; //X3_ORDEM
		'HLI_SEQPAG'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Seq Pegament'															, ; //X3_TITULO
		'Secuen. Pago'															, ; //X3_TITSPA
		'PaymtSequnce'															, ; //X3_TITENG
		'Sequência Pagamento'													, ; //X3_DESCRIC
		'Secuencia Pago'														, ; //X3_DESCSPA
		'Payment Sequence'														, ; //X3_DESCENG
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
		'HLI'																	, ; //X3_ARQUIVO
		'25'																	, ; //X3_ORDEM
		'HLI_VSUBPG'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Subs Paga'															, ; //X3_TITULO
		'Vl Sus Pago'															, ; //X3_TITSPA
		'VI Subs. Pay'															, ; //X3_TITENG
		'Vl Substituição Pagamento'												, ; //X3_DESCRIC
		'Vl Sustitucion pago'													, ; //X3_DESCSPA
		'Vl Substituition Payment'												, ; //X3_DESCENG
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
	// Tabela HLJ
	//
	aAdd( aSX3, { ;
		'HLJ'																	, ; //X3_ARQUIVO
		'17'																	, ; //X3_ORDEM
		'HLJ_VDESCC'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Desconto'															, ; //X3_TITULO
		'Vl Descuento'															, ; //X3_TITSPA
		'Discount Vl'															, ; //X3_TITENG
		'Vl do Desconto Concedido'												, ; //X3_DESCRIC
		'Vl  Descuento Concedido'												, ; //X3_DESCSPA
		'Value of Discount Given'												, ; //X3_DESCENG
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
		'HLJ'																	, ; //X3_ARQUIVO
		'18'																	, ; //X3_ORDEM
		'HLJ_VJUREC'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Juros Rec'															, ; //X3_TITULO
		'Vl Inter Rec'															, ; //X3_TITSPA
		'Rec Int Vl'															, ; //X3_TITENG
		'Vl dos Juros Recebidos'												, ; //X3_DESCRIC
		'Vl de Interes Recibido'												, ; //X3_DESCSPA
		'Vl of Interest Received'												, ; //X3_DESCENG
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
		'HLJ'																	, ; //X3_ARQUIVO
		'19'																	, ; //X3_ORDEM
		'HLJ_VRCBDO'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Recebido'															, ; //X3_TITULO
		'Vl Recibido'															, ; //X3_TITSPA
		'Received Vl'															, ; //X3_TITENG
		'Vl Recebido'															, ; //X3_DESCRIC
		'Vl Recibido'															, ; //X3_DESCSPA
		'Received Vl'															, ; //X3_DESCENG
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
		'HLJ'																	, ; //X3_ARQUIVO
		'24'																	, ; //X3_ORDEM
		'HLJ_GRPCLI'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Grupo Client'															, ; //X3_TITULO
		'Grupo Client'															, ; //X3_TITSPA
		'CustomerGrp'															, ; //X3_TITENG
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
		'HLJ'																	, ; //X3_ARQUIVO
		'25'																	, ; //X3_ORDEM
		'HLJ_SEQREC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Seq Recebime'															, ; //X3_TITULO
		'Sec Cobro'																, ; //X3_TITSPA
		'RecptSequnce'															, ; //X3_TITENG
		'Sequência Recebimento'													, ; //X3_DESCRIC
		'Secuencia Cobro'														, ; //X3_DESCSPA
		'Receipt Sequence'														, ; //X3_DESCENG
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
		'HLJ'																	, ; //X3_ARQUIVO
		'26'																	, ; //X3_ORDEM
		'HLJ_VSUBRC'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vl Subs Rece'															, ; //X3_TITULO
		'Vl Sus Cobro'															, ; //X3_TITSPA
		'VI Subs.Rec.'															, ; //X3_TITENG
		'Vl Substituição Recebimen'												, ; //X3_DESCRIC
		'Vl Sustitucion Cobro'													, ; //X3_DESCSPA
		'Vl Substituition Receipt'												, ; //X3_DESCENG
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
	
Return aSX3