#Include 'Protheus.ch'

//--------------------------------------------------------------------
/*/{Protheus.doc} TURATUSIX
Função de atualização da tabela SIX

@author TOTVS Protheus
@since  22/09/2017
@version 1.0
/*/
//--------------------------------------------------------------------
Function TURATUSIX()
	
	Local aEstrut   := {}
	Local aSIX      := {}
	Local nI        := 0
	Local nJ        := 0

	aEstrut := { "INDICE" , "ORDEM" , "CHAVE", "DESCRICAO", "DESCSPA"  , ;
             "DESCENG", "PROPRI", "F3"   , "NICKNAME" , "SHOWPESQ" }

	//G3A - Taxas
	aAdd( aSIX, { ;
		'G3A'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G3A_FILIAL+G3A_CODIGO'													, ; //CHAVE
		'Código'																, ; //DESCRICAO
		'Codigo'																, ; //DESCSPA
		'Code'																	, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G3A'																	, ; //INDICE
		'2'																		, ; //ORDEM
		'G3A_FILIAL+G3A_DESCR'													, ; //CHAVE
		'Descrição'																, ; //DESCRICAO
		'Descripcion'															, ; //DESCSPA
		'Description'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G3B - Terminal de Passageiros
	aAdd( aSIX, { ;
		'G3B'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G3B_FILIAL+G3B_CODIGO'													, ; //CHAVE
		'Código'																, ; //DESCRICAO
		'Codigo'																, ; //DESCSPA
		'Code'																	, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G3B'																	, ; //INDICE
		'2'																		, ; //ORDEM
		'G3B_FILIAL+G3B_SIGLA'													, ; //CHAVE
		'Sigla'																	, ; //DESCRICAO
		'Sigla'																	, ; //DESCSPA
		'Abbrev.'																, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G3B'																	, ; //INDICE
		'3'																		, ; //ORDEM
		'G3B_FILIAL+G3B_DESCR'													, ; //CHAVE
		'Descrição'																, ; //DESCRICAO
		'Descripcion'															, ; //DESCSPA
		'Description'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G3C - Classe de Serviço
	aAdd( aSIX, { ;
		'G3C'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G3C_FILIAL+G3C_CODIGO'													, ; //CHAVE
		'Código'																, ; //DESCRICAO
		'Codigo'																, ; //DESCSPA
		'Code'																	, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G3C'																	, ; //INDICE
		'2'																		, ; //ORDEM
		'G3C_FILIAL+G3C_CODFOR+G3C_LJFOR+G3C_CODIGO'							, ; //CHAVE
		'Cód. Fornec. + Loja + Código'											, ; //DESCRICAO
		'Cod. Proveed + Tienda + Codigo'										, ; //DESCSPA
		'Code Supp. + Store + Code'												, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G3C'																	, ; //INDICE
		'3'																		, ; //ORDEM
		'G3C_FILIAL+G3C_DESCR+G3C_CODFOR+G3C_LJFOR'								, ; //CHAVE
		'Descrição + Cód. Fornec. + Loja'										, ; //DESCRICAO
		'Descripcion + Cod. Proveed + Tienda'									, ; //DESCSPA
		'Description + Code Supp. + Store'										, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G3D - Cartão Turismo
	aAdd( aSIX, { ;
		'G3D'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G3D_FILIAL+G3D_CODIGO'													, ; //CHAVE
		'Código'																, ; //DESCRICAO
		'Codigo'																, ; //DESCSPA
		'Code'																	, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G3D'																	, ; //INDICE
		'2'																		, ; //ORDEM
		'G3D_FILIAL+G3D_CODBAN+G3D_TIPO+G3D_NRESU'								, ; //CHAVE
		'Cód. Band. + Classific. + Núm. Cartão'									, ; //DESCRICAO
		'Cod. Band. + Clasific. + Num Tarjeta'									, ; //DESCSPA
		'Code Brand + Classif. + Card Number'									, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G3E - Tipo de Entidade
	aAdd( aSIX, { ;
		'G3E'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G3E_FILIAL+G3E_CODIGO'													, ; //CHAVE
		'Código'																, ; //DESCRICAO
		'Codigo'																, ; //DESCSPA
		'Code'																	, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G3F - Entidades Adicionais
	aAdd( aSIX, { ;
		'G3F'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G3F_FILIAL+G3F_CODCLI+G3F_LOJA+G3F_TIPO'								, ; //CHAVE
		'Cód. Cliente + Loja + Cód.Tipo'										, ; //DESCRICAO
		'Cod. Cliente + Tienda + Cod.Tipo'										, ; //DESCSPA
		'Code Cliente + Store + Type Code'										, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G3G - Itens Entidades Adicionais
	aAdd( aSIX, { ;
		'G3G'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G3G_FILIAL+G3G_CLIENT+G3G_LOJA+G3G_TIPO+G3G_ITEM'						, ; //CHAVE
		'Cód. Cliente + Loja + Cód. Tipo + Item'								, ; //DESCRICAO
		'Cod. Cliente + Tienda + Cod. Tipo + Item'								, ; //DESCSPA
		'CustomerCode + Store + Type Code + Item'								, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G3G'																	, ; //INDICE
		'2'																		, ; //ORDEM
		'G3G_FILIAL+G3G_ITEM+G3G_TIPO+G3G_CLIENT+G3G_LOJA'						, ; //CHAVE
		'Item + Cód. Tipo + Cód. Cliente + Loja'								, ; //DESCRICAO
		'Item + Cod. Tipo + Cod. Cliente + Tienda'								, ; //DESCSPA
		'Item + Type Code + CustomerCode + Store'								, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G3G'																	, ; //INDICE
		'3'																		, ; //ORDEM
		'G3G_FILIAL+G3G_DESCR+G3G_TIPO+G3G_CLIENT+G3G_LOJA'						, ; //CHAVE
		'Descrição + Cód. Tipo + Cód. Cliente + Loja'							, ; //DESCRICAO
		'Descripcion + Cod. Tipo + Cod. Cliente + Tienda'						, ; //DESCSPA
		'Description + Type Code + CustomerCode + Store'						, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G3H - Agentes de Viagens
	aAdd( aSIX, { ;
		'G3H'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G3H_FILIAL+G3H_CODAGE+G3H_CODVEN'										, ; //CHAVE
		'Cód. Agente + Vendedor'												, ; //DESCRICAO
		'Cód. Agente + Vendedor'												, ; //DESCSPA
		'Agent Code + Sales Rep'												, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G3H'																	, ; //INDICE
		'2'																		, ; //ORDEM
		'G3H_FILIAL+G3H_CODVEN'													, ; //CHAVE
		'Vendedor'																, ; //DESCRICAO
		'Vendedor'																, ; //DESCSPA
		'Sales Rep'																, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G3H'																	, ; //INDICE
		'3'																		, ; //ORDEM
		'G3H_FILIAL+G3H_CODAGE+G3H_TIPO'										, ; //CHAVE
		'Cód. Agente + Tipo'													, ; //DESCRICAO
		'Cód. Agente + Tipo'													, ; //DESCSPA
		'Agent Code + Type'														, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G3H'																	, ; //INDICE
		'4'																		, ; //ORDEM
		'G3H_INTEGR'															, ; //CHAVE
		'Cód. Integr.'															, ; //DESCRICAO
		'Cod. Integr.'															, ; //DESCSPA
		'Integr Code'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G3I - Agente X Posto
	aAdd( aSIX, { ;
		'G3I'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G3I_FILIAL+G3I_CODAGE+G3I_SEGMEN+G3I_POSTO'							, ; //CHAVE
		'Cód. Agente + Segmento + Cód. Posto'									, ; //DESCRICAO
		'Cod. Agente + Segmento + Cod. Puesto'									, ; //DESCSPA
		'Agent Code + Segment + Position Cod'									, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G3J - Cartões de Clientes
	aAdd( aSIX, { ;
		'G3J'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G3J_FILIAL+G3J_CODIGO'													, ; //CHAVE
		'Código'																, ; //DESCRICAO
		'Codigo'																, ; //DESCSPA
		'Code'																	, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G3J'																	, ; //INDICE
		'2'																		, ; //ORDEM
		'G3J_FILIAL+G3J_CODBAN+G3J_TIPO+G3J_NRESU'								, ; //CHAVE
		'Cod.Band. + Classific. + N.Res.Cartão'									, ; //DESCRICAO
		'Cod.Marca + Clasific. + Nº Res.Tarj.'									, ; //DESCSPA
		'Flag Code + Classif + Card Summ No'									, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G3J'																	, ; //INDICE
		'3'																		, ; //ORDEM
		'G3J_FILIAL+G3J_CODCLI+G3J_LOJA+G3J_CODIGO'								, ; //CHAVE
		'Cod.Cliente + Loja + Código'											, ; //DESCRICAO
		'Cod.Cliente + Tienda + Codigo'											, ; //DESCSPA
		'Cust Code + Store + Code'												, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G3L - Agente X Unidade
	aAdd( aSIX, { ;
		'G3L'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G3L_FILIAL+G3L_CODAGE+G3L_SEGMEN+G3L_UNIDAD'							, ; //CHAVE
		'Cód. Agente + Segmento + Cód. Unidade'									, ; //DESCRICAO
		'Cod. Agente + Segmento + Cod. Unidad'									, ; //DESCSPA
		'Agent Cd + Segment + Unit Code'										, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G3N - Formas de Pagamentos
	aAdd( aSIX, { ;
		'G3N'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G3N_FILIAL+G3N_CODIGO'													, ; //CHAVE
		'Código'																, ; //DESCRICAO
		'Código'																, ; //DESCSPA
		'Code'																	, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G3N'																	, ; //INDICE
		'2'																		, ; //ORDEM
		'G3N_FILIAL+G3N_DESCR'													, ; //CHAVE
		'Descrição'																, ; //DESCRICAO
		'Descripción'															, ; //DESCSPA
		'Description'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G3O - Itens de Formas de Pagamento
	aAdd( aSIX, { ;
		'G3O'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G3O_FILIAL+G3O_CODIGO+G3O_ITEM'										, ; //CHAVE
		'Cód. FOP + Item'														, ; //DESCRICAO
		'Cód. FOP + Ítem'														, ; //DESCSPA
		'FOP Code + Item'														, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G4F - Tipos de Vistos
	aAdd( aSIX, { ;
		'G4F'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G4F_FILIAL+G4F_CODIGO'													, ; //CHAVE
		'Código'																, ; //DESCRICAO
		'Código'																, ; //DESCSPA
		'Code'																	, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G4F'																	, ; //INDICE
		'2'																		, ; //ORDEM
		'G4F_FILIAL+G4F_DESCR'													, ; //CHAVE
		'Descrição'																, ; //DESCRICAO
		'Descripción'															, ; //DESCSPA
		'Description'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G4G - Planos de Seguro
	aAdd( aSIX, { ;
		'G4G'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G4G_FILIAL+G4G_CODIGO+G4G_FORNEC+G4G_LOJA'								, ; //CHAVE
		'Código + Cod. Forn. + Loja'											, ; //DESCRICAO
		'Código + Cod. Proveed + Tienda'										, ; //DESCSPA
		'Code + Supp Code + Store'												, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G4G'																	, ; //INDICE
		'2'																		, ; //ORDEM
		'G4G_FILIAL+G4G_FORNEC+G4G_LOJA+G4G_CODIGO'								, ; //CHAVE
		'Cod. Forn. + Loja + Código'											, ; //DESCRICAO
		'Cod. Proveed + Tienda + Código'										, ; //DESCSPA
		'Supp Code + Store + Code'												, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G4G'																	, ; //INDICE
		'3'																		, ; //ORDEM
		'G4G_FILIAL+G4G_NOME+G4G_FORNEC+G4G_LOJA'								, ; //CHAVE
		'Nome + Cod. Forn. + Loja'												, ; //DESCRICAO
		'Nombre + Cod. Proveed + Tienda'										, ; //DESCSPA
		'Name + Supp Code + Store'												, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G4H - Navios
	aAdd( aSIX, { ;
		'G4H'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G4H_FILIAL+G4H_CODIGO+G4H_FORNEC+G4H_LOJA'								, ; //CHAVE
		'Código + Cod. Forn. + Loja'											, ; //DESCRICAO
		'Código + Cod. Proveed + TIenda'										, ; //DESCSPA
		'Code + Supp Code + Store'												, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G4H'																	, ; //INDICE
		'2'																		, ; //ORDEM
		'G4H_FILIAL+G4H_FORNEC+G4H_LOJA+G4H_CODIGO'								, ; //CHAVE
		'Cod. Forn. + Loja + Código'											, ; //DESCRICAO
		'Cod. Proveed + TIenda + Código'										, ; //DESCSPA
		'Supp Code + Store + Code'												, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G4H'																	, ; //INDICE
		'3'																		, ; //ORDEM
		'G4H_FILIAL+G4H_NOME+G4H_FORNEC+G4H_LOJA'								, ; //CHAVE
		'Nome + Cod. Forn. + Loja'												, ; //DESCRICAO
		'Nombre + Cod. Proveed + TIenda'										, ; //DESCSPA
		'Name + Supp Code + Store'												, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G4I - Tipos de Cabines
	aAdd( aSIX, { ;
		'G4I'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G4I_FILIAL+G4I_CODIGO'													, ; //CHAVE
		'Código'																, ; //DESCRICAO
		'Código'																, ; //DESCSPA
		'Code'																	, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G4I'																	, ; //INDICE
		'2'																		, ; //ORDEM
		'G4I_FILIAL+G4I_DESCR'													, ; //CHAVE
		'Descrição'																, ; //DESCRICAO
		'Descripción'															, ; //DESCSPA
		'Description'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G4J - Tipos de Apartamento
	aAdd( aSIX, { ;
		'G4J'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G4J_FILIAL+G4J_CODIGO'													, ; //CHAVE
		'Código'																, ; //DESCRICAO
		'Código'																, ; //DESCSPA
		'Code'																	, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G4J'																	, ; //INDICE
		'2'																		, ; //ORDEM
		'G4J_FILIAL+G4J_DESCR'													, ; //CHAVE
		'Descrição'																, ; //DESCRICAO
		'Descripción'															, ; //DESCSPA
		'Description'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G4K - Sistemas de Origem
	aAdd( aSIX, { ;
		'G4K'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G4K_FILIAL+G4K_CODIGO'													, ; //CHAVE
		'Código'																, ; //DESCRICAO
		'Código'																, ; //DESCSPA
		'Code'																	, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G4K'																	, ; //INDICE
		'2'																		, ; //ORDEM
		'G4K_FILIAL+G4K_DESCR'													, ; //CHAVE
		'Descrição'																, ; //DESCRICAO
		'Descripción'															, ; //DESCSPA
		'Description'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G4L - Complemento de Clientes
	aAdd( aSIX, { ;
		'G4L'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G4L_FILIAL+G4L_CODIGO'													, ; //CHAVE
		'Código'																, ; //DESCRICAO
		'Código'																, ; //DESCSPA
		'Code'																	, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G4L'																	, ; //INDICE
		'2'																		, ; //ORDEM
		'G4L_FILIAL+G4L_CLIENT+G4L_LOJA'										, ; //CHAVE
		'Cód. Cliente + Loja'													, ; //DESCRICAO
		'Cód. Cliente + Tienda'													, ; //DESCSPA
		'Cust Code + Store'														, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G4M - Inform s/ Turismo Compl Client
	aAdd( aSIX, { ;
		'G4M'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G4M_FILIAL+G4M_CODIGO'													, ; //CHAVE
		'Código'																, ; //DESCRICAO
		'Código'																, ; //DESCSPA
		'Code'																	, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G4N - Grupo de Prod X Compl Clientes
	aAdd( aSIX, { ;
		'G4N'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G4N_FILIAL+G4N_CODIGO+G4N_GRUPO'										, ; //CHAVE
		'Código + Grupo Prod.'													, ; //DESCRICAO
		'Código + Grupo Prod.'													, ; //DESCSPA
		'Code + Prod Group'														, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G4O - FOP Exceção
	aAdd( aSIX, { ;
		'G4O'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G4O_FILIAL+G4O_CODIGO+G4O_CODGRP+G4O_FOP+G4O_TIPEXC'					, ; //CHAVE
		'Código + Cód. Grupo + FOP + Tp. Exceção'								, ; //DESCRICAO
		'Código + Cód. Grupo + FOP + Tp. Excep.'								, ; //DESCSPA
		'Code + Group Code + FOP + Except Tp'									, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G4P - Definições de Cobrança
	aAdd( aSIX, { ;
		'G4P'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G4P_FILIAL+G4P_CODIGO'													, ; //CHAVE
		'Código'																, ; //DESCRICAO
		'Código'																, ; //DESCSPA
		'Code'																	, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G4Q - Obrigatoriedades
	aAdd( aSIX, { ;
		'G4Q'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G4Q_FILIAL+G4Q_CODIGO+G4Q_CAMPO+G4Q_ENTID'								, ; //CHAVE
		'Código + Campo + Entidade'												, ; //DESCRICAO
		'Código + Campo + Ente'													, ; //DESCSPA
		'Code + Field + Entity'													, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G4R - Complemento de Fornecedores
	aAdd( aSIX, { ;
		'G4R'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G4R_FILIAL+G4R_FORNEC+G4R_LOJA'										, ; //CHAVE
		'Cód. Fornec. + Loja'													, ; //DESCRICAO
		'Cód. Proveed + Tienda'													, ; //DESCSPA
		'Supplier Cod + Store'													, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G4S - Inform s/ Turismo Compl Fornec
	aAdd( aSIX, { ;
		'G4S'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G4S_FILIAL+G4S_FORNEC+G4S_LOJA'										, ; //CHAVE
		'Cód. Fornec. + Loja'													, ; //DESCRICAO
		'Cód. Proveed + Tienda'													, ; //DESCSPA
		'Supplier Cod + Store'													, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G4S'																	, ; //INDICE
		'2'																		, ; //ORDEM
		'G4S_FILIAL+G4S_ABIATA+G4S_FORNEC+G4S_LOJA'								, ; //CHAVE
		'Abrev. IATA + Cód. Fornec. + Loja'										, ; //DESCRICAO
		'Abrev. IATA + Cód. Proveed + Tienda'									, ; //DESCSPA
		'IATA Abbrevi + Supplier Cod + Store'									, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G4S'																	, ; //INDICE
		'3'																		, ; //ORDEM
		'G4S_FILIAL+G4S_ABIATA+G4S_TIPO'										, ; //CHAVE
		'Abrev. IATA + Tipo Fornec.'											, ; //DESCRICAO
		'Abrev. IATA + Tipo Proveed'											, ; //DESCSPA
		'IATA Abbrevi + Supplier Tp'											, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G4S'																	, ; //INDICE
		'4'																		, ; //ORDEM
		'G4S_FILIAL+G4S_IATA'													, ; //CHAVE
		'Núm. IATA'																, ; //DESCRICAO
		'Núm. IATA'																, ; //DESCSPA
		'IATA Number'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G4T - Grupo de Prod X Compl Forneced
	aAdd( aSIX, { ;
		'G4T'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G4T_FILIAL+G4T_FORNEC+G4T_LOJA+G4T_GRUPO'								, ; //CHAVE
		'Cód. Fornec. + Loja + Grupo Prod.'										, ; //DESCRICAO
		'Cód. Proveed + Tienda + Grupo Prod.'									, ; //DESCSPA
		'Supplier Cod + Store + Prod Group'										, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G4U - FOP Exceção
	aAdd( aSIX, { ;
		'G4U'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G4U_FILIAL+G4U_FORNEC+G4U_LOJA+G4U_CODGRP+G4U_FOP+G4U_TIPEXC'			, ; //CHAVE
		'Cód. Fornec. + Loja + Cód. Grupo + FOP + Tp. Exceção'					, ; //DESCRICAO
		'Cód. Proveed + Tienda + Cód. Grupo + FOP + Tp. Excepcio'				, ; //DESCSPA
		'Supplier Cod + Store + Group Code + FOP + Exception Tp'				, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G4V - Definições de Cobrança
	aAdd( aSIX, { ;
		'G4V'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G4V_FILIAL+G4V_FORNEC+G4V_LOJA'										, ; //CHAVE
		'Cód. Fornec. + Loja'													, ; //DESCRICAO
		'Cód. Proveed + Tienda'													, ; //DESCSPA
		'Supplier Cod + Store'													, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G4Y - Categoria de Veículos
	aAdd( aSIX, { ;
		'G4Y'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G4Y_FILIAL+G4Y_CODIGO'													, ; //CHAVE
		'Código'																, ; //DESCRICAO
		'Código'																, ; //DESCSPA
		'Code'																	, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G4Y'																	, ; //INDICE
		'2'																		, ; //ORDEM
		'G4Y_FILIAL+G4Y_DESCR'													, ; //CHAVE
		'Descrição'																, ; //DESCRICAO
		'Descripción'															, ; //DESCSPA
		'Description'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G4Z - Tipo de Veículos
	aAdd( aSIX, { ;
		'G4Z'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G4Z_FILIAL+G4Z_CODIGO'													, ; //CHAVE
		'Código'																, ; //DESCRICAO
		'Código'																, ; //DESCSPA
		'Code'																	, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G4Z'																	, ; //INDICE
		'2'																		, ; //ORDEM
		'G4Z_FILIAL+G4Z_DESCR'													, ; //CHAVE
		'Descrição'																, ; //DESCRICAO
		'Descripción'															, ; //DESCSPA
		'Description'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G50 - Transmissão / Direção de Veículo
	aAdd( aSIX, { ;
		'G50'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G50_FILIAL+G50_CODIGO'													, ; //CHAVE
		'Código'																, ; //DESCRICAO
		'Código'																, ; //DESCSPA
		'Code'																	, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G50'																	, ; //INDICE
		'2'																		, ; //ORDEM
		'G50_FILIAL+G50_DESCR'													, ; //CHAVE
		'Descrição'																, ; //DESCRICAO
		'Descripción'															, ; //DESCSPA
		'Description'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G51 - Combustível / Ar
	aAdd( aSIX, { ;
		'G51'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G51_FILIAL+G51_CODIGO'													, ; //CHAVE
		'Código'																, ; //DESCRICAO
		'Código'																, ; //DESCSPA
		'Code'																	, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G51'																	, ; //INDICE
		'2'																		, ; //ORDEM
		'G51_FILIAL+G51_DESCR'													, ; //CHAVE
		'Descrição'																, ; //DESCRICAO
		'Descripción'															, ; //DESCSPA
		'Description'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G5M - Grupo de Fornecedores
	aAdd( aSIX, { ;
		'G5M'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G5M_FILIAL+G5M_CODIGO'													, ; //CHAVE
		'Código'																, ; //DESCRICAO
		'Código'																, ; //DESCSPA
		'Code'																	, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ

	//G5N - Grupo de Fornec. X Fornec.
	aAdd( aSIX, { ;
		'G5N'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G5N_FILIAL+G5N_CODIGO+G5N_FORNEC+G5N_LOJA'								, ; //CHAVE
		'Código + Fornecedor + Loja'											, ; //DESCRICAO
		'Código + Proveedor + Tienda'											, ; //DESCSPA
		'Code + Supplier + Store'												, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G5N'																	, ; //INDICE
		'2'																		, ; //ORDEM
		'G5N_FILIAL+G5N_FORNEC+G5N_LOJA+G5N_CODIGO'								, ; //CHAVE
		'Fornecedor + Loja + Código'											, ; //DESCRICAO
		'Proveedor + Tienda + Código'											, ; //DESCSPA
		'Supplier + Store + Code'												, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G5O - Tipo de Emissão
	aAdd( aSIX, { ;
		'G5O'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G5O_FILIAL+G5O_CODIGO'													, ; //CHAVE
		'Cód. Emissão'															, ; //DESCRICAO
		'Cód. Emisión'															, ; //DESCSPA
		'Issue Code'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G5O'																	, ; //INDICE
		'2'																		, ; //ORDEM
		'G5O_FILIAL+G5O_DESCR'													, ; //CHAVE
		'Descr. Emiss'															, ; //DESCRICAO
		'Descr. Emis'															, ; //DESCSPA
		'Issue Descr'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G5P - Motivo de Divengencia
	aAdd( aSIX, { ;
		'G5P'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G5P_FILIAL+G5P_CODIGO'													, ; //CHAVE
		'Cód. Diverg.'															, ; //DESCRICAO
		'Cód. Diverg.'															, ; //DESCSPA
		'Diverg Code'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G5Q - Motivo de Intervencao
	aAdd( aSIX, { ;
		'G5Q'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G5Q_FILIAL+G5Q_CODIGO'													, ; //CHAVE
		'Cód. Interv.'															, ; //DESCRICAO
		'Cód. Interv.'															, ; //DESCSPA
		'Interv Code'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G5R - Impostos
	aAdd( aSIX, { ;
		'G5R'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G5R_FILIAL+G5R_CODIGO'													, ; //CHAVE
		'Cód. Imposto'															, ; //DESCRICAO
		'Cód. Impuest'															, ; //DESCSPA
		'Tax Code'																, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G5R'																	, ; //INDICE
		'2'																		, ; //ORDEM
		'G5R_FILIAL+G5R_DESCR'													, ; //CHAVE
		'Descr. Imp.'															, ; //DESCRICAO
		'Descr. Imp.'															, ; //DESCSPA
		'Tax Descr'																, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G5S - Cidades
	aAdd( aSIX, { ;
		'G5S'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G5S_FILIAL+G5S_CODIGO+G5S_CIDADE'										, ; //CHAVE
		'Cód. Cidade + Nome Cidade'												, ; //DESCRICAO
		'Cód. Ciudad + Nom. Ciudad'												, ; //DESCSPA
		'City Code + City Name'													, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G5S'																	, ; //INDICE
		'2'																		, ; //ORDEM
		'G5S_FILIAL+G5S_CIDADE+G5S_SIGLA+G5S_PAIS'								, ; //CHAVE
		'Nome Cidade + UF + Cód. País'											, ; //DESCRICAO
		'Nom. Ciudad + Est + Cód. País'											, ; //DESCSPA
		'City Name + State + Country Code'										, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G5S'																	, ; //INDICE
		'3'																		, ; //ORDEM
		'G5S_FILIAL+G5S_IATA'													, ; //CHAVE
		'IATA'																	, ; //DESCRICAO
		'IATA'																	, ; //DESCSPA
		'IATA'																	, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G5T - Moeda Turismo
	aAdd( aSIX, { ;
		'G5T'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G5T_FILIAL+G5T_CODIGO'													, ; //CHAVE
		'Cód. Moeda'															, ; //DESCRICAO
		'Cód. Moneda'															, ; //DESCSPA
		'Curr Code'																, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G5T'																	, ; //INDICE
		'2'																		, ; //ORDEM
		'G5T_FILIAL+G5T_DESCR+G5T_SIMBOL'										, ; //CHAVE
		'Nome Moeda + Simb. Moeda'												, ; //DESCRICAO
		'Nom. Moneda + Simb. Moneda'											, ; //DESCSPA
		'Curr Name + Curr Symbol'												, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G5T'																	, ; //INDICE
		'3'																		, ; //ORDEM
		'G5T_FILIAL+STR(G5T_MOEDAF)'											, ; //CHAVE
		'Moeda Financ'															, ; //DESCRICAO
		'Moneda Finan'															, ; //DESCSPA
		'Financ Curr'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G5T'																	, ; //INDICE
		'4'																		, ; //ORDEM
		'G5T_FILIAL+G5T_SIMBOL'													, ; //CHAVE
		'Simb. Moeda'															, ; //DESCRICAO
		'Simb. Moneda'															, ; //DESCSPA
		'Curr Symbol'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G5U - Motivo de Cancelamento
	aAdd( aSIX, { ;
		'G5U'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G5U_FILIAL+G5U_CODIGO'													, ; //CHAVE
		'Cód. Cancel.'															, ; //DESCRICAO
		'Cód. Anulac.'															, ; //DESCSPA
		'Canc Code'																, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G6C Param Fechamento X Clientes
	aAdd( aSIX, { ;
		'G6C'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G6C_FILIAL+G6C_CODPFC'													, ; //CHAVE
		'Cód Fecha.'															, ; //DESCRICAO
		'Cód Cierre'															, ; //DESCSPA
		'ClsgParamCod'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G6H - Cabecalho das Faturas Aereas
	aAdd( aSIX, { ;
		'G6H'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G6H_FILIAL+G6H_FATURA+DTOS(G6H_EMISSA)+G6H_FORNEC+G6H_LOJA'			, ; //CHAVE
		'Fatura + Data Emissao + Fornecedor + Loja Fornece'						, ; //DESCRICAO
		'Factura + Fch Emisión + Proveedor + Tienda Prov.'						, ; //DESCSPA
		'Invoice + Issue Date + Provider + ProvidrStore'						, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G6H'																	, ; //INDICE
		'2'																		, ; //ORDEM
		'G6H_FILIAL+G6H_FATFOR'													, ; //CHAVE
		'Fatura Forne'															, ; //DESCRICAO
		'Fact. Provee'															, ; //DESCSPA
		'Supplier Inv'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G6H'																	, ; //INDICE
		'3'																		, ; //ORDEM
		'G6H_FILIAL+DTOS(G6H_EMISSA)+G6H_FORNEC+G6H_LOJA'						, ; //CHAVE
		'Data Emissao + Fornecedor + Loja Fornece'								, ; //DESCRICAO
		'Fch Emisión + Proveedor + Tienda Prov.'								, ; //DESCSPA
		'Issue Date + Provider + ProvidrStore'									, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G6H'																	, ; //INDICE
		'4'																		, ; //ORDEM
		'G6H_FILIAL+DTOS(G6H_VENCTO)+G6H_FORNEC+G6H_LOJA'						, ; //CHAVE
		'Vencimento + Fornecedor + Loja Fornece'								, ; //DESCRICAO
		'Vencimiento + Proveedor + Tienda Prov.'								, ; //DESCSPA
		'Due Date + Provider + ProvidrStore'									, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G6H'																	, ; //INDICE
		'5'																		, ; //ORDEM
		'G6H_FILIAL+G6H_ARQUIV'													, ; //CHAVE
		'Arquivo'																, ; //DESCRICAO
		'Archivo'																, ; //DESCSPA
		'File'																	, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G6I - Itens de Fatura Aerea
	aAdd( aSIX, { ;
		'G6I'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G6I_FILIAL+G6I_FATURA+G6I_ITEM+G6I_CONCIL'								, ; //CHAVE
		'Fatura + Item Fatura + Conciliado'										, ; //DESCRICAO
		'Factura + Ítem factura + Conciliado'									, ; //DESCSPA
		'Invoice + Invoice Item + Reconciled'									, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G6I'																	, ; //INDICE
		'2'																		, ; //ORDEM
		'G6I_FILIAL+DTOS(G6I_EMISSA)'											, ; //CHAVE
		'Emissao'																, ; //DESCRICAO
		'Emisión'																, ; //DESCSPA
		'Issue'																	, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G6I'																	, ; //INDICE
		'3'																		, ; //ORDEM
		'G6I_FILIAL+G6I_NUMCIA+DTOS(G6I_EMISSA)'								, ; //CHAVE
		'Num Cia Aer + Emissao'													, ; //DESCRICAO
		'Nº Cía Aér + Emisión'													, ; //DESCSPA
		'Air Co. No. + Issue'													, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G6I'																	, ; //INDICE
		'4'																		, ; //ORDEM
		'G6I_FILIAL+G6I_BILHET+G6I_SRBILH+G6I_DGBILH'							, ; //CHAVE
		'Bilhete + Seri Bilhete + Dig Bilhete'									, ; //DESCRICAO
		'Boleto + Ser Boleto + Dig Boleto'										, ; //DESCSPA
		'Ticket + TicketSeries + Ticket Dig'									, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G6I'																	, ; //INDICE
		'5'																		, ; //ORDEM
		'G6I_FILIAL+G6I_LOCALI'													, ; //CHAVE
		'Localizador'															, ; //DESCRICAO
		'Localizador'															, ; //DESCSPA
		'Locator'																, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G6I'																	, ; //INDICE
		'6'																		, ; //ORDEM
		'G6I_FILIAL+G6I_TOURCD'													, ; //CHAVE
		'Tour Code'																, ; //DESCRICAO
		'Tour Code'																, ; //DESCSPA
		'Tour Code'																, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G6I'																	, ; //INDICE
		'7'																		, ; //ORDEM
		'G6I_FILIAL+G6I_CONCIL'													, ; //CHAVE
		'Conciliado'															, ; //DESCRICAO
		'Conciliado'															, ; //DESCSPA
		'Reconciled'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G6I'																	, ; //INDICE
		'8'																		, ; //ORDEM
		'G6I_FILIAL+G6I_NUMID+G6I_IDITEM+G6I_NUMSEQ'							, ; //CHAVE
		'Num Ident + Id Item + Sequencial'										, ; //DESCRICAO
		'Nº Ident + Id Ítem + Secuencial'										, ; //DESCSPA
		'Id Numb + Item Id + Sequence'											, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G6J - Conciliacoes da Fatura Aerea
	aAdd( aSIX, { ;
		'G6J'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G6J_FILIAL+G6J_CONCIL+G6J_NRIATA+G6J_CPIATA'							, ; //CHAVE
		'Conciliacao + Numero IATA + Posto IATA'								, ; //DESCRICAO
		'Conciliación + Número IATA + Puesto IATA'								, ; //DESCSPA
		'Reconciliatn + IATA Number + IATA Positn'								, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G6J'																	, ; //INDICE
		'2'																		, ; //ORDEM
		'G6J_FILIAL+G6J_FATURA+G6J_CPIATA+G6J_TIPO'								, ; //CHAVE
		'Fatura + Posto IATA + Tipo IF'											, ; //DESCRICAO
		'Factura + Puesto IATA + Tipo IF'										, ; //DESCSPA
		'Invoice + IATA Positn + FI Type'										, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G8B - Classificacao de Acordos
	aAdd( aSIX, { ;
		'G8B'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G8B_FILIAL+G8B_CODIGO'													, ; //CHAVE
		'Código'																, ; //DESCRICAO
		'Código'																, ; //DESCSPA
		'Code'																	, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G8B'																	, ; //INDICE
		'2'																		, ; //ORDEM
		'G8B_FILIAL+G8B_CLIFOR'													, ; //CHAVE
		'Cli/For'																, ; //DESCRICAO
		'Cli/Prov'																, ; //DESCSPA
		'Cust/Supp'																, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G8B'																	, ; //INDICE
		'3'																		, ; //ORDEM
		'G8B_FILIAL+G8B_DESTIN'													, ; //CHAVE
		'Destino'																, ; //DESCRICAO
		'Destino'																, ; //DESCSPA
		'Target'																, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G8M - Cadastro de Linhas Rodoviarias
	aAdd( aSIX, { ;
		'G8M'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G8M_FILIAL+G8M_CODIGO'													, ; //CHAVE
		'Código'																, ; //DESCRICAO
		'Código'																, ; //DESCSPA
		'Code'																	, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G8M'																	, ; //INDICE
		'2'																		, ; //ORDEM
		'G8M_FILIAL+G8M_DESCR'													, ; //CHAVE
		'Descrição'																, ; //DESCRICAO
		'Descripción'															, ; //DESCSPA
		'Description'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G8N - Cadastro de Trechos
	aAdd( aSIX, { ;
		'G8N'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G8N_FILIAL+G8N_CODLIN+G8N_CODIGO'										, ; //CHAVE
		'Cód. Linha + Cód. Trecho'												, ; //DESCRICAO
		'Cód. Línea + Cód. Trecho'												, ; //DESCSPA
		'Line Part + Part Code'													, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G8N'																	, ; //INDICE
		'2'																		, ; //ORDEM
		'G8N_FILIAL+G8N_CIDTRC+G8N_CODIGO'										, ; //CHAVE
		'Cód.Cidade + Cód. Trecho'												, ; //DESCRICAO
		'Cód.Ciudad + Cód. Trecho'												, ; //DESCSPA
		'City Code + Part Code'													, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G8O - Sistemas de Broker
	aAdd( aSIX, { ;
		'G8O'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G8O_FILIAL+G8O_CODIGO'													, ; //CHAVE
		'Código'																, ; //DESCRICAO
		'Código'																, ; //DESCSPA
		'Code'																	, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G8O'																	, ; //INDICE
		'2'																		, ; //ORDEM
		'G8O_FILIAL+G8O_DESCRI'													, ; //CHAVE
		'Descrição'																, ; //DESCRICAO
		'Descripción'															, ; //DESCSPA
		'Description'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G8P - Motivos de Reembolso
	aAdd( aSIX, { ;
		'G8P'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G8P_FILIAL+G8P_CODIGO'													, ; //CHAVE
		'Codigo'																, ; //DESCRICAO
		'Código'																, ; //DESCSPA
		'Code'																	, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G8P'																	, ; //INDICE
		'2'																		, ; //ORDEM
		'G8P_FILIAL+G8P_DESCR'													, ; //CHAVE
		'Descrição'																, ; //DESCRICAO
		'Descripción'															, ; //DESCSPA
		'Description'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G8Q - Classificacao de Cartoes
	aAdd( aSIX, { ;
		'G8Q'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G8Q_FILIAL+G8Q_CODIGO'													, ; //CHAVE
		'Código'																, ; //DESCRICAO
		'Código'																, ; //DESCSPA
		'Code'																	, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G8R - Classif. Cartao X Grupo Prod.
	aAdd( aSIX, { ;
		'G8R'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G8R_FILIAL+G8R_CODCLS+G8R_CODGRP'										, ; //CHAVE
		'Cód. Class. + Cód Grp Prod'											, ; //DESCRICAO
		'Cód. Clas. + Cód Grp Prod'												, ; //DESCSPA
		'Classif Code + Prod Grp Cd'											, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ

	//G3M - Posto de Atendimento
	aAdd( aSIX, { ;
		'G3M'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G3M_FILIAL+G3M_CODIGO'													, ; //CHAVE
		'Cód. Posto'															, ; //DESCRICAO
		'Cod. Puesto'															, ; //DESCSPA
		'Service Stat'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G3M'																	, ; //INDICE
		'2'																		, ; //ORDEM
		'G3M_FILIAL+G3M_PCC'													, ; //CHAVE
		'PCC'																	, ; //DESCRICAO
		'PCC'																	, ; //DESCSPA
		'PCC'																	, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G3M'																	, ; //INDICE
		'3'																		, ; //ORDEM
		'G3M_FILIAL+G3M_NIATA'													, ; //CHAVE
		'Num. IATA'																, ; //DESCRICAO
		'Nº IATA'																, ; //DESCSPA
		'IATA Number'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G3M'																	, ; //INDICE
		'4'																		, ; //ORDEM
		'G3M_FILIAL+G3M_ABREV'													, ; //CHAVE
		'Abrev. IATA'															, ; //DESCRICAO
		'Abrev. IATA'															, ; //DESCSPA
		'IATA Acron'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G3M'																	, ; //INDICE
		'5'																		, ; //ORDEM
		'G3M_PCC'																, ; //CHAVE
		'PCC'																	, ; //DESCRICAO
		'PCC'																	, ; //DESCSPA
		'PCC'																	, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G3M'																	, ; //INDICE
		'6'																		, ; //ORDEM
		'G3M_FILIAL+G3M_DESCR'													, ; //CHAVE
		'Descrição'																, ; //DESCRICAO
		'Descripcion'															, ; //DESCSPA
		'Description'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G6A - Param Fis. Fin Receita - CAB
	aAdd( aSIX, { ;
		'G6A'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G6A_FILIAL+G6A_CODIGO+G6A_CDCLAS'										, ; //CHAVE
		'Código + Cód. Classif'													, ; //DESCRICAO
		'Código + Cód. Clasif'													, ; //DESCSPA
		'Code + Class Code'														, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G6B - Param Fis. Fin. Receita - Item
	aAdd( aSIX, { ;
		'G6B'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G6B_FILIAL+G6B_CODIGO+G6B_ITEM+G6B_CODGRP+G6B_TPFORN'					, ; //CHAVE
		'Código + Item + Cód Grp Prod + Tp. Fornec.'							, ; //DESCRICAO
		'Código + Ítem + Cód Grp Prod + Tp. Proveed.'							, ; //DESCSPA
		'Code + Item + Prod.GrpCode + SupplierType'								, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G6L - Apuracao de Receita Clientes
	aAdd( aSIX, { ;
		'G6L'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G6L_FILIAL+G6L_CODAPU'													, ; //CHAVE
		'Código'																, ; //DESCRICAO
		'Código'																, ; //DESCSPA
		'Code'																	, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G6L'																	, ; //INDICE
		'2'																		, ; //ORDEM
		'G6L_FILIAL+G6L_CLIENT+G6L_LOJA+DTOS(G6L_DTGERA)+G6L_CODAPU'			, ; //CHAVE
		'Cliente + Loja + Dt Apuração + Código'									, ; //DESCRICAO
		'Cliente + Tienda + Fch.Cálculo + Código'								, ; //DESCSPA
		'Customer + Store + Calc Dt + Code'										, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G6M - Apuracao Cliente - Tipo Acordo
	aAdd( aSIX, { ;
		'G6M'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G6M_FILIAL+G6M_CODAPU+G6M_SEGNEG+G6M_TIPOAC'							, ; //CHAVE
		'Código + Seg. Negócio + Tipo Acordo'									, ; //DESCRICAO
		'Código + Seg. Negocio + Tipo Acuerdo'									, ; //DESCSPA
		'Code + Busin Insur + Agreem Tp'										, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G6M'																	, ; //INDICE
		'2'																		, ; //ORDEM
		'G6M_FILCON+G6M_FATMET+G6M_ITFAT+G6M_CONCIL'							, ; //CHAVE
		'Filial Conci + Fatura Meta + Item Fatura + Conciliacao'				, ; //DESCRICAO
		'Sucur Conc + Factura meta + Ítem factura + Conciliac.'					, ; //DESCSPA
		'Concil Branc + Goal Invoice + Invoice Item + Conciliation'				, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G6N - Itens de Apuracao - Gerencial
	aAdd( aSIX, { ;
		'G6N'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G6N_FILIAL+G6N_CODAPU+G6N_SEGNEG+G6N_CODACD+G6N_ITEM'					, ; //CHAVE
		'Código + Seg. Negócio + Cod. Acordo + Item'							, ; //DESCRICAO
		'Código + Seg. Negocio + Cód. Acuerdo + Ítem'							, ; //DESCSPA
		'Code + Bus Ins + Agreem Code + Item'									, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G6O - Apuracao Cliente - Resumo
	aAdd( aSIX, { ;
		'G6O'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G6O_FILIAL+G6O_CODAPU+G6O_SEGNEG+G6O_TIPOAC+G6O_CODACD'				, ; //CHAVE
		'Código + Seg. Negócio + Tipo Acordo + Cód. Acordo'						, ; //DESCRICAO
		'Código + Seg. Negocio + Tipo Acuerdo + Cód. Acuerdo'					, ; //DESCSPA
		'Code + Busin Segmen + Agreem Type + Agreem Code'						, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G6O'																	, ; //INDICE
		'2'																		, ; //ORDEM
		'G6O_FILIAL+G6O_CODACD+G6O_CODREV+G6O_TIPOAC'							, ; //CHAVE
		'Cód. Acordo + Cód. Revisão + Tipo Acordo'								, ; //DESCRICAO
		'Cód. Acuerdo + Cód Revisión + Tipo Acuerdo'							, ; //DESCSPA
		'Agreem Code + Review Code + Agreem Type'								, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G6P - Apuracao - Itens Planilha
	aAdd( aSIX, { ;
		'G6P'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G6P_FILIAL+G6P_CODAPU+G6P_SEGNEG+G6P_CODACD+G6P_ITEM'					, ; //CHAVE
		'Código + Seg. Negócio + Acordo + Item'									, ; //DESCRICAO
		'Código + Seg. Negocio + Acuerdo + Ítem'								, ; //DESCSPA
		'Code + Busin Seg + Agreement + Item'									, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G80 - Rateio de Apuracao Cliente
	aAdd( aSIX, { ;
		'G80'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G80_FILIAL+G80_CODAPU+G80_SEGNEG+G80_TIPOAC+G80_SEQUEN'				, ; //CHAVE
		'Código + Seg. Negócio + Tipo Acordo + Sequencia'						, ; //DESCRICAO
		'Código + Seg. Negócio + Tipo acuerdo + Secuencia'						, ; //DESCSPA
		'Code + Bus Seg + Agreem Tp + Sequence'									, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G80'																	, ; //INDICE
		'2'																		, ; //ORDEM
		'G80_FILIAL+G80_CODAPU+G80_SEGNEG+G80_TIPOAC+G80_LOJA+G80_TPENT+G80_ITENT'	, ; //CHAVE
		'Código + Seg. Negócio + Tipo Acordo + Loja Cliente + Tp. Entidade + It'	, ; //DESCRICAO
		'Código + Seg. Negócio + Tipo acuerdo + Tda. Cliente + Tp. Entidad + Ít'	, ; //DESCSPA
		'Code + Bus Seg + Agreem Tp + Customer Sto + Entity Tp + Item'			, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G81 - Item Financeiro de Apuracao
	aAdd( aSIX, { ;
		'G81'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G81_FILIAL+G81_IDIFA+G81_FILREF'										, ; //CHAVE
		'Número + Filial Ref.'													, ; //DESCRICAO
		'Número + Suc. Ref.'													, ; //DESCSPA
		'Number + Ref Branch'													, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G82 - Apuracao de Cliente - Vendas
	aAdd( aSIX, { ;
		'G82'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G82_FILIAL+G82_CODAPU+G82_CODPRD'										, ; //CHAVE
		'Código + Cód. Prod.'													, ; //DESCRICAO
		'Código + Cód. Prod.'													, ; //DESCSPA
		'Code + Prod Code'														, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G8G - Fatura de Atendimento
	aAdd( aSIX, { ;
		'G8G'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G8G_FILIAL+G8G_FATADI'													, ; //CHAVE
		'Código'																, ; //DESCRICAO
		'Código'																, ; //DESCSPA
		'code'																	, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G8G'																	, ; //INDICE
		'2'																		, ; //ORDEM
		'G8G_FILIAL+G8G_CLIENT+G8G_LOJA+G8G_ATIVA+G8G_SEGMEN'					, ; //CHAVE
		'Cliente + Loja + Ativada + Segmento'									, ; //DESCRICAO
		'Cliente + Tienda + Activada + Segmento'								, ; //DESCSPA
		'Customer + Store + Activate + Segment'									, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G8H - Fatura de Atendimento X RV
	aAdd( aSIX, { ;
		'G8H'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G8H_FILIAL+G8H_FATADI+G8H_SEQUEN'										, ; //CHAVE
		'Código + Sequencia'													, ; //DESCRICAO
		'Código + Secuencia'													, ; //DESCSPA
		'Code + Sequence'														, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G8H'																	, ; //INDICE
		'2'																		, ; //ORDEM
		'G8H_FILIAL+G8H_FATADI+G8H_NUMID'										, ; //CHAVE
		'Código + Reg.Venda'													, ; //DESCRICAO
		'Código + Reg.Venta'													, ; //DESCSPA
		'Code + Sales Rec'														, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G8I - Fatura Adiant X Fatura Cliente
	aAdd( aSIX, { ;
		'G8I'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G8I_FILIAL+G8I_FATTUR+G8I_PARCEL+G8I_TIPO+G8I_CLIENT+G8I_LOJA+G8I_DOC+G8I_SERIE+G8I_NUM+G8I_TIPOIF+G8I_NUMID+G8I_IDIF', ; //CHAVE
		'Código + Parcela + Tipo + Cliente + Loja + Num.Doc. + Serie Docto. + N'	, ; //DESCRICAO
		'Código + Cuota + Tipo + Cliente + Tienda + Nº Doc. + Serie Docto. + Nú'	, ; //DESCSPA
		'Code + Installment + Type + Customer + Store + Doc No. + Doc. Serial +'	, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'G8I'																	, ; //INDICE
		'2'																		, ; //ORDEM
		'G8I_FILFAT+G8I_PFXFAT+G8I_NUMFAT+G8I_NUMID'							, ; //CHAVE
		'Filial Fat. + Prefixo Fat. + Num. Fatura + Reg.Venda'					, ; //DESCRICAO
		'Sucurs Fact + Prefijo Fact + Núm. Factura + Reg.Venta'					, ; //DESCSPA
		'Inv Branch + Inv Prefix + Inv No. + Sales Reg.'						, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G90 - Faturas de Cartoes
	aAdd( aSIX, { ;
		'G90'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G90_FILIAL+G90_CODIGO+G90_NUMFAT'										, ; //CHAVE
		'Código + Fatura'														, ; //DESCRICAO
		'Código + Factura'														, ; //DESCSPA
		'Code + Invoice'														, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//G91 - Itens - Faturas de Cartoes
	aAdd( aSIX, { ;
		'G91'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'G91_FILIAL+G91_CODIGO+G91_NUMFAT+G91_ITEM'								, ; //CHAVE
		'Código + Fatura + Item'												, ; //DESCRICAO
		'Código + Factura + Ítem'												, ; //DESCSPA
		'Code + Invoice + Item'													, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ

	//Atualizando dicionário
	dbSelectArea( "SIX" )
	SIX->( dbSetOrder( 1 ) )
	
	For nI := 1 To Len( aSIX )
	
		RecLock( "SIX", .F. )
		
		For nJ := 1 To Len( aSIX[nI] )
		
			If FieldPos( aEstrut[nJ] ) > 0
				
				FieldPut( FieldPos( aEstrut[nJ] ), aSIX[nI][nJ] )
			
			EndIf
		
		Next nJ
		
		DBCommit()
		MsUnLock()
	
	Next nI
	
	//Liberação memória dos arrays conforme boas práticas FrameWork	
	aSize(aEstrut,0)
	aSize(aSIX,0)
	
	aEstrut := NIL
	aSIX	:= NIL

Return NIL