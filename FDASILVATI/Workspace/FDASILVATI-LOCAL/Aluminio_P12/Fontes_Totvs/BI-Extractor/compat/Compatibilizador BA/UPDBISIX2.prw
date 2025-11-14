Function UPBISIX2()
	Local aSIX := {}	
	
	//
	// Tabela HG8
	//
	aAdd( aSIX, { ;
		'HG8'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HG8_FILIAL+HG8_CLVL'													, ; //CHAVE
		'Classe Valor'															, ; //DESCRICAO
		'Clase Valor'															, ; //DESCSPA
		'Value Class'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HG9
	//
	aAdd( aSIX, { ;
		'HG9'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HG9_FILIAL+HG9_ITMCTB'													, ; //CHAVE
		'Itm Contábil'															, ; //DESCRICAO
		'Itm Contable'															, ; //DESCSPA
		'Acct. Item'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HGA
	//
	aAdd( aSIX, { ;
		'HGA'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HGA_FILIAL+HGA_CANALV'													, ; //CHAVE
		'Canal Venda'															, ; //DESCRICAO
		'Canal Venta'															, ; //DESCSPA
		'SalesChannel'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HGB
	//
	aAdd( aSIX, { ;
		'HGB'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HGB_FILIAL+HGB_MICREG'													, ; //CHAVE
		'Microrregião'															, ; //DESCRICAO
		'Microrregion'															, ; //DESCSPA
		'Microregion'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HGC
	//
	aAdd( aSIX, { ;
		'HGC'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HGC_FILIAL+HGC_TIPITM'													, ; //CHAVE
		'Tipo Item'																, ; //DESCRICAO
		'Tipo Item'																, ; //DESCSPA
		'Item Type'																, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HGD
	//
	aAdd( aSIX, { ;
		'HGD'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HGD_FILIAL+HGD_REGCOM'													, ; //CHAVE
		'Região Com'															, ; //DESCRICAO
		'Region Com'															, ; //DESCSPA
		'Trade Region'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HGE
	//
	aAdd( aSIX, { ;
		'HGE'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HGE_FILIAL+HGE_GRPFOR'													, ; //CHAVE
		'Grupo Fornec'															, ; //DESCRICAO
		'Grupo Prov.'															, ; //DESCSPA
		'Supplr.Group'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HGF
	//
	aAdd( aSIX, { ;
		'HGF'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HGF_FILIAL+HGF_CRITIC'													, ; //CHAVE
		'Criticidade'															, ; //DESCRICAO
		'Criticidad'															, ; //DESCSPA
		'Criticality'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HGG
	//
	aAdd( aSIX, { ;
		'HGG'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HGG_FILIAL+HGG_LINHAP'													, ; //CHAVE
		'Linha Produç'															, ; //DESCRICAO
		'Linea Produc'															, ; //DESCSPA
		'ProductionLn'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HGH
	//
	aAdd( aSIX, { ;
		'HGH'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HGH_FILIAL+HGH_MOBDIR'													, ; //CHAVE
		'Tp Mão Obra'															, ; //DESCRICAO
		'Tp Mano Obra'															, ; //DESCSPA
		'WorkForce Tp'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HGI
	//
	aAdd( aSIX, { ;
		'HGI'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HGI_FILIAL+HGI_ROTA'													, ; //CHAVE
		'Rota'																	, ; //DESCRICAO
		'Ruta'																	, ; //DESCSPA
		'Route'																	, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HGJ
	//
	aAdd( aSIX, { ;
		'HGJ'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HGJ_FILIAL+HGJ_SITEXP'													, ; //CHAVE
		'Situação Exp'															, ; //DESCRICAO
		'Situacio Exp'															, ; //DESCSPA
		'ExportStatus'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HGK
	//
	aAdd( aSIX, { ;
		'HGK'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HGK_FILIAL+HGK_BCO'													, ; //CHAVE
		'Banco'																	, ; //DESCRICAO
		'Banco'																	, ; //DESCSPA
		'Bank'																	, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HGL
	//
	aAdd( aSIX, { ;
		'HGL'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HGL_FILIAL+HGL_DESPES'													, ; //CHAVE
		'Despesa'																, ; //DESCRICAO
		'Gasto'																	, ; //DESCSPA
		'Expense'																, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HGM
	//
	aAdd( aSIX, { ;
		'HGM'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HGM_FILIAL+HGM_INCOTR'													, ; //CHAVE
		'Incoterm'																, ; //DESCRICAO
		'Incoterm'																, ; //DESCSPA
		'Incoterm'																, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HGN
	//
	aAdd( aSIX, { ;
		'HGN'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HGN_FILIAL+HGN_TABPCO'													, ; //CHAVE
		'Tabela Preço'															, ; //DESCRICAO
		'Lista Precio'															, ; //DESCSPA
		'Price Table'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HGO
	//
	aAdd( aSIX, { ;
		'HGO'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HGO_FILIAL+HGO_CLDESP'													, ; //CHAVE
		'Clas Despesa'															, ; //DESCRICAO
		'Clas Gasto'															, ; //DESCSPA
		'ExpnsClassif'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HGP
	//
	aAdd( aSIX, { ;
		'HGP'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HGP_FILIAL+HGP_NATEXP'													, ; //CHAVE
		'Natureza Exp'															, ; //DESCRICAO
		'Modalid. Exp'															, ; //DESCSPA
		'ExportNature'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HGQ
	//
	aAdd( aSIX, { ;
		'HGQ'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HGQ_FILIAL+HGQ_ITINER'													, ; //CHAVE
		'Itinerário'															, ; //DESCRICAO
		'Itinerario'															, ; //DESCSPA
		'Route'																	, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HGR
	//
	aAdd( aSIX, { ;
		'HGR'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HGR_FILIAL+HGR_VIATRA'													, ; //CHAVE
		'Via Transpor'															, ; //DESCRICAO
		'Via Transpor'															, ; //DESCSPA
		'ViaTransport'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HGS
	//
	aAdd( aSIX, { ;
		'HGS'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HGS_FILIAL+HGS_PTOCTR'													, ; //CHAVE
		'Ponto Contro'															, ; //DESCRICAO
		'Punto Contro'															, ; //DESCSPA
		'ControlPoint'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HGT
	//
	aAdd( aSIX, { ;
		'HGT'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HGT_FILIAL+HGT_TRCHCT'													, ; //CHAVE
		'Trecho Contr'															, ; //DESCRICAO
		'Trecho Contr'															, ; //DESCSPA
		'ControlSegmt'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HGY
	//
	aAdd( aSIX, { ;
		'HGY'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HGY_FILIAL+HGY_CNARIO'													, ; //CHAVE
		'Cenário Cont'															, ; //DESCRICAO
		'Escenario Co'															, ; //DESCSPA
		'AcctScenario'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HGZ
	//
	aAdd( aSIX, { ;
		'HGZ'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HGZ_FILIAL+HGZ_CNORCA'													, ; //CHAVE
		'Cen Orçament'															, ; //DESCRICAO
		'Esc Presupue'															, ; //DESCSPA
		'Budget Scene'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HJH
	//
	aAdd( aSIX, { ;
		'HJH'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HJH_FILIAL+HJH_REFER'													, ; //CHAVE
		'Referência'															, ; //DESCRICAO
		'Referencia'															, ; //DESCSPA
		'Reference'																, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HQ0
	//
	aAdd( aSIX, { ;
		'HQ0'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HQ0_FILIAL+HQ0_SECAO'													, ; //CHAVE
		'Seção'																	, ; //DESCRICAO
		'Seccion'																, ; //DESCSPA
		'Section'																, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HQ1
	//
	aAdd( aSIX, { ;
		'HQ1'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HQ1_FILIAL+HQ1_UNORCA'													, ; //CHAVE
		'Unidade Orça'															, ; //DESCRICAO
		'Unidad Presu'															, ; //DESCSPA
		'Budget Unit'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HQ2
	//
	aAdd( aSIX, { ;
		'HQ2'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HQ2_FILIAL+HQ2_EMPRES'													, ; //CHAVE
		'Empresa'																, ; //DESCRICAO
		'Empresa'																, ; //DESCSPA
		'Company'																, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HQ3
	//
	aAdd( aSIX, { ;
		'HQ3'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HQ3_FILIAL+HQ3_ISTCIA+HQ3_EMPRES+HQ3_LINPRO+HQ3_CLIENT+HQ3_MOEDA+HQ3_REGIAO+HQ3_ESTABL+HQ3_CONDPG+HQ3_DESPES+HQ3_FORNAC+HQ3_ITINER+HQ3_FORNDP+HQ3_PTOCTR', ; //CHAVE
		'Instância + Empresa + Linha Produt + Cliente + Moeda + Região + Estabe'	, ; //DESCRICAO
		'Instancia + Empresa + Linea Produc + Cliente + Moneda + Region + Estab'	, ; //DESCSPA
		'Instance + Company + Product Line + Customer + Currency + Region + Sho'	, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HQ4
	//
	aAdd( aSIX, { ;
		'HQ4'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HQ4_FILIAL+HQ4_LINPRO+HQ4_ISTCIA+HQ4_EMPRES+HQ4_ESTABL+HQ4_CLIENT+HQ4_GRPCLI+HQ4_REGIAO+HQ4_TRCHCT+HQ4_SITEXP+HQ4_FORNTI+HQ4_FORNAC+HQ4_FORNDP+HQ4_FORNSG', ; //CHAVE
		'Linha Produt + Instância + Empresa + Estabelecime + Cliente + Grupo Cl'	, ; //DESCRICAO
		'Linea Produc + Instancia + Empresa + Establecimie + Cliente + Grupo Cl'	, ; //DESCSPA
		'Product Line + Instance + Company + Shop + Customer + CustomerGrp + Re'	, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HQ6
	//
	aAdd( aSIX, { ;
		'HQ6'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HQ6_FILIAL+HQ6_SQORCA'													, ; //CHAVE
		'Seq Orçament'															, ; //DESCRICAO
		'Sec Presupue'															, ; //DESCSPA
		'BudgetSequnc'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HQ7
	//
	aAdd( aSIX, { ;
		'HQ7'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HQ7_FILIAL+HQ7_VSORCA'													, ; //CHAVE
		'Versão Orçam'															, ; //DESCRICAO
		'Version Pres'															, ; //DESCSPA
		'BudgetVrsion'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HQ8
	//
	aAdd( aSIX, { ;
		'HQ8'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HQ8_FILIAL+HQ8_UNIORG'													, ; //CHAVE
		'Unidade Orga'															, ; //DESCRICAO
		'Unidad Organ'															, ; //DESCSPA
		'Orgntn Unit'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HQ9
	//
	aAdd( aSIX, { ;
		'HQ9'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HQ9_FILIAL+HQ9_PROJET'													, ; //CHAVE
		'Projeto'																, ; //DESCRICAO
		'Proyecto'																, ; //DESCSPA
		'Project'																, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HQA
	//
	aAdd( aSIX, { ;
		'HQA'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HQA_FILIAL+HQA_BOLSA'													, ; //CHAVE
		'Bolsa Estudo'															, ; //DESCRICAO
		'Beca'																	, ; //DESCSPA
		'Scholarship'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HQB
	//
	aAdd( aSIX, { ;
		'HQB'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HQB_FILIAL+HQB_ESTABL+HQB_EMPRES+HQB_ITEM+HQB_FAMCOM+HQB_FAMMAT+HQB_GRPEST+HQB_MOEDA+HQB_UNDNEG+HQB_OPERA', ; //CHAVE
		'Estabelecime + Empresa + Item + Familia Come + Familia Mate + Grupo Es'	, ; //DESCRICAO
		'Establecim. + Empresa + Item + Familia Com. + Familia Mat. + Grupo Sto'	, ; //DESCSPA
		'Establish. + Company + Item + Busin Family + Mat Family + Stock Group'		, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HQC
	//
	aAdd( aSIX, { ;
		'HQC'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HQC_FILIAL+HQC_OPERA'													, ; //CHAVE
		'Operação'																, ; //DESCRICAO
		'Operacion'																, ; //DESCSPA
		'Operation'																, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HQD
	//
	aAdd( aSIX, { ;
		'HQD'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HQD_FILIAL+HQD_TIPREQ'													, ; //CHAVE
		'Tipo Requisi'															, ; //DESCRICAO
		'Tipo Solic.'															, ; //DESCSPA
		'RequistnType'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HQE
	//
	aAdd( aSIX, { ;
		'HQE'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HQE_FILIAL+HQE_STAREQ'													, ; //CHAVE
		'Status Requi'															, ; //DESCRICAO
		'Estatus Sol.'															, ; //DESCSPA
		'Req. Status'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HQG
	//
	aAdd( aSIX, { ;
		'HQG'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HQG_FILIAL+HQG_SITCMP'													, ; //CHAVE
		'Situação Com'															, ; //DESCRICAO
		'Situacion Co'															, ; //DESCSPA
		'PurchsStatus'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HQH
	//
	aAdd( aSIX, { ;
		'HQH'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HQH_FILIAL+HQH_NATCMP'													, ; //CHAVE
		'Natureza Com'															, ; //DESCRICAO
		'Modal Comp'															, ; //DESCSPA
		'PurchNature'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HQI
	//
	aAdd( aSIX, { ;
		'HQI'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HQI_FILIAL+HQI_EMPRES+HQI_ESTABL'										, ; //CHAVE
		'Empresa + Estabelecime'												, ; //DESCRICAO
		'Empresa + Establecim.'													, ; //DESCSPA
		'Company + Establish.'													, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HQJ
	//
	aAdd( aSIX, { ;
		'HQJ'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HQJ_FILIAL+HQJ_EMPRES+HQJ_ISTCIA+HQJ_ESTABL+HQJ_MOEDA+HQJ_FORNEC+HQJ_GRPFOR+HQJ_NATOPR+HQJ_CFOP+HQJ_UNDNEG', ; //CHAVE
		'Empresa + Instância + Estabelecime + Moeda + Fornecedor + Grupo Fornec'	, ; //DESCRICAO
		'Empresa + Instancia + Estabelec. + Moneda + Proveedor + Grp.Proveed. +'	, ; //DESCSPA
		'Company + Instance + Shop + Currency + Supplier + Supplier Grp + Op. C'	, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HQK
	//
	aAdd( aSIX, { ;
		'HQK'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HQK_FILIAL+HQK_ISTCIA+HQK_EMPRES+HQK_ESTABL+HQK_FORNEC+HQK_GRPFOR+HQK_NATOPR+HQK_CFOP+HQK_UNDNEG+HQK_ITEM+HQK_FAMCOM+HQK_FAMMAT+HQK_GRPEST+HQK_CCUSTO', ; //CHAVE
		'Instância + Empresa + Estabelecime + Fornecedor + Grupo Fornec + Natur'	, ; //DESCRICAO
		'Instancia + Empresa + Establecim. + Proveedor + Grupo Prove. + Modal.'		, ; //DESCSPA
		'Instance + Company + Shop + Supplier + SupplrGroup + Op. Class + CFOP'		, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HQL
	//
	aAdd( aSIX, { ;
		'HQL'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HQL_FILIAL+HQL_PAIS'													, ; //CHAVE
		'País'																	, ; //DESCRICAO
		'Pais'																	, ; //DESCSPA
		'Country'																, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HQM
	//
	aAdd( aSIX, { ;
		'HQM'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HQM_FILIAL+HQM_SITIMP'													, ; //CHAVE
		'Situação Imp'															, ; //DESCRICAO
		'Sit importac'															, ; //DESCSPA
		'ImportStatus'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HQN
	//
	aAdd( aSIX, { ;
		'HQN'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HQN_FILIAL+HQN_TIPEVE'													, ; //CHAVE
		'Tipo Evento'															, ; //DESCRICAO
		'Tipo evento'															, ; //DESCSPA
		'Event Type'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HQO
	//
	aAdd( aSIX, { ;
		'HQO'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HQO_FILIAL+HQO_LOCALI'													, ; //CHAVE
		'Localidade'															, ; //DESCRICAO
		'Localidad'																, ; //DESCSPA
		'Location'																, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//
	// Tabela HQP
	//
	aAdd( aSIX, { ;
		'HQP'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HQP_FILIAL+HQP_PLOTAC'													, ; //CHAVE
		'Plano Lotaçã'															, ; //DESCRICAO
		'Plan capacid'															, ; //DESCSPA
		'CapacityUnit'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HQQ
	//
	aAdd( aSIX, { ;
		'HQQ'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HQQ_FILIAL+HQQ_PRESRV'													, ; //CHAVE
		'Prestador Se'															, ; //DESCRICAO
		'Prestador Se'															, ; //DESCSPA
		'ServicProvdr'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HQR
	//
	aAdd( aSIX, { ;
		'HQR'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HQR_FILIAL+HQR_MOTTRE'													, ; //CHAVE
		'Motivo Trein'															, ; //DESCRICAO
		'Motivo Capac'															, ; //DESCSPA
		'TrainingMotv'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HQS
	//
	aAdd( aSIX, { ;
		'HQS'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HQS_FILIAL+HQS_TIPCST'													, ; //CHAVE
		'Tipo Custo'															, ; //DESCRICAO
		'Tipo costo'															, ; //DESCSPA
		'Cost Type'																, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HQT
	//
	aAdd( aSIX, { ;
		'HQT'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HQT_FILIAL+HQT_ULOTAC'													, ; //CHAVE
		'Unidade Lota'															, ; //DESCRICAO
		'Unidad Capac'															, ; //DESCSPA
		'CapacityUnit'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HQU
	//
	aAdd( aSIX, { ;
		'HQU'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HQU_FILIAL+HQU_TIPPRD'													, ; //CHAVE
		'Tipo Produçã'															, ; //DESCRICAO
		'Tipo Producc'															, ; //DESCSPA
		'ProdctnType'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HQV
	//
	aAdd( aSIX, { ;
		'HQV'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HQV_FILIAL+HQV_ISTCIA+HQV_EMPRES+HQV_LINPRO+HQV_ESTABL'				, ; //CHAVE
		'Instância + Empresa + Linha Produt + Estabelecime'						, ; //DESCRICAO
		'Instancia + Empresa + Linea produc + Establecimie'						, ; //DESCSPA
		'Instance + Company + Product Line + Shop'								, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HQX
	//
	aAdd( aSIX, { ;
		'HQX'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HQX_FILIAL+HQX_TPODER'													, ; //CHAVE
		'Tipo Pod Ter'															, ; //DESCRICAO
		'Tipo Pod Ter'															, ; //DESCSPA
		'TP Poss. Tp'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
	
	//
	// Tabela HQZ
	//
	aAdd( aSIX, { ;
		'HQZ'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HQZ_FILIAL+HQZ_EMPRES+HQZ_ESTABL+HQZ_MOEDA+HQZ_UNDNEG+HQZ_DEPOSI+HQZ_TIPITM+HQZ_ITEM+HQZ_GRPEST+HQZ_FAMCOM+HQZ_TPODER+HQZ_GRPCLI+HQZ_CLIENT', ; //CHAVE
		'Empresa + Estabelecime + Moeda + Unid Negócio + Depósito + Tipo Item +'	, ; //DESCRICAO
		'Empresa + Establecimie + Moneda + Unid Negocio + Deposito + Tipo Item'		, ; //DESCSPA
		'Company + Establishm. + Currency + Bus. Unit + Warehouse + Item Type +'	, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
		
	//
	// Tabela HLG
	//
	aAdd( aSIX, { ;
		'HLG'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HLG_FILIAL+HLG_LINPRO+HLG_ISTCIA+HLG_EMPRES+HLG_ESTABL+HLG_COLABR+HLG_GRAINS+HLG_NIVHIE+HLG_SINDIC+HLG_SECAO', ; //CHAVE
		'Instância + Empresa + Estabelecime + Colaborador + Grau Instruç + Nivel Hierar + Sindicato + Seção'		  , ; //DESCRICAO
		'Instancia + Empresa + Establecimie + Colaborador + Grado Instr + Nivel Jerarq + Sindicato + Seccion'		  , ; //DESCSPA
		'Instance + Company + Establishm. + Collaborator + EducatnLevel + HierarchLevl + Labor Union + Section'	      , ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
		
	//
	// Tabela HLF
	//
	aAdd( aSIX, { ;
		'HLF'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'HLF_FILIAL+HLF_LINPRO+HLF_ISTCIA+HLF_EMPRES+HLF_ESTABL+HLF_GRAINS+HLF_NIVHIE+HLF_SINDIC+HLF_SECAO+HLF_TPCARG', ; //CHAVE
		'Instância + Empresa + Estabelecime +  Grau Instruç + Nivel Hierar + Sindicato + Seção + Tempo Cargo'	      , ; //DESCRICAO
		'Instancia + Empresa + Establecimie +  Grado Instr  + Nivel Jerarq + Sindicato + Seccion + Tiempo Cargo'	  , ; //DESCSPA
		'Instance + Company + Establishm. + EducatnLevel + HierarchLevl + Labor Union + Section + PositionTime'	      , ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ 

Return aSIX