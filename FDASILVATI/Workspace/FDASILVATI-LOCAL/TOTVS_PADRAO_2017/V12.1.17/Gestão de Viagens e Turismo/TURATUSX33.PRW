#Include 'Protheus.ch'

//--------------------------------------------------------------------
/*/{Protheus.doc} TURATUSX33
Função de atualização da tabela SX3 da tabela G3M até a G91

@author TOTVS Protheus
@since  22/09/2017
@version 1.0
/*/
//--------------------------------------------------------------------
Function TURATUSX33()
	
	Local aEstrut   := {}
	Local aSX3      := {}
	Local cAlias    := ""
	Local cAliasAtu := ""
	Local cSeqAtu   := ""
	Local nI        := 0
	Local nJ        := 0
	Local nPosArq   := 0
	Local nPosCpo   := 0
	Local nPosOrd   := 0
	Local nPosSXG   := 0
	Local nPosTam   := 0
	Local nPosVld   := 0
	Local nSeqAtu   := 0
	Local nTamSeek  := Len( SX3->X3_CAMPO )
	Local lInDB		:= MPDicInDB()
	Local cCampos	:= "G3M_CODIGO|G3M_DESCR|G3M_PCC|G3M_MSBLQL|G6A_CDCLAS|G6A_CODPRD|G6A_CODCO|G6A_SERIE|G6B_CODIGO" + ;
						"|G6B_ITEM|G6B_TPFORN|G6B_CODTS|G6B_CODNAT|G6L_CODAPU|G6L_CLIENT|G6L_LOJA|G6L_DTGERA|G6L_DTINI|G6L_DTFIM|G6L_STATUS|G6L_MOEDA|G6M_SEGNEG|G6M_TIPOAC|G6N_ITEM|G6N_REGVEN" + ;
						"|G6N_ITVEND|G6N_SEQIV|G6N_OPERAC|G6N_TPDOC|G6N_DOCFOR|G6N_GRPROD|G6N_EMISSA|G6N_DTINCL|G6N_VALOR|G6O_CODACD|G6O_CODREV|G6O_STATUS|G6P_ITEM|G6P_DESCRI" + ;
						"|G6P_TPCALC|G6P_QTDADE|G80_SEQUEN|G80_LOJA|G80_TPENT|G80_ITENT|G80_PERC|G80_VALOR|G81_IDIFA|G81_SEGNEG|G81_TIPO|G81_CLIENT|G81_LOJA|G81_EMISSA|G81_PAGREC" + ;
						"|G81_MOEDA|G81_CONDPG|G81_STATUS|G82_CODPRD|G8G_SEGMEN|G8G_CLIENT|G8G_LOJA|G8G_EMISSA|G8G_VALOR|G8G_MOEDA|G8G_ATIVA|G8H_NUMID|G8I_CART|G8I_FATTUR|G8I_TIPO" + ;
						"|G8I_CLIENT|G8I_LOJA|G8I_VALOR|G8I_DOC|G8I_DATAE|G8I_NUM|G8I_NUMID|G90_CODIGO|G90_NUMFAT|G90_MOEDA|G90_NATURE|G90_DTLANC|G90_FATINI|G90_FATFIM|G90_DTVENC" + ;
						"|G90_STATUS|G91_OPERAC|G91_VALOR|G91_DTEMIS|G91_TIPO|G49_MOEDA"
		
	aEstrut := { { "X3_ARQUIVO", 0 }, { "X3_ORDEM"  , 0 }, { "X3_CAMPO"  , 0 }, { "X3_TIPO"   , 0 }, { "X3_TAMANHO", 0 }, { "X3_DECIMAL", 0 }, { "X3_TITULO" , 0 }, ;
             { "X3_TITSPA" , 0 }, { "X3_TITENG" , 0 }, { "X3_DESCRIC", 0 }, { "X3_DESCSPA", 0 }, { "X3_DESCENG", 0 }, { "X3_PICTURE", 0 }, { "X3_VALID"  , 0 }, ;
             { "X3_USADO"  , 0 }, { "X3_RELACAO", 0 }, { "X3_F3"     , 0 }, { "X3_NIVEL"  , 0 }, { "X3_RESERV" , 0 }, { "X3_CHECK"  , 0 }, { "X3_TRIGGER", 0 }, ;
             { "X3_PROPRI" , 0 }, { "X3_BROWSE" , 0 }, { "X3_VISUAL" , 0 }, { "X3_CONTEXT", 0 }, { "X3_OBRIGAT", 0 }, { "X3_VLDUSER", 0 }, { "X3_CBOX"   , 0 }, ;
             { "X3_CBOXSPA", 0 }, { "X3_CBOXENG", 0 }, { "X3_PICTVAR", 0 }, { "X3_WHEN"   , 0 }, { "X3_INIBRW" , 0 }, { "X3_GRPSXG" , 0 }, { "X3_FOLDER" , 0 }, ;
             { "X3_CONDSQL", 0 }, { "X3_CHKSQL" , 0 }, { "X3_IDXSRV" , 0 }, { "X3_ORTOGRA", 0 }, { "X3_TELA"   , 0 }, { "X3_POSLGT" , 0 }, { "X3_IDXFLD" , 0 }, ;
             { "X3_AGRUP"  , 0 }, { "X3_MODAL"  , 0 }, { "X3_PYME"   , 0 } }
	
	aEval( aEstrut, { |x| x[2] := SX3->( FieldPos( x[1] ) ) } )
	
	//G3M - Posto de Atendimento
	aAdd( aSX3, { ;
		'G3M'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G3M_FILIAL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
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
		Chr(132) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3M'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G3M_CODIGO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód. Posto'															, ; //X3_TITULO
		'Cod. Puesto'															, ; //X3_TITSPA
		'Service Stat'															, ; //X3_TITENG
		'Código Posto Atendimento'												, ; //X3_DESCRIC
		'Codigo puesto atencion'												, ; //X3_DESCSPA
		'Service Station Code'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'GETSXENUM("G3M","G3M_CODIGO")'											, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3M'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G3M_DESCR'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		60																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Descrição'																, ; //X3_TITULO
		'Descripcion'															, ; //X3_TITSPA
		'Description'															, ; //X3_TITENG
		'Descrição Posto Atendim.'												, ; //X3_DESCRIC
		'Descrip Puesto Atenc.'													, ; //X3_DESCSPA
		'Service Station Descripti'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3M'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G3M_END'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		60																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Endereço'																, ; //X3_TITULO
		'Direccion'																, ; //X3_TITSPA
		'Address'																, ; //X3_TITENG
		'Endereço Posto Atendim.'												, ; //X3_DESCRIC
		'Direccion puesto Atenc.'												, ; //X3_DESCSPA
		'Service Station Address'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3M'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'G3M_COMPL'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		20																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Complemento'															, ; //X3_TITULO
		'Complemento'															, ; //X3_TITSPA
		'Complement'															, ; //X3_TITENG
		'Complemento Endereço'													, ; //X3_DESCRIC
		'Complemento direccion'													, ; //X3_DESCSPA
		'Address Complement'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3M'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'G3M_EST'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'UF'																	, ; //X3_TITULO
		'EST/PROV/REG'															, ; //X3_TITSPA
		'FU'																	, ; //X3_TITENG
		'Sigla do Estado'														, ; //X3_DESCRIC
		'Sigla Est/Prov/Reg'													, ; //X3_DESCSPA
		'State Acronym'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistCpo("SX5","12"+FWFldGet("G3M_EST"))'								, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'12'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3M'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'G3M_ESTADO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		20																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Nome UF'																, ; //X3_TITULO
		'Nombre E/P/R'															, ; //X3_TITSPA
		'FU Name'																, ; //X3_TITENG
		'Nome do Estado'														, ; //X3_DESCRIC
		'Nombre E/P/R'															, ; //X3_DESCSPA
		'State Name'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		"IIF(!INCLUI,Posicione('SX5', 1, xFilial('SX5')+'12'+FWFldGet('G3M_EST'), 'X5_DESCRI'),'')", ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'V'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3M'																	, ; //X3_ARQUIVO
		'08'																	, ; //X3_ORDEM
		'G3M_CODMUN'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód. Mun.'																, ; //X3_TITULO
		'Cod. Mun.'																, ; //X3_TITSPA
		'City Code'																, ; //X3_TITENG
		'Código do Municipio'													, ; //X3_DESCRIC
		'Codigo del municipio'													, ; //X3_DESCSPA
		'City Code'																, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		"Vazio() .or. ExistCpo('G5S',FwFldGet('G3M_CODMUN'))"					, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'G5S'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		'FwFldGet("G3M_EST") <> " "'											, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3M'																	, ; //X3_ARQUIVO
		'09'																	, ; //X3_ORDEM
		'G3M_NOMMUN'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		50																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Município'																, ; //X3_TITULO
		'Municipio'																, ; //X3_TITSPA
		'City'																	, ; //X3_TITENG
		'Nomo do Município'														, ; //X3_DESCRIC
		'Nombre del municipio'													, ; //X3_DESCSPA
		'City Name'																, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IIF(!INCLUI,Posicione("CC2", 1, xFilial("CC2")+FwFldGet("G3M_EST")+FwFldGet("G3M_CODMUN"), "CC2_MUN"),"")', ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'V'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		"Posicione('G5S', 1, XFILIAL('G5S')+G3M->G3M_CODMUN, 'G5S_CIDADE')"		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3M'																	, ; //X3_ARQUIVO
		'10'																	, ; //X3_ORDEM
		'G3M_CEP'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'CEP'																	, ; //X3_TITULO
		'Cod. Postal'															, ; //X3_TITSPA
		'ZIP'																	, ; //X3_TITENG
		'CEP do Endereço'														, ; //X3_DESCRIC
		'CP de la direccion'													, ; //X3_DESCSPA
		'Address Zip Code'														, ; //X3_DESCENG
		'@R 99999-999'															, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3M'																	, ; //X3_ARQUIVO
		'11'																	, ; //X3_ORDEM
		'G3M_DDI'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		3																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'DDI'																	, ; //X3_TITULO
		'DDI'																	, ; //X3_TITSPA
		'DDI'																	, ; //X3_TITENG
		'Código DDI'															, ; //X3_DESCRIC
		'Codigo DDI'															, ; //X3_DESCSPA
		'DDI Code'																, ; //X3_DESCENG
		'999'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3M'																	, ; //X3_ARQUIVO
		'12'																	, ; //X3_ORDEM
		'G3M_DDD'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		3																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'DDD'																	, ; //X3_TITULO
		'DDN'																	, ; //X3_TITSPA
		'LDD'																	, ; //X3_TITENG
		'Código DDD'															, ; //X3_DESCRIC
		'Codigo DDN'															, ; //X3_DESCSPA
		'LDD Code'																, ; //X3_DESCENG
		'999'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3M'																	, ; //X3_ARQUIVO
		'13'																	, ; //X3_ORDEM
		'G3M_FONE'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		9																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Telefone'																, ; //X3_TITULO
		'Telefono'																, ; //X3_TITSPA
		'Phone Number'															, ; //X3_TITENG
		'Número Telefone'														, ; //X3_DESCRIC
		'Numero de telefono'													, ; //X3_DESCSPA
		'Phone Number Number'													, ; //X3_DESCENG
		'@R 99999-9999'															, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3M'																	, ; //X3_ARQUIVO
		'14'																	, ; //X3_ORDEM
		'G3M_FAX'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		9																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'FAX'																	, ; //X3_TITULO
		'FAX'																	, ; //X3_TITSPA
		'FAX'																	, ; //X3_TITENG
		'Número Fax'															, ; //X3_DESCRIC
		'Numero Fax'															, ; //X3_DESCSPA
		'Fax Number'															, ; //X3_DESCENG
		'@R 99999-9999'															, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3M'																	, ; //X3_ARQUIVO
		'15'																	, ; //X3_ORDEM
		'G3M_EMAIL'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		60																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'E-mail'																, ; //X3_TITULO
		'E-mail'																, ; //X3_TITSPA
		'E-mail'																, ; //X3_TITENG
		'E-mail Posto'															, ; //X3_DESCRIC
		'E-mail puesto'															, ; //X3_DESCSPA
		'Station E-mail'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3M'																	, ; //X3_ARQUIVO
		'16'																	, ; //X3_ORDEM
		'G3M_SITE'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		60																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Homepage'																, ; //X3_TITULO
		'Homepage'																, ; //X3_TITSPA
		'Homepage'																, ; //X3_TITENG
		'HomePage do Posto'														, ; //X3_DESCRIC
		'HomePage del puesto'													, ; //X3_DESCSPA
		'Station Homepage'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3M'																	, ; //X3_ARQUIVO
		'17'																	, ; //X3_ORDEM
		'G3M_NIATA'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Num. IATA'																, ; //X3_TITULO
		'Nº IATA'																, ; //X3_TITSPA
		'IATA Number'															, ; //X3_TITENG
		'Número IATA'															, ; //X3_DESCRIC
		'Numero IATA'															, ; //X3_DESCSPA
		'IATA Number'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3M'																	, ; //X3_ARQUIVO
		'18'																	, ; //X3_ORDEM
		'G3M_ABREV'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Abrev. IATA'															, ; //X3_TITULO
		'Abrev. IATA'															, ; //X3_TITSPA
		'IATA Acron'															, ; //X3_TITENG
		'Abreviatura IATA'														, ; //X3_DESCRIC
		'Abreviatura IATA'														, ; //X3_DESCSPA
		'IATA Acronym'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3M'																	, ; //X3_ARQUIVO
		'19'																	, ; //X3_ORDEM
		'G3M_PCC'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'PCC'																	, ; //X3_TITULO
		'PCC'																	, ; //X3_TITSPA
		'PCC'																	, ; //X3_TITENG
		'Número PCC'															, ; //X3_DESCRIC
		'Numero PCC'															, ; //X3_DESCSPA
		'PCC Number'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3M'																	, ; //X3_ARQUIVO
		'20'																	, ; //X3_ORDEM
		'G3M_MSBLQL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Bloqueado'																, ; //X3_TITULO
		'Bloqueado'																, ; //X3_TITSPA
		'Blocked'																, ; //X3_TITENG
		'Registro Bloqueado?'													, ; //X3_DESCRIC
		'¿Registro Bloqueado?'													, ; //X3_DESCSPA
		'Blocked Record?'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		"Pertence('12')"														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'"2"'																	, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		'1=Sim;2=Não'															, ; //X3_CBOX
		'1=Si;2=No'																, ; //X3_CBOXSPA
		'1=Yes;2=No'															, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3M'																	, ; //X3_ARQUIVO
		'21'																	, ; //X3_ORDEM
		'G3M_CNPJ'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		14																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'CNPJ'																	, ; //X3_TITULO
		'RCPJ'																	, ; //X3_TITSPA
		'CNPJ'																	, ; //X3_TITENG
		'CNPJ Posto de Atendimento'												, ; //X3_DESCRIC
		'RCPJ Puesto de atención'												, ; //X3_DESCSPA
		'Service Station CNPJ'													, ; //X3_DESCENG
		'@R 99.999.999/9999-99'													, ; //X3_PICTURE
		'Vazio() .Or. CGC(FwFldGet("G3M_CNPJ"))'								, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	//G6A - Param Fis. Fin Receita - CAB
	aAdd( aSX3, { ;
		'G6A'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G6A_FILIAL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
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
		Chr(132) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		'001'																	, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6A'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G6A_CODIGO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Código'																, ; //X3_TITULO
		'Código'																, ; //X3_TITSPA
		'Code'																	, ; //X3_TITENG
		'Cód. Parametros Fiscais e'												, ; //X3_DESCRIC
		'Cód. Parámetros fiscales'												, ; //X3_DESCSPA
		'Tax Parameter Code and'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistChav("G6A",FwFldget("G6A_CODIGO"))'								, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'GetSxeNum("G6A","G6A_CODIGO")'											, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		'001'																	, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6A'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G6A_CDCLAS'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		3																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód. Classif'															, ; //X3_TITULO
		'Cód. Clasif'															, ; //X3_TITSPA
		'Class Code'															, ; //X3_TITENG
		'Código Classif. Acordo'												, ; //X3_DESCRIC
		'Código Clasif. Acuerdo'												, ; //X3_DESCSPA
		'Agreement Classif Code'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistCpo("G8B",FwFldGet("G6A_CDCLAS"))'								, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'G8B'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		'001'																	, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6A'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G6A_CLASS'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		30																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Classific.'															, ; //X3_TITULO
		'Clasific.'																, ; //X3_TITSPA
		'Classific.'															, ; //X3_TITENG
		'Classificação do Acordo'												, ; //X3_DESCRIC
		'Clasificación del acuerdo'												, ; //X3_DESCSPA
		'Agreement Classification'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		"IIF(!INCLUI,Posicione('SX5',1,xFilial('SX5')+'X0'+FwFldGet('G6A_CDCLAS'),'X5_DESCRI'),'')", ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'V'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		"Posicione('G8B', 1 , xFilial('G8B') + G6A->G6A_CDCLAS, 'G8B_DESCRI')"	, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		'001'																	, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6A'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'G6A_CODPRD'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		30																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód. Produto'															, ; //X3_TITULO
		'Cód. Prod.'															, ; //X3_TITSPA
		'Prod Code'																, ; //X3_TITENG
		'Código do Produto'														, ; //X3_DESCRIC
		'Código del producto'													, ; //X3_DESCSPA
		'Product Code'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistCpo("SB1",FwFldGet("G6A_CODPRD"))'								, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'SB1'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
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
		'030'																	, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		'001'																	, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6A'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'G6A_DSCPRD'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		30																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Descr. Prod.'															, ; //X3_TITULO
		'Descr. Prod.'															, ; //X3_TITSPA
		'Prod.Descrip'															, ; //X3_TITENG
		'Descrição do Produto'													, ; //X3_DESCRIC
		'Descripción del producto'												, ; //X3_DESCSPA
		'Product Description'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IIF(!INCLUI, Posicione("SB1",1,xFilial("SB1")+FwFldGet("G6A_CODPRD"),"B1_DESC"),"")', ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'V'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		'Posicione("SB1",1,xFilial("SB1")+G6A->G6A_CODPRD,"B1_DESC")'			, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		'001'																	, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6A'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'G6A_PRDTS'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		3																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'TS Padrão'																, ; //X3_TITULO
		'TS Estándar'															, ; //X3_TITSPA
		'Default OT'															, ; //X3_TITENG
		'Código Tipo Saída'														, ; //X3_DESCRIC
		'Código Tipo Salida'													, ; //X3_DESCSPA
		'Outflow Type Code'														, ; //X3_DESCENG
		'@999'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IIF(!INCLUI,Posicione("SB1",1,xFilial("SB1")+FwFldGet("G6A_CODPRD"),"B1_TS"),"")', ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'V'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		'Posicione("SB1",1,xFilial("SB1")+G6A->G6A_CODPRD,"B1_TS")'				, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		'001'																	, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6A'																	, ; //X3_ARQUIVO
		'08'																	, ; //X3_ORDEM
		'G6A_CODCO'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		12																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Conta Orçam.'															, ; //X3_TITULO
		'Cta. Presupu'															, ; //X3_TITSPA
		'Budget Acct'															, ; //X3_TITENG
		'Código Conta Orçamentária'												, ; //X3_DESCRIC
		'Código Cta Presupuestaria'												, ; //X3_DESCSPA
		'Budget Account Code'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistCpo("AK5",FwFldGet("G6A_CODCO"))'									, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'AK5'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		'001'																	, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6A'																	, ; //X3_ARQUIVO
		'09'																	, ; //X3_ORDEM
		'G6A_DSCCO'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		60																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Descr. Conta'															, ; //X3_TITULO
		'Descr. Cta.'															, ; //X3_TITSPA
		'Acct.Descrip'															, ; //X3_TITENG
		'Descr. Conta Orçamentária'												, ; //X3_DESCRIC
		'Descr. Cuenta Presupuest.'												, ; //X3_DESCSPA
		'Budget Account Descriptin'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IIF(!INCLUI,Posicione("AK5",1,xFilial("AK5")+FwFldGet("G6A_CODCO"),"AK5_DESCRI"),"")', ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'V'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		'Posicione("AK5",1,xFilial("AK5")+G6A->G6A_CODCO,"AK5_DESCRI")'			, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		'001'																	, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6A'																	, ; //X3_ARQUIVO
		'10'																	, ; //X3_ORDEM
		'G6A_CORP'																, ; //X3_CAMPO
		'L'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Corporativo'															, ; //X3_TITULO
		'Corporativo'															, ; //X3_TITSPA
		'Corporate'																, ; //X3_TITENG
		'Segmento Corporativo'													, ; //X3_DESCRIC
		'Segmento Corporativo'													, ; //X3_DESCSPA
		'Corporate Segment'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		'002'																	, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6A'																	, ; //X3_ARQUIVO
		'11'																	, ; //X3_ORDEM
		'G6A_EVENTO'															, ; //X3_CAMPO
		'L'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Evento'																, ; //X3_TITULO
		'Evento'																, ; //X3_TITSPA
		'Event'																	, ; //X3_TITENG
		'Segmento Evento'														, ; //X3_DESCRIC
		'Segmento Evento'														, ; //X3_DESCSPA
		'Event Segment'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		'002'																	, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6A'																	, ; //X3_ARQUIVO
		'12'																	, ; //X3_ORDEM
		'G6A_LAZER'																, ; //X3_CAMPO
		'L'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Lazer'																	, ; //X3_TITULO
		'Entretenim.'															, ; //X3_TITSPA
		'Leisure'																, ; //X3_TITENG
		'Segmento Lazer'														, ; //X3_DESCRIC
		'Segmento Entretenimiento'												, ; //X3_DESCSPA
		'Leisure Segment'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		'002'																	, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6A'																	, ; //X3_ARQUIVO
		'13'																	, ; //X3_ORDEM
		'G6A_SERIE'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		3																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Serie'																	, ; //X3_TITULO
		'Serie'																	, ; //X3_TITSPA
		'Series'																, ; //X3_TITENG
		'Serie documento Saída'													, ; //X3_DESCRIC
		'Serie documento salida'												, ; //X3_DESCSPA
		'Outbound Doc Series'													, ; //X3_DESCENG
		'!!!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'01'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(199) + Chr(192)														, ; //X3_RESERV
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
		'095'																	, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		'001'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	//G6B - Param Fis. Fin. Receita - Item
	aAdd( aSX3, { ;
		'G6B'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G6B_FILIAL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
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
		Chr(132) + Chr(128)														, ; //X3_RESERV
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
		'033'																	, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6B'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G6B_CODIGO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Código'																, ; //X3_TITULO
		'Código'																, ; //X3_TITSPA
		'Code'																	, ; //X3_TITENG
		'Código Parâmetro Fiscais'												, ; //X3_DESCRIC
		'Código Parámetro Fiscales'												, ; //X3_DESCSPA
		'Fiscal Parameter Code'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6B'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G6B_ITEM'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Item'																	, ; //X3_TITULO
		'Ítem'																	, ; //X3_TITSPA
		'Item'																	, ; //X3_TITENG
		'Código do Item'														, ; //X3_DESCRIC
		'Código del ítem'														, ; //X3_DESCSPA
		'Item Code'																, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6B'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G6B_CODGRP'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		4																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód Grp Prod'															, ; //X3_TITULO
		'Cód Grp Prod'															, ; //X3_TITSPA
		'Prod.GrpCode'															, ; //X3_TITENG
		'Código Grupo Produtos'													, ; //X3_DESCRIC
		'Código Grupo Productos'												, ; //X3_DESCSPA
		'Product Group Code'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Vazio() .OR. ExistCpo("SBM",FwFldGet("G6B_CODGRP"))'					, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'SBM'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6B'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'G6B_DSCGRP'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		30																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Descrição'																, ; //X3_TITULO
		'Descripción'															, ; //X3_TITSPA
		'Description'															, ; //X3_TITENG
		'Descrição Grupo Produtos'												, ; //X3_DESCRIC
		'Descripción Grupo Product'												, ; //X3_DESCSPA
		'Product Group Description'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IIF(!INCLUI, Posicione("SBM",1,xFilial("SBM")+G6B->G6B_CODGRP, "BM_DESC"),"")', ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'V'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		'Posicione("SBM",1,xFilial("SBM")+G6B->G6B_CODGRP, "BM_DESC")'			, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6B'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'G6B_TPFORN'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tp. Fornec.'															, ; //X3_TITULO
		'Tp. Proveed.'															, ; //X3_TITSPA
		'SupplierType'															, ; //X3_TITENG
		'Tipo Fornecedor'														, ; //X3_DESCRIC
		'Tipo de proveedor'														, ; //X3_DESCSPA
		'Supplier Type'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Pertence("123")'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		'1=Nacional;2=Estrangeiro;3=Ambos'										, ; //X3_CBOX
		'1=Nacional;2=Extranjero;3=Ambos'										, ; //X3_CBOXSPA
		'1=Domestic.2=Foreign.3=Both'											, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6B'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'G6B_CODTS'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		3																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód. TS'																, ; //X3_TITULO
		'Cód. TS'																, ; //X3_TITSPA
		'OT Code'																, ; //X3_TITENG
		'Tipo Saída Padrão'														, ; //X3_DESCRIC
		'Tipo Salida Estándar'													, ; //X3_DESCSPA
		'Default Outflow Type'													, ; //X3_DESCENG
		'@999'																	, ; //X3_PICTURE
		'ExistCpo("SF4",FwFldGet("G6B_CODTS"))'									, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'SF4 TR'																, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6B'																	, ; //X3_ARQUIVO
		'08'																	, ; //X3_ORDEM
		'G6B_DSCTS'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		30																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Descr. TS'																, ; //X3_TITULO
		'Descr. TS'																, ; //X3_TITSPA
		'OT Descriptn'															, ; //X3_TITENG
		'Descrição Tipo de Saída'												, ; //X3_DESCRIC
		'Descripción Tipo Salida'												, ; //X3_DESCSPA
		'Outflow Description'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IIF(!INCLUI, Posicione("SF4",1,xFilial("SF4")+G6B->G6B_CODTS,"F4_TEXTO"),"")', ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'V'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		'Posicione("SF4",1,xFilial("SF4")+G6B->G6B_CODTS,"F4_TEXTO")'			, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6B'																	, ; //X3_ARQUIVO
		'09'																	, ; //X3_ORDEM
		'G6B_CODNAT'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Nat. Financ.'															, ; //X3_TITULO
		'Modal. Finan'															, ; //X3_TITSPA
		'Fin. Class'															, ; //X3_TITENG
		'Cód. Natureza Financeira'												, ; //X3_DESCRIC
		'Cód. Modalidad Financiera'												, ; //X3_DESCSPA
		'Financial Class Code'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Vazio() .OR. ExistCpo("SED",FwFldGet("G6B_CODNAT"))'					, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'SED'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6B'																	, ; //X3_ARQUIVO
		'10'																	, ; //X3_ORDEM
		'G6B_DSCNAT'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		30																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Desc. Natur.'															, ; //X3_TITULO
		'Desc. Modali'															, ; //X3_TITSPA
		'ClassDescrip'															, ; //X3_TITENG
		'Descr. Natureza Financ.'												, ; //X3_DESCRIC
		'Descr. Modalidad Financ.'												, ; //X3_DESCSPA
		'Financial Class Descriptn'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IIF(!INCLUI, Posicione("SED",1,xFilial("SED")+G6B->G6B_CODNAT,"ED_DESCRIC"),"")', ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'V'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		'Posicione("SED",1,xFilial("SED")+G6B->G6B_CODNAT,"ED_DESCRIC")'		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6B'																	, ; //X3_ARQUIVO
		'11'																	, ; //X3_ORDEM
		'G6B_ALQIMP'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Aliq. Imp.'															, ; //X3_TITULO
		'Alic. Imp.'															, ; //X3_TITSPA
		'Tax Rate'																, ; //X3_TITENG
		'Alíquota Imposto'														, ; //X3_DESCRIC
		'Alícuota Impuesto'														, ; //X3_DESCSPA
		'Tax Rate'																, ; //X3_DESCENG
		'@E 999.99'																, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	//G6L - Apuracao de Receita Clientes
	aAdd( aSX3, { ;
		'G6L'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G6L_FILIAL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Filial'																, ; //X3_TITULO
		'Sucursal'																, ; //X3_TITSPA
		'Branch'																, ; //X3_TITENG
		'Filial do sistema'														, ; //X3_DESCRIC
		'Sucursal del sistema'													, ; //X3_DESCSPA
		'System Branch'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6L'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G6L_CODAPU'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		21																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Código'																, ; //X3_TITULO
		'Código'																, ; //X3_TITSPA
		'Code'																	, ; //X3_TITENG
		'Código da Apuração'													, ; //X3_DESCRIC
		'Código de cálculo'														, ; //X3_DESCSPA
		'Calculation Code'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		"IIF(INCLUI,GETSXENUM('G6L','G6L_CODAPU'),GL6->G6L_CODAPU)"				, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6L'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G6L_FORNEC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Fornecedor'															, ; //X3_TITULO
		'Proveedor'																, ; //X3_TITSPA
		'Supplier'																, ; //X3_TITENG
		'Código do Fornecedor'													, ; //X3_DESCRIC
		'Código del proveedor'													, ; //X3_DESCSPA
		'Supplier Code'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(150) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		'001'																	, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6L'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G6L_LJFORN'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Loja'																	, ; //X3_TITULO
		'Tienda'																, ; //X3_TITSPA
		'Store'																	, ; //X3_TITENG
		'Loja do Fornecedor'													, ; //X3_DESCRIC
		'Tienda del proveedor'													, ; //X3_DESCSPA
		'Supplier Store'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(150) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		'002'																	, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6L'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'G6L_NOMFOR'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Nome Fornec.'															, ; //X3_TITULO
		'Nomb Proveed'															, ; //X3_TITSPA
		'Supp Name'																, ; //X3_TITENG
		'Nome do Fornecedor'													, ; //X3_DESCRIC
		'Nombre del proveedor'													, ; //X3_DESCSPA
		'Supplier Name'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'Iif(!Inclui,POSICIONE("SA2", 1, XFILIAL("SA2")+G6L->G6L_FORNEC+G6L->G6L_LJFORN, "A2_NOME"), "" )', ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(150) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'V'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		'POSICIONE("SA2", 1, XFILIAL("SA2")+G6L->G6L_FORNEC+G6L->G6L_LJFORN, "A2_NOME")', ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6L'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'G6L_CLIENT'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cliente'																, ; //X3_TITULO
		'Cliente'																, ; //X3_TITSPA
		'Customer'																, ; //X3_TITENG
		'Código do Cliente'														, ; //X3_DESCRIC
		'Código del Cliente'													, ; //X3_DESCSPA
		'Customer Code'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		'001'																	, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6L'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'G6L_LOJA'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Loja'																	, ; //X3_TITULO
		'Tienda'																, ; //X3_TITSPA
		'Store'																	, ; //X3_TITENG
		'Loja do cliente'														, ; //X3_DESCRIC
		'Tienda del cliente'													, ; //X3_DESCSPA
		'Customer Store'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		'002'																	, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6L'																	, ; //X3_ARQUIVO
		'08'																	, ; //X3_ORDEM
		'G6L_NOME'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Nome'																	, ; //X3_TITULO
		'Nombre'																, ; //X3_TITSPA
		'Name'																	, ; //X3_TITENG
		'Nome do cliente'														, ; //X3_DESCRIC
		'Nombre del cliente'													, ; //X3_DESCSPA
		'Customer Name'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'POSICIONE("SA1", 1, XFILIAL("SA1")+G6L->G6L_CLIENT+G6L->G6L_LOJA, "A1_NOME")', ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(150) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'V'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		'POSICIONE("SA1", 1, XFILIAL("SA1")+G6L->G6L_CLIENT+G6L->G6L_LOJA, "A1_NOME")', ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6L'																	, ; //X3_ARQUIVO
		'09'																	, ; //X3_ORDEM
		'G6L_DTGERA'															, ; //X3_CAMPO
		'D'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Dt Apuração'															, ; //X3_TITULO
		'Fch.Cálculo'															, ; //X3_TITSPA
		'Calc Dt'																, ; //X3_TITENG
		'Data de geração apuração'												, ; //X3_DESCRIC
		'Fch. Generación Cálc.'													, ; //X3_DESCSPA
		'Calculation Generation Dt'												, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6L'																	, ; //X3_ARQUIVO
		'10'																	, ; //X3_ORDEM
		'G6L_DTINI'																, ; //X3_CAMPO
		'D'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Data Início'															, ; //X3_TITULO
		'Fch. Inicial'															, ; //X3_TITSPA
		'Start Date'															, ; //X3_TITENG
		'Data Início da Apuração'												, ; //X3_DESCRIC
		'Fecha inicial de cálculo'												, ; //X3_DESCSPA
		'Calculation Start Date'												, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6L'																	, ; //X3_ARQUIVO
		'11'																	, ; //X3_ORDEM
		'G6L_DTFIM'																, ; //X3_CAMPO
		'D'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Data Fim'																, ; //X3_TITULO
		'Fecha Fin'																, ; //X3_TITSPA
		'End Date'																, ; //X3_TITENG
		'Data Fim da Apuração'													, ; //X3_DESCRIC
		'Fecha fin de cálculo'													, ; //X3_DESCSPA
		'Calculation End Date'													, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6L'																	, ; //X3_ARQUIVO
		'12'																	, ; //X3_ORDEM
		'G6L_STATUS'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Status'																, ; //X3_TITULO
		'Estatus'																, ; //X3_TITSPA
		'Status'																, ; //X3_TITENG
		'Status da apuração'													, ; //X3_DESCRIC
		'Estatus de cálculo'													, ; //X3_DESCSPA
		'Calculation Status'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Pertence("12")'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		'1=Em aberto;2=Liberado'												, ; //X3_CBOX
		'1=Pendiente;2=Liberado'												, ; //X3_CBOXSPA
		'1=Pending;2=Release'													, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6L'																	, ; //X3_ARQUIVO
		'13'																	, ; //X3_ORDEM
		'G6L_MOEDA'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Moeda'																	, ; //X3_TITULO
		'Moneda'																, ; //X3_TITSPA
		'Currency'																, ; //X3_TITENG
		'Moeda da Apuração'														, ; //X3_DESCRIC
		'Moneda de cálculo'														, ; //X3_DESCSPA
		'Calculation Currency'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6L'																	, ; //X3_ARQUIVO
		'14'																	, ; //X3_ORDEM
		'G6L_TOTACD'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Total Acordo'															, ; //X3_TITULO
		'Ttal Acuerdo'															, ; //X3_TITSPA
		'Agreem Total'															, ; //X3_TITENG
		'Total da apuração de acor'												, ; //X3_DESCRIC
		'Total cálculo de acuerdo'												, ; //X3_DESCSPA
		'Agreem Calculation Total'												, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6L'																	, ; //X3_ARQUIVO
		'15'																	, ; //X3_ORDEM
		'G6L_TOTPRD'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Total Venda'															, ; //X3_TITULO
		'Total Venta'															, ; //X3_TITSPA
		'Sales Total'															, ; //X3_TITENG
		'Total apuração de venda'												, ; //X3_DESCRIC
		'Total cálculo de venta'												, ; //X3_DESCSPA
		'Sales calculation total'												, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6L'																	, ; //X3_ARQUIVO
		'16'																	, ; //X3_ORDEM
		'G6L_TOTAL'																, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Total'																	, ; //X3_TITULO
		'Total'																	, ; //X3_TITSPA
		'Total'																	, ; //X3_TITENG
		'Total da apuração'														, ; //X3_DESCRIC
		'Total del cálculo'														, ; //X3_DESCSPA
		'Calculation Total'														, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6L'																	, ; //X3_ARQUIVO
		'17'																	, ; //X3_ORDEM
		'G6L_TPAPUR'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo Apur.'															, ; //X3_TITULO
		'Tipo cálculo'															, ; //X3_TITSPA
		'Calc Type'																, ; //X3_TITENG
		'Tipo de apuração'														, ; //X3_DESCRIC
		'Tipo de cálculo'														, ; //X3_DESCSPA
		'Calculation Type'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		'Pertence("123")'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		'1=Cliente;2=Meta;3=Fornecedor'											, ; //X3_CBOX
		'1=Cliente;2=Meta;3=Proveedor'											, ; //X3_CBOXSPA
		'1=Customer;2=Goal;3=Supplier'											, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6L'																	, ; //X3_ARQUIVO
		'18'																	, ; //X3_ORDEM
		'G6L_GRPPRO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		4																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Grp. Produto'															, ; //X3_TITULO
		'Grp. Product'															, ; //X3_TITSPA
		'Prod Grp'																, ; //X3_TITENG
		'Grupo de produto'														, ; //X3_DESCRIC
		'Grupo de producto'														, ; //X3_DESCSPA
		'Product Group'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6L'																	, ; //X3_ARQUIVO
		'19'																	, ; //X3_ORDEM
		'G6L_DEMONS'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Dem.Cobrança'															, ; //X3_TITULO
		'Comp.Cobranz'															, ; //X3_TITSPA
		'Collec. Stat'															, ; //X3_TITENG
		'Demosntrativo de Cobrança'												, ; //X3_DESCRIC
		'Comprobante de cobranza'												, ; //X3_DESCSPA
		'Collection Statement'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Pertence("12")'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'"2"'																	, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		'1=Sim;2=Nao'															, ; //X3_CBOX
		'1=Sí;2=No'																, ; //X3_CBOXSPA
		'1=Yes;2=No'															, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6L'																	, ; //X3_ARQUIVO
		'20'																	, ; //X3_ORDEM
		'G6L_DEMENV'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'E-mail Envia'															, ; //X3_TITULO
		'E-mail envía'															, ; //X3_TITSPA
		'Send E-mail'															, ; //X3_TITENG
		'E-mail enviado?'														, ; //X3_DESCRIC
		'¿E-mail enviado?'														, ; //X3_DESCSPA
		'E-mail sent?'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Vazio() .or. Pertence("123")'											, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		'1=Enviado;2=Não enviado (não aceita envio);3=Não enviado (e-mail não cadastrado)', ; //X3_CBOX
		'1=Enviado;2=No enviado (no acepta envío);3=No enviado (e-mail no registrado)', ; //X3_CBOXSPA
		'1=Sent;2=Not sent (does not accept sending);3=Not sent (e-mail not registered)', ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6L'																	, ; //X3_ARQUIVO
		'21'																	, ; //X3_ORDEM
		'G6L_EMAILD'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		150																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Remetente'																, ; //X3_TITULO
		'Remitente'																, ; //X3_TITSPA
		'Sender'																, ; //X3_TITENG
		'Email do Remetente'													, ; //X3_DESCRIC
		'Email del remitente'													, ; //X3_DESCSPA
		'Sender E-mail'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6L'																	, ; //X3_ARQUIVO
		'22'																	, ; //X3_ORDEM
		'G6L_EMAILP'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		150																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Destinatário'															, ; //X3_TITULO
		'Destinatario'															, ; //X3_TITSPA
		'Recipient'																, ; //X3_TITENG
		'Email do Destinatário'													, ; //X3_DESCRIC
		'Email del destinatario'												, ; //X3_DESCSPA
		'Recipient E-mail'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6L'																	, ; //X3_ARQUIVO
		'23'																	, ; //X3_ORDEM
		'G6L_LA'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Ident.L.A.'															, ; //X3_TITULO
		'Ident.R.A.'															, ; //X3_TITSPA
		'A.E ident.'															, ; //X3_TITENG
		'Ident. Lanc. Automatico'												, ; //X3_DESCRIC
		'Ident. Reg. Automático'												, ; //X3_DESCSPA
		'Automatic Entry Ident.'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6L'																	, ; //X3_ARQUIVO
		'24'																	, ; //X3_ORDEM
		'G6L_DSCMOE'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		30																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Desc. Moeda'															, ; //X3_TITULO
		'Desc. Moneda'															, ; //X3_TITSPA
		'Curr Desc'																, ; //X3_TITENG
		'Descricao da Moeda'													, ; //X3_DESCRIC
		'Descripción de la moneda'												, ; //X3_DESCSPA
		'Currency Description'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IIF(!INCLUI,POSICIONE("G5T",1,XFILIAL("G5T")+G6L->G6L_MOEDA, "G5T_DESCR"),"")', ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(214) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'V'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		'POSICIONE("G5T",1,XFILIAL("G5T")+G6L->G6L_MOEDA, "G5T_DESCR")'			, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6L'																	, ; //X3_ARQUIVO
		'25'																	, ; //X3_ORDEM
		'G6L_DSCGRP'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		30																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Desc. Grupo'															, ; //X3_TITULO
		'Desc. Grupo'															, ; //X3_TITSPA
		'Group Desc'															, ; //X3_TITENG
		'Descricao Grupo Produtos'												, ; //X3_DESCRIC
		'Descripc Grupo Productos'												, ; //X3_DESCSPA
		'Product Group Description'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IIF(!INCLUI,POSICIONE("SBM",1,XFILIAL("SBM")+G6L->G6L_GRPPRO,"BM_DESC"),"")', ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(214) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'V'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		'Posicione("SBM",1,xFilial("SBM")+G6L->G6L_GRPPRO,"BM_DESC")'			, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6L'																	, ; //X3_ARQUIVO
		'26'																	, ; //X3_ORDEM
		'G6L_DESTIN'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Destino'																, ; //X3_TITULO
		'Destino'																, ; //X3_TITSPA
		'Target'																, ; //X3_TITENG
		'Destino da Apuração'													, ; //X3_DESCRIC
		'Destino del cálculo'													, ; //X3_DESCSPA
		'Calculation target'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(198) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		'1=Nacional;2=Internacional;3=Ambos'									, ; //X3_CBOX
		'1=Nacional;2=Internacional;3=Ambos'									, ; //X3_CBOXSPA
		'1=National;2=International;3=Both'										, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	//G6M - Apuracao Cliente - Tipo Acordo
	aAdd( aSX3, { ;
		'G6M'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G6M_FILIAL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Filial'																, ; //X3_TITULO
		'Sucursal'																, ; //X3_TITSPA
		'Branch'																, ; //X3_TITENG
		'Filial do sistema'														, ; //X3_DESCRIC
		'Sucursal del sistema'													, ; //X3_DESCSPA
		'System Branch'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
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
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6M'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G6M_CODAPU'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		21																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Código'																, ; //X3_TITULO
		'Código'																, ; //X3_TITSPA
		'Code'																	, ; //X3_TITENG
		'Código da Apuração'													, ; //X3_DESCRIC
		'Código de cálculo'														, ; //X3_DESCSPA
		'Calculation Code'														, ; //X3_DESCENG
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
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6M'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G6M_SEGNEG'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Seg. Negócio'															, ; //X3_TITULO
		'Seg. Negocio'															, ; //X3_TITSPA
		'Busin Insur'															, ; //X3_TITENG
		'Segmento de negócio'													, ; //X3_DESCRIC
		'Segmento de negocio'													, ; //X3_DESCSPA
		'Business Segment'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Pertence("123")'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		'1=Corporativo;2=Eventos;3=Lazer'										, ; //X3_CBOX
		'1=Corporativo;2=Eventos;3=Ocio'										, ; //X3_CBOXSPA
		'1=Corporative;2=Events;3=Leisure'										, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6M'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G6M_TIPOAC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		3																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo Acordo'															, ; //X3_TITULO
		'Tipo Acuerdo'															, ; //X3_TITSPA
		'Agreem Tp'																, ; //X3_TITENG
		'Código do Tipo do Acordo'												, ; //X3_DESCRIC
		'Código de Tipo de Acuerdo'												, ; //X3_DESCSPA
		'Agreement Type Code'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6M'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'G6M_TPDESC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		30																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo Acordo'															, ; //X3_TITULO
		'Tipo acuerdo'															, ; //X3_TITSPA
		'Agreem Type'															, ; //X3_TITENG
		'Descr.Tipo do Acordo'													, ; //X3_DESCRIC
		'Descr.Tipo de Acuerdo'													, ; //X3_DESCSPA
		'Agreement Type Descriptio'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'POSICIONE( "G8B", 1, XFILIAL("G8B") + G6M->G6M_TIPOAC, "G8B_DESCRI" )'		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'V'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6M'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'G6M_VLACD'																, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Valor Apu.'															, ; //X3_TITULO
		'Valor Calc.'															, ; //X3_TITSPA
		'Calc Value'															, ; //X3_TITENG
		'Valor apurado do Acordo'												, ; //X3_DESCRIC
		'Valor calculado acuerdo'												, ; //X3_DESCSPA
		'Agreement Calc Value'													, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6M'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'G6M_PERDES'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'% Desconto'															, ; //X3_TITULO
		'% Descuento'															, ; //X3_TITSPA
		'% Discount'															, ; //X3_TITENG
		'Percentual de desconto'												, ; //X3_DESCRIC
		'Porcentaje de descuento'												, ; //X3_DESCSPA
		'Discount Percentage'													, ; //X3_DESCENG
		'@E 999.99'																, ; //X3_PICTURE
		'Positivo() .And. FwFldGet("G6M_PERDES") <= 100'						, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6M'																	, ; //X3_ARQUIVO
		'08'																	, ; //X3_ORDEM
		'G6M_VLDESC'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vlr. Descont'															, ; //X3_TITULO
		'Vlr. Descuen'															, ; //X3_TITSPA
		'Disc Value'															, ; //X3_TITENG
		'Valor desconto do acordo'												, ; //X3_DESCRIC
		'Valor descuento acuerdo'												, ; //X3_DESCSPA
		'Agreement Discount Value'												, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6M'																	, ; //X3_ARQUIVO
		'09'																	, ; //X3_ORDEM
		'G6M_PERCTX'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'% Tx. Adic.'															, ; //X3_TITULO
		'% Ts. Adic.'															, ; //X3_TITSPA
		'% Add Rate'															, ; //X3_TITENG
		'Percentual taxa adicional'												, ; //X3_DESCRIC
		'Porcentaje tasa adicional'												, ; //X3_DESCSPA
		'Additional Rate Percentag'												, ; //X3_DESCENG
		'@E 999.99'																, ; //X3_PICTURE
		'Positivo() .And. FwFldGet("G6M_PERCTX") <= 100'						, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6M'																	, ; //X3_ARQUIVO
		'10'																	, ; //X3_ORDEM
		'G6M_VLTXAD'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vlr. Tx. Ad.'															, ; //X3_TITULO
		'Vlr. Ts. Ad'															, ; //X3_TITSPA
		'Ad Rate Vl'															, ; //X3_TITENG
		'Valor da taxa adicional'												, ; //X3_DESCRIC
		'Valor de tasa adicional'												, ; //X3_DESCSPA
		'Additional Rate Value'													, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6M'																	, ; //X3_ARQUIVO
		'11'																	, ; //X3_ORDEM
		'G6M_TOTAL'																, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Total Liq.'															, ; //X3_TITULO
		'Total neto'															, ; //X3_TITSPA
		'Net Total'																, ; //X3_TITENG
		'Acordo Total liquido Tipo'												, ; //X3_DESCRIC
		'Acuerdo Total neto Tipo'												, ; //X3_DESCSPA
		'Type net Total agreement'												, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6M'																	, ; //X3_ARQUIVO
		'12'																	, ; //X3_ORDEM
		'G6M_RATPAD'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Rateio Pad.'															, ; //X3_TITULO
		'Prorrat estd'															, ; //X3_TITSPA
		'Stand Apport'															, ; //X3_TITENG
		'Rateio Padrão'															, ; //X3_DESCRIC
		'Prorrateo estándar'													, ; //X3_DESCSPA
		'Standard Apportion'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6M'																	, ; //X3_ARQUIVO
		'13'																	, ; //X3_ORDEM
		'G6M_NUMFAT'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Núm. Fatura'															, ; //X3_TITULO
		'Nº Factura'															, ; //X3_TITSPA
		'Invoice no.'															, ; //X3_TITENG
		'Número da Fatura'														, ; //X3_DESCRIC
		'Número de la factura'													, ; //X3_DESCSPA
		'Invoice Number'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(150) + Chr(128)														, ; //X3_RESERV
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
		'Tur043When()'															, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6M'																	, ; //X3_ARQUIVO
		'14'																	, ; //X3_ORDEM
		'G6M_MSGOBS'															, ; //X3_CAMPO
		'M'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Observação'															, ; //X3_TITULO
		'Observación'															, ; //X3_TITSPA
		'Note'																	, ; //X3_TITENG
		'Observação da Fatura'													, ; //X3_DESCRIC
		'Observación de la factura'												, ; //X3_DESCSPA
		'Invoice Note'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6M'																	, ; //X3_ARQUIVO
		'15'																	, ; //X3_ORDEM
		'G6M_NATURE'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Natureza'																, ; //X3_TITULO
		'Modalidad'																, ; //X3_TITSPA
		'Class'																	, ; //X3_TITENG
		'Natureza'																, ; //X3_DESCRIC
		'Modalidad'																, ; //X3_DESCSPA
		'Class'																	, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		'TurVldNat()'															, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'SED'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(214) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6M'																	, ; //X3_ARQUIVO
		'16'																	, ; //X3_ORDEM
		'G6M_FILREF'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Filial Ref.'															, ; //X3_TITULO
		'Suc. Ref.'																, ; //X3_TITSPA
		'Ref Branch'															, ; //X3_TITENG
		'Filial de Referencia'													, ; //X3_DESCRIC
		'Sucursal de eeferencia'												, ; //X3_DESCSPA
		'Reference Branch'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(214) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6M'																	, ; //X3_ARQUIVO
		'17'																	, ; //X3_ORDEM
		'G6M_DSCNAT'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		30																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Desc. Natur.'															, ; //X3_TITULO
		'Desc. Modal.'															, ; //X3_TITSPA
		'Nat Desc'																, ; //X3_TITENG
		'Descrição da Natureza'													, ; //X3_DESCRIC
		'Descripción de la modalid'												, ; //X3_DESCSPA
		'Nature Description'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IIf(!INCLUI,Posicione("SED",1,XFilial("SED")+G6M->G6M_NATURE,"ED_DESCRIC"),"")', ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(214) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'V'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6M'																	, ; //X3_ARQUIVO
		'18'																	, ; //X3_ORDEM
		'G6M_FATMET'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		9																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Fatura Meta'															, ; //X3_TITULO
		'Factura meta'															, ; //X3_TITSPA
		'Goal Invoice'															, ; //X3_TITENG
		'Nro Fatura de Meta'													, ; //X3_DESCRIC
		'Nº factura de meta'													, ; //X3_DESCSPA
		'Goal Invoice No'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(214) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6M'																	, ; //X3_ARQUIVO
		'19'																	, ; //X3_ORDEM
		'G6M_ITFAT'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Item Fatura'															, ; //X3_TITULO
		'Ítem factura'															, ; //X3_TITSPA
		'Invoice Item'															, ; //X3_TITENG
		'Item da Fatura'														, ; //X3_DESCRIC
		'Ítem de factura'														, ; //X3_DESCSPA
		'Invoice Item'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(214) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6M'																	, ; //X3_ARQUIVO
		'20'																	, ; //X3_ORDEM
		'G6M_FILCON'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Filial Conci'															, ; //X3_TITULO
		'Sucur Conc'															, ; //X3_TITSPA
		'Concil Branc'															, ; //X3_TITENG
		'Filial da Conciliacao'													, ; //X3_DESCRIC
		'Sucursal de conciliación'												, ; //X3_DESCSPA
		'Conciliation Branch'													, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(214) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6M'																	, ; //X3_ARQUIVO
		'21'																	, ; //X3_ORDEM
		'G6M_CONCIL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Conciliacao'															, ; //X3_TITULO
		'Conciliac.'															, ; //X3_TITSPA
		'Conciliation'															, ; //X3_TITENG
		'Numero da Conciliacao'													, ; //X3_DESCRIC
		'Número de conciliación'												, ; //X3_DESCSPA
		'Conciliation Number'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(214) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	//G6N - Itens de Apuracao - Gerencial
	aAdd( aSX3, { ;
		'G6N'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G6N_FILIAL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Filial'																, ; //X3_TITULO
		'Sucursal'																, ; //X3_TITSPA
		'Branch'																, ; //X3_TITENG
		'Filial do sistema'														, ; //X3_DESCRIC
		'Sucursal del sistema'													, ; //X3_DESCSPA
		'System Branch'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6N'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G6N_OK'																, ; //X3_CAMPO
		'L'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Marca'																	, ; //X3_TITULO
		'Marca'																	, ; //X3_TITSPA
		'Mark'																	, ; //X3_TITENG
		'Marca/Desmarca'														, ; //X3_DESCRIC
		'Marca/Desmarca'														, ; //X3_DESCSPA
		'Mark/Unmark'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6N'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G6N_CODAPU'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		21																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Código'																, ; //X3_TITULO
		'Código'																, ; //X3_TITSPA
		'Code'																	, ; //X3_TITENG
		'Código da Apuração'													, ; //X3_DESCRIC
		'Código del cálculo'													, ; //X3_DESCSPA
		'Calculation Code'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6N'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G6N_SEGNEG'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Seg. Negócio'															, ; //X3_TITULO
		'Seg. Negocio'															, ; //X3_TITSPA
		'Bus Ins'																, ; //X3_TITENG
		'Segmento de negócio'													, ; //X3_DESCRIC
		'Segmento de negocio'													, ; //X3_DESCSPA
		'Business Segment'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6N'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'G6N_TIPOAC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		3																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo Acordo'															, ; //X3_TITULO
		'Tipo Acuerdo'															, ; //X3_TITSPA
		'Agreem Tp'																, ; //X3_TITENG
		'Código da Tipo do Acordo'												, ; //X3_DESCRIC
		'Código Tipo de Acuerdo'												, ; //X3_DESCSPA
		'Agreement Type Code'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6N'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'G6N_CODACD'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cod. Acordo'															, ; //X3_TITULO
		'Cód. Acuerdo'															, ; //X3_TITSPA
		'Agreem Code'															, ; //X3_TITENG
		'Código do Acordo do Clien'												, ; //X3_DESCRIC
		'Código de Acuerdo Cliente'												, ; //X3_DESCSPA
		'Customer Agreem Code'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6N'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'G6N_ITEM'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Item'																	, ; //X3_TITULO
		'Ítem'																	, ; //X3_TITSPA
		'Item'																	, ; //X3_TITENG
		'Item do acordo apurado'												, ; //X3_DESCRIC
		'Ítem de acuerdo calculado'												, ; //X3_DESCSPA
		'Calculated Agreement Item'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6N'																	, ; //X3_ARQUIVO
		'08'																	, ; //X3_ORDEM
		'G6N_REGVEN'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Reg. Venda'															, ; //X3_TITULO
		'Reg. Venta'															, ; //X3_TITSPA
		'Sales Rec'																, ; //X3_TITENG
		'Codigo do Registro de Ven'												, ; //X3_DESCRIC
		'Código de Registro Venta'												, ; //X3_DESCSPA
		'Sales Record Code'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6N'																	, ; //X3_ARQUIVO
		'09'																	, ; //X3_ORDEM
		'G6N_ITVEND'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		4																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Item Venda'															, ; //X3_TITULO
		'Ítem venta'															, ; //X3_TITSPA
		'Sales Item'															, ; //X3_TITENG
		'Codigo do Item de Venda'												, ; //X3_DESCRIC
		'Código del ítem de venta'												, ; //X3_DESCSPA
		'Sales Item Code'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6N'																	, ; //X3_ARQUIVO
		'10'																	, ; //X3_ORDEM
		'G6N_SEQIV'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Seq. IV'																, ; //X3_TITULO
		'Sec. IV'																, ; //X3_TITSPA
		'Sales It Seq'															, ; //X3_TITENG
		'Sequencia Item de Venda'												, ; //X3_DESCRIC
		'Secuencia ítem de venta'												, ; //X3_DESCSPA
		'Sales Item Sequence'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6N'																	, ; //X3_ARQUIVO
		'11'																	, ; //X3_ORDEM
		'G6N_OPERAC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Operação'																, ; //X3_TITULO
		'Operación'																, ; //X3_TITSPA
		'Operation'																, ; //X3_TITENG
		'Tipo de Operação do Item'												, ; //X3_DESCRIC
		'Tipo operación ítem'													, ; //X3_DESCSPA
		'Item Operation Type'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		'1=Emissão;2=Reembolso;3=Reemissão;4=Venda Serviços Próprios;5=Reg. Alteração;6=Cancelamento', ; //X3_CBOX
		'1=Emisión;2=Reembolso;3=Reemisión;4=Venta Servicios propios;5=Reg. Modificación;6=Anulación', ; //X3_CBOXSPA
		'1=Issue;2=Reimbursement;3=Re-issue;4=Own products sales;5=Change Rec;6=Cancelation', ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6N'																	, ; //X3_ARQUIVO
		'12'																	, ; //X3_ORDEM
		'G6N_TPDOC'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo Doc'																, ; //X3_TITULO
		'Tipo Doc'																, ; //X3_TITSPA
		'Doc Tp'																, ; //X3_TITENG
		'Tipo Documento'														, ; //X3_DESCRIC
		'Tipo documento'														, ; //X3_DESCSPA
		'Document Type'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		'1=Voucher;2=Bilhete;3=Localizador;4=Doc Adicional;5=ADM;6=ACM;7=EMD;8=MCO'	, ; //X3_CBOX
		'1=Voucher;2=Boleto;3=Localizador;4=Doc Adicional;5=ADM;6=ACM;7=EMD;8=MCO'	, ; //X3_CBOXSPA
		'1=Voucher;2=Ticket;3=Localizer;4=Add Doc;5=ADM;6=ACM;7=EMD;8=MCO'		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6N'																	, ; //X3_ARQUIVO
		'13'																	, ; //X3_ORDEM
		'G6N_DOCFOR'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		25																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Documento'																, ; //X3_TITULO
		'Documento'																, ; //X3_TITSPA
		'Document'																, ; //X3_TITENG
		'Documento do Fornecedor'												, ; //X3_DESCRIC
		'Documento del proveedor'												, ; //X3_DESCSPA
		'Supplier Document'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6N'																	, ; //X3_ARQUIVO
		'14'																	, ; //X3_ORDEM
		'G6N_DSCFOR'															, ; //X3_CAMPO
		'M'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Nome Forn.'															, ; //X3_TITULO
		'Nomb Proveed'															, ; //X3_TITSPA
		'Supp Name'																, ; //X3_TITENG
		'Nome do Fornecedor'													, ; //X3_DESCRIC
		'Nombre del proveedor'													, ; //X3_DESCSPA
		'Supplier Name'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(150) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6N'																	, ; //X3_ARQUIVO
		'15'																	, ; //X3_ORDEM
		'G6N_GRPROD'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Grp Produto'															, ; //X3_TITULO
		'Grp Producto'															, ; //X3_TITSPA
		'Prod Grp'																, ; //X3_TITENG
		'Grupo de Produto'														, ; //X3_DESCRIC
		'Grupo de producto'														, ; //X3_DESCSPA
		'Product Group'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6N'																	, ; //X3_ARQUIVO
		'16'																	, ; //X3_ORDEM
		'G6N_DESGRP'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Desc Grupo'															, ; //X3_TITULO
		'Desc Grupo'															, ; //X3_TITSPA
		'Group Desc'															, ; //X3_TITENG
		'Descrição do Grupo de Pro'												, ; //X3_DESCRIC
		'Descripción del Grupo Pro'												, ; //X3_DESCSPA
		'Production Group Descript'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'V'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6N'																	, ; //X3_ARQUIVO
		'17'																	, ; //X3_ORDEM
		'G6N_EMISSA'															, ; //X3_CAMPO
		'D'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Emissão'																, ; //X3_TITULO
		'Emisión'																, ; //X3_TITSPA
		'Issue'																	, ; //X3_TITENG
		'Data Emissão do Documento'												, ; //X3_DESCRIC
		'Fecha emisión documento'												, ; //X3_DESCSPA
		'Document Issue Date'													, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6N'																	, ; //X3_ARQUIVO
		'18'																	, ; //X3_ORDEM
		'G6N_DTINCL'															, ; //X3_CAMPO
		'D'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Dt Inclusão'															, ; //X3_TITULO
		'Fc Inclusión'															, ; //X3_TITSPA
		'Add Dt'																, ; //X3_TITENG
		'Data de inclusão do Doc.'												, ; //X3_DESCRIC
		'Fecha de inclusión Docum'												, ; //X3_DESCSPA
		'Document Addition Date'												, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6N'																	, ; //X3_ARQUIVO
		'19'																	, ; //X3_ORDEM
		'G6N_VALOR'																, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Valor'																	, ; //X3_TITULO
		'Valor'																	, ; //X3_TITSPA
		'Value'																	, ; //X3_TITENG
		'Vlr. do acordo aplicado'												, ; //X3_DESCRIC
		'Val. del Acuerdo aplicado'												, ; //X3_DESCSPA
		'Application Agreement Vl'												, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6N'																	, ; //X3_ARQUIVO
		'20'																	, ; //X3_ORDEM
		'G6N_VALMAX'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Tarifa Cheia'															, ; //X3_TITULO
		'Tarifa Compl'															, ; //X3_TITSPA
		'Full Task'																, ; //X3_TITENG
		'Valor da tarifa cheia'													, ; //X3_DESCRIC
		'Valor de tarifa completa'												, ; //X3_DESCSPA
		'Full Task Value'														, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6N'																	, ; //X3_ARQUIVO
		'21'																	, ; //X3_ORDEM
		'G6N_FILREF'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Filial Ref.'															, ; //X3_TITULO
		'Suc. Ref.'																, ; //X3_TITSPA
		'Ref Branch'															, ; //X3_TITENG
		'Filial de Referencia'													, ; //X3_DESCRIC
		'Sucursal de referencia'												, ; //X3_DESCSPA
		'Reference Branch'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(214) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6N'																	, ; //X3_ARQUIVO
		'22'																	, ; //X3_ORDEM
		'G6N_DSCACD'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		50																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Desc. Acordo'															, ; //X3_TITULO
		'Desc. Acuerd'															, ; //X3_TITSPA
		'Agreem Desc'															, ; //X3_TITENG
		'Descrição do Acordo'													, ; //X3_DESCRIC
		'Descripción del acuerdo'												, ; //X3_DESCSPA
		'Agreement Description'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IIf(!INCLUI,TA43NameAcd(G6N->G6N_CODACD,"C"),"")'						, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(214) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'V'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	//G6O - Apuracao Cliente - Resumo
	aAdd( aSX3, { ;
		'G6O'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G6O_FILIAL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Filial'																, ; //X3_TITULO
		'Sucursal'																, ; //X3_TITSPA
		'Branch'																, ; //X3_TITENG
		'Filial do sistema'														, ; //X3_DESCRIC
		'Sucursal del sistema'													, ; //X3_DESCSPA
		'System Branch'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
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
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6O'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G6O_CODAPU'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		21																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Código'																, ; //X3_TITULO
		'Código'																, ; //X3_TITSPA
		'Code'																	, ; //X3_TITENG
		'Código da Apuração'													, ; //X3_DESCRIC
		'Código del cálculo'													, ; //X3_DESCSPA
		'Calculation Code'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6O'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G6O_SEGNEG'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Seg. Negócio'															, ; //X3_TITULO
		'Seg. Negocio'															, ; //X3_TITSPA
		'Busin Segmen'															, ; //X3_TITENG
		'Segmento de negócio'													, ; //X3_DESCRIC
		'Segmento de negocio'													, ; //X3_DESCSPA
		'Business Segment'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6O'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G6O_TIPOAC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		3																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo Acordo'															, ; //X3_TITULO
		'Tipo Acuerdo'															, ; //X3_TITSPA
		'Agreem Type'															, ; //X3_TITENG
		'Código da Tipo do Acordo'												, ; //X3_DESCRIC
		'Código de Tipo de Acuerdo'												, ; //X3_DESCSPA
		'Agreement Type Code'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6O'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'G6O_CODACD'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód. Acordo'															, ; //X3_TITULO
		'Cód. Acuerdo'															, ; //X3_TITSPA
		'Agreem Code'															, ; //X3_TITENG
		'Código do Acordo do Clien'												, ; //X3_DESCRIC
		'Código de Acuerdo Cliente'												, ; //X3_DESCSPA
		'Customer Agreement Code'												, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'G5V'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6O'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'G6O_CODREV'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód. Revisão'															, ; //X3_TITULO
		'Cód Revisión'															, ; //X3_TITSPA
		'Review Code'															, ; //X3_TITENG
		'Código da Revisão'														, ; //X3_DESCRIC
		'Código de Revisión'													, ; //X3_DESCSPA
		'Review Code'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6O'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'G6O_DCACD'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		50																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Descrição'																, ; //X3_TITULO
		'Descripción'															, ; //X3_TITSPA
		'Description'															, ; //X3_TITENG
		'Descrição do Acordo'													, ; //X3_DESCRIC
		'Descripcion  Acuerdo'													, ; //X3_DESCSPA
		'Agreement Description'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'TA050InitPad()'														, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'V'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6O'																	, ; //X3_ARQUIVO
		'08'																	, ; //X3_ORDEM
		'G6O_BASAPU'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Base Apurac.'															, ; //X3_TITULO
		'Base cálculo'															, ; //X3_TITSPA
		'Calc Base'																, ; //X3_TITENG
		'Base Apuração'															, ; //X3_DESCRIC
		'Base cálculo'															, ; //X3_DESCSPA
		'Calculation Base'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Pertence("12345")'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		'1=Volume;2=Quantidade;3=Custo;4=O.S.;5=R.V.'							, ; //X3_CBOX
		'1=Volumen;2=Cantidad;3=Costo;4=O.S.;5=R.V.'							, ; //X3_CBOXSPA
		'1=Volume;2=Quantity;3=Cost;4=O.S.;5=R.V.'								, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6O'																	, ; //X3_ARQUIVO
		'09'																	, ; //X3_ORDEM
		'G6O_VLBASE'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vlr Base'																, ; //X3_TITULO
		'Val Base'																, ; //X3_TITSPA
		'Base Vl'																, ; //X3_TITENG
		'Valor Base'															, ; //X3_DESCRIC
		'Valor base'															, ; //X3_DESCSPA
		'Base Value'															, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6O'																	, ; //X3_ARQUIVO
		'10'																	, ; //X3_ORDEM
		'G6O_TIPOVL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo Valor'															, ; //X3_TITULO
		'Tipo valor'															, ; //X3_TITSPA
		'Vl Type'																, ; //X3_TITENG
		'Tipo do Valor'															, ; //X3_DESCRIC
		'Tipo del valor'														, ; //X3_DESCSPA
		'Value Type'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'PERTENCE("12")'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		'1=Porcentagem;2=Valor Fixo'											, ; //X3_CBOX
		'1=Porcentaje;2=Valor fijo'												, ; //X3_CBOXSPA
		'1=Percentage;2=Fixed Value'											, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6O'																	, ; //X3_ARQUIVO
		'11'																	, ; //X3_ORDEM
		'G6O_VALOR'																, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Valor Acordo'															, ; //X3_TITULO
		'Valor Acuerd'															, ; //X3_TITSPA
		'Agreem Vl'																, ; //X3_TITENG
		'Valor do acordo'														, ; //X3_DESCRIC
		'Valor del acuerdo'														, ; //X3_DESCSPA
		'Agreement Value'														, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6O'																	, ; //X3_ARQUIVO
		'12'																	, ; //X3_ORDEM
		'G6O_VAPLIC'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vlr Final'																, ; //X3_TITULO
		'Val Final'																, ; //X3_TITSPA
		'End Vl'																, ; //X3_TITENG
		'Valor Aplicado'														, ; //X3_DESCRIC
		'Valor aplicado'														, ; //X3_DESCSPA
		'Applied Value'															, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6O'																	, ; //X3_ARQUIVO
		'13'																	, ; //X3_ORDEM
		'G6O_STATUS'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Status'																, ; //X3_TITULO
		'Estatus'																, ; //X3_TITSPA
		'Status'																, ; //X3_TITENG
		'Status da aplicação do ac'												, ; //X3_DESCRIC
		'Estatus de aplicación ac'												, ; //X3_DESCSPA
		'Agreement Application Sta'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'PERTENCE("123")'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		'1=Ativo;2=Cancelado;3=Fora de vigência'								, ; //X3_CBOX
		'1=Activo;2=Anulado;3=Fuera de vigencia'								, ; //X3_CBOXSPA
		'1=Asset;2=Canceled;3=Out of Validity'									, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6O'																	, ; //X3_ARQUIVO
		'14'																	, ; //X3_ORDEM
		'G6O_TARMAX'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Tarifa Cheia'															, ; //X3_TITULO
		'Tarifa Compl'															, ; //X3_TITSPA
		'Full Rate'																, ; //X3_TITENG
		'Total da tarifa cheia'													, ; //X3_DESCRIC
		'Total de tarifa completa'												, ; //X3_DESCSPA
		'Full Rate Total'														, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6O'																	, ; //X3_ARQUIVO
		'15'																	, ; //X3_ORDEM
		'G6O_TARAPL'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Tarifa Aplic'															, ; //X3_TITULO
		'Tarifa Aplic'															, ; //X3_TITSPA
		'Appl Rate'																, ; //X3_TITENG
		'Total da tarifa aplicada'												, ; //X3_DESCRIC
		'Total de tarifa aplicada'												, ; //X3_DESCSPA
		'Applied Rate Total'													, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6O'																	, ; //X3_ARQUIVO
		'16'																	, ; //X3_ORDEM
		'G6O_TOTREE'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Valor Reemb.'															, ; //X3_TITULO
		'Valor Reemb.'															, ; //X3_TITSPA
		'Refund Value'															, ; //X3_TITENG
		'Valor total do reembolso'												, ; //X3_DESCRIC
		'Valor total de reembolso'												, ; //X3_DESCSPA
		'Total Refund Value'													, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6O'																	, ; //X3_ARQUIVO
		'17'																	, ; //X3_ORDEM
		'G6O_TOTMET'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vlr Atingir'															, ; //X3_TITULO
		'Vlr Alcanzar'															, ; //X3_TITSPA
		'Reach Value'															, ; //X3_TITENG
		'Valor a atingir para meta'												, ; //X3_DESCRIC
		'Valor alcanzar para meta'												, ; //X3_DESCSPA
		'Value to reach goal'													, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6O'																	, ; //X3_ARQUIVO
		'18'																	, ; //X3_ORDEM
		'G6O_TOTNEC'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Valor Necess'															, ; //X3_TITULO
		'Valor Neces'															, ; //X3_TITSPA
		'Needed Value'															, ; //X3_TITENG
		'Valor restante necessário'												, ; //X3_DESCRIC
		'Valor restante necesario'												, ; //X3_DESCSPA
		'Remaining Value Needed'												, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6O'																	, ; //X3_ARQUIVO
		'19'																	, ; //X3_ORDEM
		'G6O_PERNEC'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'% Necessário'															, ; //X3_TITULO
		'% Necesario'															, ; //X3_TITSPA
		'Needed %'																, ; //X3_TITENG
		'Percentual necessário par'												, ; //X3_DESCRIC
		'Porcentaje necesario para'												, ; //X3_DESCSPA
		'Percentage needed for'													, ; //X3_DESCENG
		'@E 999.99'																, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6O'																	, ; //X3_ARQUIVO
		'20'																	, ; //X3_ORDEM
		'G6O_FAIXA'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Faixa Des.'															, ; //X3_TITULO
		'Rango Des.'															, ; //X3_TITSPA
		'Des.Range'																, ; //X3_TITENG
		'Faixa desejada na apuraçã'												, ; //X3_DESCRIC
		'Rango deseado en cálculo'												, ; //X3_DESCSPA
		'Desired Calc Range'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6O'																	, ; //X3_ARQUIVO
		'21'																	, ; //X3_ORDEM
		'G6O_FXDE'																, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Faixa De'																, ; //X3_TITULO
		'De rango'																, ; //X3_TITSPA
		'Range From'															, ; //X3_TITENG
		'Valor Inicial da faixa at'												, ; //X3_DESCRIC
		'Valor Inicial rango actua'												, ; //X3_DESCSPA
		'Starting value of range'												, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6O'																	, ; //X3_ARQUIVO
		'22'																	, ; //X3_ORDEM
		'G6O_FXATE'																, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Faixa até'																, ; //X3_TITULO
		'A intervalo'															, ; //X3_TITSPA
		'Range to'																, ; //X3_TITENG
		'Valor final da faixa atua'												, ; //X3_DESCRIC
		'Val. Fin. Interv. Actual'												, ; //X3_DESCSPA
		'Ending value of range'													, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6O'																	, ; //X3_ARQUIVO
		'23'																	, ; //X3_ORDEM
		'G6O_FXVLR'																, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Valor Faixa'															, ; //X3_TITULO
		'Valor rango'															, ; //X3_TITSPA
		'Range Value'															, ; //X3_TITENG
		'Valor bônus faixa'														, ; //X3_DESCRIC
		'Valor bono rango'														, ; //X3_DESCSPA
		'Range Bonus Value'														, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6O'																	, ; //X3_ARQUIVO
		'24'																	, ; //X3_ORDEM
		'G6O_FXATU'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Faixa atual'															, ; //X3_TITULO
		'Rango actual'															, ; //X3_TITSPA
		'CurrentRange'															, ; //X3_TITENG
		'Faixa atual na apuração d'												, ; //X3_DESCRIC
		'Rango actual en cálculo d'												, ; //X3_DESCSPA
		'Current range in calc'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6O'																	, ; //X3_ARQUIVO
		'25'																	, ; //X3_ORDEM
		'G6O_PERCEN'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'% Acordo'																, ; //X3_TITULO
		'% Acuerdo'																, ; //X3_TITSPA
		'% Agreem'																, ; //X3_TITENG
		'% do Acordo'															, ; //X3_DESCRIC
		'% del acuerdo'															, ; //X3_DESCSPA
		'% Agreement'															, ; //X3_DESCENG
		'@E 999.99 %'															, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(198) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6O'																	, ; //X3_ARQUIVO
		'26'																	, ; //X3_ORDEM
		'G6O_FILREF'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Filial Ref.'															, ; //X3_TITULO
		'Suc. Ref.'																, ; //X3_TITSPA
		'Ref Branch'															, ; //X3_TITENG
		'Filial de Referencia'													, ; //X3_DESCRIC
		'Sucursal de referencia'												, ; //X3_DESCSPA
		'Reference Branch'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(214) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	//G6P - Apuracao - Itens Planilha
	aAdd( aSX3, { ;
		'G6P'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G6P_FILIAL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Filial'																, ; //X3_TITULO
		'Sucursal'																, ; //X3_TITSPA
		'Branch'																, ; //X3_TITENG
		'Filial do sistema'														, ; //X3_DESCRIC
		'Sucursal del sistema'													, ; //X3_DESCSPA
		'System Branch'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6P'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G6P_CODAPU'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		21																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Código'																, ; //X3_TITULO
		'Código'																, ; //X3_TITSPA
		'Code'																	, ; //X3_TITENG
		'Código da Apuração'													, ; //X3_DESCRIC
		'Código del Cálculo'													, ; //X3_DESCSPA
		'Calculation Code'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6P'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G6P_SEGNEG'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Seg. Negócio'															, ; //X3_TITULO
		'Seg. Negocio'															, ; //X3_TITSPA
		'Busin Seg'																, ; //X3_TITENG
		'Segmento de negócio'													, ; //X3_DESCRIC
		'Segmento de negocio'													, ; //X3_DESCSPA
		'Business Segment'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6P'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G6P_CODACD'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Acordo'																, ; //X3_TITULO
		'Acuerdo'																, ; //X3_TITSPA
		'Agreement'																, ; //X3_TITENG
		'Código do Acordo'														, ; //X3_DESCRIC
		'Código de Acuerdo'														, ; //X3_DESCSPA
		'Agreement Code'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6P'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'G6P_ITEM'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Item'																	, ; //X3_TITULO
		'Ítem'																	, ; //X3_TITSPA
		'Item'																	, ; //X3_TITENG
		'Item da planilha do Acord'												, ; //X3_DESCRIC
		'Ítem de planilla Acuerdo'												, ; //X3_DESCSPA
		'Agreem spreadshet item'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6P'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'G6P_DESCRI'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		50																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Descrição'																, ; //X3_TITULO
		'Descripción'															, ; //X3_TITSPA
		'Description'															, ; //X3_TITENG
		'Descrição Management'													, ; //X3_DESCRIC
		'Descripción Management'												, ; //X3_DESCSPA
		'Management Description'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6P'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'G6P_TPCALC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo Calculo'															, ; //X3_TITULO
		'Tipo Cálculo'															, ; //X3_TITSPA
		'Calc Type'																, ; //X3_TITENG
		'Tipo de Cálculo'														, ; //X3_DESCRIC
		'Tipo de Cálculo'														, ; //X3_DESCSPA
		'Calculation Type'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Pertence("12")'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		'1=Valor;2=Fórmula'														, ; //X3_CBOX
		'1=Valor;2=Fórmula'														, ; //X3_CBOXSPA
		'1=Value;2=Formula'														, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6P'																	, ; //X3_ARQUIVO
		'08'																	, ; //X3_ORDEM
		'G6P_QTDADE'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Quantidade'															, ; //X3_TITULO
		'Cantidad'																, ; //X3_TITSPA
		'Amount'																, ; //X3_TITENG
		'Quantidade'															, ; //X3_DESCRIC
		'Cantidad'																, ; //X3_DESCSPA
		'Quantity'																, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		'Positivo()'															, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6P'																	, ; //X3_ARQUIVO
		'09'																	, ; //X3_ORDEM
		'G6P_FORMUL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		3																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Fórmula'																, ; //X3_TITULO
		'Fórmula'																, ; //X3_TITSPA
		'Formula'																, ; //X3_TITENG
		'Fórmula'																, ; //X3_DESCRIC
		'Fórmula'																, ; //X3_DESCSPA
		'Formula'																, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Vazio() .Or. ExistCpo("SM4")'											, ; //X3_VALID
		Chr(192) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'SM4'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6P'																	, ; //X3_ARQUIVO
		'10'																	, ; //X3_ORDEM
		'G6P_VALOR'																, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Valor'																	, ; //X3_TITULO
		'Valor'																	, ; //X3_TITSPA
		'Value'																	, ; //X3_TITENG
		'Valor'																	, ; //X3_DESCRIC
		'Valor'																	, ; //X3_DESCSPA
		'Value'																	, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		'Positivo()'															, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6P'																	, ; //X3_ARQUIVO
		'11'																	, ; //X3_ORDEM
		'G6P_TOTAL'																, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Total'																	, ; //X3_TITULO
		'Total'																	, ; //X3_TITSPA
		'Total'																	, ; //X3_TITENG
		'Total do item'															, ; //X3_DESCRIC
		'Total de ítem'															, ; //X3_DESCSPA
		'Item Total'															, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6P'																	, ; //X3_ARQUIVO
		'12'																	, ; //X3_ORDEM
		'G6P_DSCACD'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		50																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Desc. Acordo'															, ; //X3_TITULO
		'Desc. Acuerd'															, ; //X3_TITSPA
		'Agreem Desc'															, ; //X3_TITENG
		'Descrição do Acordo'													, ; //X3_DESCRIC
		'Descripción del acuerdo'												, ; //X3_DESCSPA
		'Agreement Description'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IIf(!INCLUI,TA43NameAcd(G6P->G6P_CODACD,"C"),"")'						, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(214) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'V'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6P'																	, ; //X3_ARQUIVO
		'13'																	, ; //X3_ORDEM
		'G6P_DSCFRM'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		50																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Desc. Formul'															, ; //X3_TITULO
		'Desc. Fórmul'															, ; //X3_TITSPA
		'Form Desc'																, ; //X3_TITENG
		'Descrição da Formula'													, ; //X3_DESCRIC
		'Descripción de la fórmula'												, ; //X3_DESCSPA
		'Formula Description'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IIf(!INCLUI,Posicione("SM4",1,XFilial("SM4")+G6P->G6P_FORMUL,"M4_DESCR"),"")', ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(214) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'V'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	//G80 - Rateio de Apuracao Cliente
	aAdd( aSX3, { ;
		'G80'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G80_FILIAL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Filial'																, ; //X3_TITULO
		'Sucursal'																, ; //X3_TITSPA
		'Branch'																, ; //X3_TITENG
		'Filial do sistema'														, ; //X3_DESCRIC
		'Sucursal del sistema'													, ; //X3_DESCSPA
		'System Branch'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(214) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G80'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G80_CODAPU'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		21																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Código'																, ; //X3_TITULO
		'Código'																, ; //X3_TITSPA
		'Code'																	, ; //X3_TITENG
		'Código da Apuração'													, ; //X3_DESCRIC
		'Código del cálculo'													, ; //X3_DESCSPA
		'Calculation Code'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G80'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G80_SEGNEG'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Seg. Negócio'															, ; //X3_TITULO
		'Seg. Negócio'															, ; //X3_TITSPA
		'Bus Seg'																, ; //X3_TITENG
		'Segmento de negócio'													, ; //X3_DESCRIC
		'Segmento de negocio'													, ; //X3_DESCSPA
		'Business Segment'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G80'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G80_TIPOAC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		3																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo Acordo'															, ; //X3_TITULO
		'Tipo acuerdo'															, ; //X3_TITSPA
		'Agreem Tp'																, ; //X3_TITENG
		'Código da Tipo do Acordo'												, ; //X3_DESCRIC
		'Código Tipo de acuerdo'												, ; //X3_DESCSPA
		'Agreement Type Code'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G80'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'G80_SEQUEN'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		3																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Sequencia'																, ; //X3_TITULO
		'Secuencia'																, ; //X3_TITSPA
		'Sequence'																, ; //X3_TITENG
		'Sequencia do Rateio'													, ; //X3_DESCRIC
		'Secuencia del prorrateo'												, ; //X3_DESCSPA
		'Apportion Sequence'													, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G80'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'G80_LOJA'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Loja Cliente'															, ; //X3_TITULO
		'Tda. Cliente'															, ; //X3_TITSPA
		'Customer Sto'															, ; //X3_TITENG
		'Loja do cliente da entida'												, ; //X3_DESCRIC
		'Tienda cliente de entidad'												, ; //X3_DESCSPA
		'Entity Customer Store'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		"FWFLDGET('G6L_LOJA')"													, ; //X3_RELACAO
		'SA1G80'																, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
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
		'002'																	, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G80'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'G80_TPENT'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tp. Entidade'															, ; //X3_TITULO
		'Tp. Entidad'															, ; //X3_TITSPA
		'Entity Tp'																, ; //X3_TITENG
		'Tipo Entidade Adicional'												, ; //X3_DESCRIC
		'Tipo entidad adicional'												, ; //X3_DESCSPA
		'Additional Entity Type'												, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'G3FG6L'																, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G80'																	, ; //X3_ARQUIVO
		'08'																	, ; //X3_ORDEM
		'G80_DESENT'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Entidade'																, ; //X3_TITULO
		'Entidad'																, ; //X3_TITSPA
		'Entity'																, ; //X3_TITENG
		'Nome da entdade'														, ; //X3_DESCRIC
		'Nombre entidad'														, ; //X3_DESCSPA
		'Entity Name'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		"IIF(!INCLUI, POSICIONE('G3E', 1, XFILIAL('G3E') + G80->G80_TPENT, 'G3E_DESCR'), '')", ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'V'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G80'																	, ; //X3_ARQUIVO
		'09'																	, ; //X3_ORDEM
		'G80_ITENT'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		50																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Item'																	, ; //X3_TITULO
		'Ítem'																	, ; //X3_TITSPA
		'Item'																	, ; //X3_TITENG
		'Código do item'														, ; //X3_DESCRIC
		'Código del ítem'														, ; //X3_DESCSPA
		'Item Code'																, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'G3GG80'																, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G80'																	, ; //X3_ARQUIVO
		'10'																	, ; //X3_ORDEM
		'G80_DESCR'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Descrição'																, ; //X3_TITULO
		'Descripción'															, ; //X3_TITSPA
		'Description'															, ; //X3_TITENG
		'Descrição do item'														, ; //X3_DESCRIC
		'Descripción del ítem'													, ; //X3_DESCSPA
		'Item Description'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		"IIF(!INCLUI, Posicione('G3G',1, xFilial('G3G')+G6L->G6L_CLIENT+G6L->G6L_LOJA+G80->G80_TPENT+G80->G80_ITENT, 'G3G_DESCR'), '')", ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'V'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G80'																	, ; //X3_ARQUIVO
		'11'																	, ; //X3_ORDEM
		'G80_PERC'																, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'%'																		, ; //X3_TITULO
		'%'																		, ; //X3_TITSPA
		'%'																		, ; //X3_TITENG
		'Percentual de rateio'													, ; //X3_DESCRIC
		'Porcentaje de prorrateo'												, ; //X3_DESCSPA
		'Apportion Percentage'													, ; //X3_DESCENG
		'@E 999.99'																, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G80'																	, ; //X3_ARQUIVO
		'12'																	, ; //X3_ORDEM
		'G80_VALOR'																, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Valor'																	, ; //X3_TITULO
		'Valor'																	, ; //X3_TITSPA
		'Value'																	, ; //X3_TITENG
		'Valor do rateio'														, ; //X3_DESCRIC
		'Valor del prorrateo'													, ; //X3_DESCSPA
		'Apportion Value'														, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G80'																	, ; //X3_ARQUIVO
		'13'																	, ; //X3_ORDEM
		'G80_CODPRD'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		30																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód. Prod.'															, ; //X3_TITULO
		'Cód. Prod.'															, ; //X3_TITSPA
		'Product Code'															, ; //X3_TITENG
		'Código do Produto'														, ; //X3_DESCRIC
		'Código del producto'													, ; //X3_DESCSPA
		'Product Code'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		'030'																	, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G80'																	, ; //X3_ARQUIVO
		'14'																	, ; //X3_ORDEM
		'G80_PERDES'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'% Desconto'															, ; //X3_TITULO
		'% Descuento'															, ; //X3_TITSPA
		'Disc. %'																, ; //X3_TITENG
		'Percentual de desconto'												, ; //X3_DESCRIC
		'Porcentaje de descuento'												, ; //X3_DESCSPA
		'Discount Percent.'														, ; //X3_DESCENG
		'@E 999.99'																, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(198) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G80'																	, ; //X3_ARQUIVO
		'15'																	, ; //X3_ORDEM
		'G80_PERCTX'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'% Tx. Adic.'															, ; //X3_TITULO
		'% Ts. Adic.'															, ; //X3_TITSPA
		'Add Rate %'															, ; //X3_TITENG
		'Perc. da Taxa Adicional'												, ; //X3_DESCRIC
		'Porc. de tasa adicional'												, ; //X3_DESCSPA
		'Additional Rate Percent.'												, ; //X3_DESCENG
		'@E 999.99'																, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(198) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G80'																	, ; //X3_ARQUIVO
		'16'																	, ; //X3_ORDEM
		'G80_VLRLIQ'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Total Liq.'															, ; //X3_TITULO
		'Total neto'															, ; //X3_TITSPA
		'Net Total'																, ; //X3_TITENG
		'Total Líquido'															, ; //X3_DESCRIC
		'Total neto'															, ; //X3_DESCSPA
		'Net Total'																, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(198) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G80'																	, ; //X3_ARQUIVO
		'17'																	, ; //X3_ORDEM
		'G80_DSCPRD'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Desc. Prod.'															, ; //X3_TITULO
		'Desc. Prod.'															, ; //X3_TITSPA
		'Prod Desc'																, ; //X3_TITENG
		'Descrição do Produto'													, ; //X3_DESCRIC
		'Descripción del producto'												, ; //X3_DESCSPA
		'Product Description'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IIf(!INCLUI,Posicione("SB1",1,XFilial("SB1")+G80->G80_CODPRD,"B1_DESC"),"")', ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(214) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'V'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	//G81 - Item Financeiro de Apuracao
	aAdd( aSX3, { ;
		'G81'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G81_FILIAL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Filial'																, ; //X3_TITULO
		'Sucursal'																, ; //X3_TITSPA
		'Branch'																, ; //X3_TITENG
		'Filial do sistema'														, ; //X3_DESCRIC
		'Sucursal del sistema'													, ; //X3_DESCSPA
		'Branch of System'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G81'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G81_IDIFA'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		21																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Número'																, ; //X3_TITULO
		'Número'																, ; //X3_TITSPA
		'Number'																, ; //X3_TITENG
		'Número do Item Financeiro'												, ; //X3_DESCRIC
		'Número ítem financiero'												, ; //X3_DESCSPA
		'Financial Item Number'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G81'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G81_CODAPU'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		21																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Código Apu.'															, ; //X3_TITULO
		'Código cál.'															, ; //X3_TITSPA
		'Calc Code'																, ; //X3_TITENG
		'Código da Apuração'													, ; //X3_DESCRIC
		'Código de cálculo'														, ; //X3_DESCSPA
		'Calculation Code'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G81'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G81_SEGNEG'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Seg. Negócio'															, ; //X3_TITULO
		'Seg. Negocio'															, ; //X3_TITSPA
		'Bus. Segment'															, ; //X3_TITENG
		'Segmento de negócio'													, ; //X3_DESCRIC
		'Segmento de negocio'													, ; //X3_DESCSPA
		'Business Segment'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G81'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'G81_TIPO'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo'																	, ; //X3_TITULO
		'Tipo'																	, ; //X3_TITSPA
		'Type'																	, ; //X3_TITENG
		'Tipo do Item'															, ; //X3_DESCRIC
		'Tipo de ítem'															, ; //X3_DESCSPA
		'Item Type'																, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Pertence(" 12")'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		'1=Receita;2=Abat. Receita'												, ; //X3_CBOX
		'1=Ingreso;2=Desc. Ingreso'												, ; //X3_CBOXSPA
		'1=Receipt;2=Deduction Receipt'											, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G81'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'G81_CODPRD'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		30																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Produto'																, ; //X3_TITULO
		'Producto'																, ; //X3_TITSPA
		'Product'																, ; //X3_TITENG
		'Código do Produto'														, ; //X3_DESCRIC
		'Código de Producto'													, ; //X3_DESCSPA
		'Product Code'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		'030'																	, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G81'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'G81_CLASS'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		3																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Classificaçã'															, ; //X3_TITULO
		'Clasificació'															, ; //X3_TITSPA
		'Classificatn'															, ; //X3_TITENG
		'Classificação do Item Fin'												, ; //X3_DESCRIC
		'Clasificación ítem final'												, ; //X3_DESCSPA
		'Fin Item Classification'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G81'																	, ; //X3_ARQUIVO
		'08'																	, ; //X3_ORDEM
		'G81_CODTES'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		3																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'TS Padrão'																, ; //X3_TITULO
		'TS estándar'															, ; //X3_TITSPA
		'Default OT'															, ; //X3_TITENG
		'Código Tipo Saída'														, ; //X3_DESCRIC
		'Código Tipo salida'													, ; //X3_DESCSPA
		'Outflow Type Code'														, ; //X3_DESCENG
		'@999'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G81'																	, ; //X3_ARQUIVO
		'09'																	, ; //X3_ORDEM
		'G81_CLIENT'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Código'																, ; //X3_TITULO
		'Código'																, ; //X3_TITSPA
		'Code'																	, ; //X3_TITENG
		'Código do Cliente'														, ; //X3_DESCRIC
		'Código de cliente'														, ; //X3_DESCSPA
		'Customer Code'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		'001'																	, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G81'																	, ; //X3_ARQUIVO
		'10'																	, ; //X3_ORDEM
		'G81_LOJA'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Loja'																	, ; //X3_TITULO
		'Tienda'																, ; //X3_TITSPA
		'Store'																	, ; //X3_TITENG
		'Loja do Cliente'														, ; //X3_DESCRIC
		'Tienda de Cliente'														, ; //X3_DESCSPA
		'Customer Store'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		'002'																	, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G81'																	, ; //X3_ARQUIVO
		'11'																	, ; //X3_ORDEM
		'G81_EMISSA'															, ; //X3_CAMPO
		'D'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Emissão'																, ; //X3_TITULO
		'Emisión'																, ; //X3_TITSPA
		'Issue'																	, ; //X3_TITENG
		'Data de emissão do item'												, ; //X3_DESCRIC
		'Fecha de emisión ítem'													, ; //X3_DESCSPA
		'Item Issue Date'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G81'																	, ; //X3_ARQUIVO
		'12'																	, ; //X3_ORDEM
		'G81_PAGREC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Classificaçã'															, ; //X3_TITULO
		'Clasificació'															, ; //X3_TITSPA
		'Classificatn'															, ; //X3_TITENG
		'Classificação do Item Fin'												, ; //X3_DESCRIC
		'Clasificación de ítem Fin'												, ; //X3_DESCSPA
		'Fin Item Classification'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		'1=Pagar;2=Receber'														, ; //X3_CBOX
		'1=Pagar;2=Cobrar'														, ; //X3_CBOXSPA
		'1=Pay;2=Receive'														, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G81'																	, ; //X3_ARQUIVO
		'13'																	, ; //X3_ORDEM
		'G81_MOEDA'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Moeda'																	, ; //X3_TITULO
		'Moneda'																, ; //X3_TITSPA
		'Currency'																, ; //X3_TITENG
		'Moeda da Apuração'														, ; //X3_DESCRIC
		'Moneda de cálculo'														, ; //X3_DESCSPA
		'Calculation Currency'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G81'																	, ; //X3_ARQUIVO
		'14'																	, ; //X3_ORDEM
		'G81_CONDPG'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		3																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cond. Pag.'															, ; //X3_TITULO
		'Cond. Pag.'															, ; //X3_TITSPA
		'Paymt Term'															, ; //X3_TITENG
		'Condição de Pagamento da'												, ; //X3_DESCRIC
		'Condição de Pago de la'												, ; //X3_DESCSPA
		'Payment Term of'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'SE4'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G81'																	, ; //X3_ARQUIVO
		'15'																	, ; //X3_ORDEM
		'G81_VALOR'																, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Valor'																	, ; //X3_TITULO
		'Valor'																	, ; //X3_TITSPA
		'Value'																	, ; //X3_TITENG
		'Valor do Item Financeiro'												, ; //X3_DESCRIC
		'Valor de ítem Financiero'												, ; //X3_DESCSPA
		'Financial Item Value'													, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G81'																	, ; //X3_ARQUIVO
		'16'																	, ; //X3_ORDEM
		'G81_STATUS'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Status'																, ; //X3_TITULO
		'Estatus'																, ; //X3_TITSPA
		'Status'																, ; //X3_TITENG
		'Status da apuração'													, ; //X3_DESCRIC
		'Estatus de cálculo'													, ; //X3_DESCSPA
		'Calculation Status'													, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		'Pertence("12")'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		'1=Liberado;2=Finalizado'												, ; //X3_CBOX
		'1=Liberado;2=Finalizado'												, ; //X3_CBOXSPA
		'1=Released;2=Finished'													, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G81'																	, ; //X3_ARQUIVO
		'17'																	, ; //X3_ORDEM
		'G81_TPENT'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tp. Entidade'															, ; //X3_TITULO
		'Tp. Entidad'															, ; //X3_TITSPA
		'Entity Type'															, ; //X3_TITENG
		'Tipo Entidade Adicional'												, ; //X3_DESCRIC
		'Tipo Entidad Adicional'												, ; //X3_DESCSPA
		'Additional Entity Type'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'G3F'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G81'																	, ; //X3_ARQUIVO
		'18'																	, ; //X3_ORDEM
		'G81_ITENT'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		50																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Item'																	, ; //X3_TITULO
		'Ítem'																	, ; //X3_TITSPA
		'Item'																	, ; //X3_TITENG
		'Código do item'														, ; //X3_DESCRIC
		'Código de ítem'														, ; //X3_DESCSPA
		'Item Code'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G81'																	, ; //X3_ARQUIVO
		'19'																	, ; //X3_ORDEM
		'G81_NUMFAT'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		9																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Núm. Fatura'															, ; //X3_TITULO
		'Nº Factura'															, ; //X3_TITSPA
		'Invoice no.'															, ; //X3_TITENG
		'Número da Fatura'														, ; //X3_DESCRIC
		'Número de la factura'													, ; //X3_DESCSPA
		'Invoice Number'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(150) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		'018'																	, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G81'																	, ; //X3_ARQUIVO
		'20'																	, ; //X3_ORDEM
		'G81_LA'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Ident.L.A.'															, ; //X3_TITULO
		'Ident.R.A.'															, ; //X3_TITSPA
		'A.E. Ident'															, ; //X3_TITENG
		'Ident. Lanc. Automatico'												, ; //X3_DESCRIC
		'Ident. Reg. Automático'												, ; //X3_DESCSPA
		'Automatic Entry Ident.'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G81'																	, ; //X3_ARQUIVO
		'21'																	, ; //X3_ORDEM
		'G81_DTLIB'																, ; //X3_CAMPO
		'D'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Dt.Liberação'															, ; //X3_TITULO
		'Fch.Liberac.'															, ; //X3_TITSPA
		'Release Dt'															, ; //X3_TITENG
		'Data de liberação'														, ; //X3_DESCRIC
		'Fecha de liberación'													, ; //X3_DESCSPA
		'Release Date'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(214) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G81'																	, ; //X3_ARQUIVO
		'22'																	, ; //X3_ORDEM
		'G81_FILFAT'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Filial Fat.'															, ; //X3_TITULO
		'Sucurs Fact.'															, ; //X3_TITSPA
		'Inv Branch'															, ; //X3_TITENG
		'Filial da Fatura'														, ; //X3_DESCRIC
		'Sucursal de la factura'												, ; //X3_DESCSPA
		'Invoice Branch'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(214) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G81'																	, ; //X3_ARQUIVO
		'23'																	, ; //X3_ORDEM
		'G81_PREFIX'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		3																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Prefixo'																, ; //X3_TITULO
		'Prefijo'																, ; //X3_TITSPA
		'Prefix'																, ; //X3_TITENG
		'Prefixo da Fatura'														, ; //X3_DESCRIC
		'Prefijo de la factura'													, ; //X3_DESCSPA
		'Invoice Prefix'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G81'																	, ; //X3_ARQUIVO
		'24'																	, ; //X3_ORDEM
		'G81_FILREF'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Filial Ref.'															, ; //X3_TITULO
		'Suc. Ref.'																, ; //X3_TITSPA
		'Ref Branch'															, ; //X3_TITENG
		'Filial de Referencia'													, ; //X3_DESCRIC
		'Sucursal de referencia'												, ; //X3_DESCSPA
		'Reference Branch'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(214) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G81'																	, ; //X3_ARQUIVO
		'25'																	, ; //X3_ORDEM
		'G81_NATURE'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Natureza'																, ; //X3_TITULO
		'Modalidad'																, ; //X3_TITSPA
		'Class'																	, ; //X3_TITENG
		'Natureza'																, ; //X3_DESCRIC
		'Modalidad'																, ; //X3_DESCSPA
		'Class'																	, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		'TurVldNat()'															, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'SED'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(214) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G81'																	, ; //X3_ARQUIVO
		'26'																	, ; //X3_ORDEM
		'G81_DSCPRD'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Desc. Prod.'															, ; //X3_TITULO
		'Descr. Prod.'															, ; //X3_TITSPA
		'Prod Desc'																, ; //X3_TITENG
		'Descrição do Produto'													, ; //X3_DESCRIC
		'Descripción del producto'												, ; //X3_DESCSPA
		'Product Description'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IIf(!INCLUI,Posicione("SB1",1,XFilial("SB1")+G81->G81_CODPRD,"B1_DESC"),"")', ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(214) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'V'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G81'																	, ; //X3_ARQUIVO
		'27'																	, ; //X3_ORDEM
		'G81_DSCLAS'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		30																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tp. Acordo'															, ; //X3_TITULO
		'Tp. Acuerdo'															, ; //X3_TITSPA
		'Agreem Tp'																, ; //X3_TITENG
		'Desc. do Tipo de Acordo'												, ; //X3_DESCRIC
		'Desc. del Tipo de acuerdo'												, ; //X3_DESCSPA
		'Desc of Agreement Type'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IIf(!INCLUI,Posicione("G8B",1,XFilial("G8B")+G81->G81_CLASS,"G8B_DESCRI"),"")', ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(214) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'V'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G81'																	, ; //X3_ARQUIVO
		'28'																	, ; //X3_ORDEM
		'G81_DSCCLI'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Nome Cliente'															, ; //X3_TITULO
		'Nomb Cliente'															, ; //X3_TITSPA
		'Cust Name'																, ; //X3_TITENG
		'Nome do Cliente'														, ; //X3_DESCRIC
		'Nombre del cliente'													, ; //X3_DESCSPA
		'Customer Name'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IIF(!INCLUI, POSICIONE("SA1",1,XFILIAL("SA1")+G81->(G81_CLIENT+G81_LOJA), "A1_NOME"), "")', ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(214) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'V'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G81'																	, ; //X3_ARQUIVO
		'29'																	, ; //X3_ORDEM
		'G81_DSCMOE'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Simb. Moeda'															, ; //X3_TITULO
		'Símb. Moneda'															, ; //X3_TITSPA
		'Curr Symbol'															, ; //X3_TITENG
		'Simbolo da Moeda Turismo'												, ; //X3_DESCRIC
		'Símbolo de moneda turismo'												, ; //X3_DESCSPA
		'Tourism Currency Symbol'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IIF(!INCLUI, POSICIONE("G5T",1,XFILIAL("G5T")+G81->G81_MOEDA, "G5T_SIMBOL"), "")', ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(214) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'V'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G81'																	, ; //X3_ARQUIVO
		'30'																	, ; //X3_ORDEM
		'G81_DCNDPG'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		15																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Desc.Cond.Pg'															, ; //X3_TITULO
		'Desc.Cond.Pg'															, ; //X3_TITSPA
		'PaymTermDesc'															, ; //X3_TITENG
		'Desc. Condição de Pagamen'												, ; //X3_DESCRIC
		'Desc. Condición de pago'												, ; //X3_DESCSPA
		'Payment Term Description'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IIf(!INCLUI,Posicione("SE4",1,XFilial("SE4")+G81->G81_CONDPG,"E4_DESCRI"),"")', ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(214) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'V'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G81'																	, ; //X3_ARQUIVO
		'31'																	, ; //X3_ORDEM
		'G81_DSCNAT'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		30																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Desc. Natur.'															, ; //X3_TITULO
		'Desc. Modal.'															, ; //X3_TITSPA
		'Nat Desc'																, ; //X3_TITENG
		'Descrição da Natureza'													, ; //X3_DESCRIC
		'Descripción de la modalid'												, ; //X3_DESCSPA
		'Nature Description'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IIf(!INCLUI,Posicione("SED",1,XFilial("SED")+G81->G81_NATURE,"ED_DESCRIC"),"")', ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(214) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'V'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G81'																	, ; //X3_ARQUIVO
		'32'																	, ; //X3_ORDEM
		'G81_FILFOR'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Fil. Fat.For'															, ; //X3_TITULO
		'Suc.Fact.Pro'															, ; //X3_TITSPA
		'Supp Inv Bra'															, ; //X3_TITENG
		'Filial Fatura Fornecedor'												, ; //X3_DESCRIC
		'Sucursal Factura Proveedo'												, ; //X3_DESCSPA
		'Supplier Invoice Branch'												, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(214) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G81'																	, ; //X3_ARQUIVO
		'33'																	, ; //X3_ORDEM
		'G81_PRFFOR'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		3																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Pref.Fat.For'															, ; //X3_TITULO
		'Pref.Fac.Pro'															, ; //X3_TITSPA
		'Supp Inv Pre'															, ; //X3_TITENG
		'Prefix. Doc. Fat. Fornece'												, ; //X3_DESCRIC
		'Prefij. Doc. Fact. Provee'												, ; //X3_DESCSPA
		'Supplier Invoice Doc Pref'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(214) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G81'																	, ; //X3_ARQUIVO
		'34'																	, ; //X3_ORDEM
		'G81_FATFOR'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		9																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Fat. Fornece'															, ; //X3_TITULO
		'Fact. Prov.'															, ; //X3_TITSPA
		'Supp Invoice'															, ; //X3_TITENG
		'Nro Fatura Fornecedor'													, ; //X3_DESCRIC
		'Nº Factura proveedor'													, ; //X3_DESCSPA
		'Supplier Invoice No.'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(214) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	//G82 - Apuracao de Cliente - Vendas
	aAdd( aSX3, { ;
		'G82'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G82_FILIAL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Filial'																, ; //X3_TITULO
		'Sucursal'																, ; //X3_TITSPA
		'Branch'																, ; //X3_TITENG
		'Filial do sistema'														, ; //X3_DESCRIC
		'Sucursal del sistema'													, ; //X3_DESCSPA
		'System Branch'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G82'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G82_CODAPU'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		21																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Código'																, ; //X3_TITULO
		'Código'																, ; //X3_TITSPA
		'Code'																	, ; //X3_TITENG
		'Código da Apuração'													, ; //X3_DESCRIC
		'Código del cálculo'													, ; //X3_DESCSPA
		'Calculation Code'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G82'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G82_SEGNEG'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Seg. Negócio'															, ; //X3_TITULO
		'Seg. Negócio'															, ; //X3_TITSPA
		'Bus Seg'																, ; //X3_TITENG
		'Segmento de negócio'													, ; //X3_DESCRIC
		'Segmento de negocio'													, ; //X3_DESCSPA
		'Business Segment'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G82'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G82_CODPRD'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		30																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód. Prod.'															, ; //X3_TITULO
		'Cód. Prod.'															, ; //X3_TITSPA
		'Prod Code'																, ; //X3_TITENG
		'Código do Produto'														, ; //X3_DESCRIC
		'Código del producto'													, ; //X3_DESCSPA
		'Product Code'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		'030'																	, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G82'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'G82_VLPRD'																, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Valor Venda'															, ; //X3_TITULO
		'Valor venta'															, ; //X3_TITSPA
		'Sales Vl'																, ; //X3_TITENG
		'Valor apurado das vendas'												, ; //X3_DESCRIC
		'Valor calculado de ventas'												, ; //X3_DESCSPA
		'Sales calculated Value'												, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G82'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'G82_PERDES'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'% Desconto'															, ; //X3_TITULO
		'% Descuento'															, ; //X3_TITSPA
		'% Discount'															, ; //X3_TITENG
		'Percentual de desconto'												, ; //X3_DESCRIC
		'Porcentaje de descuento'												, ; //X3_DESCSPA
		'Discount Percentage'													, ; //X3_DESCENG
		'@E 999.99'																, ; //X3_PICTURE
		'Positivo() .And. FwFldGet("G82_PERDES") <= 100'						, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G82'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'G82_VLDESC'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vlr. Descont'															, ; //X3_TITULO
		'Val. Descuen'															, ; //X3_TITSPA
		'Disc Vl'																, ; //X3_TITENG
		'Valor do desconto venda'												, ; //X3_DESCRIC
		'Valor del descuento venta'												, ; //X3_DESCSPA
		'Sales discount Value'													, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G82'																	, ; //X3_ARQUIVO
		'08'																	, ; //X3_ORDEM
		'G82_PERCTX'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'% Tx. Adic.'															, ; //X3_TITULO
		'% Ts Adic.'															, ; //X3_TITSPA
		'% Add Rate'															, ; //X3_TITENG
		'Percentual da taxa adicio'												, ; //X3_DESCRIC
		'Porcentaje de tasa adicio'												, ; //X3_DESCSPA
		'Additional Rate Percentag'												, ; //X3_DESCENG
		'@E 999.99'																, ; //X3_PICTURE
		'Positivo() .And. FwFldGet("G82_PERCTX") <= 100'						, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G82'																	, ; //X3_ARQUIVO
		'09'																	, ; //X3_ORDEM
		'G82_VLTXAD'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vlr. Tx. Ad.'															, ; //X3_TITULO
		'Val. Ts. Ad.'															, ; //X3_TITSPA
		'Add Rate Vl'															, ; //X3_TITENG
		'Valor da taxa adicional'												, ; //X3_DESCRIC
		'Valor de tasa adicional'												, ; //X3_DESCSPA
		'Additional rate Value'													, ; //X3_DESCENG
		'@E 999.99'																, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G82'																	, ; //X3_ARQUIVO
		'10'																	, ; //X3_ORDEM
		'G82_TOTAL'																, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Total Liq.'															, ; //X3_TITULO
		'Total neto'															, ; //X3_TITSPA
		'Net Total'																, ; //X3_TITENG
		'Total liquido da venda do'												, ; //X3_DESCRIC
		'Total neto de venta del'												, ; //X3_DESCSPA
		'Sales net total of'													, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G82'																	, ; //X3_ARQUIVO
		'11'																	, ; //X3_ORDEM
		'G82_RATPAD'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Rateio Pad.'															, ; //X3_TITULO
		'Prorrat Est.'															, ; //X3_TITSPA
		'Stand Apport'															, ; //X3_TITENG
		'Rateio Padrão'															, ; //X3_DESCRIC
		'Prorrateo estándar'													, ; //X3_DESCSPA
		'Standard Apportion'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G82'																	, ; //X3_ARQUIVO
		'12'																	, ; //X3_ORDEM
		'G82_NATURE'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Natureza'																, ; //X3_TITULO
		'Modalidad'																, ; //X3_TITSPA
		'Class'																	, ; //X3_TITENG
		'Natureza'																, ; //X3_DESCRIC
		'Modalidad'																, ; //X3_DESCSPA
		'Class'																	, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		'TurVldNat()'															, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'SED'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(214) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G82'																	, ; //X3_ARQUIVO
		'13'																	, ; //X3_ORDEM
		'G82_DSCPRD'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Desc. Prod.'															, ; //X3_TITULO
		'Desc. Prod.'															, ; //X3_TITSPA
		'Prod Desc'																, ; //X3_TITENG
		'Descrição do Produto'													, ; //X3_DESCRIC
		'Descripción del poducto'												, ; //X3_DESCSPA
		'Product Description'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IIf(!INCLUI,Posicione("SB1",1,XFilial("SB1")+G82->G82_CODPRD,"B1_DESC"),"")', ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(214) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'V'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G82'																	, ; //X3_ARQUIVO
		'14'																	, ; //X3_ORDEM
		'G82_DSCNAT'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		30																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Desc. Natur.'															, ; //X3_TITULO
		'Desc. Modal.'															, ; //X3_TITSPA
		'Nat Desc'																, ; //X3_TITENG
		'Descrição da Natureza'													, ; //X3_DESCRIC
		'Descripción de la modalid'												, ; //X3_DESCSPA
		'Nature Description'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IIf(!INCLUI,Posicione("SED",1,XFilial("SED")+G82->G82_NATURE,"ED_DESCRIC"),"")', ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(214) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'V'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	//G8G - Fatura de Atendimento
	aAdd( aSX3, { ;
		'G8G'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G8G_FILIAL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Filial'																, ; //X3_TITULO
		'Sucursal'																, ; //X3_TITSPA
		'Branch'																, ; //X3_TITENG
		'Filial do Sistema'														, ; //X3_DESCRIC
		'Sucursal del sistema'													, ; //X3_DESCSPA
		'System Branch'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G8G'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G8G_SEGMEN'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Segmento'																, ; //X3_TITULO
		'Segmento'																, ; //X3_TITSPA
		'Segment'																, ; //X3_TITENG
		'Tipo de Segmento'														, ; //X3_DESCRIC
		'Tipo de segmento'														, ; //X3_DESCSPA
		'Segment Type'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		'Pertente("123")'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		'1=Corporativo;2=Evento;3=Lazer'										, ; //X3_CBOX
		'1=Corporativo;2=Evento;3=Ocio'											, ; //X3_CBOXSPA
		'1=Corporate;2=Event;3=Leisure'											, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G8G'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G8G_FATADI'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Código'																, ; //X3_TITULO
		'Código'																, ; //X3_TITSPA
		'code'																	, ; //X3_TITENG
		'Código da Fatura'														, ; //X3_DESCRIC
		'Código de la factura'													, ; //X3_DESCSPA
		'Invoice Code'															, ; //X3_DESCENG
		'@'																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'GETSXENUM("G8G","G8G_FATADI")'											, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G8G'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G8G_CLIENT'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cliente'																, ; //X3_TITULO
		'Cliente'																, ; //X3_TITSPA
		'Customer'																, ; //X3_TITENG
		'Código do Cliente'														, ; //X3_DESCRIC
		'Código del cliente'													, ; //X3_DESCSPA
		'Customer Code'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'existcpo("SA1",M->G8G_CLIENT+RTRIM(M->G8G_LOJA),,,,!EMPTY(M->G8G_LOJA))'	, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'SA1'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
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
		'001'																	, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G8G'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'G8G_LOJA'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Loja'																	, ; //X3_TITULO
		'Tienda'																, ; //X3_TITSPA
		'Store'																	, ; //X3_TITENG
		'Loja do Cliente'														, ; //X3_DESCRIC
		'Tienda del cliente'													, ; //X3_DESCSPA
		'Customer Store'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'existcpo("SA1",M->G8G_CLIENT+M->G8G_LOJA)'								, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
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
		'002'																	, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G8G'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'G8G_NOME'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Nome'																	, ; //X3_TITULO
		'Nombre'																, ; //X3_TITSPA
		'Name'																	, ; //X3_TITENG
		'Nome do Cliente'														, ; //X3_DESCRIC
		'Nombre de cliente'														, ; //X3_DESCSPA
		'Customer Name'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IIF(!INCLUI,POSICIONE("SA1",1,XFILIAL("SA1")+G8G->(G8G_CLIENT+G8G_LOJA),"A1_NOME"),SPACE(TamSX3("G8G_NOME")[1]))', ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(214) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'V'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		'Posicione("SA1",1,xFilial("SA1")+G8G->(G8G_CLIENT+G8G_LOJA),"A1_NOME")'	, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G8G'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'G8G_RAPREF'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		3																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Prefixo RA'															, ; //X3_TITULO
		'Prefijo RA'															, ; //X3_TITSPA
		'RA Prefix'																, ; //X3_TITENG
		'Prefixo do RA'															, ; //X3_DESCRIC
		'Prefijo del RA'														, ; //X3_DESCSPA
		'RA Prefix'																, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G8G'																	, ; //X3_ARQUIVO
		'08'																	, ; //X3_ORDEM
		'G8G_RA'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		9																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tít.RA'																, ; //X3_TITULO
		'Tít.RA'																, ; //X3_TITSPA
		'RA Bill'																, ; //X3_TITENG
		'Cód.Título Receb.Antec.'												, ; //X3_DESCRIC
		'Cód.Título Receb.Antic.'												, ; //X3_DESCSPA
		'Prep Receiv Bill Code'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		'018'																	, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G8G'																	, ; //X3_ARQUIVO
		'09'																	, ; //X3_ORDEM
		'G8G_RAPARC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Parcela RA'															, ; //X3_TITULO
		'Cuota RA'																, ; //X3_TITSPA
		'RA Install'															, ; //X3_TITENG
		'Parcela do RA'															, ; //X3_DESCRIC
		'Cuota del RA'															, ; //X3_DESCSPA
		'RA Installment'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		'011'																	, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G8G'																	, ; //X3_ARQUIVO
		'10'																	, ; //X3_ORDEM
		'G8G_EMISSA'															, ; //X3_CAMPO
		'D'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Data Emissão'															, ; //X3_TITULO
		'Fch. Emisión'															, ; //X3_TITSPA
		'Issue Dt'																, ; //X3_TITENG
		'Data da Emissão do Título'												, ; //X3_DESCRIC
		'Fecha emisión del título'												, ; //X3_DESCSPA
		'Bill Issue Dt'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'dDataBase'																, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G8G'																	, ; //X3_ARQUIVO
		'11'																	, ; //X3_ORDEM
		'G8G_VALOR'																, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Valor da FA'															, ; //X3_TITULO
		'Valor de FA'															, ; //X3_TITSPA
		'FA Vl'																	, ; //X3_TITENG
		'Valor Fatura de Adiant.'												, ; //X3_DESCRIC
		'Valor factura anticipo.'												, ; //X3_DESCSPA
		'Prepay Inv Vl'															, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G8G'																	, ; //X3_ARQUIVO
		'12'																	, ; //X3_ORDEM
		'G8G_MOEDA'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Moeda'																	, ; //X3_TITULO
		'Moneda'																, ; //X3_TITSPA
		'Currency'																, ; //X3_TITENG
		'Moeda'																	, ; //X3_DESCRIC
		'Moneda'																, ; //X3_DESCSPA
		'Currency'																, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistCpo("G5T",M->G8G_MOEDA) .And. TURMOEDFIN(M->G8G_MOEDA)'			, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'G5TFIL'																, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G8G'																	, ; //X3_ARQUIVO
		'13'																	, ; //X3_ORDEM
		'G8G_VLRUTI'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vlr.Utilizad'															, ; //X3_TITULO
		'Val.Utilizad'															, ; //X3_TITSPA
		'Used Vl'																, ; //X3_TITENG
		'Vlr. Utilizado no título'												, ; //X3_DESCRIC
		'Val. Utilizado en título'												, ; //X3_DESCSPA
		'Vl Used in Bill'														, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'V'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G8G'																	, ; //X3_ARQUIVO
		'14'																	, ; //X3_ORDEM
		'G8G_SALDO'																, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Saldo'																	, ; //X3_TITULO
		'Saldo'																	, ; //X3_TITSPA
		'Balance'																, ; //X3_TITENG
		'Saldo do Título'														, ; //X3_DESCRIC
		'Saldo del título'														, ; //X3_DESCSPA
		'Bill Balance'															, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'V'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G8G'																	, ; //X3_ARQUIVO
		'15'																	, ; //X3_ORDEM
		'G8G_STATUS'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		15																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Status'																, ; //X3_TITULO
		'Estatus'																, ; //X3_TITSPA
		'Status'																, ; //X3_TITENG
		'Status do RA'															, ; //X3_DESCRIC
		'Estatus del RA'														, ; //X3_DESCSPA
		'RA Status'																, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'V'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G8G'																	, ; //X3_ARQUIVO
		'16'																	, ; //X3_ORDEM
		'G8G_OBSERV'															, ; //X3_CAMPO
		'M'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Observação'															, ; //X3_TITULO
		'Observación'															, ; //X3_TITSPA
		'Note'																	, ; //X3_TITENG
		'Observação'															, ; //X3_DESCRIC
		'Observación'															, ; //X3_DESCSPA
		'Note'																	, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G8G'																	, ; //X3_ARQUIVO
		'17'																	, ; //X3_ORDEM
		'G8G_ATIVA'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Ativada'																, ; //X3_TITULO
		'Activada'																, ; //X3_TITSPA
		'Activate'																, ; //X3_TITENG
		'Ativada'																, ; //X3_DESCRIC
		'Activada'																, ; //X3_DESCSPA
		'Activated'																, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Pertence("12")'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		'1=Não;2=Sim'															, ; //X3_CBOX
		'1=No;2=Sí'																, ; //X3_CBOXSPA
		'1=No;2=Yes'															, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	//G8H - Fatura de Atendimento X RV
	aAdd( aSX3, { ;
		'G8H'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G8H_FILIAL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Filial'																, ; //X3_TITULO
		'Sucursal'																, ; //X3_TITSPA
		'Branch'																, ; //X3_TITENG
		'Filial do Sistema'														, ; //X3_DESCRIC
		'Sucursal del sistema'													, ; //X3_DESCSPA
		'System Branch'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G8H'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G8H_FATADI'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Código'																, ; //X3_TITULO
		'Código'																, ; //X3_TITSPA
		'Code'																	, ; //X3_TITENG
		'Código da Fatura'														, ; //X3_DESCRIC
		'Código de la factura'													, ; //X3_DESCSPA
		'Invoice Code'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G8H'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G8H_SEQUEN'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		4																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Sequencia'																, ; //X3_TITULO
		'Secuencia'																, ; //X3_TITSPA
		'Sequence'																, ; //X3_TITENG
		'Sequencia'																, ; //X3_DESCRIC
		'Secuencia'																, ; //X3_DESCSPA
		'Sequence'																, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G8H'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G8H_NUMID'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Reg.Venda'																, ; //X3_TITULO
		'Reg.Venta'																, ; //X3_TITSPA
		'Sales Rec'																, ; //X3_TITENG
		'Núm.Identificação do RV'												, ; //X3_DESCRIC
		'Nº Identificación del RV'												, ; //X3_DESCSPA
		'RV Identification Number'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistCpo("G3P",M->G8H_NUMID)'											, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'G3PSEG'																, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G8H'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'G8H_VLRUTI'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vlr.Utilzad'															, ; //X3_TITULO
		'Val.Utilzad'															, ; //X3_TITSPA
		'Used Vl'																, ; //X3_TITENG
		'Vlr.utilizado no RV'													, ; //X3_DESCRIC
		'Val.Utilizado en el RV'												, ; //X3_DESCSPA
		'RV Used Vl'															, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'V'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G8H'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'G8H_OBSERV'															, ; //X3_CAMPO
		'M'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Observação'															, ; //X3_TITULO
		'Observación'															, ; //X3_TITSPA
		'Note'																	, ; //X3_TITENG
		'Observação'															, ; //X3_DESCRIC
		'Observación'															, ; //X3_DESCSPA
		'Note'																	, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	//G8I - Fatura Adiant X Fatura Cliente
	aAdd( aSX3, { ;
		'G8I'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G8I_FILIAL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Filial'																, ; //X3_TITULO
		'Sucursal'																, ; //X3_TITSPA
		'Branch'																, ; //X3_TITENG
		'Filial do Sistema'														, ; //X3_DESCRIC
		'Sucursal del sistema'													, ; //X3_DESCSPA
		'System Branch'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G8I'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G8I_CART'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Carteira'																, ; //X3_TITULO
		'Cartera'																, ; //X3_TITSPA
		'Portfolio'																, ; //X3_TITENG
		'Carteira'																, ; //X3_DESCRIC
		'Cartera'																, ; //X3_DESCSPA
		'Portfolio'																, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G8I'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G8I_FATTUR'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Código'																, ; //X3_TITULO
		'Código'																, ; //X3_TITSPA
		'Code'																	, ; //X3_TITENG
		'Cód. da Fatura de Turismo'												, ; //X3_DESCRIC
		'Cód. Factura de turismo'												, ; //X3_DESCSPA
		'Tourism Invoice Code'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G8I'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G8I_PARCEL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Parcela'																, ; //X3_TITULO
		'Cuota'																	, ; //X3_TITSPA
		'Installment'															, ; //X3_TITENG
		'Parcela'																, ; //X3_DESCRIC
		'Cuota'																	, ; //X3_DESCSPA
		'Installment'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		'011'																	, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G8I'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'G8I_TIPO'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo'																	, ; //X3_TITULO
		'Tipo'																	, ; //X3_TITSPA
		'Type'																	, ; //X3_TITENG
		'Tipo do Título'														, ; //X3_DESCRIC
		'Tipo del título'														, ; //X3_DESCSPA
		'Bill Type'																, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G8I'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'G8I_CLIENT'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cliente'																, ; //X3_TITULO
		'Cliente'																, ; //X3_TITSPA
		'Customer'																, ; //X3_TITENG
		'Código do Cliente'														, ; //X3_DESCRIC
		'Código del cliente'													, ; //X3_DESCSPA
		'Customer Code'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		'001'																	, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G8I'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'G8I_LOJA'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Loja'																	, ; //X3_TITULO
		'Tienda'																, ; //X3_TITSPA
		'Store'																	, ; //X3_TITENG
		'Loja do Cliente'														, ; //X3_DESCRIC
		'Tienda del cliente'													, ; //X3_DESCSPA
		'Customer Store'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		'002'																	, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G8I'																	, ; //X3_ARQUIVO
		'08'																	, ; //X3_ORDEM
		'G8I_VALOR'																, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vlr.Utilizad'															, ; //X3_TITULO
		'Val.Utilizad'															, ; //X3_TITSPA
		'Used Value'															, ; //X3_TITENG
		'Vlr.utiliz.Item de Venda'												, ; //X3_DESCRIC
		'Val.Utiliz.Ítem de venta'												, ; //X3_DESCSPA
		'Sale Item Used Value'													, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G8I'																	, ; //X3_ARQUIVO
		'09'																	, ; //X3_ORDEM
		'G8I_DOC'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		9																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Num.Doc.'																, ; //X3_TITULO
		'Nº Doc.'																, ; //X3_TITSPA
		'Doc No.'																, ; //X3_TITENG
		'Numero do Documento'													, ; //X3_DESCRIC
		'Número del documento'													, ; //X3_DESCSPA
		'Document Number'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		'018'																	, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G8I'																	, ; //X3_ARQUIVO
		'10'																	, ; //X3_ORDEM
		'G8I_SERIE'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		3																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Serie Docto.'															, ; //X3_TITULO
		'Serie Docto.'															, ; //X3_TITSPA
		'Doc. Serial'															, ; //X3_TITENG
		'Serie do Documento'													, ; //X3_DESCRIC
		'Serie del documento'													, ; //X3_DESCSPA
		'Document Serial'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G8I'																	, ; //X3_ARQUIVO
		'11'																	, ; //X3_ORDEM
		'G8I_DATAE'																, ; //X3_CAMPO
		'D'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Data Emissão'															, ; //X3_TITULO
		'Fch. Emisión'															, ; //X3_TITSPA
		'Issue Dt'																, ; //X3_TITENG
		'Data Emissão do Doc.'													, ; //X3_DESCRIC
		'Fch Emisión del Doc.'													, ; //X3_DESCSPA
		'Doc Issue Date'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G8I'																	, ; //X3_ARQUIVO
		'12'																	, ; //X3_ORDEM
		'G8I_NUM'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		9																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Num. Tit.'																, ; //X3_TITULO
		'Núm. Tít.'																, ; //X3_TITSPA
		'Bill no.'																, ; //X3_TITENG
		'Número do Tit. de Adiant.'												, ; //X3_DESCRIC
		'Número Tít. Anticipo'													, ; //X3_DESCSPA
		'Advance Bill Number'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		'018'																	, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G8I'																	, ; //X3_ARQUIVO
		'13'																	, ; //X3_ORDEM
		'G8I_TIPOIF'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo de IF'															, ; //X3_TITULO
		'Tipo de IF'															, ; //X3_TITSPA
		'Fin.ItemType'															, ; //X3_TITENG
		'Tipo de Item Financeiro'												, ; //X3_DESCRIC
		'Tipo de ítem financiero'												, ; //X3_DESCSPA
		'Financial Item Type'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		'1=Venda;2=Apuração'													, ; //X3_CBOX
		'1=Venta;2=Cálculo'														, ; //X3_CBOXSPA
		'1=Sale;2=Calculation'													, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G8I'																	, ; //X3_ARQUIVO
		'14'																	, ; //X3_ORDEM
		'G8I_NUMID'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Reg.Venda'																, ; //X3_TITULO
		'Reg.Venta'																, ; //X3_TITSPA
		'Sales Reg.'															, ; //X3_TITENG
		'Num. Identificação RV'													, ; //X3_DESCRIC
		'Nº Identificac. RV'													, ; //X3_DESCSPA
		'RV Identification Number'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G8I'																	, ; //X3_ARQUIVO
		'15'																	, ; //X3_ORDEM
		'G8I_IDIF'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		21																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Núm. IF'																, ; //X3_TITULO
		'Núm. IF'																, ; //X3_TITSPA
		'IF no.'																, ; //X3_TITENG
		'Núm. identificação do IF'												, ; //X3_DESCRIC
		'Nº Identificación del IF'												, ; //X3_DESCSPA
		'IF Identification Number'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G8I'																	, ; //X3_ARQUIVO
		'16'																	, ; //X3_ORDEM
		'G8I_FILFAT'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Filial Fat.'															, ; //X3_TITULO
		'Sucurs Fact'															, ; //X3_TITSPA
		'Inv Branch'															, ; //X3_TITENG
		'Filial da Fatura'														, ; //X3_DESCRIC
		'Sucursal de la factura'												, ; //X3_DESCSPA
		'Invoice Branch'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(214) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G8I'																	, ; //X3_ARQUIVO
		'17'																	, ; //X3_ORDEM
		'G8I_PFXFAT'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		3																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Prefixo Fat.'															, ; //X3_TITULO
		'Prefijo Fact'															, ; //X3_TITSPA
		'Inv Prefix'															, ; //X3_TITENG
		'Prefixo da Fatura'														, ; //X3_DESCRIC
		'Prefijo de la factura'													, ; //X3_DESCSPA
		'Invoice Prefix'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(214) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G8I'																	, ; //X3_ARQUIVO
		'18'																	, ; //X3_ORDEM
		'G8I_NUMFAT'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		9																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Num. Fatura'															, ; //X3_TITULO
		'Núm. Factura'															, ; //X3_TITSPA
		'Inv No.'																, ; //X3_TITENG
		'Numero da Fatura'														, ; //X3_DESCRIC
		'Número de la factura'													, ; //X3_DESCSPA
		'Invoice Number'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(214) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		'018'																	, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	//G90 - Faturas de Cartoes
	aAdd( aSX3, { ;
		'G90'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G90_FILIAL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Filial'																, ; //X3_TITULO
		'Sucursal'																, ; //X3_TITSPA
		'Branch'																, ; //X3_TITENG
		'Filial do Sistema'														, ; //X3_DESCRIC
		'Sucursal del sistema'													, ; //X3_DESCSPA
		'System Branch'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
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
		'033'																	, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G90'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G90_CODIGO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Código'																, ; //X3_TITULO
		'Código'																, ; //X3_TITSPA
		'Code'																	, ; //X3_TITENG
		'Código Cartão Turismo'													, ; //X3_DESCRIC
		'Código tarjeta turismo'												, ; //X3_DESCSPA
		'Tourism Card Code'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		"ExistCpo('G3D',FWFldGet('G90_CODIGO'))"								, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'G3D'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G90'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G90_NUMFAT'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		9																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Fatura'																, ; //X3_TITULO
		'Factura'																, ; //X3_TITSPA
		'Invoice'																, ; //X3_TITENG
		'Fatura do Cartão'														, ; //X3_DESCRIC
		'Factura de tarjeta'													, ; //X3_DESCSPA
		'Card Invoice'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G90'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G90_NCARD'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Núm. Cartão'															, ; //X3_TITULO
		'Nº Tarjeta'															, ; //X3_TITSPA
		'Card no.'																, ; //X3_TITENG
		'Número Cartão Turismo'													, ; //X3_DESCRIC
		'Nº Tarjeta turismo'													, ; //X3_DESCSPA
		'Tourism Card Number'													, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G90'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'G90_CODFOR'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód. Fornec.'															, ; //X3_TITULO
		'Cód. Prov.'															, ; //X3_TITSPA
		'Supp Code'																, ; //X3_TITENG
		'Código Fornecedor'														, ; //X3_DESCRIC
		'Código de proveedor'													, ; //X3_DESCSPA
		'Supplier Code'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		'001'																	, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G90'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'G90_LJFOR'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Loja'																	, ; //X3_TITULO
		'Tienda'																, ; //X3_TITSPA
		'Store'																	, ; //X3_TITENG
		'Loja Fornecedor'														, ; //X3_DESCRIC
		'Tienda proveedor'														, ; //X3_DESCSPA
		'Supplier Store'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		'002'																	, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G90'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'G90_FORNEC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Fornecedor'															, ; //X3_TITULO
		'Proveedor'																, ; //X3_TITSPA
		'Supplier'																, ; //X3_TITENG
		'Razão Social Fornecedor'												, ; //X3_DESCRIC
		'Razón social proveedor'												, ; //X3_DESCSPA
		'Supplier Company Name'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		"IIf(!INCLUI,Posicione('SA2',1,xFilial('SA2')+G90->G90_CODFOR+G90->G90_LJFOR,'A2_NOME'),'')", ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'V'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		"Posicione('SA2',1,xFilial('SA2')+G90->G90_CODFOR+G90->G90_LJFOR,'A2_NOME')", ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G90'																	, ; //X3_ARQUIVO
		'08'																	, ; //X3_ORDEM
		'G90_TIPO'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Classific.'															, ; //X3_TITULO
		'Clasific.'																, ; //X3_TITSPA
		'Classific.'															, ; //X3_TITENG
		'Classif.Cartão Turismo'												, ; //X3_DESCRIC
		'Clasif. Tarjeta turismo'												, ; //X3_DESCSPA
		'Tourism Card Classificati'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G90'																	, ; //X3_ARQUIVO
		'09'																	, ; //X3_ORDEM
		'G90_MOEDA'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Moeda'																	, ; //X3_TITULO
		'Moneda'																, ; //X3_TITSPA
		'Currency'																, ; //X3_TITENG
		'Moeda'																	, ; //X3_DESCRIC
		'Moneda'																, ; //X3_DESCSPA
		'Currency'																, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistCpo("G5T",M->G90_MOEDA) .And. TURMOEDFIN(M->G90_MOEDA)'			, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'G5TFIL'																, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G90'																	, ; //X3_ARQUIVO
		'10'																	, ; //X3_ORDEM
		'G90_NATURE'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Natureza'																, ; //X3_TITULO
		'Modalidad'																, ; //X3_TITSPA
		'Class'																	, ; //X3_TITENG
		'Natureza Financeira'													, ; //X3_DESCRIC
		'Modalidad financiera'													, ; //X3_DESCSPA
		'Financial Class'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		"ExistCpo('SED',FWFldGet('G90_NATURE'))"								, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'SED'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G90'																	, ; //X3_ARQUIVO
		'11'																	, ; //X3_ORDEM
		'G90_DTLANC'															, ; //X3_CAMPO
		'D'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Dt. Inclusão'															, ; //X3_TITULO
		'Fch. Inclus.'															, ; //X3_TITSPA
		'Inclu. Dt'																, ; //X3_TITENG
		'Data de Inclusão'														, ; //X3_DESCRIC
		'Fecha de inclusión'													, ; //X3_DESCSPA
		'Inclusion Date'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IIF(INCLUI,DDATABASE,NIL)'												, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G90'																	, ; //X3_ARQUIVO
		'12'																	, ; //X3_ORDEM
		'G90_FATINI'															, ; //X3_CAMPO
		'D'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Periodo Ini.'															, ; //X3_TITULO
		'Período Ini.'															, ; //X3_TITSPA
		'Ini Period'															, ; //X3_TITENG
		'Periodo inicial da Fatura'												, ; //X3_DESCRIC
		'Período inicial factura'												, ; //X3_DESCSPA
		'Invoice Initial Period'												, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)														, ; //X3_RESERV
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G90'																	, ; //X3_ARQUIVO
		'13'																	, ; //X3_ORDEM
		'G90_FATFIM'															, ; //X3_CAMPO
		'D'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Periodo Fim'															, ; //X3_TITULO
		'Período Fin.'															, ; //X3_TITSPA
		'Final Period'															, ; //X3_TITENG
		'Periodo Final da Fatura'												, ; //X3_DESCRIC
		'Período final factura'													, ; //X3_DESCSPA
		'Invoice Final Period'													, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)														, ; //X3_RESERV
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G90'																	, ; //X3_ARQUIVO
		'14'																	, ; //X3_ORDEM
		'G90_DTVENC'															, ; //X3_CAMPO
		'D'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Data Venc.'															, ; //X3_TITULO
		'Fch. Venc.'															, ; //X3_TITSPA
		'Due Date'																, ; //X3_TITENG
		'Data de Vencto da Fatura'												, ; //X3_DESCRIC
		'Fecha Vencto de factura'												, ; //X3_DESCSPA
		'Invoice Due Date'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		'M->G90_DTVENC >= M->G90_DTLANC'										, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G90'																	, ; //X3_ARQUIVO
		'15'																	, ; //X3_ORDEM
		'G90_TOLERA'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		12																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Tolerância'															, ; //X3_TITULO
		'Tolerancia'															, ; //X3_TITSPA
		'Tolerance'																, ; //X3_TITENG
		'Valor da Tolerância'													, ; //X3_DESCRIC
		'Valor de la tolerancia'												, ; //X3_DESCSPA
		'Tolerance Value'														, ; //X3_DESCENG
		'@E 999,999,999.99'														, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G90'																	, ; //X3_ARQUIVO
		'16'																	, ; //X3_ORDEM
		'G90_STATUS'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Status'																, ; //X3_TITULO
		'Estatus'																, ; //X3_TITSPA
		'Status'																, ; //X3_TITENG
		'Status da Fatura'														, ; //X3_DESCRIC
		'Estatus de la factura'													, ; //X3_DESCSPA
		'Invoice Status'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'1'																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		'1=Aberta;2= Efetivada'													, ; //X3_CBOX
		'1=Pendiente;2= Efectivada'												, ; //X3_CBOXSPA
		'1=Open;2= Effected'													, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G90'																	, ; //X3_ARQUIVO
		'17'																	, ; //X3_ORDEM
		'G90_PREFIX'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		3																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Prefixo'																, ; //X3_TITULO
		'Prefijo'																, ; //X3_TITSPA
		'Prefix'																, ; //X3_TITENG
		'Prefixo'																, ; //X3_DESCRIC
		'Prefijo'																, ; //X3_DESCSPA
		'Prefix'																, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G90'																	, ; //X3_ARQUIVO
		'18'																	, ; //X3_ORDEM
		'G90_NUMTIT'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		9																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Num. Titulo'															, ; //X3_TITULO
		'Nº Título'																, ; //X3_TITSPA
		'Bill no.'																, ; //X3_TITENG
		'Número do Título'														, ; //X3_DESCRIC
		'Número del título'														, ; //X3_DESCSPA
		'Bill Number'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G90'																	, ; //X3_ARQUIVO
		'19'																	, ; //X3_ORDEM
		'G90_PARCEL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Parcela'																, ; //X3_TITULO
		'Cuota'																	, ; //X3_TITSPA
		'Installment'															, ; //X3_TITENG
		'Parcela'																, ; //X3_DESCRIC
		'Cuota'																	, ; //X3_DESCSPA
		'Installment'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G90'																	, ; //X3_ARQUIVO
		'20'																	, ; //X3_ORDEM
		'G90_TPTIT'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		3																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tp. Titulo'															, ; //X3_TITULO
		'Tp. Título'															, ; //X3_TITSPA
		'Bill Type'																, ; //X3_TITENG
		'Tipo do Título'														, ; //X3_DESCRIC
		'Tipo de título'														, ; //X3_DESCSPA
		'Bill Type'																, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	//G91 - Itens - Faturas de Cartoes
	aAdd( aSX3, { ;
		'G91'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G91_FILIAL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Filial'																, ; //X3_TITULO
		'Sucursal'																, ; //X3_TITSPA
		'Branch'																, ; //X3_TITENG
		'Filial do Sistema'														, ; //X3_DESCRIC
		'Sucursal del sistema'													, ; //X3_DESCSPA
		'System Branch'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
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
		'033'																	, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G91'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G91_CODIGO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Código'																, ; //X3_TITULO
		'Código'																, ; //X3_TITSPA
		'Code'																	, ; //X3_TITENG
		'Código Cartão Turismo'													, ; //X3_DESCRIC
		'Código tarjeta turismo'												, ; //X3_DESCSPA
		'Tourism Card Code'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G91'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G91_NUMFAT'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		9																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Fatura'																, ; //X3_TITULO
		'Factura'																, ; //X3_TITSPA
		'Invoice'																, ; //X3_TITENG
		'Fatura do Cartão'														, ; //X3_DESCRIC
		'Factura de la tarjeta'													, ; //X3_DESCSPA
		'Card Invoice'															, ; //X3_DESCENG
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
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G91'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G91_ITEM'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		4																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Item'																	, ; //X3_TITULO
		'Ítem'																	, ; //X3_TITSPA
		'Item'																	, ; //X3_TITENG
		'Código do Item'														, ; //X3_DESCRIC
		'Código del ítem'														, ; //X3_DESCSPA
		'Item Code'																, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G91'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'G91_OPERAC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Operação'																, ; //X3_TITULO
		'Operación'																, ; //X3_TITSPA
		'Operation'																, ; //X3_TITENG
		'Tipo de Operação do Item'												, ; //X3_DESCRIC
		'Tipo operación del ítem'												, ; //X3_DESCSPA
		'Item Operation Type'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		'1=Emissao/Reemissao;2=Reembolso;3=Outros Creditos;4=Outros Debitos'	, ; //X3_CBOX
		'1=Emisión/Reemisión;2=Reembolso;3=Otros créditos;4=Otros débitos'		, ; //X3_CBOXSPA
		'1=Issue/Re-issue;2=Refund;3=Other Credits;4=Other Debits'				, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G91'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'G91_DOCFOR'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		25																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Documento'																, ; //X3_TITULO
		'Documento'																, ; //X3_TITSPA
		'Document'																, ; //X3_TITENG
		'Documento do Fornecedor'												, ; //X3_DESCRIC
		'Documento del proveedor'												, ; //X3_DESCSPA
		'Supplier Document'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G91'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'G91_CHAVE'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		25																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Chave Ass.'															, ; //X3_TITULO
		'Clave Asoc'															, ; //X3_TITSPA
		'Ass. Key'																, ; //X3_TITENG
		'Chave de Associação'													, ; //X3_DESCRIC
		'Clave de asociación'													, ; //X3_DESCSPA
		'Association Key'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G91'																	, ; //X3_ARQUIVO
		'08'																	, ; //X3_ORDEM
		'G91_FORNEC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Fornec. Prod'															, ; //X3_TITULO
		'Provee. Prod'															, ; //X3_TITSPA
		'Prod Supp'																, ; //X3_TITENG
		'Nome Forn.Prod.'														, ; //X3_DESCRIC
		'Nomb Prov. Prod.'														, ; //X3_DESCSPA
		'Prod. Supplier Name'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G91'																	, ; //X3_ARQUIVO
		'09'																	, ; //X3_ORDEM
		'G91_VALOR'																, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Valor'																	, ; //X3_TITULO
		'Valor'																	, ; //X3_TITSPA
		'Value'																	, ; //X3_TITENG
		'Valor dos serviços'													, ; //X3_DESCRIC
		'Valor de los servicios'												, ; //X3_DESCSPA
		'Services Value'														, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		"FWFldGet('G91_VALOR') > 0"												, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G91'																	, ; //X3_ARQUIVO
		'10'																	, ; //X3_ORDEM
		'G91_TARIFA'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Tarifa'																, ; //X3_TITULO
		'Tarifa'																, ; //X3_TITSPA
		'Fee'																	, ; //X3_TITENG
		'Valor da tarifa'														, ; //X3_DESCRIC
		'Valor de tarifa'														, ; //X3_DESCSPA
		'Fee Value'																, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		"FWFldGet('G91_TARIFA') >= 0"											, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G91'																	, ; //X3_ARQUIVO
		'11'																	, ; //X3_ORDEM
		'G91_TAXAS'																, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Taxas'																	, ; //X3_TITULO
		'Tasas'																	, ; //X3_TITSPA
		'Rates'																	, ; //X3_TITENG
		'Valor das taxas'														, ; //X3_DESCRIC
		'Valor de las tasas'													, ; //X3_DESCSPA
		'Rates Value'															, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		"FWFldGet('G91_TAXAS') >= 0"											, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G91'																	, ; //X3_ARQUIVO
		'12'																	, ; //X3_ORDEM
		'G91_EXTRAS'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		16																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Extras'																, ; //X3_TITULO
		'Extras'																, ; //X3_TITSPA
		'Extras'																, ; //X3_TITENG
		'Valor dos Extras'														, ; //X3_DESCRIC
		'Valor de los extras'													, ; //X3_DESCSPA
		'Extras Value'															, ; //X3_DESCENG
		'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
		"FWFldGet('G91_EXTRAS') >= 0"											, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G91'																	, ; //X3_ARQUIVO
		'13'																	, ; //X3_ORDEM
		'G91_DTEMIS'															, ; //X3_CAMPO
		'D'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Dt.Emissão'															, ; //X3_TITULO
		'Fch.Emis.'																, ; //X3_TITSPA
		'Issue Dt'																, ; //X3_TITENG
		'Data de emissão'														, ; //X3_DESCRIC
		'Fecha de emisión'														, ; //X3_DESCSPA
		'Issue Date'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G91'																	, ; //X3_ARQUIVO
		'14'																	, ; //X3_ORDEM
		'G91_TIPO'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo'																	, ; //X3_TITULO
		'Tipo'																	, ; //X3_TITSPA
		'Type'																	, ; //X3_TITENG
		'Tipo do item'															, ; //X3_DESCRIC
		'Tipo de ítem'															, ; //X3_DESCSPA
		'Item Type'																, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		'1=Débito;2=Crédito'													, ; //X3_CBOX
		'1=Débito;2=Crédito'													, ; //X3_CBOXSPA
		'1=Debit;2=Credit'														, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G91'																	, ; //X3_ARQUIVO
		'15'																	, ; //X3_ORDEM
		'G91_CLASSI'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Classif.Item'															, ; //X3_TITULO
		'Clasif.Ítem'															, ; //X3_TITSPA
		'Item Class.'															, ; //X3_TITENG
		'Classificação do Item'													, ; //X3_DESCRIC
		'Clasificación del ítem'												, ; //X3_DESCSPA
		'Item Classification'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G91'																	, ; //X3_ARQUIVO
		'16'																	, ; //X3_ORDEM
		'G91_DETAIL'															, ; //X3_CAMPO
		'M'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Detalhes'																, ; //X3_TITULO
		'Detalles'																, ; //X3_TITSPA
		'Details'																, ; //X3_TITENG
		'Detalhes'																, ; //X3_DESCRIC
		'Detalles'																, ; //X3_DESCSPA
		'Details'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G91'																	, ; //X3_ARQUIVO
		'17'																	, ; //X3_ORDEM
		'G91_DIVERG'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		200																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Divergências'															, ; //X3_TITULO
		'Divergencias'															, ; //X3_TITSPA
		'Divergences'															, ; //X3_TITENG
		'Divergências'															, ; //X3_DESCRIC
		'Divergencias'															, ; //X3_DESCSPA
		'Divergences'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G91'																	, ; //X3_ARQUIVO
		'18'																	, ; //X3_ORDEM
		'G91_IMPORT'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Importado'																, ; //X3_TITULO
		'Importado'																, ; //X3_TITSPA
		'Imported'																, ; //X3_TITENG
		'Item Importado'														, ; //X3_DESCRIC
		'Ítem importado'														, ; //X3_DESCSPA
		'Imported Item'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'2'																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		'1=Sim;2=Não'															, ; //X3_CBOX
		'1=Sí;2=No'																, ; //X3_CBOXSPA
		'1=Yes;2=No'															, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G91'																	, ; //X3_ARQUIVO
		'19'																	, ; //X3_ORDEM
		'G91_ASSOCI'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cod.Assoc.'															, ; //X3_TITULO
		'Cód.Asoc.'																, ; //X3_TITSPA
		'Assoc. Code'															, ; //X3_TITENG
		'Cód. Associação'														, ; //X3_DESCRIC
		'Cód. Asociación'														, ; //X3_DESCSPA
		'Association Code'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G91'																	, ; //X3_ARQUIVO
		'20'																	, ; //X3_ORDEM
		'G91_LA'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Ident.L.A.'															, ; //X3_TITULO
		'Ident. A.A.'															, ; //X3_TITSPA
		'L.A. ID'																, ; //X3_TITENG
		'Ident. Lanc. Automatico'												, ; //X3_DESCRIC
		'Ident. Asiento automatico'												, ; //X3_DESCSPA
		'Automatic Entry ID'													, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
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
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G91'																	, ; //X3_ARQUIVO
		'21'																	, ; //X3_ORDEM
		'G91_LC'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Ident L.A.C.'															, ; //X3_TITULO
		'Ident A.A.A.'															, ; //X3_TITSPA
		'L.A.C. ID'																, ; //X3_TITENG
		'Identt. Lanc.Autom.Cancel'												, ; //X3_DESCRIC
		'Ident. Asiento Autom.Anu'												, ; //X3_DESCSPA
		'Automatic Entry Cancel ID'												, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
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
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	// 	Impostos
	aAdd( aSX3, { ;
		'G49'																	, ; //X3_ARQUIVO
		'08'																	, ; //X3_ORDEM
		'G49_MOEDA'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Moeda Fin.'															, ; //X3_TITULO
		'Moneda Fin.'															, ; //X3_TITSPA
		'Fin Currency'															, ; //X3_TITENG
		'Moeda Financeira'														, ; //X3_DESCRIC
		'Moneda financiera'														, ; //X3_DESCSPA
		'Financial Currency'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistCpo("G5P")'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) 								, ; //X3_USADO
		""																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(150) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		""																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'S'																		, ; //X3_IDXSRV
		'N'																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	//Atualizando dicionário
	nPosArq := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_ARQUIVO" } )
	nPosOrd := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_ORDEM"   } )
	nPosCpo := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_CAMPO"   } )
	nPosTam := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_TAMANHO" } )
	nPosSXG := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_GRPSXG"  } )
	nPosVld := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_VALID"   } )
	
	aSort( aSX3,,, { |x,y| x[nPosArq]+x[nPosOrd]+x[nPosCpo] < y[nPosArq]+y[nPosOrd]+y[nPosCpo] } )
	
	dbSelectArea( "SX3" )
	dbSetOrder( 2 )
	cAliasAtu := ""
	
	For nI := 1 To Len( aSX3 )
	
		// Verifica se o campo faz parte de um grupo e ajusta tamanho
		If !Empty( aSX3[nI][nPosSXG] )
			
			SXG->( dbSetOrder( 1 ) )
			
			If SXG->( MSSeek( aSX3[nI][nPosSXG] ) )
			
				If aSX3[nI][nPosTam] <> SXG->XG_SIZE
		
					aSX3[nI][nPosTam] := SXG->XG_SIZE
		
				EndIf
			
			EndIf
		
		EndIf
	
		SX3->( dbSetOrder( 2 ) )
	
		If !( aSX3[nI][nPosArq] $ cAlias )
			cAlias += aSX3[nI][nPosArq] + "/"
		EndIf
	
		If !SX3->( dbSeek( PadR( aSX3[nI][nPosCpo], nTamSeek ) ) )
	
			// Busca ultima ocorrencia do alias
			If ( aSX3[nI][nPosArq] <> cAliasAtu )
				cSeqAtu   := "00"
				cAliasAtu := aSX3[nI][nPosArq]
	
				dbSetOrder( 1 )
				SX3->( dbSeek( cAliasAtu + "ZZ", .T. ) )
				dbSkip( -1 )
	
				If ( SX3->X3_ARQUIVO == cAliasAtu )
					cSeqAtu := SX3->X3_ORDEM
				EndIf
	
				nSeqAtu := Val( RetAsc( cSeqAtu, 3, .F. ) )
			EndIf
	
			nSeqAtu++
			cSeqAtu := RetAsc( Str( nSeqAtu ), 2, .T. )
	
			RecLock( "SX3", .T. )
			For nJ := 1 To Len( aSX3[nI] )
				If     nJ == nPosOrd  // Ordem
					SX3->( FieldPut( FieldPos( aEstrut[nJ][1] ), cSeqAtu ) )
	
				ElseIf aEstrut[nJ][2] > 0
					
					If lInDB .And. aEstrut[nJ][1]  == "X3_USADO"
						SX3->( FieldPut( FieldPos( aEstrut[nJ][1] ), X3TreatUso(aSX3[nI][nJ])))
					ElseIf lInDB .And. aEstrut[nJ][1] == "X3_RESERV"
						If aSX3[nI][19] == "…€"
							SX3->( FieldPut( FieldPos( aEstrut[nJ][1] ), "    x x         "))
						Else
							SX3->( FieldPut( FieldPos( aEstrut[nJ][1] ), X3TreatUso(aSX3[nI][nJ])))
						EndIf
					ElseIf lInDB .And. aEstrut[nJ][1] == "X3_OBRIGAT"
						If (aSX3[nI][3] $ cCampos)
							SX3->( FieldPut( FieldPos( aEstrut[nJ][1] ), "  x     "))
						EndIf
					Else
						SX3->( FieldPut( FieldPos( aEstrut[nJ][1] ), aSX3[nI][nJ] ) )
					EndIf	
					
				EndIf
			Next nJ
			
			DBCommit()
			MsUnLock()
		Else

			RecLock( "SX3", .F. )
			For nJ := 1 To Len( aSX3[nI] )

				cX3Campo := AllTrim( aEstrut[nJ][1] )

				cX3Dado  := SX3->( FieldGet( aEstrut[nJ][2] ) )

				If aEstrut[nJ][2] > 0 .AND. PadR( StrTran( AllToChar( cX3Dado ), " ", "" ), 250 ) <> PadR( StrTran( AllToChar( aSX3[nJ][1] ), " ", "" ), 250 ) .AND. ( cX3Campo <>  "X3_WHEN" .OR. ( cX3Campo == "X3_WHEN" .AND. Empty( cX3Dado ) ) ) .AND. !cX3Campo == "X3_ORDEM"

					If lInDB .And. aEstrut[nJ][1]  == "X3_USADO"
						SX3->( FieldPut( FieldPos( aEstrut[nJ][1] ), X3TreatUso(aSX3[nI][nJ])))
					ElseIf lInDB .And. aEstrut[nJ][1] == "X3_RESERV"
						If aSX3[nI][19] == "…€"
							SX3->( FieldPut( FieldPos( aEstrut[nJ][1] ), "    x x         "))
						Else
							SX3->( FieldPut( FieldPos( aEstrut[nJ][1] ), X3TreatUso(aSX3[nI][nJ])))
						EndIf
					ElseIf lInDB .And. aEstrut[nJ][1] == "X3_OBRIGAT"
						If (aSX3[nI][3] $ cCampos)
							SX3->( FieldPut( FieldPos( aEstrut[nJ][1] ), "  x     "))
						EndIf
					Else
						SX3->( FieldPut( FieldPos( aEstrut[nJ][1] ), aSX3[nI][nJ] ) )
					EndIf


				EndIf

			Next

			DBCommit()
			MsUnLock()
	
		EndIf
	
	Next nI
	
	//Liberação memória dos arrays conforme boas práticas FrameWork	
	aSize(aEstrut,0)
	aSize(aSX3,0)
	
	aEstrut := NIL
	aSX3	:= NIL


Return NIL