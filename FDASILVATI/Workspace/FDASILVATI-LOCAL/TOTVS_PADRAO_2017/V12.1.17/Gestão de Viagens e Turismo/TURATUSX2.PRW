#Include 'Protheus.ch'

//--------------------------------------------------------------------
/*/{Protheus.doc} TURATUSX2
Função de atualização da tabela SX2

@author TOTVS Protheus
@since  22/09/2017
@version 1.0
/*/
//--------------------------------------------------------------------
Function TURATUSX2()
	
	Local aEstrut   := {}
	Local aSX2      := {}
	Local cAlias    := ""
	Local cEmpr     := ""
	Local cPath     := ""
	Local nI        := 0
	Local nJ        := 0
	
	aEstrut := { "X2_CHAVE"  , "X2_PATH"   , "X2_ARQUIVO", "X2_NOME"   , "X2_NOMESPA", "X2_NOMEENG", "X2_MODO"   , ;
	             "X2_TTS"    , "X2_ROTINA" , "X2_PYME"   , "X2_UNICO"  , "X2_DISPLAY", "X2_SYSOBJ" , "X2_USROBJ" , ;
	             "X2_POSLGT" , "X2_CLOB"   , "X2_AUTREC" , "X2_MODOEMP", "X2_MODOUN" , "X2_MODULO" }
	
	
	dbSelectArea( "SX2" )
	SX2->( dbSetOrder( 1 ) )
	SX2->( dbGoTop() )
	
	cPath := SX2->X2_PATH
	cPath := IIf( Right( AllTrim( cPath ), 1 ) <> "\", PadR( AllTrim( cPath ) + "\", Len( cPath ) ), cPath )
	cEmpr := Substr( SX2->X2_ARQUIVO, 4 )
	
	//G3A - Taxas
	aAdd( aSX2, { ;
		'G3A'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G3A'+cEmpr																, ; //X2_ARQUIVO
		'Taxas'																	, ; //X2_NOME
		'Tasas'																	, ; //X2_NOMESPA
		'Fees'																	, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G3A_FILIAL+G3A_CODIGO'													, ; //X2_UNICO
		'G3A_CODIGO+G3A_DESCR'													, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G3B - Terminal de Passageiros
	aAdd( aSX2, { ;
		'G3B'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G3B'+cEmpr																, ; //X2_ARQUIVO
		'Terminal de Passageiros'												, ; //X2_NOME
		'Terminal de Pasajeros'													, ; //X2_NOMESPA
		'Passenger Terminal'													, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G3B_FILIAL+G3B_CODIGO'													, ; //X2_UNICO
		'G3B_CODIGO+G3B_SIGLA+G3B_DESCR+G3B_TIPO'								, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G3C - Classe de Serviço
	aAdd( aSX2, { ;
		'G3C'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G3C'+cEmpr																, ; //X2_ARQUIVO
		'Classes de Serviço'													, ; //X2_NOME
		'Clases de Servicio'													, ; //X2_NOMESPA
		'Service Classes'														, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G3C_FILIAL+G3C_CODFOR+G3C_LJFOR+G3C_CODIGO'							, ; //X2_UNICO
		'G3C_CODIGO+G3C_DESCR+G3C_CODFOR+G3C_LJFOR'								, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO

	//G3D - Cartão Turismo
	aAdd( aSX2, { ;
		'G3D'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G3D'+cEmpr																, ; //X2_ARQUIVO
		'Cartão Turismo'														, ; //X2_NOME
		'Tarjeta Turismo'														, ; //X2_NOMESPA
		'Tourism Card'															, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G3D_FILIAL+G3D_CODIGO'													, ; //X2_UNICO
		'G3D_CODIGO+G3D_DESCR+G3D_CODBAN'										, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G3E - Tipo de Entidade
	aAdd( aSX2, { ;
		'G3E'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G3E'+cEmpr																, ; //X2_ARQUIVO
		'Tipo de Entidade'														, ; //X2_NOME
		'Tipo de Entidad'														, ; //X2_NOMESPA
		'Entity Type'															, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G3E_FILIAL+G3E_CODIGO'													, ; //X2_UNICO
		'G3E_CODIGO+G3E_DESCR'													, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G3F - Entidades Adicionais
	aAdd( aSX2, { ;
		'G3F'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G3F'+cEmpr																, ; //X2_ARQUIVO
		'ENTIDADES ADICIONAIS'													, ; //X2_NOME
		'ENTES ADICIONALES'														, ; //X2_NOMESPA
		'ADDITIONAL ENTITIES'													, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G3F_FILIAL+G3F_CODCLI+G3F_LOJA+G3F_TIPO'								, ; //X2_UNICO
		'G3F_FILIAL+G3F_CODCLI+G3F_LOJA+G3F_TIPO'								, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G3G - Itens Entidades Adicionais
	aAdd( aSX2, { ;
		'G3G'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G3G'+cEmpr																, ; //X2_ARQUIVO
		'ITENS ENTIDADES ADICIONAIS'											, ; //X2_NOME
		'ITEMS ENTES ADICIONALES'												, ; //X2_NOMESPA
		'ADDITIONAL ENTITY ITEMS'												, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G3G_FILIAL+G3G_CLIENT+G3G_LOJA+G3G_TIPO+G3G_ITEM'						, ; //X2_UNICO
		'G3G_FILIAL+G3G_CLIENT+G3G_LOJA+G3G_TIPO+G3G_ITEM'						, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G3H - Agentes de Viagens
	aAdd( aSX2, { ;
		'G3H'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G3H'+cEmpr																, ; //X2_ARQUIVO
		'AGENTES DE VIAGEM'														, ; //X2_NOME
		'AGENTES DE VIAJE'														, ; //X2_NOMESPA
		'TRIP AGENTS'															, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G3H_FILIAL+G3H_CODAGE'													, ; //X2_UNICO
		'G3H_FILIAL+G3H_CODAGE+G3H_CODVEN'										, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G3I - Agente X Posto
	aAdd( aSX2, { ;
		'G3I'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G3I'+cEmpr																, ; //X2_ARQUIVO
		'Agente x Posto'														, ; //X2_NOME
		'Agente vs. Puesto'														, ; //X2_NOMESPA
		'Agent x Station'														, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G3I_FILIAL+G3I_CODAGE+G3I_SEGMEN+G3I_FILPST+G3I_POSTO'					, ; //X2_UNICO
		'G3I_FILIAL+G3I_CODAGE+G3I_SEGMEN+G3I_POSTO'							, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G3J - Cartões de Clientes
	aAdd( aSX2, { ;
		'G3J'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G3J'+cEmpr																, ; //X2_ARQUIVO
		'Cartoes de Clientes'													, ; //X2_NOME
		'Tarjetas de Clientes'													, ; //X2_NOMESPA
		'Customer Cards'														, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G3J_FILIAL+G3J_CODIGO'													, ; //X2_UNICO
		'G3J_CODIGO+G3J_DESCR+G3J_CODBAN'										, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G3L - Agente X Unidade
	aAdd( aSX2, { ;
		'G3L'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G3L'+cEmpr																, ; //X2_ARQUIVO
		'Agente X Unidade'														, ; //X2_NOME
		'Agente vs. Unidad'														, ; //X2_NOMESPA
		'Agent X Unit'															, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G3L_FILIAL+G3L_CODAGE+G3L_SEGMEN+G3L_UNIDAD'							, ; //X2_UNICO
		'G3L_FILIAL+G3L_CODAGE+G3L_SEGMEN+G3L_UNIDAD'							, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G3N - Formas de Pagamentos
	aAdd( aSX2, { ;
		'G3N'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G3N'+cEmpr																, ; //X2_ARQUIVO
		'FORMAS DE PAGAMENTOS'													, ; //X2_NOME
		'FORMAS DE PAGO'														, ; //X2_NOMESPA
		'PAYMENT TERMS'															, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G3N_FILIAL+G3N_CODIGO'													, ; //X2_UNICO
		'G3N_FILIAL+G3N_CODIGO'													, ; //X2_DISPLAY
		'TURA011'																, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G3O - Itens de Formas de Pagamento
	aAdd( aSX2, { ;
		'G3O'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G3O'+cEmpr																, ; //X2_ARQUIVO
		'ITENS DA FORMA DE PAGAMENTO'											, ; //X2_NOME
		'ÍTEMS DE LA FORMA DE PAGO'												, ; //X2_NOMESPA
		'PAYMENT METHOD ITEMS'													, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G3O_FILIAL+G3O_CODIGO+G3O_ITEM'										, ; //X2_UNICO
		'G3O_CODIGO+G3O_ITEM'													, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G4F - Tipos de Vistos
	aAdd( aSX2, { ;
		'G4F'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G4F'+cEmpr																, ; //X2_ARQUIVO
		'TIPOS DE VISTOS'														, ; //X2_NOME
		'TIPOS DE VISAS'														, ; //X2_NOMESPA
		'TYPES OF VISAS'														, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G4F_FILIAL+G4F_CODIGO'													, ; //X2_UNICO
		'G4F_FILIAL+G4F_CODIGO'													, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G4G - Planos de Seguro
	aAdd( aSX2, { ;
		'G4G'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G4G'+cEmpr																, ; //X2_ARQUIVO
		'PLANOS DE SEGUROS'														, ; //X2_NOME
		'PLANES DE SEGUROS'														, ; //X2_NOMESPA
		'INSURANCE PLANS'														, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G4G_FILIAL+G4G_CODIGO+G4G_FORNEC+G4G_LOJA'								, ; //X2_UNICO
		'G4G_FILIAL+G4G_CODIGO+G4G_FORNEC+G4G_LOJA'								, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G4H - Navios
	aAdd( aSX2, { ;
		'G4H'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G4H'+cEmpr																, ; //X2_ARQUIVO
		'NAVIOS'																, ; //X2_NOME
		'BARCOS'																, ; //X2_NOMESPA
		'SHIPS'																	, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G4H_FILIAL+G4H_CODIGO+G4H_FORNEC+G4H_LOJA'								, ; //X2_UNICO
		'G4H_FILIAL+G4H_CODIGO+G4H_FORNEC+G4H_LOJA'								, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G4I - Tipos de Cabines
	aAdd( aSX2, { ;
		'G4I'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G4I'+cEmpr																, ; //X2_ARQUIVO
		'TIPOS DE CABINES'														, ; //X2_NOME
		'TIPOS DE CABINAS'														, ; //X2_NOMESPA
		'CABIN TYPES'															, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G4I_FILIAL+G4I_CODIGO'													, ; //X2_UNICO
		'G4I_FILIAL+G4I_CODIGO'													, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G4J - Tipos de Apartamento
	aAdd( aSX2, { ;
		'G4J'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G4J'+cEmpr																, ; //X2_ARQUIVO
		'TIPOS DE APARTAMENTOS'													, ; //X2_NOME
		'TIPOS DE DEPARTAMENTOS'												, ; //X2_NOMESPA
		'APARTMENT TYPES'														, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G4J_FILIAL+G4J_CODIGO'													, ; //X2_UNICO
		'G4J_FILIAL+G4J_CODIGO'													, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G4K - Sistemas de Origem
	aAdd( aSX2, { ;
		'G4K'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G4K'+cEmpr																, ; //X2_ARQUIVO
		'SISTEMAS DE ORIGEM'													, ; //X2_NOME
		'SISTEMAS DE ORIGEN'													, ; //X2_NOMESPA
		'ORIGIN SYSTEMS'														, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G4K_FILIAL+G4K_CODIGO'													, ; //X2_UNICO
		'G4K_FILIAL+G4K_CODIGO'													, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G4L - Complemento de Clientes
	aAdd( aSX2, { ;
		'G4L'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G4L'+cEmpr																, ; //X2_ARQUIVO
		'COMPLEMENTO DE CLIENTES'												, ; //X2_NOME
		'COMPLEMENTO DE CLIENTES'												, ; //X2_NOMESPA
		'CLIENTS COMPLEMENTS'													, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G4L_FILIAL+G4L_CODIGO'													, ; //X2_UNICO
		'G4L_CODIGO+G4L_CLIENT+G4L_LOJA+G4L_CORP+G4L_EVENTO+G4L_LAZER'			, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G4M - Inform s/ Turismo Compl Client
	aAdd( aSX2, { ;
		'G4M'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G4M'+cEmpr																, ; //X2_ARQUIVO
		'INFORM S/ TURISMO COMPL CLIENT'										, ; //X2_NOME
		'INFORM S/ TURISMO COMPL CLIENT'										, ; //X2_NOMESPA
		'INFORM W/TOURISM CLIENT COMPL'											, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G4M_FILIAL+G4M_CODIGO'													, ; //X2_UNICO
		'G4M_FILIAL+G4M_CODIGO+G4M_CODPRO'										, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G4N - Grupo de Prod X Compl Clientes
	aAdd( aSX2, { ;
		'G4N'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G4N'+cEmpr																, ; //X2_ARQUIVO
		'GRUPO DE PROD X COMPL CLIENTES'										, ; //X2_NOME
		'GRUPO DE PROD VS COMPL CLIENTE'										, ; //X2_NOMESPA
		'PROD GROUP X CLIENT COMPL'												, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G4N_FILIAL+G4N_CODIGO+G4N_GRUPO'										, ; //X2_UNICO
		'G4N_FILIAL+G4N_CODIGO+G4N_GRUPO'										, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G4O - FOP Exceção
	aAdd( aSX2, { ;
		'G4O'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G4O'+cEmpr																, ; //X2_ARQUIVO
		'FOP EXCEÇÃO'															, ; //X2_NOME
		'FOP EXCEPCIÓN'															, ; //X2_NOMESPA
		'FOP EXCEPTION'															, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G4O_FILIAL+G4O_CODIGO+G4O_CODGRP+G4O_FOP+G4O_TIPEXC'					, ; //X2_UNICO
		'G4O_CODIGO+G4O_CODGRP+G4O_FOP+G4O_TIPEXC'								, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G4P - Definições de Cobrança
	aAdd( aSX2, { ;
		'G4P'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G4P'+cEmpr																, ; //X2_ARQUIVO
		'DEFINIÇÕES DE COBRANÇA'												, ; //X2_NOME
		'DEFINICIONES DE COBRO'													, ; //X2_NOMESPA
		'COLLECTION DEFINITIONS'												, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G4P_FILIAL+G4P_CODIGO'													, ; //X2_UNICO
		'G4P_FILIAL+G4P_CODIGO'													, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G4Q - Obrigatoriedades
	aAdd( aSX2, { ;
		'G4Q'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G4Q'+cEmpr																, ; //X2_ARQUIVO
		'OBRIGATORIEDADES'														, ; //X2_NOME
		'OBLIGATORIEDADES'														, ; //X2_NOMESPA
		'OBLIGATIONS'															, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G4Q_FILIAL+G4Q_CODIGO+G4Q_CAMPO+G4Q_ENTID'								, ; //X2_UNICO
		'G4Q_FILIAL+G4Q_CODIGO+G4Q_CAMPO+G4Q_ENTID'								, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G4R - Complemento de Fornecedores
	aAdd( aSX2, { ;
		'G4R'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G4R'+cEmpr																, ; //X2_ARQUIVO
		'COMPLEMENTO DE FORNECEDORES'											, ; //X2_NOME
		'COMPLEMENTO DE PROVEEDORES'											, ; //X2_NOMESPA
		'PROVIDERS COMPLEMENT'													, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G4R_FILIAL+G4R_FORNEC+G4R_LOJA'										, ; //X2_UNICO
		'G4R_FILIAL+G4R_FORNEC+G4R_LOJA'										, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G4S - Inform s/ Turismo Compl Fornec
	aAdd( aSX2, { ;
		'G4S'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G4S'+cEmpr																, ; //X2_ARQUIVO
		'INFORM S/ TURISMO COMPL FORNEC'										, ; //X2_NOME
		'INFORM S/ TURISMO COMPL PROVEE'										, ; //X2_NOMESPA
		'INFORM W/OUT TOURISM COMP SUPP'										, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G4S_FILIAL+G4S_FORNEC+G4S_LOJA'										, ; //X2_UNICO
		'G4S_FILIAL+G4S_FORNEC+G4S_LOJA'										, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G4T - Grupo de Prod X Compl Forneced
	aAdd( aSX2, { ;
		'G4T'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G4T'+cEmpr																, ; //X2_ARQUIVO
		'GRUPO DE PROD X COMPL FORNECED'										, ; //X2_NOME
		'GRUPO DE PROD VS COMPL PROVEED'										, ; //X2_NOMESPA
		'PROD GROUP X SUPP COMPL'												, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G4T_FILIAL+G4T_FORNEC+G4T_LOJA+G4T_GRUPO'								, ; //X2_UNICO
		'G4T_FILIAL+G4T_FORNEC+G4T_LOJA+G4T_GRUPO'								, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G4U - FOP Exceção
	aAdd( aSX2, { ;
		'G4U'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G4U'+cEmpr																, ; //X2_ARQUIVO
		'FOP EXCEÇÃO'															, ; //X2_NOME
		'FOP EXCEPCIÓN'															, ; //X2_NOMESPA
		'EXCEPTION FOP'															, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G4U_FILIAL+G4U_FORNEC+G4U_LOJA+G4U_CODGRP+G4U_FOP+G4U_TIPEXC'			, ; //X2_UNICO
		'G4U_FORNEC+G4U_LOJA+G4U_CODGRP+G4U_FOP+G4U_TIPEXC'						, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G4V - Definições de Cobrança
	aAdd( aSX2, { ;
		'G4V'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G4V'+cEmpr																, ; //X2_ARQUIVO
		'DEFINIÇÕES DE COBRANÇA'												, ; //X2_NOME
		'DEFINICIONES DE COBRO'													, ; //X2_NOMESPA
		'COLLECTION DEFINITIONS'												, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G4V_FILIAL+G4V_FORNEC+G4V_LOJA'										, ; //X2_UNICO
		'G4V_FILIAL+G4V_FORNEC+G4V_LOJA'										, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G4Y - Categoria de Veículos
	aAdd( aSX2, { ;
		'G4Y'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G4Y'+cEmpr																, ; //X2_ARQUIVO
		'CATEGORIA DE VEÍCULOS'													, ; //X2_NOME
		'CATEGORÍA DE VEHÍCULOS'												, ; //X2_NOMESPA
		'VEHICLE CATEGORY'														, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G4Y_FILIAL+G4Y_CODIGO'													, ; //X2_UNICO
		'G4Y_FILIAL+G4Y_CODIGO'													, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G4Z - Tipo de Veículos
	aAdd( aSX2, { ;
		'G4Z'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G4Z'+cEmpr																, ; //X2_ARQUIVO
		'TIPO DE VEÍCULO'														, ; //X2_NOME
		'TIPO DE VEHÍCULO'														, ; //X2_NOMESPA
		'VEHICLE TYPE'															, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G4Z_FILIAL+G4Z_CODIGO'													, ; //X2_UNICO
		'G4Z_FILIAL+G4Z_CODIGO'													, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G50 - Transmissão / Direção de Veículo
	aAdd( aSX2, { ;
		'G50'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G50'+cEmpr																, ; //X2_ARQUIVO
		'TRANSMISSÃO/DIREÇÃO DE VEÍCULO'										, ; //X2_NOME
		'TRANSMISIÓN/DIRECCION VEHÍCULO'										, ; //X2_NOMESPA
		'VEHICLE WHEELING/TRANSMISSION'											, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G50_FILIAL+G50_CODIGO'													, ; //X2_UNICO
		'G50_FILIAL+G50_CODIGO'													, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G51 - Combustível / Ar
	aAdd( aSX2, { ;
		'G51'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G51'+cEmpr																, ; //X2_ARQUIVO
		'COMBUSTÍVEL/AR'														, ; //X2_NOME
		'COMBUSTIBLE/AR'														, ; //X2_NOMESPA
		'FUEL/AIR'																, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G51_FILIAL+G51_CODIGO'													, ; //X2_UNICO
		'G51_FILIAL+G51_CODIGO'													, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G5M - Grupo de Fornecedores
	aAdd( aSX2, { ;
		'G5M'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G5M'+cEmpr																, ; //X2_ARQUIVO
		'GRUPO DE FORNECEDORES'													, ; //X2_NOME
		'GRUPO DE PROVEEDORES'													, ; //X2_NOMESPA
		'SUPPLIER GROUP'														, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G5M_FILIAL+G5M_CODIGO'													, ; //X2_UNICO
		'G5M_FILIAL+G5M_CODIGO'													, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G5N - Grupo de Fornec. X Fornec.
	aAdd( aSX2, { ;
		'G5N'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G5N'+cEmpr																, ; //X2_ARQUIVO
		'GRUPO DE FORNEC. X FORNEC.'											, ; //X2_NOME
		'GRUPO DE PROVEED. VS PROVEEDOR'										, ; //X2_NOMESPA
		'SUPP. GROUP X SUPP.'													, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G5N_FILIAL+G5N_CODIGO+G5N_FORNEC+G5N_LOJA'								, ; //X2_UNICO
		'G5N_FILIAL+G5N_CODIGO+G5N_FORNEC+G5N_LOJA'								, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
		
	//G5O - Tipo de Emissão
	aAdd( aSX2, { ;
		'G5O'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G5O'+cEmpr																, ; //X2_ARQUIVO
		'Tipo de Emissão'														, ; //X2_NOME
		'Tipo de emisión'														, ; //X2_NOMESPA
		'Issue Type'															, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G5O_FILIAL+G5O_CODIGO'													, ; //X2_UNICO
		'G5O_FILIAL+G5O_CODIGO'													, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO

	//G5P - Motivo de Divengencia
	aAdd( aSX2, { ;
		'G5P'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G5P'+cEmpr																, ; //X2_ARQUIVO
		'Motivo de Divergencia'													, ; //X2_NOME
		'Motivo de divergencia'													, ; //X2_NOMESPA
		'Divergence Reason'														, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G5P_FILIAL+G5P_CODIGO'													, ; //X2_UNICO
		'G5P_FILIAL+G5P_CODIGO'													, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G5Q - Motivo de Intervencao
	aAdd( aSX2, { ;
		'G5Q'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G5Q'+cEmpr																, ; //X2_ARQUIVO
		'Motivo de Intervencao'													, ; //X2_NOME
		'Motivo de intervencion'												, ; //X2_NOMESPA
		'Intervention Reason'													, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G5Q_FILIAL+G5Q_CODIGO'													, ; //X2_UNICO
		'G5Q_FILIAL+G5Q_CODIGO'													, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G5R - Impostos
	aAdd( aSX2, { ;
		'G5R'																, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G5R'+cEmpr																, ; //X2_ARQUIVO
		'Impostos'																, ; //X2_NOME
		'Impuestos'																, ; //X2_NOMESPA
		'Taxes'																	, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G5R_FILIAL+G5R_CODIGO'													, ; //X2_UNICO
		'G5R_FILIAL+G5R_CODIGO'													, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO

	//G5S - Cidades
	aAdd( aSX2, { ;
		'G5S'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G5S'+cEmpr																, ; //X2_ARQUIVO
		'Cidades'																, ; //X2_NOME
		'Ciudades'																, ; //X2_NOMESPA
		'Cities'																, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G5S_FILIAL+G5S_CODIGO'													, ; //X2_UNICO
		'G5S_FILIAL+G5S_CODIGO+G5S_CIDADE'										, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G5T - Moeda Turismo
	aAdd( aSX2, { ;
		'G5T'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G5T'+cEmpr																, ; //X2_ARQUIVO
		'Moeda Turismo'															, ; //X2_NOME
		'Moneda turismo'														, ; //X2_NOMESPA
		'Tourism Currency'														, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G5T_FILIAL+G5T_CODIGO'													, ; //X2_UNICO
		'G5T_FILIAL+G5T_CODIGO'													, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G5U - Motivo de Cancelamento
	aAdd( aSX2, { ;
		'G5U'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G5U'+cEmpr																, ; //X2_ARQUIVO
		'Motivo de Cancelamento'												, ; //X2_NOME
		'Motivo de anulación'													, ; //X2_NOMESPA
		'Cancellation Reason'													, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G5U_FILIAL+G5U_CODIGO'													, ; //X2_UNICO
		'G5U_FILIAL+G5U_CODIGO'													, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G6C Param Fechamento X Clientes
	aAdd( aSX2, { ;
		'G6C'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G6C'+cEmpr																, ; //X2_ARQUIVO
		'Param Fechamento x Clientes'											, ; //X2_NOME
		'Param CIerre vs Clientes'												, ; //X2_NOMESPA
		'Closing x Customers Parameter'											, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G6C_FILIAL+G6C_CODPFC'													, ; //X2_UNICO
		'G6C_CODPFC'															, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G6H - Cabecalho das Faturas Aereas
	aAdd( aSX2, { ;
		'G6H'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G6H'+cEmpr																, ; //X2_ARQUIVO
		'Cabecalho das Faturas Aereas'											, ; //X2_NOME
		'Encabezado de facturas aéreas'											, ; //X2_NOMESPA
		'Air Invoices Header'													, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'N'																		, ; //X2_PYME
		'G6H_FILIAL+G6H_FATURA+DTOS(G6H_EMISSA)+G6H_FORNEC+G6H_LOJA'			, ; //X2_UNICO
		''																		, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'E'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G6I - Itens de Fatura Aerea
	aAdd( aSX2, { ;
		'G6I'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G6I'+cEmpr																, ; //X2_ARQUIVO
		'Itens da Fatura Aerea'													, ; //X2_NOME
		'Ítems factura aérea'													, ; //X2_NOMESPA
		'Air Invoice Items'														, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'N'																		, ; //X2_PYME
		'G6I_FILIAL+G6I_FATURA+G6I_ITEM'										, ; //X2_UNICO
		''																		, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'2'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'E'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G6J - Conciliacoes da Fatura Aerea
	aAdd( aSX2, { ;
		'G6J'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G6J'+cEmpr																, ; //X2_ARQUIVO
		'Conciliacoes da Fatura Aerea'											, ; //X2_NOME
		'Conciliac. Factura aérea'												, ; //X2_NOMESPA
		'Air Invoice Reconciliation'											, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'N'																		, ; //X2_PYME
		'G6J_FILIAL+G6J_CONCIL+G6J_NRIATA+G6J_CPIATA'							, ; //X2_UNICO
		''																		, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'2'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'E'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G8B - Classificacao de Acordos
	aAdd( aSX2, { ;
		'G8B'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G8B'+cEmpr																, ; //X2_ARQUIVO
		'Classificacao de Acordos'												, ; //X2_NOME
		'Clasificacion de acuerdos'												, ; //X2_NOMESPA
		'Agreements Classification'												, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G8B_FILIAL+G8B_CODIGO'													, ; //X2_UNICO
		'G8B_FILIAL+G8B_CODIGO'													, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G8M - Cadastro de Linhas Rodoviarias
	aAdd( aSX2, { ;
		'G8M'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G8M'+cEmpr																, ; //X2_ARQUIVO
		'Cadastro de Linhas Rodoviarias'										, ; //X2_NOME
		'Archiv Lineas Estacion Omnibus'										, ; //X2_NOMESPA
		'Roadway Lines Register'												, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G8M_FILIAL+G8M_CODIGO'													, ; //X2_UNICO
		'G8M_CODIGO+G8M_SIGLA+G8M_DESCR'										, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G8N - Cadastro de Trechos
	aAdd( aSX2, { ;
		'G8N'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G8N'+cEmpr																, ; //X2_ARQUIVO
		'Cadastro de Trechos'													, ; //X2_NOME
		'Archivo de trechos'													, ; //X2_NOMESPA
		'Parts Register'														, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G8N_FILIAL+G8N_CODLIN+G8N_CODIGO'										, ; //X2_UNICO
		'G8N_CODLIN+G8N_CODIGO+G8N_CIDTRC'										, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G8O - Sistemas de Broker
	aAdd( aSX2, { ;
		'G8O'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G8O'+cEmpr																, ; //X2_ARQUIVO
		'Sistemas de Broker'													, ; //X2_NOME
		'Sistemas de Broker'													, ; //X2_NOMESPA
		'Broker Systems'														, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G8O_FILIAL+G8O_DESCRI'													, ; //X2_UNICO
		'G8O_CODIGO+G8O_DESCRI'													, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G8P - Motivos de Reembolso
	aAdd( aSX2, { ;
		'G8P'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G8P'+cEmpr																, ; //X2_ARQUIVO
		'MOTIVOS DE REEMBOLSO'													, ; //X2_NOME
		'MOTIVOS DE REEMBOLSO'													, ; //X2_NOMESPA
		'REIMBURSE REASONS'														, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'N'																		, ; //X2_PYME
		'G8P_FILIAL+G8P_CODIGO'													, ; //X2_UNICO
		'G8P_CODIGO+G8P_DESCR'													, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'2'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G8Q - Classificacao de Cartoes
	aAdd( aSX2, { ;
		'G8Q'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G8Q'+cEmpr																, ; //X2_ARQUIVO
		'Classificacao de Cartoes'												, ; //X2_NOME
		'Clasificacion de tarjetas'												, ; //X2_NOMESPA
		'Cards Classification'													, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G8Q_FILIAL+G8Q_CODIGO'													, ; //X2_UNICO
		'G8Q_CODIGO+G8Q_DESCR'													, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G8R - Classif. Cartao X Grupo Prod.
	aAdd( aSX2, { ;
		'G8R'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G8R'+cEmpr																, ; //X2_ARQUIVO
		'Classif. Cartao X Grupo Prod.'											, ; //X2_NOME
		'Clasif. Tarjeta vs Grupo Prod.'										, ; //X2_NOMESPA
		'Card Classif x Prod Group'												, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G8R_FILIAL+G8R_CODCLS+G8R_CODGRP'										, ; //X2_UNICO
		'G8R_CODCLS+G8R_CODGRP'													, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'C'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G8V - Monitor de Integracao PNR
	aAdd( aSX2, { ;
		'G8V'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G8V'+cEmpr																, ; //X2_ARQUIVO
		'Monitor de Integracao PNR'												, ; //X2_NOME
		'Monitor de integracion PNR'											, ; //X2_NOMESPA
		'PNR Integration Monitor'												, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'N'																		, ; //X2_PYME
		'G8V_FILIAL+DTOS(G8V_DATA)+G8V_HORA+G8V_GDS+G8V_SEQUEN+STR(G8V_LINHA)+G8V_TIPO', ; //X2_UNICO
		''																		, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'2'																		, ; //X2_POSLGT
		'1'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'E'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G3M - Posto de Atendimento
	aAdd( aSX2, { ;
		'G3M'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G3M'+cEmpr																, ; //X2_ARQUIVO
		'Postos de Atendimento'													, ; //X2_NOME
		'Puestos de atencion'													, ; //X2_NOMESPA
		'Service Station'														, ; //X2_NOMEENG
		'E'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G3M_FILIAL+G3M_CODIGO'													, ; //X2_UNICO
		'G3M_CODIGO+G3M_DESCR'													, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'E'																		, ; //X2_MODOEMP
		'E'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G6A - Param Fis. Fin Receita - CAB
	aAdd( aSX2, { ;
		'G6A'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G6A'+cEmpr																, ; //X2_ARQUIVO
		'Param Fis. Fin Receita - CAB'											, ; //X2_NOME
		'Parám Fis. Fin Ingreso - CAB'											, ; //X2_NOMESPA
		'Rev Fin Fis Param - CAB'												, ; //X2_NOMEENG
		'E'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G6A_FILIAL+G6A_CODIGO'													, ; //X2_UNICO
		'G6A_CODIGO+G6A_CDCLAS'													, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'E'																		, ; //X2_MODOEMP
		'E'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G6B - Param Fis. Fin. Receita - Item
	aAdd( aSX2, { ;
		'G6B'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G6B'+cEmpr																, ; //X2_ARQUIVO
		'Param Fis. Fin. Receita - Item'										, ; //X2_NOME
		'Parám Fis. Fin. Ingreso - Ítem'										, ; //X2_NOMESPA
		'Income Fin. Tax Param - Item'											, ; //X2_NOMEENG
		'E'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G6B_FILIAL+G6B_CODIGO+G6B_ITEM'										, ; //X2_UNICO
		'G6B_FILIAL+G6B_CODIGO+G6B_ITEM+G6B_CODGRP+G6B_TPFORN'					, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'E'																		, ; //X2_MODOEMP
		'E'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G6L - Apuracao de Receita Clientes
	aAdd( aSX2, { ;
		'G6L'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G6L'+cEmpr																, ; //X2_ARQUIVO
		'Apuracao de Receita Cliente'											, ; //X2_NOME
		'Calculo de Ingreso Cliente'											, ; //X2_NOMESPA
		'Customer Revenue Calculation'											, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'N'																		, ; //X2_PYME
		'G6L_FILIAL+G6L_CODAPU'													, ; //X2_UNICO
		'G6L_CODAPU'															, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'2'																		, ; //X2_POSLGT
		'1'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'E'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G6M - Apuracao Cliente - Tipo Acordo
	aAdd( aSX2, { ;
		'G6M'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G6M'+cEmpr																, ; //X2_ARQUIVO
		'Apuracao Cliente – Tipo Acordo'										, ; //X2_NOME
		'Calculo Cliente – Tipo Acuerdo'										, ; //X2_NOMESPA
		'Customer Calc - Agreement Type'										, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'N'																		, ; //X2_PYME
		'G6M_FILIAL+G6M_CODAPU+G6M_SEGNEG+G6M_TIPOAC+G6M_FILREF'				, ; //X2_UNICO
		'G6M_CODAPU+G6M_TIPOAC'													, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'2'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'E'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G6N - Itens de Apuracao - Gerencial
	aAdd( aSX2, { ;
		'G6N'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G6N'+cEmpr																, ; //X2_ARQUIVO
		'Itens de Apuracao - Gerencial'											, ; //X2_NOME
		'Items de calculo - Gerencial'											, ; //X2_NOMESPA
		'Calculation Items - Managerial'										, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'N'																		, ; //X2_PYME
		'G6N_FILIAL+G6N_CODAPU+G6N_SEGNEG+G6N_CODACD+G6N_ITEM'					, ; //X2_UNICO
		'G6N_CODACD+G6N_ITEM'													, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'2'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'E'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G6O - Apuracao Cliente - Resumo
	aAdd( aSX2, { ;
		'G6O'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G6O'+cEmpr																, ; //X2_ARQUIVO
		'Apuracao Cliente - Resumo'												, ; //X2_NOME
		'Calculo Cliente - Resumen'												, ; //X2_NOMESPA
		'Customer Calculation - Summary'										, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'N'																		, ; //X2_PYME
		'G6O_FILIAL+G6O_CODAPU+G6O_SEGNEG+G6O_CODACD+G6O_CODREV+G6O_FILREF'		, ; //X2_UNICO
		'G6O_SEGNEG+G6O_CODACD'													, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'2'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'E'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G6P - Apuracao - Itens Planilha
	aAdd( aSX2, { ;
		'G6P'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G6P'+cEmpr																, ; //X2_ARQUIVO
		'Apuracao - Itens Planilha'												, ; //X2_NOME
		'Calculo - Items planilla'												, ; //X2_NOMESPA
		'Calculation - Spreadsheet Item'										, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'N'																		, ; //X2_PYME
		'G6P_FILIAL+G6P_CODAPU+G6P_SEGNEG+G6P_CODACD+G6P_ITEM'					, ; //X2_UNICO
		'G6P_CODACD+G6P_ITEM'													, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'E'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G80 - Rateio de Apuracao Cliente
	aAdd( aSX2, { ;
		'G80'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G80'+cEmpr																, ; //X2_ARQUIVO
		'Rateio da Apuracao Cliente'											, ; //X2_NOME
		'Prorateo de calculo cliente'											, ; //X2_NOMESPA
		'Customer Calculation Apportion'										, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'N'																		, ; //X2_PYME
		'G80_FILIAL+G80_CODAPU+G80_SEGNEG+G80_TIPOAC+G80_SEQUEN+G80_CODPRD'		, ; //X2_UNICO
		'G80_TIPOAC+G80_SEQUEN+ G80_LOJA+G80_TPENT+ G80_ITENT'					, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'2'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'E'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G81 - Item Financeiro de Apuracao
	aAdd( aSX2, { ;
		'G81'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G81'+cEmpr																, ; //X2_ARQUIVO
		'Item Financeiro de Apuracao'											, ; //X2_NOME
		'Item Financiero de Calculo'											, ; //X2_NOMESPA
		'Calculation Financial Item'											, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'N'																		, ; //X2_PYME
		'G81_FILIAL+G81_IDIFA+G81_FILREF'										, ; //X2_UNICO
		'G81_IDIFA +G81_CODAPU'													, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'2'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'E'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G82 - Apuracao de Cliente - Vendas
	aAdd( aSX2, { ;
		'G82'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G82'+cEmpr																, ; //X2_ARQUIVO
		'Apuracao de Cliente – Vendas'											, ; //X2_NOME
		'Calculo de cliente – Ventas'											, ; //X2_NOMESPA
		'Customer Calculation - Sales'											, ; //X2_NOMEENG
		'C'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'N'																		, ; //X2_PYME
		'G82_FILIAL+G82_CODAPU+G82_SEGNEG+G82_CODPRD'							, ; //X2_UNICO
		'G82_CODAPU+G82_SEGNEG+G82_CODPRD'										, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'2'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'E'																		, ; //X2_MODOEMP
		'C'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G8G - Fatura de Atendimento
	aAdd( aSX2, { ;
		'G8G'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G8G'+cEmpr																, ; //X2_ARQUIVO
		'Fatura de Adiantamento'												, ; //X2_NOME
		'Factura de anticipo'													, ; //X2_NOMESPA
		'Prepayment Invoice'													, ; //X2_NOMEENG
		'E'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G8G_FILIAL+G8G_FATADI'													, ; //X2_UNICO
		'G8G_FATADI'															, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'E'																		, ; //X2_MODOEMP
		'E'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G8H - Fatura de Atendimento X RV
	aAdd( aSX2, { ;
		'G8H'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G8H'+cEmpr																, ; //X2_ARQUIVO
		'FATURA DE ADIANTAMENTO X RV'											, ; //X2_NOME
		'FACT. DE ANTICIPO VS. RV'												, ; //X2_NOMESPA
		'RV x PREPAYMENT INVOICE'												, ; //X2_NOMEENG
		'E'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G8H_FILIAL+G8H_FATADI+G8H_NUMID'										, ; //X2_UNICO
		'G8H_FILIAL+G8H_FATADI+G8H_NUMID'										, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'E'																		, ; //X2_MODOEMP
		'E'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G8I - Fatura Adiant X Fatura Cliente
	aAdd( aSX2, { ;
		'G8I'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G8I'+cEmpr																, ; //X2_ARQUIVO
		'FATURA ADIANT X FATURA CLIENTE'										, ; //X2_NOME
		'FACT. ANTIC VS. FACTURA CLIENT'										, ; //X2_NOMESPA
		'PREPAY INVOICE X CUST INVOICE'											, ; //X2_NOMEENG
		'E'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G8I_FILIAL+G8I_FATTUR+G8I_SERIE+G8I_NUM+G8I_PARCEL+G8I_TIPO+G8I_CLIENT+G8I_LOJA+G8I_FILFAT+G8I_PFXFAT+G8I_NUMFAT+G8I_NUMID', ; //X2_UNICO
		''																		, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'E'																		, ; //X2_MODOEMP
		'E'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G90 - Faturas de Cartoes
	aAdd( aSX2, { ;
		'G90'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G90'+cEmpr																, ; //X2_ARQUIVO
		'FATURAS DE CARTOES'													, ; //X2_NOME
		'FACTURAS DE TARJETAS'													, ; //X2_NOMESPA
		'CARD INVOICES'															, ; //X2_NOMEENG
		'E'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G90_FILIAL+G90_CODIGO+G90_NUMFAT'										, ; //X2_UNICO
		''																		, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'E'																		, ; //X2_MODOEMP
		'E'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//G91 - Itens - Faturas de Cartoes
	aAdd( aSX2, { ;
		'G91'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'G91'+cEmpr																, ; //X2_ARQUIVO
		'ITENS - FATURAS DE CARTOES'											, ; //X2_NOME
		'ITEMS - FACTURAS DE TARJETAS'											, ; //X2_NOMESPA
		'ITEMS - CARD INVOICES'													, ; //X2_NOMEENG
		'E'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'G91_FILIAL+G91_CODIGO+G91_NUMFAT+G91_ITEM'								, ; //X2_UNICO
		''																		, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'E'																		, ; //X2_MODOEMP
		'E'																		, ; //X2_MODOUN
		89																		} ) //X2_MODULO
	
	//Atualizando dicionário
	dbSelectArea( "SX2" )
	dbSetOrder( 1 )

	For nI := 1 To Len( aSX2 )

		If SX2->( dbSeek( aSX2[nI][1] ) )
	
			If !( aSX2[nI][1] $ cAlias )
			
				cAlias += aSX2[nI][1] + "/"
			
			EndIf
	
			RecLock( "SX2", .F. )
			
			For nJ := 1 To Len( aSX2[nI] )
			
				If FieldPos( aEstrut[nJ] ) > 0
			
					If AllTrim( aEstrut[nJ] ) == "X2_ARQUIVO"
			
						FieldPut( FieldPos( aEstrut[nJ] ), SubStr( aSX2[nI][nJ], 1, 3 ) + cEmpAnt +  "0" )
			
					Else
			
						FieldPut( FieldPos( aEstrut[nJ] ), aSX2[nI][nJ] )
			
					EndIf
			
				EndIf
			
			Next nJ
			
			DBCommit()
			MsUnLock()
	
		EndIf
	
	Next nI
	
	//Liberação memória dos arrays conforme boas práticas FrameWork	
	aSize(aEstrut,0)
	aSize(aSX2,0)
	
	aEstrut := NIL
	aSX2	:= NIL
	
Return NIL
