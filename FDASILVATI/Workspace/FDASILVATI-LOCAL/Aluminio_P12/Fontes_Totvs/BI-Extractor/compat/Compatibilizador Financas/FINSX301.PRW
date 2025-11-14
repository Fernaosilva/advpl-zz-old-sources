Function FINSX301()

	Local aSX3 := {}
	
	//
	// Tabela HLD
	//
	aAdd( aSX3, { ;
		'HLD'                                                      ,; //X3_ARQUIVO
		'20'                                                       ,; //X3_ORDEM
		'HLD_PRZVCT'                                               ,; //X3_CAMPO
		'N'                                                        ,; //X3_TIPO
		10                                                         ,; //X3_TAMANHO
		0                                                          ,; //X3_DECIMAL
		'Prz Vencimnt'                                             ,; //X3_TITULO
		'Plz Vencimnt'                                             ,; //X3_TITSPA
		'Due Date'                                                 ,; //X3_TITENG
		'Prazo de Vencimento'                                      ,; //X3_DESCRIC
		'Plazo de Vencimiento'                                     ,; //X3_DESCSPA
		'Due Date'                                                 ,; //X3_DESCENG
		'@E 9,999,999,999'                                         ,; //X3_PICTURE
		''                                                         ,; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)       ,; //X3_USADO
		''                                                         ,; //X3_RELACAO
		''                                                         ,; //X3_F3
		1                                                          ,; //X3_NIVEL
		Chr(128) + Chr(128)                                        ,; //X3_RESERV
		''                                                         ,; //X3_CHECK
		''                                                         ,; //X3_TRIGGER
		''                                                         ,; //X3_PROPRI
		''                                                         ,; //X3_BROWSE
		''                                                         ,; //X3_VISUAL
		''                                                         ,; //X3_CONTEXT
		''                                                         ,; //X3_OBRIGAT
		''                                                         ,; //X3_VLDUSER
		''                                                         ,; //X3_CBOX
		''                                                         ,; //X3_CBOXSPA
		''                                                         ,; //X3_CBOXENG
		''                                                         ,; //X3_PICTVAR
		''                                                         ,; //X3_WHEN
		''                                                         ,; //X3_INIBRW
		''                                                         ,; //X3_GRPSXG
		''                                                         ,; //X3_FOLDER
		'S'                                                        })//X3_PYME
			
    //
	// Tabela HLE
	//
	aAdd(aSX3,{;
		'HLE'                                                      ,; //X3_ARQUIVO
		'20'                                                       ,; //X3_ORDEM
		'HLE_PRZVCT'                                               ,; //X3_CAMPO
		'N'                                                        ,; //X3_TIPO
		10                                                         ,; //X3_TAMANHO
		0                                                          ,; //X3_DECIMAL
		'Prazo Vencim'                                             ,; //X3_TITULO
		'Plazo Vencim'                                             ,; //X3_TITSPA
		'Due Date'                                                 ,; //X3_TITENG
		'Prazo de Vencimento'                                      ,; //X3_DESCRIC
		'Plazo de Vencimiento'                                     ,; //X3_DESCSPA
		'Due Date'                                                 ,; //X3_DESCENG
		'@E 9,999,999,999'                                         ,; //X3_PICTURE
		''                                                         ,; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)       ,; //X3_USADO
		''                                                         ,; //X3_RELACAO
		''                                                         ,; //X3_F3
		1                                                          ,; //X3_NIVEL
		Chr(128) + Chr(128)                                        ,; //X3_RESERV
		''                                                         ,; //X3_CHECK
		''                                                         ,; //X3_TRIGGER
		''                                                         ,; //X3_PROPRI
		''                                                         ,; //X3_BROWSE
		''                                                         ,; //X3_VISUAL
		''                                                         ,; //X3_CONTEXT
		''                                                         ,; //X3_OBRIGAT
		''                                                         ,; //X3_VLDUSER
		''                                                         ,; //X3_CBOX
		''                                                         ,; //X3_CBOXSPA
		''                                                         ,; //X3_CBOXENG
		''                                                         ,; //X3_PICTVAR
		''                                                         ,; //X3_WHEN
		''                                                         ,; //X3_INIBRW
		''                                                         ,; //X3_GRPSXG
		''                                                         ,; //X3_FOLDER
		'S'                                                        }) //X3_PYME
			
    //
	// Tabela HLI
	//			
	aAdd(aSX3,{;
		'HLI'                                                      ,; //X3_ARQUIVO
		'16'                                                       ,; //X3_ORDEM
		'HLI_PRZPAG'                                               ,; //X3_CAMPO
		'N'                                                        ,; //X3_TIPO
		10                                                         ,; //X3_TAMANHO
		0                                                          ,; //X3_DECIMAL
		'Prz Pagament'                                             ,; //X3_TITULO
		'Plz Pago'                                                 ,; //X3_TITSPA
		'Payment Term'                                             ,; //X3_TITENG
		'Prazo de Pagamento'                                       ,; //X3_DESCRIC
		'Plazo de Pago'                                            ,; //X3_DESCSPA
		'Payment Term'                                             ,; //X3_DESCENG
		'@E 9,999,999,999'                                         ,; //X3_PICTURE
		''                                                         ,; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)       ,; //X3_USADO
		''                                                         ,; //X3_RELACAO
		''                                                         ,; //X3_F3
		1                                                          ,; //X3_NIVEL
		Chr(128) + Chr(128)                                        ,; //X3_RESERV
		''                                                         ,; //X3_CHECK
		''                                                         ,; //X3_TRIGGER
		''                                                         ,; //X3_PROPRI
		''                                                         ,; //X3_BROWSE
		''                                                         ,; //X3_VISUAL
		''                                                         ,; //X3_CONTEXT
		''                                                         ,; //X3_OBRIGAT
		''                                                         ,; //X3_VLDUSER
		''                                                         ,; //X3_CBOX
		''                                                         ,; //X3_CBOXSPA
		''                                                         ,; //X3_CBOXENG
		''                                                         ,; //X3_PICTVAR
		''                                                         ,; //X3_WHEN
		''                                                         ,; //X3_INIBRW
		''                                                         ,; //X3_GRPSXG
		''                                                         ,; //X3_FOLDER
		'S'                                                        }) //X3_PYME
			
	//
	// Tabela HLJ
	//	
	aAdd(aSX3,{;
		'HLJ'                                                      ,; //X3_ARQUIVO
		'20'                                                       ,; //X3_ORDEM
		'HLJ_PRZREC'                                               ,; //X3_CAMPO
		'N'                                                        ,; //X3_TIPO
		10                                                         ,; //X3_TAMANHO
		0                                                          ,; //X3_DECIMAL
		'Prz Recebim.'                                             ,; //X3_TITULO
		'Plz Recepcio'                                             ,; //X3_TITSPA
		'Receipt Per'                                              ,; //X3_TITENG
		'Prazo de Recebimento'                                     ,; //X3_DESCRIC
		'Plazo de Recepcion'                                       ,; //X3_DESCSPA
		'Receipt Period'                                           ,; //X3_DESCENG
		'@E 9,999,999,999'                                         ,; //X3_PICTURE
		''                                                         ,; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)       ,; //X3_USADO
		''                                                         ,; //X3_RELACAO
		''                                                         ,; //X3_F3
		1                                                          ,; //X3_NIVEL
		Chr(128) + Chr(128)                                        ,; //X3_RESERV
		''                                                         ,; //X3_CHECK
		''                                                         ,; //X3_TRIGGER
		''                                                         ,; //X3_PROPRI
		''                                                         ,; //X3_BROWSE
		''                                                         ,; //X3_VISUAL
		''                                                         ,; //X3_CONTEXT
		''                                                         ,; //X3_OBRIGAT
		''                                                         ,; //X3_VLDUSER
		''                                                         ,; //X3_CBOX
		''                                                         ,; //X3_CBOXSPA
		''                                                         ,; //X3_CBOXENG
		''                                                         ,; //X3_PICTVAR
		''                                                         ,; //X3_WHEN
		''                                                         ,; //X3_INIBRW
		''                                                         ,; //X3_GRPSXG
		''                                                         ,; //X3_FOLDER
		'S'                                                        }) //X3_PYME

    //
	// Tabela HLK
	//
	aAdd(aSX3,{;
		'HLK'                                                      ,; //X3_ARQUIVO
		'19'                                                       ,; //X3_ORDEM
		'HLK_PRZVCT'                                               ,; //X3_CAMPO
		'N'                                                        ,; //X3_TIPO
		10                                                         ,; //X3_TAMANHO
		0                                                          ,; //X3_DECIMAL
		'Prazo Venc.'                                              ,; //X3_TITULO
		'Plazo Venc.'                                              ,; //X3_TITSPA
		'Due Date'                                                 ,; //X3_TITENG
		'Prazo Vencimento Carteira'                                ,; //X3_DESCRIC
		'Plazo Vencimiento Cartera'                                ,; //X3_DESCSPA
		'Portifolio Due Dt'                                        ,; //X3_DESCENG
		'@E 9,999,999,999'                                         ,; //X3_PICTURE
		''                                                         ,; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)       ,; //X3_USADO
		''                                                         ,; //X3_RELACAO
		''                                                         ,; //X3_F3
		1                                                          ,; //X3_NIVEL
		Chr(128) + Chr(128)                                        ,; //X3_RESERV
		''                                                         ,; //X3_CHECK
		''                                                         ,; //X3_TRIGGER
		''                                                         ,; //X3_PROPRI
		''                                                         ,; //X3_BROWSE
		''                                                         ,; //X3_VISUAL
		''                                                         ,; //X3_CONTEXT
		''                                                         ,; //X3_OBRIGAT
		''                                                         ,; //X3_VLDUSER
		''                                                         ,; //X3_CBOX
		''                                                         ,; //X3_CBOXSPA
		''                                                         ,; //X3_CBOXENG
		''                                                         ,; //X3_PICTVAR
		''                                                         ,; //X3_WHEN
		''                                                         ,; //X3_INIBRW
		''                                                         ,; //X3_GRPSXG
		''                                                         ,; //X3_FOLDER
		'S'                                                        }) //X3_PYME
		
	//
	// Tabela HLL
	//	
	aAdd(aSX3,{;
		'HLL'                                                      ,; //X3_ARQUIVO
		'21'                                                       ,; //X3_ORDEM
		'HLL_PRZREC'                                               ,; //X3_CAMPO
		'N'                                                        ,; //X3_TIPO
		10                                                         ,; //X3_TAMANHO
		0                                                          ,; //X3_DECIMAL
		'Prz Vencimnt'                                             ,; //X3_TITULO
		'Plazo Vencim'                                             ,; //X3_TITSPA
		'Due Date'                                                 ,; //X3_TITENG
		'Prazo Vencimento Carteira'                                ,; //X3_DESCRIC
		'Plazo Vencimiento Cartera'                                ,; //X3_DESCSPA
		'Portifolio Due Dt'                                        ,; //X3_DESCENG
		'@E 9,999,999,999'                                         ,; //X3_PICTURE
		''                                                         ,; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)       ,; //X3_USADO
		''                                                         ,; //X3_RELACAO
		''                                                         ,; //X3_F3
		1                                                          ,; //X3_NIVEL
		Chr(128) + Chr(128)                                        ,; //X3_RESERV
		''                                                         ,; //X3_CHECK
		''                                                         ,; //X3_TRIGGER
		''                                                         ,; //X3_PROPRI
		''                                                         ,; //X3_BROWSE
		''                                                         ,; //X3_VISUAL
		''                                                         ,; //X3_CONTEXT
		''                                                         ,; //X3_OBRIGAT
		''                                                         ,; //X3_VLDUSER
		''                                                         ,; //X3_CBOX
		''                                                         ,; //X3_CBOXSPA
		''                                                         ,; //X3_CBOXENG
		''                                                         ,; //X3_PICTVAR
		''                                                         ,; //X3_WHEN
		''                                                         ,; //X3_INIBRW
		''                                                         ,; //X3_GRPSXG
		''                                                         ,; //X3_FOLDER
		'S'                                                        }) //X3_PYME
				
Return aSX3