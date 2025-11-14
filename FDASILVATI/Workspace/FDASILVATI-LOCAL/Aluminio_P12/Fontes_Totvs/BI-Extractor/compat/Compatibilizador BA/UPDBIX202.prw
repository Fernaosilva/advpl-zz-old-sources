Function UPBIX202
	Local aSX2 := {}	

	//
	// Tabela HG4
	//
	aAdd( aSX2, { ;
		'HG4'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HG4010  '																, ; //X2_ARQUIVO
		'Dimensão Portador / Banco'												, ; //X2_NOME
		'Dimension Portador / Banco'											, ; //X2_NOMESPA
		'Bank / Bearer Dimension'												, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HG4_FILIAL+HG4_BANCO'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HG8
	//
	aAdd( aSX2, { ;
		'HG8'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HG8010  '																, ; //X2_ARQUIVO
		'Classe Valor'															, ; //X2_NOME
		'Clase Valor'															, ; //X2_NOMESPA
		'Value Class'															, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HG8_FILIAL+HG8_CLVL+HG8_CLVLP'											, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HG9
	//
	aAdd( aSX2, { ;
		'HG9'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HG9010  '																, ; //X2_ARQUIVO
		'Item Contábil'															, ; //X2_NOME
		'Item Contable'															, ; //X2_NOMESPA
		'Accounting Item'														, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HG9_FILIAL+HG9_ITMCTB+HG9_ITMCTP'										, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HGA
	//
	aAdd( aSX2, { ;
		'HGA'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HGA010  '																, ; //X2_ARQUIVO
		'Canal Venda'															, ; //X2_NOME
		'Canal Venta'															, ; //X2_NOMESPA
		'Sales Channel'															, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HGA_FILIAL+HGA_CANALV'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HGB
	//
	aAdd( aSX2, { ;
		'HGB'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HGB010  '																, ; //X2_ARQUIVO
		'Microrregião'															, ; //X2_NOME
		'Microrregion'															, ; //X2_NOMESPA
		'Microregion'															, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HGB_FILIAL+HGB_MICREG'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HGC
	//
	aAdd( aSX2, { ;
		'HGC'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HGC010  '																, ; //X2_ARQUIVO
		'Tipo Item'																, ; //X2_NOME
		'Tipo Item'																, ; //X2_NOMESPA
		'Item Type'																, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HGC_FILIAL+HGC_TIPITM'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HGD
	//
	aAdd( aSX2, { ;
		'HGD'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HGD010  '																, ; //X2_ARQUIVO
		'Região Comercial'														, ; //X2_NOME
		'Region Comercial'														, ; //X2_NOMESPA
		'Trade Region'															, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HGD_FILIAL+HGD_REGCOM'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HGE
	//
	aAdd( aSX2, { ;
		'HGE'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HGE010  '																, ; //X2_ARQUIVO
		'Grupo Fornecedor'														, ; //X2_NOME
		'Grupo Proveedor'														, ; //X2_NOMESPA
		'Supply Group'															, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HGE_FILIAL+HGE_GRPFOR'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HGF
	//
	aAdd( aSX2, { ;
		'HGF'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HGF010  '																, ; //X2_ARQUIVO
		'Criticidade'															, ; //X2_NOME
		'Criticidad'															, ; //X2_NOMESPA
		'Criticality'															, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HGF_FILIAL+HGF_CRITIC'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HGG
	//
	aAdd( aSX2, { ;
		'HGG'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HGG010  '																, ; //X2_ARQUIVO
		'Linha de Produção'														, ; //X2_NOME
		'Linea de Produccion'													, ; //X2_NOMESPA
		'Production Line'														, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HGG_FILIAL+HGG_LINHAP'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HGH
	//
	aAdd( aSX2, { ;
		'HGH'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HGH010  '																, ; //X2_ARQUIVO
		'Tipo Mão de Obra'														, ; //X2_NOME
		'Tipo Mano de Obra'														, ; //X2_NOMESPA
		'Type of Workmanship'													, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HGH_FILIAL+HGH_MOBDIR'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HGI
	//
	aAdd( aSX2, { ;
		'HGI'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HGI010  '																, ; //X2_ARQUIVO
		'Rota'																	, ; //X2_NOME
		'Ruta'																	, ; //X2_NOMESPA
		'Route'																	, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HGI_FILIAL+HGI_ROTA'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HGJ
	//
	aAdd( aSX2, { ;
		'HGJ'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HGJ010  '																, ; //X2_ARQUIVO
		'Situação Exportação'													, ; //X2_NOME
		'Situacion Exportacion'													, ; //X2_NOMESPA
		'Export Situation'														, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HGJ_FILIAL+HGJ_SITEXP'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HGK
	//
	aAdd( aSX2, { ;
		'HGK'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HGK010  '																, ; //X2_ARQUIVO
		'Banco'																	, ; //X2_NOME
		'Banco'																	, ; //X2_NOMESPA
		'Bank'																	, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HGK_FILIAL+HGK_BCO'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HGL
	//
	aAdd( aSX2, { ;
		'HGL'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HGL010  '																, ; //X2_ARQUIVO
		'Despesa'																, ; //X2_NOME
		'Gasto'																	, ; //X2_NOMESPA
		'Expense'																, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HGL_FILIAL+HGL_DESPES'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HGM
	//
	aAdd( aSX2, { ;
		'HGM'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HGM010  '																, ; //X2_ARQUIVO
		'Incoterm'																, ; //X2_NOME
		'Incoterm'																, ; //X2_NOMESPA
		'Incoterm'																, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HGM_FILIAL+HGM_INCOTR'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HGN
	//
	aAdd( aSX2, { ;
		'HGN'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HGN010  '																, ; //X2_ARQUIVO
		'Tabela de Preço'														, ; //X2_NOME
		'Lista de Precios'														, ; //X2_NOMESPA
		'Price Table'															, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HGN_FILIAL+HGN_TABPCO'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HGO
	//
	aAdd( aSX2, { ;
		'HGO'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HGO010  '																, ; //X2_ARQUIVO
		'Classificação Despesa'													, ; //X2_NOME
		'Clasificacion Gasto'													, ; //X2_NOMESPA
		'Expense Classification'												, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HGO_FILIAL+HGO_CLDESP'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HGP
	//
	aAdd( aSX2, { ;
		'HGP'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HGP010  '																, ; //X2_ARQUIVO
		'Natureza Exportação'													, ; //X2_NOME
		'Modalidad Exportacion'													, ; //X2_NOMESPA
		'Export Class'															, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HGP_FILIAL+HGP_NATEXP'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HGQ
	//
	aAdd( aSX2, { ;
		'HGQ'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HGQ010  '																, ; //X2_ARQUIVO
		'Itinerário'															, ; //X2_NOME
		'Itinerario'															, ; //X2_NOMESPA
		'Itinerary'																, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HGQ_FILIAL+HGQ_ITINER'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HGR
	//
	aAdd( aSX2, { ;
		'HGR'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HGR010  '																, ; //X2_ARQUIVO
		'Via Transporte'														, ; //X2_NOME
		'Via Transporte'														, ; //X2_NOMESPA
		'Via Transport'															, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HGR_FILIAL+HGR_VIATRA'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HGS
	//
	aAdd( aSX2, { ;
		'HGS'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HGS010  '																, ; //X2_ARQUIVO
		'Ponto Controle'														, ; //X2_NOME
		'Punto Control'															, ; //X2_NOMESPA
		'Control Point'															, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HGS_FILIAL+HGS_PTOCTR'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HGT
	//
	aAdd( aSX2, { ;
		'HGT'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HGT010  '																, ; //X2_ARQUIVO
		'Trecho Controle'														, ; //X2_NOME
		'Trecho Control'														, ; //X2_NOMESPA
		'Control Section'														, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HGT_FILIAL+HGT_TRCHCT'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HGY
	//
	aAdd( aSX2, { ;
		'HGY'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HGY010  '																, ; //X2_ARQUIVO
		'Cenário Contábil'														, ; //X2_NOME
		'Escenario Contable'													, ; //X2_NOMESPA
		'Accounting Scenario'													, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HGY_FILIAL+HGY_CNARIO'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HGZ
	//
	aAdd( aSX2, { ;
		'HGZ'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HGZ010  '																, ; //X2_ARQUIVO
		'Cenário Orçamentário'													, ; //X2_NOME
		'Escenario Presupuestario'												, ; //X2_NOMESPA
		'Budget Scenario'														, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HGZ_FILIAL+HGZ_CNORCA'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HJ2
	//
	aAdd( aSX2, { ;
		'HJ2'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HJ2010  '																, ; //X2_ARQUIVO
		'Dimensão Transportadodora'												, ; //X2_NOME
		'Dimension Transportadodora'											, ; //X2_NOMESPA
		'Carrier Dimension'														, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HJ2_FILIAL+HJ2_TRANSP'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HJ8
	//
	aAdd( aSX2, { ;
		'HJ8'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HJ8010  '																, ; //X2_ARQUIVO
		'Dimensão Item/Produto'													, ; //X2_NOME
		'Dimension Item/Producto'												, ; //X2_NOMESPA
		'Item/Product Dimension'												, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HJ8_FILIAL+HJ8_ITEM'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HJ9
	//
	aAdd( aSX2, { ;
		'HJ9'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HJ9010  '																, ; //X2_ARQUIVO
		'Dimensão Natureza de Operação'											, ; //X2_NOME
		'Dimension Modalidad Operacion'											, ; //X2_NOMESPA
		'Dimens . Operation Class'												, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HJ9_FILIAL+HJ9_NATOPR'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HJH
	//
	aAdd( aSX2, { ;
		'HJH'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HJH010  '																, ; //X2_ARQUIVO
		'Referência'															, ; //X2_NOME
		'Referencia'															, ; //X2_NOMESPA
		'Reference'																, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HJH_FILIAL+HJH_REFER'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HJM
	//
	aAdd( aSX2, { ;
		'HJM'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HJM010  '																, ; //X2_ARQUIVO
		'Colaborador'															, ; //X2_NOME
		'Colaborador'															, ; //X2_NOMESPA
		'Employee'																, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HJM_FILIAL+HJM_COLABR'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HJP
	//
	aAdd( aSX2, { ;
		'HJP'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HJP010  '																, ; //X2_ARQUIVO
		'Cargo'																	, ; //X2_NOME
		'Cargo'																	, ; //X2_NOMESPA
		'Position'																, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HJP_FILIAL+HJP_CARGO'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HKL
	//
	aAdd( aSX2, { ;
		'HKL'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HKL010  '																, ; //X2_ARQUIVO
		'Devolução de Compras'													, ; //X2_NOME
		'Devolucion de Compras'													, ; //X2_NOMESPA
		'Purchase Return'														, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HKL_LINPRO+HKL_EMPRES+HKL_ESTABL+HKL_FILIAL+HKL_FAMMAT+HKL_REGIAO+HKL_MOEDA+HKL_UNDNEG+HKL_ISTCIA+HKL_CFOP+HKL_SITCMP+HKL_NATCMP+HKL_GRPFOR+HKL_REFER', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HKM
	//
	aAdd( aSX2, { ;
		'HKM'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HKM010  '																, ; //X2_ARQUIVO
		'Recebimento das Compras'												, ; //X2_NOME
		'Recepcion de las Compras'												, ; //X2_NOMESPA
		'Purchase Receival'														, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HKM_LINPRO+HKM_EMPRES+HKM_ESTABL+HKM_FILIAL+HKM_FAMMAT+HKM_REGIAO+HKM_MOEDA+HKM_UNDNEG+HKM_CFOP+HKM_GRPFOR+HKM_SITCMP+HKM_NATCMP+HKM_REFER', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HKN
	//
	aAdd( aSX2, { ;
		'HKN'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HKN010  '																, ; //X2_ARQUIVO
		'Fato Qualidade'														, ; //X2_NOME
		'Hecho Calidad'															, ; //X2_NOMESPA
		'Quality Fact'															, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HKN_FILIAL+HKN_EMPRES+HKN_ESTABL+HKN_FAMMAT+HKN_FAMCOM+HKN_GRPEST+HKN_ITEM+HKN_MOTREJ+HKN_FORNEC+HKN_REGIAO+HKN_MOEDA+HKN_GRPFOR+DTOS(HKN_DATA)+HKN_REFER+HKN_CRITIC', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HKO
	//
	aAdd( aSX2, { ;
		'HKO'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HKO010  '																, ; //X2_ARQUIVO
		'Compras'																, ; //X2_NOME
		'Compras'																, ; //X2_NOMESPA
		'Purchases'																, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HKO_LINPRO+HKO_EMPRES+HKO_ESTABL+HKO_FILIAL+HKO_TRANSP+HKO_FAMMAT+HKO_REGIAO+HKO_MOEDA+HKO_UNDNEG+HKO_ISTCIA+HKO_SITCMP+HKO_NATCMP+HKO_GRPFOR+HKO_REFER', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HKP
	//
	aAdd( aSX2, { ;
		'HKP'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HKP010  '																, ; //X2_ARQUIVO
		'Fato Qualidade de Carteira'											, ; //X2_NOME
		'Hecho Calidad de Cartera'												, ; //X2_NOMESPA
		'Fact Portfolio QUality'												, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HKP_FILIAL+HKP_EMPRES+HKP_ESTABL+HKP_FAMMAT+HKP_FAMCOM+HKP_GRPEST+HKP_ITEM+HKP_FORNEC+HKP_REGIAO+HKP_MOEDA+HKP_UNDNEG+DTOS(HKP_DTEXTR)+HKP_CRITIC+HKP_GRPFOR+HKP_REFER', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HKQ
	//
	aAdd( aSX2, { ;
		'HKQ'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HKQ010  '																, ; //X2_ARQUIVO
		'Compras em Carteira'													, ; //X2_NOME
		'Compras en Cartera'													, ; //X2_NOMESPA
		'Purchases in Portfolio'												, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HKQ_EMPRES+HKQ_ESTABL+HKQ_FILIAL+HKQ_FAMMAT+HKQ_REGIAO+HKQ_MOEDA+HKQ_UNDNEG+HKQ_ISTCIA+HKQ_LINPRO+HKQ_GRPFOR+HKQ_SITCMP+HKQ_NATCMP+HKQ_REFER', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HKR
	//
	aAdd( aSX2, { ;
		'HKR'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HKR010  '																, ; //X2_ARQUIVO
		'Fato Estoque Mensal'													, ; //X2_NOME
		'Hecho Stock Mensual'													, ; //X2_NOMESPA
		'Monthly Stock Fact'													, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HKR_FILIAL+HKR_FAMMAT+HKR_FAMCOM+HKR_GRPEST+HKR_ITEM+HKR_MOEDA+DTOS(HKR_DATA)', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HKS
	//
	aAdd( aSX2, { ;
		'HKS'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HKS010  '																, ; //X2_ARQUIVO
		'Fato Estoque Diário'													, ; //X2_NOME
		'Hecho Stock Diario'													, ; //X2_NOMESPA
		'Daily Inventory Fact'													, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HKS_FILIAL+HKS_EMPRES+HKS_ESTABL+HKS_FAMMAT+HKS_FAMCOM+HKS_GRPEST+HKS_ITEM+HKS_MOEDA+HKS_CCUSTO+HKS_DEPOSI+HKS_UNDNEG+DTOS(HKS_DATA)+HKS_PLCCST+HKS_CFOP+HKS_NATOPR', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HKT
	//
	aAdd( aSX2, { ;
		'HKT'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HKT010  '																, ; //X2_ARQUIVO
		'Fato Saldo de Estoque Diário'											, ; //X2_NOME
		'Hecho Saldo de Stock Diario'											, ; //X2_NOMESPA
		'Daily Inventory Fact Balance'											, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HKT_FILIAL+HKT_EMPRES+HKT_ESTABL+HKT_FAMMAT+HKT_FAMCOM+HKT_GRPEST+HKT_ITEM+HKT_DEPOSI+HKT_MOEDA+HKT_UNDNEG+DTOS(HKT_DATA)+HKT_REFER', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HKU
	//
	aAdd( aSX2, { ;
		'HKU'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HKU010  '																, ; //X2_ARQUIVO
		'Tabela Custo Padrão por Item'											, ; //X2_NOME
		'Tabla Costo Estandar por Item'											, ; //X2_NOMESPA
		'Standard Cost per Item Table'											, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HKU_FILIAL+HKU_EMPRES+HKU_ESTABL+HKU_ITEM+HKU_FAMMAT+HKU_FAMCOM+HKU_GRPEST+HKU_MOEDA+HKU_UNDNEG+DTOS(HKU_DATA)+HKU_REFER+HKU_TIPITM+HKU_LINHAP', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HKV
	//
	aAdd( aSX2, { ;
		'HKV'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HKV010  '																, ; //X2_ARQUIVO
		'Tabela Custo por Item'													, ; //X2_NOME
		'Tabla Costo por Item'													, ; //X2_NOMESPA
		'Cost per Item Table'													, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HKV_FILIAL+HKV_EMPRES+HKV_ESTABL+HKV_ITEM+HKV_FAMMAT+HKV_FAMCOM+HKV_GRPEST+HKV_MOEDA+HKV_UNDNEG+DTOS(HKV_DATA)+HKV_REFER+HKV_TIPITM+HKV_LINHAP', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HKW
	//
	aAdd( aSX2, { ;
		'HKW'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HKW010  '																, ; //X2_ARQUIVO
		'Produção - Realizada'													, ; //X2_NOME
		'Produccion - Realizada'												, ; //X2_NOMESPA
		'Production - Performed'												, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HKW_LINPRO+HKW_ISTCIA+HKW_EMPRES+HKW_FILIAL+HKW_ESTABL+HKW_FAMMAT+HKW_DEPOSI+HKW_CLIENT+HKW_REGIAO+HKW_MOEDA+HKW_UNDNEG+HKW_GRPCLI+HKW_TIPITM+HKW_LINHAP+HKW_TIPPRD', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HKX
	//
	aAdd( aSX2, { ;
		'HKX'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HKX010  '																, ; //X2_ARQUIVO
		'Mão-de-Obra - Realizada'												, ; //X2_NOME
		'Mano de Obra - Realizada'												, ; //X2_NOMESPA
		'Labor - Effective'														, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HKX_LINPRO+HKX_ISTCIA+HKX_EMPRES+HKX_FILIAL+HKX_ESTABL+HKX_FAMMAT+HKX_GRPEST+HKX_ITEM+HKX_GRPCLI+HKX_CCUSTO+HKX_UNDNEG+HKX_PLCCST+HKX_MOEDA+HKX_REGIAO+HKX_TIPITM', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HKY
	//
	aAdd( aSX2, { ;
		'HKY'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HKY010  '																, ; //X2_ARQUIVO
		'GGF - Realizado'														, ; //X2_NOME
		'GGF - Realizado'														, ; //X2_NOMESPA
		'GGF - Effective'														, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HKY_LINPRO+HKY_ISTCIA+HKY_EMPRES+HKY_FILIAL+HKY_ESTABL+HKY_FAMMAT+HKY_FAMCOM+HKY_GRPEST+HKY_ITEM+HKY_GRPCLI+HKY_UNDNEG+DTOS(HKY_DATA)+HKY_MOEDA+HKY_REGIAO+HKY_TIPITM', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HKZ
	//
	aAdd( aSX2, { ;
		'HKZ'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HKZ010  '																, ; //X2_ARQUIVO
		'Mão-de-Obra - Carteira'												, ; //X2_NOME
		'Mano de Obra - Cartera'												, ; //X2_NOMESPA
		'Labor - Work Card'														, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HKZ_LINPRO+HKZ_ISTCIA+HKZ_EMPRES+HKZ_FILIAL+HKZ_ESTABL+HKZ_FAMMAT+HKZ_ITEM+HKZ_GRPCLI+HKZ_CCUSTO+HKZ_GRPMAQ+HKZ_CLIENT+HKZ_PLCCST+HKZ_MOEDA+HKZ_REGIAO+HKZ_TIPITM', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HL0
	//
	aAdd( aSX2, { ;
		'HL0'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HL0010  '																, ; //X2_ARQUIVO
		'Tabela Fato Avaliação Crédito'											, ; //X2_NOME
		'Tabla Facto Evaluacion Credito'										, ; //X2_NOMESPA
		'Credit Evaluation Fact Table'											, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HL0_FILIAL+HL0_LINPRO+HL0_ISTCIA+HL0_EMPRES+HL0_ESTABL+HL0_REPRES+HL0_GRPCLI+HL0_CLIENT+HL0_MOEDA+HL0_CONDPG+HL0_STCRED+HL0_REGIAO+HL0_TABPCO+HL0_MICREG', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HL1
	//
	aAdd( aSX2, { ;
		'HL1'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HL1010  '																, ; //X2_ARQUIVO
		'Tabela Fato Previsão de Vendas'										, ; //X2_NOME
		'Tabla Facto Prevision de Venta'										, ; //X2_NOMESPA
		'Sales Forecast Fact Table'												, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HL1_FILIAL+HL1_LINPRO+HL1_ISTCIA+HL1_EMPRES+HL1_ESTABL+HL1_REPRES+HL1_FAMCOM+HL1_FAMMAT+HL1_GRPEST+HL1_PRDUTO+HL1_GRPCLI+HL1_MOEDA+HL1_UNDNEG+DTOS(HL1_DATA)+HL1_MICREG', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HL2
	//
	aAdd( aSX2, { ;
		'HL2'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HL2010  '																, ; //X2_ARQUIVO
		'Tabela Fato de Faturamento'											, ; //X2_NOME
		'Tabla Facto de Facturacion'											, ; //X2_NOMESPA
		'Table Invoicing Fact'													, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HL2_FILIAL+HL2_FAMMAT+HL2_CFOP+HL2_REGIAO+HL2_MOEDA+DTOS(HL2_DATA)+HL2_PRDUTO+HL2_TABPCO+HL2_CANALV+HL2_ROTA+HL2_MICREG+HL2_TRARED+HL2_NATOPR+HL2_GRPCLI', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HL3
	//
	aAdd( aSX2, { ;
		'HL3'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HL3010  '																, ; //X2_ARQUIVO
		'Tabela Fato Carteira de Vendas'										, ; //X2_NOME
		'Tabla Facto Cartera de Ventas'											, ; //X2_NOMESPA
		'Sales Portfolio Fact Table'											, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HL3_FILIAL+HL3_FAMMAT+HL3_CFOP+HL3_REGIAO+HL3_MOEDA+HL3_ROTA+HL3_CANALV+HL3_MICREG+HL3_TABPCO+HL3_REFER+HL3_TRARED+HL3_STCRED+HL3_NATOPR+HL3_GRPCLI', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HL4
	//
	aAdd( aSX2, { ;
		'HL4'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HL4010  '																, ; //X2_ARQUIVO
		'Tabela Fato de Vendas'													, ; //X2_NOME
		'Tabla Hecho de Ventas'													, ; //X2_NOMESPA
		'Sales Fact Table'														, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HL4_FILIAL+HL4_CFOP+HL4_FAMMAT+HL4_PRDUTO+HL4_PEDIDO+HL4_REGIAO+HL4_MOEDA+HL4_CANALV+HL4_MICREG+HL4_CFOP+HL4_NATOPR+HL4_GRPCLI+HL4_TRARED+HL4_STCRED', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HL5
	//
	aAdd( aSX2, { ;
		'HL5'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HL5010  '																, ; //X2_ARQUIVO
		'Tabela Fato Cotas de Vendas'											, ; //X2_NOME
		'Tabla Facto Cuotas de Ventas'											, ; //X2_NOMESPA
		'Sales Quota Fact Table'												, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HL5_FILIAL+HL5_GRPCLI+HL5_CLIENT+HL5_REGIAO+HL5_MOEDA+HL5_REPRES+HL5_ITEM+HL5_FAMCOM+HL5_FAMMAT+HL5_GRPEST+DTOS(HL5_DATA)+HL5_REGCOM+HL5_MICREG+HL5_CANALV+HL5_REFER', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HL6
	//
	aAdd( aSX2, { ;
		'HL6'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HL6010  '																, ; //X2_ARQUIVO
		'Tabela Fato Devolução Vendas'											, ; //X2_NOME
		'Tabla Facto Devolucion Ventas'											, ; //X2_NOMESPA
		'Sales Return Fact Table'												, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HL6_FILIAL+HL6_NATOPR+HL6_CFOP+HL6_TRANSP+HL6_ITEM+HL6_FAMCOM+HL6_FAMMAT+HL6_GRPEST+HL6_REPRES+HL6_GRPCLI+HL6_CLIENT+HL6_REGIAO+HL6_MOEDA+HL6_MICREG', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HL7
	//
	aAdd( aSX2, { ;
		'HL7'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HL7010  '																, ; //X2_ARQUIVO
		'Tabela Fato Entregas de Vendas'										, ; //X2_NOME
		'Tabla Hecho Entregas de Ventas'										, ; //X2_NOMESPA
		'Sales Delivery Fact Table'												, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HL7_FILIAL+HL7_FAMMAT+HL7_CFOP+HL7_REGIAO+HL7_MOEDA+DTOS(HL7_DATA)+HL7_CANALV+HL7_MICREG+HL7_ROTA+HL7_REFER+HL7_TRARED+HL7_GRPCLI', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HL9
	//
	aAdd( aSX2, { ;
		'HL9'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HL9010  '																, ; //X2_ARQUIVO
		'Gestão Contábil e Orçamentária'										, ; //X2_NOME
		'Gestion Contable y Presupuesta'										, ; //X2_NOMESPA
		'Accounting and Budgetary Manag'										, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HL9_LINPRO+HL9_ISTCIA+HL9_EMPRES+HL9_FILIAL+HL9_ESTABL+HL9_UNDNEG+HL9_PLCONT+HL9_CNTCTB+HL9_CCUSTO+HL9_MOEDA+DTOS(HL9_DATA)+HL9_PLCCST+HL9_CNARIO+HL9_UNIORG+HL9_PROJET', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HLA
	//
	aAdd( aSX2, { ;
		'HLA'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HLA010  '																, ; //X2_ARQUIVO
		'Indicadores Economicos Finance'										, ; //X2_NOME
		'Indicadores Economicos Financi'										, ; //X2_NOMESPA
		'Economic-Financial Indicators'											, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HLA_LINPRO+HLA_ISTCIA+HLA_EMPRES+HLA_FILIAL+HLA_ESTABL+HLA_UNDNEG+HLA_PLCONT+HLA_INDICA+HLA_MOEDA+DTOS(HLA_DATA)+HLA_CNARIO+HLA_UNIORG+HLA_PROJET', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HLC
	//
	aAdd( aSX2, { ;
		'HLC'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HLC010  '																, ; //X2_ARQUIVO
		'Gestão Contábil e Orçamentária'										, ; //X2_NOME
		'Gestion Contable y Presupuest.'										, ; //X2_NOMESPA
		'Budget and Accounting Manag.'											, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HLC_LINPRO+HLC_ISTCIA+HLC_EMPRES+HLC_FILIAL+HLC_ESTABL+HLC_UNDNEG+HLC_CNTCTB+HLC_CCUSTO+HLC_MOEDA+DTOS(HLC_DATA)+HLC_PLCCST+HLC_CNORCA+HLC_UNORCA+HLC_SQORCA+HLC_UNIORG', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HLD
	//
	aAdd( aSX2, { ;
		'HLD'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HLD010  '																, ; //X2_ARQUIVO
		'Contas a Pagar - Vencimento'											, ; //X2_NOME
		'Cuentas por Pagar - Vencimient'										, ; //X2_NOMESPA
		'Accounts Payable - Due Date'											, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HLD_FILIAL+HLD_EMPRES+HLD_ESTABL+HLD_BANCO+HLD_ESPDOC+HLD_UNDNEG+HLD_REGIAO+HLD_MODALI+HLD_MOEDA+DTOS(HLD_DATA)+DTOS(HLD_DTEMIS)+HLD_SERDOC+HLD_NUMDOC+HLD_PARCEL+HLD_GRPFOR', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HLE
	//
	aAdd( aSX2, { ;
		'HLE'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HLE010  '																, ; //X2_ARQUIVO
		'Contas a Receber - Recebimento'										, ; //X2_NOME
		'Cuentas por Cobrar - Cobro'											, ; //X2_NOMESPA
		'Accounts Receivable - Receiv.'											, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HLE_FILIAL+HLE_EMPRES+HLE_ESTABL+HLE_ESPDOC+HLE_UNDNEG+HLE_REGIAO+HLE_MOEDA+HLE_MODALI+DTOS(HLE_DTEMIS)+DTOS(HLE_DATA)+HLE_SERDOC+HLE_NUMDOC+HLE_PARCEL+HLE_GRPCLI', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HLF
	//
	aAdd( aSX2, { ;
		'HLF'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HLF010  '																, ; //X2_ARQUIVO
		'Reclamações Trabalhistas'												, ; //X2_NOME
		'Reclamos laborales'													, ; //X2_NOMESPA
		'Labor Complaints'														, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HLF_FILIAL+HLF_LINPRO+HLF_ISTCIA+HLF_EMPRES+HLF_ESTABL+HLF_GRAINS+HLF_NIVHIE+HLF_SINDIC+HLF_SECAO+HLF_TPCARG+HLF_TPCASA+HLF_SITCLB+HLF_COLREC', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HLG
	//
	aAdd( aSX2, { ;
		'HLG'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HLG010  '																, ; //X2_ARQUIVO
		'Recrutamento'															, ; //X2_NOME
		'Reclutamiento'															, ; //X2_NOMESPA
		'Recruiting'															, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HLG_FILIAL+HLG_LINPRO+HLG_ISTCIA+HLG_EMPRES+HLG_MOEDA+HLG_COLABR+HLG_GRAINS+HLG_NIVHIE+HLG_SINDIC+HLG_SECAO+HLG_STAREQ+HLG_TIPREQ', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HLH
	//
	aAdd( aSX2, { ;
		'HLH'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HLH010  '																, ; //X2_ARQUIVO
		'Fato Fluxo de Caixa Previsto'											, ; //X2_NOME
		'Hecho Flujo de Caja Previsto'											, ; //X2_NOMESPA
		'Estimated Cash Flow Fact'												, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HLH_FILIAL+HLH_EMPRES+HLH_ESTABL+HLH_ORIGEM+HLH_ESPDOC+HLH_MOEDA+HLH_MODALI+HLH_UNDNEG+HLH_TIPMOV+DTOS(HLH_DATA)+HLH_SERDOC+HLH_NUMDOC+HLH_PARCEL+HLH_UCF+HLH_TFXFIN', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HLI
	//
	aAdd( aSX2, { ;
		'HLI'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HLI010  '																, ; //X2_ARQUIVO
		'Fato Contas a Pagar Pagamento'											, ; //X2_NOME
		'Facto Cuentas por Pagar Pago'											, ; //X2_NOMESPA
		'Fact Accounts Payable Paymt'											, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HLI_FILIAL+HLI_EMPRES+HLI_ESTABL+HLI_BANCO+HLI_UNDNEG+HLI_ESPDOC+HLI_FORNEC+HLI_REGIAO+HLI_MOEDA+HLI_MODALI+DTOS(HLI_DATA)+DTOS(HLI_DTEMIS)+DTOS(HLI_DTVENC)+HLI_GRPFOR', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HLJ
	//
	aAdd( aSX2, { ;
		'HLJ'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HLJ010  '																, ; //X2_ARQUIVO
		'Contas a Receber - Recebimento'										, ; //X2_NOME
		'Cuentas por Cobrar - Cobros'											, ; //X2_NOMESPA
		'Accounts Receivable - Receiv.'											, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HLJ_FILIAL+HLJ_REGIAO+HLJ_MOEDA+HLJ_REPRES+HLJ_BANCO+HLJ_CLIENT+HLJ_MODALI+HLJ_ESPDOC+DTOS(HLJ_DTEMIS)+DTOS(HLJ_DTVENC)+DTOS(HLJ_DATA)+HLJ_GRPCLI', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HLK
	//
	aAdd( aSX2, { ;
		'HLK'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HLK010  '																, ; //X2_ARQUIVO
		'Fato Contas a Pagar - Carteira'										, ; //X2_NOME
		'Hecho Cuentas por Pagar - Cart'										, ; //X2_NOMESPA
		'AccountsPayable Fact Portfolio'										, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HLK_FILIAL+HLK_EMPRES+HLK_ESTABL+HLK_UNDNEG+HLK_ESPDOC+HLK_REGIAO+HLK_MOEDA+DTOS(HLK_DTEXTR)+DTOS(HLK_DTEMIS)+DTOS(HLK_DTVENC)+HLK_SERDOC+HLK_NUMDOC+HLK_GRPFOR+HLK_MODALI', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HLL
	//
	aAdd( aSX2, { ;
		'HLL'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HLL010  '																, ; //X2_ARQUIVO
		'Fato Contas a Pagar Carteira'											, ; //X2_NOME
		'Hecho Cuentas por Pagar Cart.'											, ; //X2_NOMESPA
		'AccountsPayable Fact Portfolio'										, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HLL_FILIAL+HLL_REPRES+HLL_BANCO+HLL_CLIENT+HLL_REGIAO+HLL_MOEDA+HLL_MODALI+HLL_ESPDOC+DTOS(HLL_DTEXTR)+DTOS(HLL_DTEMIS)+DTOS(HLL_DTVENC)+HLL_SERDOC+HLL_NUMDOC+HLL_PARCEL+HLL_GRPCLI', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HLM
	//
	aAdd( aSX2, { ;
		'HLM'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HLM010  '																, ; //X2_ARQUIVO
		'Treinamentos Colaboradores'											, ; //X2_NOME
		'Capacitacion Colaboradores'											, ; //X2_NOMESPA
		'Employees Training'													, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HLM_FILIAL+HLM_FXASAL+HLM_MOEDA+HLM_CATSAL+HLM_TIPMOB+HLM_REGIAO+HLM_ESTCIV+HLM_FXAETA+HLM_GRAINS+HLM_RELTRB+HLM_TPCASA+HLM_SECAO+HLM_TPCARG+HLM_PLOTAC+HLM_ULOTAC', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HLO
	//
	aAdd( aSX2, { ;
		'HLO'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HLO010  '																, ; //X2_ARQUIVO
		'Fato - Banco de Horas'													, ; //X2_NOME
		'Hechoo - Banco de Horas'												, ; //X2_NOMESPA
		'Fact - Overtime'														, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HLO_FILIAL+HLO_TIPMOB+HLO_UNDNEG+HLO_FXASAL+HLO_MOEDA+HLO_TIPHRS+HLO_REGIAO+HLO_CATSAL+HLO_TPCARG+HLO_ESTCIV+HLO_FXAETA+HLO_GRAINS+HLO_TPCASA+HLO_RELTRB+DTOS(HLO_DATA)', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HLP
	//
	aAdd( aSX2, { ;
		'HLP'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HLP010  '																, ; //X2_ARQUIVO
		'Fato - Folha de Pagamento'												, ; //X2_NOME
		'Hecho - Planilla de Haberes'											, ; //X2_NOMESPA
		'Fact - Payroll'														, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HLP_FILIAL+HLP_TIPMOB+HLP_FXASAL+HLP_MOEDA+HLP_CATSAL+HLP_REGIAO+HLP_ESTCIV+HLP_FXAETA+HLP_GRAINS+HLP_TPCASA+HLP_TPCARG+HLP_RELTRB+HLP_SITCLB+DTOS(HLP_DATA)+HLP_SECAO', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HLQ
	//
	aAdd( aSX2, { ;
		'HLQ'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HLQ010  '																, ; //X2_ARQUIVO
		'Fato Vida Profissional'												, ; //X2_NOME
		'Hecho Vida Profesional'												, ; //X2_NOMESPA
		'Professional Life Fact'												, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HLQ_FILIAL+HLQ_TIPMOB+HLQ_MOEDA+HLQ_CATSAL+HLQ_FXASAL+HLQ_SITCLB+HLQ_UNDNEG+HLQ_REGIAO+HLQ_TPCARG+HLQ_ESTCIV+HLQ_FXAETA+HLQ_GRAINS+HLQ_TPCASA+HLQ_RELTRB+HLQ_SECAO', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HLR
	//
	aAdd( aSX2, { ;
		'HLR'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HLR010  '																, ; //X2_ARQUIVO
		'Matéria-Prima - Consumida'												, ; //X2_NOME
		'Materia-Prima - Consumida'												, ; //X2_NOMESPA
		'Raw Material - Consumed'												, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HLR_LINPRO+HLR_ISTCIA+HLR_EMPRES+HLR_FILIAL+HLR_ESTABL+HLR_FAMMAT+HLR_PLANEJ+HLR_DEPOSI+HLR_CLIENT+HLR_REGIAO+HLR_MOEDA+HLR_ITMPAI+HLR_UNDNEG+HLR_GRPCLI+HLR_TIPITM', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HLS
	//
	aAdd( aSX2, { ;
		'HLS'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HLS010  '																, ; //X2_ARQUIVO
		'Anls de Custo por Centro Custo'										, ; //X2_NOME
		'Anal.de Costo por Centro Costo'										, ; //X2_NOMESPA
		'Cost Analysis per Cost Center'											, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HLS_FILIAL+HLS_EMPRES+HLS_ESTABL+HLS_CCUSTO+HLS_MOEDA+HLS_UNDNEG+DTOS(HLS_DATA)+HLS_PLCCST', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HLT
	//
	aAdd( aSX2, { ;
		'HLT'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HLT010  '																, ; //X2_ARQUIVO
		'Gestão de Mão de Obra e GGF'											, ; //X2_NOME
		'Gestion de Mano de Obra y GGF'											, ; //X2_NOMESPA
		'Labor and GGF Management'												, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HLT_LINPRO+HLT_ISTCIA+HLT_EMPRES+HLT_FILIAL+HLT_ESTABL+HLT_FAMMAT+HLT_GRPEST+HLT_ITEM+HLT_GRPCLI+HLT_UNDNEG+DTOS(HLT_DATA)+HLT_PLCCST+HLT_MOEDA+HLT_REGIAO+HLT_TIPITM', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HLU
	//
	aAdd( aSX2, { ;
		'HLU'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HLU010  '																, ; //X2_ARQUIVO
		'Produção - Prevista'													, ; //X2_NOME
		'Produccion - Prevista'													, ; //X2_NOMESPA
		'Production - Forecast'													, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HLU_LINPRO+HLU_ISTCIA+HLU_GRPCLI+HLU_FILIAL+HLU_ESTABL+HLU_FAMMAT+HLU_DEPOSI+HLU_REGIAO+HLU_MOEDA+HLU_UNDNEG+HLU_EMPRES+HLU_TIPITM+HLU_LINHAP+HLU_TIPPRD+HLU_REFER', ; //X2_UNICOd
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HLV
	//
	aAdd( aSX2, { ;
		'HLV'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HLV010  '																, ; //X2_ARQUIVO
		'Matéria-Prima - Prevista'												, ; //X2_NOME
		'Materia-Prima - Prevista'												, ; //X2_NOMESPA
		'Raw-Material Expected'													, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HLV_LINPRO+HLV_ISTCIA+HLV_EMPRES+HLV_FILIAL+HLV_ESTABL+HLV_ITMPAI+HLV_FAMMAT+HLV_DEPOSI+HLV_REGIAO+HLV_MOEDA+HLV_UNDNEG+HLV_GRPCLI+HLV_OPERA+HLV_REFER+HLV_TIPITM', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HLW
	//
	aAdd( aSX2, { ;
		'HLW'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HLW010  '																, ; //X2_ARQUIVO
		'Gestão de Mão de Obra e GGF'											, ; //X2_NOME
		'Gestion de Mano de Obra y GG'											, ; //X2_NOMESPA
		'Labor and GGF Management'												, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HLW_LINPRO+HLW_ISTCIA+HLW_EMPRES+HLW_FILIAL+HLW_ESTABL+HLW_FAMMAT+HLW_GRPCLI+HLW_CCUSTO+HLW_CLIENT+HLW_GRPMAQ+HLW_UNDNEG+HLW_PLCCST+HLW_MOEDA+HLW_REGIAO+HLW_TIPITM', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HLX
	//
	aAdd( aSX2, { ;
		'HLX'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HLX010  '																, ; //X2_ARQUIVO
		'Gestão de Mão de Obra e GGF'											, ; //X2_NOME
		'Gestion de Mano de Obra y GGF'											, ; //X2_NOMESPA
		'Labor and GGF Management'												, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HLX_LINPRO+HLX_ISTCIA+HLX_EMPRES+HLX_FILIAL+HLX_ESTABL+HLX_FAMMAT+HLX_FAMCOM+HLX_ITEM+HLX_GRPCLI+HLX_CCUSTO+HLX_UNDNEG+HLX_PLCCST+HLX_MOEDA+HLX_REGIAO+HLX_TIPITM', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HLY
	//
	aAdd( aSX2, { ;
		'HLY'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HLY010  '																, ; //X2_ARQUIVO
		'Produção - Carteira'													, ; //X2_NOME
		'Produccion - Cartera'													, ; //X2_NOMESPA
		'Production - Portfolio'												, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HLY_LINPRO+HLY_ISTCIA+HLY_GRPCLI+HLY_FILIAL+HLY_ESTABL+HLY_FAMMAT+HLY_DEPOSI+HLY_REGIAO+HLY_MOEDA+HLY_UNDNEG+DTOS(HLY_DTEMIS)+HLY_EMPRES+HLY_TIPITM+HLY_LINHAP+HLY_TIPPRD', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HLZ
	//
	aAdd( aSX2, { ;
		'HLZ'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HLZ010  '																, ; //X2_ARQUIVO
		'Matéria-Prima - Carteira'												, ; //X2_NOME
		'Materia Prima - Cartera'												, ; //X2_NOMESPA
		'Raw Material - Portfolio'												, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HLZ_LINPRO+HLZ_ISTCIA+HLZ_EMPRES+HLZ_FILIAL+HLZ_ESTABL+HLZ_ITMPAI+HLZ_FAMMAT+HLZ_DEPOSI+HLZ_REGIAO+HLZ_MOEDA+HLZ_UNDNEG+DTOS(HLZ_DTEMIS)+HLZ_GRPCLI+HLZ_OPERA+HLZ_TIPITM', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HQ0
	//
	aAdd( aSX2, { ;
		'HQ0'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HQ0010  '																, ; //X2_ARQUIVO
		'Seção'																	, ; //X2_NOME
		'Seccion'																, ; //X2_NOMESPA
		'Section'																, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HQ0_FILIAL+HQ0_SECAO'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HQ1
	//
	aAdd( aSX2, { ;
		'HQ1'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HQ1010  '																, ; //X2_ARQUIVO
		'Unidade Orçamentária'													, ; //X2_NOME
		'Unidad de Presupuesto'													, ; //X2_NOMESPA
		'Budget Unit'															, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HQ1_FILIAL+HQ1_UNORCA'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HQ2
	//
	aAdd( aSX2, { ;
		'HQ2'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HQ2010  '																, ; //X2_ARQUIVO
		'Exportação - Faturamento'												, ; //X2_NOME
		'Exportacion - Facturacion'												, ; //X2_NOMESPA
		'Export - Invoicing'													, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HQ2_FILIAL+HQ2_MOEDA+HQ2_GRPCLI+HQ2_REGIAO+HQ2_MICREG+HQ2_VIATRA+HQ2_CFOP+HQ2_FAMMAT+HQ2_SITEXP+HQ2_FORNTI+HQ2_FORNAC+HQ2_FORNDP+HQ2_FORNSG+HQ2_NATOPR+HQ2_NATEXP', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HQ3
	//
	aAdd( aSX2, { ;
		'HQ3'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HQ3010  '																, ; //X2_ARQUIVO
		'Exportação - Despesas'													, ; //X2_NOME
		'Exportacion - Gastos'													, ; //X2_NOMESPA
		'Export - Expenses'														, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HQ3_FILIAL+HQ3_MOEDA+HQ3_REGIAO+HQ3_DESPES+HQ3_FORNAC+HQ3_ITINER+HQ3_FORNDP+HQ3_PTOCTR+HQ3_SITEXP+HQ3_VIATRA+HQ3_FORNTI+HQ3_FORNSG+HQ3_GRPCLI+HQ3_FORNDS+HQ3_NATEXP', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HQ4
	//
	aAdd( aSX2, { ;
		'HQ4'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HQ4010  '																, ; //X2_ARQUIVO
		'Exportação - Lead Time'												, ; //X2_NOME
		'Exportacion - Lead Time'												, ; //X2_NOMESPA
		'Export - Lead Time'													, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HQ4_FILIAL+HQ4_LINPRO+HQ4_ISTCIA+HQ4_EMPRES+HQ4_ESTABL+HQ4_CLIENT+HQ4_GRPCLI+HQ4_REGIAO+HQ4_TRCHCT+HQ4_SITEXP+HQ4_FORNTI+HQ4_FORNAC+HQ4_FORNDP+HQ4_FORNSG+HQ4_INCOTR', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HQ6
	//
	aAdd( aSX2, { ;
		'HQ6'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HQ6010  '																, ; //X2_ARQUIVO
		'Sequência Orçamento'													, ; //X2_NOME
		'Secuencia presupuesto'													, ; //X2_NOMESPA
		'Budget Sequence'														, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HQ6_FILIAL+HQ6_SQORCA'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HQ7
	//
	aAdd( aSX2, { ;
		'HQ7'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HQ7010  '																, ; //X2_ARQUIVO
		'Versão Orçamento'														, ; //X2_NOME
		'Version Presupuesto'													, ; //X2_NOMESPA
		'Budget Version'														, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HQ7_FILIAL+HQ7_VSORCA'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HQ8
	//
	aAdd( aSX2, { ;
		'HQ8'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HQ8010  '																, ; //X2_ARQUIVO
		'Unidade Organizacional'												, ; //X2_NOME
		'Unidad Organizacional'													, ; //X2_NOMESPA
		'Organizational Unit'													, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HQ8_FILIAL+HQ8_UNIORG'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HQ9
	//
	aAdd( aSX2, { ;
		'HQ9'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HQ9010  '																, ; //X2_ARQUIVO
		'Projeto'																, ; //X2_NOME
		'Proyecto'																, ; //X2_NOMESPA
		'Project'																, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HQ9_FILIAL+HQ9_PROJET'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HQA
	//
	aAdd( aSX2, { ;
		'HQA'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HQA010  '																, ; //X2_ARQUIVO
		'Bolsa de Estudo'														, ; //X2_NOME
		'Beca'																	, ; //X2_NOMESPA
		'Scholarship'															, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'N'																		, ; //X2_PYME
		'HQA_FILIAL+HQA_BOLSA'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HQB
	//
	aAdd( aSX2, { ;
		'HQB'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HQB010  '																, ; //X2_ARQUIVO
		'Custo por Operação'													, ; //X2_NOME
		'Costo por operacion'													, ; //X2_NOMESPA
		'Cost per Operation'													, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HQB_FILIAL+HQB_ESTABL+HQB_EMPRES+HQB_ITEM+HQB_FAMCOM+HQB_FAMMAT+HQB_GRPEST+HQB_MOEDA+HQB_UNDNEG+HQB_OPERA', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HQC
	//
	aAdd( aSX2, { ;
		'HQC'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HQC010  '																, ; //X2_ARQUIVO
		'Operação'																, ; //X2_NOME
		'Operacion'																, ; //X2_NOMESPA
		'Operation'																, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HQC_FILIAL+HQC_OPERA'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HQD
	//
	aAdd( aSX2, { ;
		'HQD'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HQD010  '																, ; //X2_ARQUIVO
		'Tipo Requisição'														, ; //X2_NOME
		'Tipo Solicitud'														, ; //X2_NOMESPA
		'Request Type'															, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HQD_FILIAL+HQD_TIPREQ'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HQE
	//
	aAdd( aSX2, { ;
		'HQE'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HQE010  '																, ; //X2_ARQUIVO
		'Status Requisição'														, ; //X2_NOME
		'Estatus Solicitud'														, ; //X2_NOMESPA
		'Request Status'														, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HQE_FILIAL+HQE_STAREQ'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HQG
	//
	aAdd( aSX2, { ;
		'HQG'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HQG010  '																, ; //X2_ARQUIVO
		'Situação Compra'														, ; //X2_NOME
		'Situacion compra'														, ; //X2_NOMESPA
		'Purchase Situation'													, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HQG_FILIAL+HQG_SITCMP'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HQH
	//
	aAdd( aSX2, { ;
		'HQH'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HQH010  '																, ; //X2_ARQUIVO
		'Natureza Compra'														, ; //X2_NOME
		'Modificacion compra'													, ; //X2_NOMESPA
		'Purchase Nature'														, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HQH_FILIAL+HQH_NATCMP'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HQI
	//
	aAdd( aSX2, { ;
		'HQI'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HQI010  '																, ; //X2_ARQUIVO
		'Importação - Compras'													, ; //X2_NOME
		'Importacion - Compras'													, ; //X2_NOMESPA
		'Import - Purchase'														, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HQI_FILIAL+HQI_EMPRES+HQI_PAIS+HQI_MOEDA+HQI_VIATRA+HQI_GRPFOR+HQI_CFOP+HQI_SITIMP+HQI_FORNSG+HQI_FORNAC+HQI_FORNDP+HQI_FAMMAT+HQI_FORNFB+HQI_FORNCS+HQI_REGIAO', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HQJ
	//
	aAdd( aSX2, { ;
		'HQJ'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HQJ010  '																, ; //X2_ARQUIVO
		'Importação - Despesas'													, ; //X2_NOME
		'Importacion - Gastos'													, ; //X2_NOMESPA
		'Import - Expenses'														, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HQJ_FILIAL+HQJ_FORNDP+HQJ_FORNFB+HQJ_FORNAC+HQJ_MOEDA+HQJ_FORNCS+HQJ_GRPFOR+HQJ_FORNDS+HQJ_CFOP+HQJ_FORNSG+HQJ_PAIS+HQJ_VIATRA+HQJ_FAMMAT+HQJ_GRPEST+HQJ_SITIMP', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HQK
	//
	aAdd( aSX2, { ;
		'HQK'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HQK010  '																, ; //X2_ARQUIVO
		'Importação - Acompanhamento'											, ; //X2_NOME
		'Importacion - Seguimiento'												, ; //X2_NOMESPA
		'Import - Follow-up'													, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HQK_FILIAL+HQK_LINPRO+HQK_ISTCIA+HQK_EMPRES+HQK_ESTABL+HQK_FORNEC+HQK_GRPFOR+HQK_NATOPR+HQK_CFOP+HQK_UNDNEG+HQK_ITEM+HQK_FAMCOM+HQK_FAMMAT+HQK_GRPEST+HQK_CCUSTO', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HQL
	//
	aAdd( aSX2, { ;
		'HQL'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HQL010  '																, ; //X2_ARQUIVO
		'País Origem'															, ; //X2_NOME
		'Pais origen'															, ; //X2_NOMESPA
		'Country of Origin'														, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HQL_FILIAL+HQL_PAIS'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HQM
	//
	aAdd( aSX2, { ;
		'HQM'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HQM010  '																, ; //X2_ARQUIVO
		'Situação Importação'													, ; //X2_NOME
		'Situacion importacion'													, ; //X2_NOMESPA
		'Import Situation'														, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HQM_FILIAL+HQM_SITIMP'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HQN
	//
	aAdd( aSX2, { ;
		'HQN'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HQN010  '																, ; //X2_ARQUIVO
		'Tipo Evento'															, ; //X2_NOME
		'Tipo evento'															, ; //X2_NOMESPA
		'Event Type'															, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HQN_FILIAL+HQN_TIPEVE'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HQO
	//
	aAdd( aSX2, { ;
		'HQO'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HQO010  '																, ; //X2_ARQUIVO
		'Localidade'															, ; //X2_NOME
		'Localidad'																, ; //X2_NOMESPA
		'Location'																, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HQO_FILIAL+HQO_LOCALI'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HQP
	//
	aAdd( aSX2, { ;
		'HQP'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HQP010  '																, ; //X2_ARQUIVO
		'Plano Lotação'															, ; //X2_NOME
		'Plan capacidad'														, ; //X2_NOMESPA
		'Capacity Plan'															, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'N'																		, ; //X2_PYME
		'HQP_FILIAL+HQP_PLOTAC'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HQQ
	//
	aAdd( aSX2, { ;
		'HQQ'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HQQ010  '																, ; //X2_ARQUIVO
		'Prestador Serviço'														, ; //X2_NOME
		'Prestador servicio'													, ; //X2_NOMESPA
		'Service Provider'														, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HQQ_FILIAL+HQQ_PRESRV'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HQR
	//
	aAdd( aSX2, { ;
		'HQR'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HQR010  '																, ; //X2_ARQUIVO
		'Motivo Treinamento'													, ; //X2_NOME
		'Motivo capacitacion'													, ; //X2_NOMESPA
		'Motive of Training'													, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'N'																		, ; //X2_PYME
		'HQR_FILIAL+HQR_MOTTRE'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HQS
	//
	aAdd( aSX2, { ;
		'HQS'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HQS010  '																, ; //X2_ARQUIVO
		'Tipo Custo Treinamento'												, ; //X2_NOME
		'Tipo costo capacitacion'												, ; //X2_NOMESPA
		'Training Cost Type'													, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'N'																		, ; //X2_PYME
		'HQS_FILIAL+HQS_TIPCST'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HQT
	//
	aAdd( aSX2, { ;
		'HQT'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HQT010  '																, ; //X2_ARQUIVO
		'Unidade Lotação'														, ; //X2_NOME
		'Unidad capacidad'														, ; //X2_NOMESPA
		'Capacity Unit'															, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HQT_FILIAL+HQT_ULOTAC'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HQU
	//
	aAdd( aSX2, { ;
		'HQU'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HQU010  '																, ; //X2_ARQUIVO
		'Tipo Produção'															, ; //X2_NOME
		'Tipo produccion'														, ; //X2_NOMESPA
		'Production Type'														, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HQU_FILIAL+HQU_TIPPRD'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HQV
	//
	aAdd( aSX2, { ;
		'HQV'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HQV010  '																, ; //X2_ARQUIVO
		'Treinamentos por Tipo de Custo'										, ; //X2_NOME
		'Capacitacion por tipo de costo'										, ; //X2_NOMESPA
		'Training per Cost Type'												, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HQV_FILIAL+HQV_LINPRO+HQV_ISTCIA+HQV_EMPRES+HQV_ESTABL+HQV_FXASAL+HQV_MOEDA+HQV_CATSAL+HQV_LOCALI+HQV_SINDIC+HQV_TURNO+HQV_TIPMOB+HQV_COLABR+HQV_PLCCST+HQV_CCUSTO', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HQX
	//
	aAdd( aSX2, { ;
		'HQX'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HQX010  '																, ; //X2_ARQUIVO
		'Tipo Poder Terceiro'													, ; //X2_NOME
		'Tipo poder tercero.'													, ; //X2_NOMESPA
		'T. Party Possesion Type'												, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HQX_FILIAL+HQX_TPODER'													, ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
	//
	// Tabela HQZ
	//
	aAdd( aSX2, { ;
		'HQZ'																	, ; //X2_CHAVE
		'                                        '								, ; //X2_PATH
		'HQZ010  '																, ; //X2_ARQUIVO
		'Estoque - Poder de Terceiro'											, ; //X2_NOME
		'Stock - Poder de tercero'												, ; //X2_NOMESPA
		'Stock - T. Party Possession'											, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'HQZ_FILIAL+HQZ_EMPRES+HQZ_MOEDA+HQZ_DEPOSI+HQZ_TIPITM+HQZ_ITEM+HQZ_GRPEST+HQZ_FAMCOM+HQZ_TPODER+HQZ_GRPCLI+HQZ_CLIENT+HQZ_GRPFOR+HQZ_FORNEC+HQZ_TIPMOV+HQZ_FAMMAT', ; //X2_UNICO
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		0																		} ) //X2_MODULO
	
Return aSX2