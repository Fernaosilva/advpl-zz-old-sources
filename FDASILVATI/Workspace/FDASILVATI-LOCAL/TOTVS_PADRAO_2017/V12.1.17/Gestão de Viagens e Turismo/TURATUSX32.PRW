#Include 'Protheus.ch'

//--------------------------------------------------------------------
/*/{Protheus.doc} TURATUSX32
Função de atualização da tabela SX3 da tabela G5N até a G8R

@author TOTVS Protheus
@since  22/09/2017
@version 1.0
/*/
//--------------------------------------------------------------------
Function TURATUSX32()
	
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
	Local cCampos	:= "G5N_FORNEC|G5O_CODIGO|G5O_DESCR" + ;
						"|G5P_CODIGO|G5P_DESCR|G5Q_CODIGO|G5Q_DESCR|G5R_CODIGO|G5R_DESCR|G5R_ALIQT|G5S_CIDADE|G5S_SIGLA|G5S_ESTADO|G5S_PAIS|G5T_CODIGO|G5T_DESCR|G5T_SIMBOL|G5T_MSBLQL" + ;
						"|G5U_CODIGO|G5U_DESCR|G5U_ACOFEE|G5U_CANFEE|G5U_MSBLQL|G6C_CODPFC|G6H_FATURA|G6H_TIPO|G6H_LAYOUT|G6H_MES|G6H_ANO|G6H_PERCID|G6H_PERIOD|G6H_EMISSA|G6H_VENCTO" + ;
						"|G6H_FORNEC|G6H_LOJA|G6I_TIPOIT|G6I_NUMCIA|G6I_MOEDA|G6I_TPOPER|G6I_TPFOP|G8B_CODIGO|G8B_DESCRI|G8B_CLIFOR|G8B_TIPO|G8B_NIVEL|G8B_APLCRV|G8M_CODIGO|G8M_SIGLA" + ;
						"|G8M_DESCR|G8M_CIDINI|G8M_CIDFIM|G8M_CODFOR|G8M_LJFOR|G8M_MSBLQL|G8N_CODLIN|G8N_CODIGO|G8N_CIDTRC|G8N_MSBLQL|G8O_CODIGO|G8O_DESCRI|G8O_MSBLQL|G8P_CODIGO" + ;
						"|G8P_DESCR|G8P_MSBLQL|G8Q_CODIGO|G8Q_DESCR|G8Q_MSBLQL|G8R_CODGRP"
	
	aEstrut := { { "X3_ARQUIVO", 0 }, { "X3_ORDEM"  , 0 }, { "X3_CAMPO"  , 0 }, { "X3_TIPO"   , 0 }, { "X3_TAMANHO", 0 }, { "X3_DECIMAL", 0 }, { "X3_TITULO" , 0 }, ;
             { "X3_TITSPA" , 0 }, { "X3_TITENG" , 0 }, { "X3_DESCRIC", 0 }, { "X3_DESCSPA", 0 }, { "X3_DESCENG", 0 }, { "X3_PICTURE", 0 }, { "X3_VALID"  , 0 }, ;
             { "X3_USADO"  , 0 }, { "X3_RELACAO", 0 }, { "X3_F3"     , 0 }, { "X3_NIVEL"  , 0 }, { "X3_RESERV" , 0 }, { "X3_CHECK"  , 0 }, { "X3_TRIGGER", 0 }, ;
             { "X3_PROPRI" , 0 }, { "X3_BROWSE" , 0 }, { "X3_VISUAL" , 0 }, { "X3_CONTEXT", 0 }, { "X3_OBRIGAT", 0 }, { "X3_VLDUSER", 0 }, { "X3_CBOX"   , 0 }, ;
             { "X3_CBOXSPA", 0 }, { "X3_CBOXENG", 0 }, { "X3_PICTVAR", 0 }, { "X3_WHEN"   , 0 }, { "X3_INIBRW" , 0 }, { "X3_GRPSXG" , 0 }, { "X3_FOLDER" , 0 }, ;
             { "X3_CONDSQL", 0 }, { "X3_CHKSQL" , 0 }, { "X3_IDXSRV" , 0 }, { "X3_ORTOGRA", 0 }, { "X3_TELA"   , 0 }, { "X3_POSLGT" , 0 }, { "X3_IDXFLD" , 0 }, ;
             { "X3_AGRUP"  , 0 }, { "X3_MODAL"  , 0 }, { "X3_PYME"   , 0 } }
	
	aEval( aEstrut, { |x| x[2] := SX3->( FieldPos( x[1] ) ) } )

	//G5N - Grupo de Fornec. X Fornec.
	aAdd( aSX3, { ;
		'G5N'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G5N_FILIAL'															, ; //X3_CAMPO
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G5N'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G5N_CODIGO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Código'																, ; //X3_TITULO
		'Código'																, ; //X3_TITSPA
		'Code'																	, ; //X3_TITENG
		'Código Grupo Fornecedores'												, ; //X3_DESCRIC
		'Código grupo proveedores'												, ; //X3_DESCSPA
		'Suppliers Group Code'													, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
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
		'G5N'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G5N_FORNEC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Fornecedor'															, ; //X3_TITULO
		'Proveedor'																, ; //X3_TITSPA
		'Supplier'																, ; //X3_TITENG
		'Código Fornecedor'														, ; //X3_DESCRIC
		'Código proveedor'														, ; //X3_DESCSPA
		'Supplier Code'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'TA025VldFor()'															, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'SA2A'																	, ; //X3_F3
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
		'001'																	, ; //X3_GRPSXG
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
		'G5N'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G5N_LOJA'																, ; //X3_CAMPO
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
		"ExistCpo('SA2',FwFldGet('G5N_FORNEC')+FwFldGet('G5N_LOJA')) .Or. Vazio()"	, ; //X3_VALID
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
		'002'																	, ; //X3_GRPSXG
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
		'G5N'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'G5N_NOME'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Nome'																	, ; //X3_TITULO
		'Nombre'																, ; //X3_TITSPA
		'Name'																	, ; //X3_TITENG
		'Nome Fornecedor'														, ; //X3_DESCRIC
		'Nombre proveedor'														, ; //X3_DESCSPA
		'Supplier Name'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		"IF(!INCLUI,POSICIONE('SA2',1,XFILIAL('SA2')+G5N->G5N_FORNEC,'A2_NOME'),'')", ; //X3_RELACAO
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
		"POSICIONE('SA2',1,XFILIAL('SA2')+G5N->G5N_FORNEC+G5N->G5N_LOJA,'A2_NOME')"	, ; //X3_INIBRW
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
	
	//G5O - Tipo de Emissão
	aAdd( aSX3, { ;
		'G5O'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G5O_FILIAL'															, ; //X3_CAMPO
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
		'G5O'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G5O_CODIGO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód. Emissão'															, ; //X3_TITULO
		'Cód. Emisión'															, ; //X3_TITSPA
		'Issue Code'															, ; //X3_TITENG
		'Código Tipo Emissão'													, ; //X3_DESCRIC
		'Código tipo emisión'													, ; //X3_DESCSPA
		'Issue Type Code'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'GETSXENUM("G5O","G5O_CODIGO")'											, ; //X3_RELACAO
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
		'G5O'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G5O_DESCR'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Descr. Emiss'															, ; //X3_TITULO
		'Descr. Emis'															, ; //X3_TITSPA
		'Issue Descr'															, ; //X3_TITENG
		'Descrição Tipo Emissão'												, ; //X3_DESCRIC
		'Descrip Tipo Emisión'													, ; //X3_DESCSPA
		'Issue Type Description'												, ; //X3_DESCENG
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	//G5P - Motivo de Divengencia
	aAdd( aSX3, { ;
		'G5P'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G5P_FILIAL'															, ; //X3_CAMPO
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
		'G5P'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G5P_CODIGO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód. Diverg.'															, ; //X3_TITULO
		'Cód. Diverg.'															, ; //X3_TITSPA
		'Diverg Code'															, ; //X3_TITENG
		'Cód. Mot. Divergência'													, ; //X3_DESCRIC
		'Cód. Mot. Divergencia'													, ; //X3_DESCSPA
		'Divergency Reason Code'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistChav("G5P")'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'GETSXENUM("G5P","G5P_CODIGO")'											, ; //X3_RELACAO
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
		'G5P'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G5P_DESCR'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Descrição'																, ; //X3_TITULO
		'Descripción'															, ; //X3_TITSPA
		'Description'															, ; //X3_TITENG
		'Descrição Divergência'													, ; //X3_DESCRIC
		'Descripción divergencia'												, ; //X3_DESCSPA
		'Divergency Description'												, ; //X3_DESCENG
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	//G5Q - Motivo de Intervencao
	aAdd( aSX3, { ;
		'G5Q'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G5Q_FILIAL'															, ; //X3_CAMPO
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
		'G5Q'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G5Q_CODIGO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód. Interv.'															, ; //X3_TITULO
		'Cód. Interv.'															, ; //X3_TITSPA
		'Interv Code'															, ; //X3_TITENG
		'Código Intervenção'													, ; //X3_DESCRIC
		'Código intervención'													, ; //X3_DESCSPA
		'Intervention Code'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistChav("G5Q")'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'GETSXENUM("G5Q","G5Q_CODIGO")'											, ; //X3_RELACAO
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
		'G5Q'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G5Q_DESCR'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Desc.Interv.'															, ; //X3_TITULO
		'Desc.Interv.'															, ; //X3_TITSPA
		'Interv Descr'															, ; //X3_TITENG
		'Descrição da Intervenção'												, ; //X3_DESCRIC
		'Descripción intervención'												, ; //X3_DESCSPA
		'Intervention Description'												, ; //X3_DESCENG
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	//G5R - Impostos
	aAdd( aSX3, { ;
		'G5R'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G5R_FILIAL'															, ; //X3_CAMPO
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
		'G5R'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G5R_CODIGO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód. Imposto'															, ; //X3_TITULO
		'Cód. Impuest'															, ; //X3_TITSPA
		'Tax Code'																, ; //X3_TITENG
		'Código do Imposto'														, ; //X3_DESCRIC
		'Código del impuesto'													, ; //X3_DESCSPA
		'Tax Code'																, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistChav("G5R")'														, ; //X3_VALID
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
		'INCLUI'																, ; //X3_WHEN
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
		'G5R'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G5R_DESCR'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Descr. Imp.'															, ; //X3_TITULO
		'Descr. Imp.'															, ; //X3_TITSPA
		'Tax Descr'																, ; //X3_TITENG
		'Descrição do Imposto'													, ; //X3_DESCRIC
		'Descpción impuesto'													, ; //X3_DESCSPA
		'Tax Description'														, ; //X3_DESCENG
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
		'G5R'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G5R_ALIQT'																, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		9																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Alíquota'																, ; //X3_TITULO
		'Alícuota'																, ; //X3_TITSPA
		'Rate'																	, ; //X3_TITENG
		'Aliquota do Imposto'													, ; //X3_DESCRIC
		'Alícuota del impuesto'													, ; //X3_DESCSPA
		'Tax Rate'																, ; //X3_DESCENG
		'@E 999,999.99'															, ; //X3_PICTURE
		'M->G5R_ALIQT >=  0'													, ; //X3_VALID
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
	
	//G5S - Cidades
	aAdd( aSX3, { ;
		'G5S'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G5S_FILIAL'															, ; //X3_CAMPO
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
		'G5S'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G5S_CODIGO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód. Cidade'															, ; //X3_TITULO
		'Cód. Ciudad'															, ; //X3_TITSPA
		'City Code'																, ; //X3_TITENG
		'Código da Cidade'														, ; //X3_DESCRIC
		'Código de la ciudad'													, ; //X3_DESCSPA
		'City Code'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'GETSXENUM("G5S","G5S_CODIGO")'											, ; //X3_RELACAO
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G5S'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G5S_CIDADE'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		50																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Nome Cidade'															, ; //X3_TITULO
		'Nom. Ciudad'															, ; //X3_TITSPA
		'City Name'																, ; //X3_TITENG
		'Nome da Cidade'														, ; //X3_DESCRIC
		'Nombre de la ciudad'													, ; //X3_DESCSPA
		'City Name'																, ; //X3_DESCENG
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
		'G5S'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G5S_SIGLA'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Sigla'																	, ; //X3_TITULO
		'Est'																	, ; //X3_TITSPA
		'State'																	, ; //X3_TITENG
		'Sigla do Estado'														, ; //X3_DESCRIC
		'Sigla del estado'														, ; //X3_DESCSPA
		'State Acronym'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistCpo("SX5","12"+M->G5S_SIGLA) .Or. Vazio()'						, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'12'																	, ; //X3_F3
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
		'G5S'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'G5S_ESTADO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		30																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Nome Estado'															, ; //X3_TITULO
		'Nom. Estado'															, ; //X3_TITSPA
		'State Name'															, ; //X3_TITENG
		'Nome do Estado'														, ; //X3_DESCRIC
		'Nombre del estado'														, ; //X3_DESCSPA
		'State Name'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		"IIF(!INCLUI,POSICIONE('SX5',1,XFILIAL('SX5')+'12'+G5S->G5S_SIGLA,'X5_DESCRI'),'')", ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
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
		'POSICIONE("SX5",1,XFILIAL("SX5")+"12"+G5S->G5S_SIGLA,"X5_DESCRI")'		, ; //X3_INIBRW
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
		'G5S'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'G5S_PAIS'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		3																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód. País'																, ; //X3_TITULO
		'Cód. País'																, ; //X3_TITSPA
		'Country Code'															, ; //X3_TITENG
		'Código do País'														, ; //X3_DESCRIC
		'Código del país'														, ; //X3_DESCSPA
		'Country Code'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistCpo("SYA",FwFldGet("G5S_PAIS"))'									, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'SYA'																	, ; //X3_F3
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
		'G5S'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'G5S_PAISDE'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		25																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Nome do País'															, ; //X3_TITULO
		'Nom del país'															, ; //X3_TITSPA
		'Country Name'															, ; //X3_TITENG
		'Nome do País'															, ; //X3_DESCRIC
		'Nombre del país'														, ; //X3_DESCSPA
		'Country Name'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		"IIF(!INCLUI,POSICIONE('SYA', 1, XFILIAL('SYA')+FWFLDGET('G5S_PAIS'), 'YA_DESCR'),'')", ; //X3_RELACAO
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
		'Posicione("SYA", 1, xFilial("SYA")+G5S->G5S_PAIS,"YA_DESCR")'			, ; //X3_INIBRW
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
		'G5S'																	, ; //X3_ARQUIVO
		'08'																	, ; //X3_ORDEM
		'G5S_IATA'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'IATA'																	, ; //X3_TITULO
		'IATA'																	, ; //X3_TITSPA
		'IATA'																	, ; //X3_TITENG
		'Código IATA'															, ; //X3_DESCRIC
		'Código IATA'															, ; //X3_DESCSPA
		'IATA Code'																, ; //X3_DESCENG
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
	
	//G5T - Moeda Turismo
	aAdd( aSX3, { ;
		'G5T'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G5T_FILIAL'															, ; //X3_CAMPO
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
		'G5T'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G5T_CODIGO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód. Moeda'															, ; //X3_TITULO
		'Cód. Moneda'															, ; //X3_TITSPA
		'Curr Code'																, ; //X3_TITENG
		'Código da Moeda Turismo'												, ; //X3_DESCRIC
		'Código moneda turismo'													, ; //X3_DESCSPA
		'Tourism Currency Code'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'GETSXENUM("G5T","G5T_CODIGO")'											, ; //X3_RELACAO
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
		'G5T'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G5T_DESCR'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		20																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Nome Moeda'															, ; //X3_TITULO
		'Nom. Moneda'															, ; //X3_TITSPA
		'Curr Name'																, ; //X3_TITENG
		'Nome da Moeda Turismo'													, ; //X3_DESCRIC
		'Nombre moneda turismo'													, ; //X3_DESCSPA
		'Tourism Currency Name'													, ; //X3_DESCENG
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
		'G5T'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G5T_SIMBOL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Simb. Moeda'															, ; //X3_TITULO
		'Simb. Moneda'															, ; //X3_TITSPA
		'Curr Symbol'															, ; //X3_TITENG
		'Simbolo da Moeda'														, ; //X3_DESCRIC
		'Símbolo de la moneda'													, ; //X3_DESCSPA
		'Currency Symbol'														, ; //X3_DESCENG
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
		'G5T'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'G5T_MSBLQL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Bloqueado'																, ; //X3_TITULO
		'Bloqueado'																, ; //X3_TITSPA
		'Blocked'																, ; //X3_TITENG
		'Registro Bloqueado?'													, ; //X3_DESCRIC
		'¿Registro bloqueado?'													, ; //X3_DESCSPA
		'Blocked Record?'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		'Pertence("12")'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'"2"'																	, ; //X3_RELACAO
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
		'G5T'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'G5T_MOEDAF'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Moeda Financ'															, ; //X3_TITULO
		'Moneda Finan'															, ; //X3_TITSPA
		'Financ Curr'															, ; //X3_TITENG
		'Moeda Financeira'														, ; //X3_DESCRIC
		'Moneda financiera'														, ; //X3_DESCSPA
		'Financial Currency'													, ; //X3_DESCENG
		'99'																	, ; //X3_PICTURE
		'IIF( FwFldGet("G5T_MOEDAF") > 0, FwFldGet("G5T_MOEDAF") <= MOEDFIN(), .T. )', ; //X3_VALID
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
	
	//G5U - Motivo de Cancelamento
	aAdd( aSX3, { ;
		'G5U'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G5U_FILIAL'															, ; //X3_CAMPO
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
		'G5U'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G5U_CODIGO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód. Cancel.'															, ; //X3_TITULO
		'Cód. Anulac.'															, ; //X3_TITSPA
		'Canc Code'																, ; //X3_TITENG
		'Código Motivo Cancelam.'												, ; //X3_DESCRIC
		'Código motivo anulación'												, ; //X3_DESCSPA
		'Cancelation Reason Code'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistChav("G5U")'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'GETSXENUM("G5U","G5U_CODIGO")'											, ; //X3_RELACAO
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
		'INCLUI'																, ; //X3_WHEN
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
		'G5U'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G5U_DESCR'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Descr. Canc.'															, ; //X3_TITULO
		'Descr. Anul.'															, ; //X3_TITSPA
		'Canc Descr'															, ; //X3_TITENG
		'Descrição Motivo de Canc.'												, ; //X3_DESCRIC
		'Descripción motivo Anul.'												, ; //X3_DESCSPA
		'Canc Reason Description'												, ; //X3_DESCENG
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
		'G5U'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G5U_ACOFEE'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Aval. FEE?'															, ; //X3_TITULO
		'¿Evalúa FEE?'															, ; //X3_TITSPA
		'Eval FEE?'																, ; //X3_TITENG
		'Avalia Acordo FEE?'													, ; //X3_DESCRIC
		'¿Evalúa acuerdo FEE?'													, ; //X3_DESCSPA
		'Evaluate Agreement FEE?'												, ; //X3_DESCENG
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
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G5U'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'G5U_CANFEE'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Canc. FEE?'															, ; //X3_TITULO
		'¿Anula FEE?'															, ; //X3_TITSPA
		'Canc. FEE?'															, ; //X3_TITENG
		'Cancela FEE Origem?'													, ; //X3_DESCRIC
		'¿Anula FEE de origen?'													, ; //X3_DESCSPA
		'Cancel Source FEE?'													, ; //X3_DESCENG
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
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G5U'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'G5U_MSBLQL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Bloqueado'																, ; //X3_TITULO
		'Bloqueado'																, ; //X3_TITSPA
		'Blocked'																, ; //X3_TITENG
		'Registro Bloqueado?'													, ; //X3_DESCRIC
		'¿Registro bloqueado?'													, ; //X3_DESCSPA
		'Blocked Record?'														, ; //X3_DESCENG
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
	
	//Acordos de Cliente - G5Z - Itens do Management
	aAdd( aSX3, { ;
		'G5Z'																	, ; //X3_ARQUIVO
		'09'																	, ; //X3_ORDEM
		'G5Z_DSCFML'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		30																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Desc Fórmula'															, ; //X3_TITULO
		'Desc Fórmula'															, ; //X3_TITSPA
		'Form Desc'																, ; //X3_TITENG
		'Descrição da Fórmula'													, ; //X3_DESCRIC
		'Descripción de la fórmula'												, ; //X3_DESCSPA
		'Formula Description'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		'IIF(!INCLUI, ALLTRIM(POSICIONE("SM4", 1, XFILIAL("SM4")+G5Z->G5Z_FORMUL, "M4_DESCR")), "")'	, ; //X3_RELACAO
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
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'2'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	//G6C Param Fechamento X Clientes
	aAdd( aSX3, { ;
		'G6C'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G6C_FILIAL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Filial'																, ; //X3_TITULO
		'Sucursal'																, ; //X3_TITSPA
		'Branch'																, ; //X3_TITENG
		'Filial do Sistema'														, ; //X3_DESCRIC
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
		'G6C'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G6C_CODPFC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód Fecha.'															, ; //X3_TITULO
		'Cód Cierre'															, ; //X3_TITSPA
		'ClsgParamCod'															, ; //X3_TITENG
		'Código Parâmetro Fechamen'												, ; //X3_DESCRIC
		'Código Parámetro Cierre'												, ; //X3_DESCSPA
		'Closing Parameter Code'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		"Vazio() .Or. ExistChav('G63',M->G6C_CODPFC)"							, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'G63'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(151) + Chr(128)														, ; //X3_RESERV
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
		'G6C'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G6C_DSCPFC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		30																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Descrição'																, ; //X3_TITULO
		'Descripción'															, ; //X3_TITSPA
		'Description'															, ; //X3_TITENG
		'Descrição Parâmetro Fecha'												, ; //X3_DESCRIC
		'Descrip. Parámetro Cierre'												, ; //X3_DESCSPA
		'Closing parameter Descrip'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		'IIF(!INCLUI,Posicione("G63", 1, xFilial("G63")+FWFldGet("GP4_ CODPFC"), "G63_DESC"),"")', ; //X3_RELACAO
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
		'Posicione("G63", 1, xFilial("G63")+FWFldGet("GP4_ CODPFC"), "G63_DESC")'	, ; //X3_INIBRW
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
		'G6C'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G6C_TPPFCH'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo'																	, ; //X3_TITULO
		'Tipo'																	, ; //X3_TITSPA
		'Type'																	, ; //X3_TITENG
		'Tipo Parâmetro Fechamento'												, ; //X3_DESCRIC
		'Tipo Parámetro Cierre'													, ; //X3_DESCSPA
		'Closing Parameter Type'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Pertence("123")'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		'IIF(!INCLUI,Posicione("G63", 1, xFilial("G63")+FWFldGet("G6C_CODPFC"), "G63_TIPO"),"")', ; //X3_RELACAO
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
		'1=Receita;2=Serviço;3=Ambos'											, ; //X3_CBOX
		'1=Ingreso;2=Servicio;3=Ambos'											, ; //X3_CBOXSPA
		'1=Income.2=Service.3=Both'												, ; //X3_CBOXENG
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
		'G6C'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'G6C_CODCLI'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód. Cliente'															, ; //X3_TITULO
		'Cód. Cliente'															, ; //X3_TITSPA
		'CustomerCode'															, ; //X3_TITENG
		'Código do Cliente'														, ; //X3_DESCRIC
		'Código del cliente'													, ; //X3_DESCSPA
		'Customer Code'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		"Vazio() .Or. ExistChav('SA1',M->G6C_CODCLI)"							, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'SA1CLI'																, ; //X3_F3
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
		'G6C'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'G6C_LOJCLI'															, ; //X3_CAMPO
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
		"Vazio() .Or. ExistChav('SA1',M->G6C_CODCLI+ M->G6C_LOJCLI)"			, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'SA1LJ'																	, ; //X3_F3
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
		'G6C'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'G6C_RAZSOC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Razão Social'															, ; //X3_TITULO
		'Razón Social'															, ; //X3_TITSPA
		'Company Name'															, ; //X3_TITENG
		'Razão Social Cliente'													, ; //X3_DESCRIC
		'Razón Social Cliente'													, ; //X3_DESCSPA
		'Customer Company Name'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		'IIF(!INCLUI,Posicione("SA1", 1, xFilial("SA1")+FWFldGet("G6C_CODCLI")+FWFldGet("G6C_LOJCLI"), "A1_NOME"),"")', ; //X3_RELACAO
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
		'Posicione("SA1",1, xFilial("SA1")+FWFldGet("G6C_CODCLI")+FWFldGet("G6C_LOJCLI"))', ; //X3_INIBRW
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
	
	//G6H - Cabecalho das Faturas Aereas
	aAdd( aSX3, { ;
		'G6H'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G6H_FILIAL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Filial'																, ; //X3_TITULO
		'Sucursal'																, ; //X3_TITSPA
		'Branch'																, ; //X3_TITENG
		'Filial do Sistema'														, ; //X3_DESCRIC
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
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6H'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G6H_FATURA'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		9																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Fatura'																, ; //X3_TITULO
		'Factura'																, ; //X3_TITSPA
		'Invoice'																, ; //X3_TITENG
		'Codigo da Fatura Aerea'												, ; //X3_DESCRIC
		'Código de factura aérea'												, ; //X3_DESCSPA
		'Air Invoice Code'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IIf(IsInCallStack("FWMILEIMPORT"),"",GetSXENum("G6H","G6H_FATURA"))'		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(149) + Chr(128)														, ; //X3_RESERV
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
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6H'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G6H_TIPO'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo Importa'															, ; //X3_TITULO
		'Tipo Importa'															, ; //X3_TITSPA
		'Import Type'															, ; //X3_TITENG
		'Tipo de Importacao'													, ; //X3_DESCRIC
		'Tipo de importación'													, ; //X3_DESCSPA
		'Import Type'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Pertence("123")'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IIf(!IsBlind(), "3", "")'												, ; //X3_RELACAO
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
		'1=Diretorio;2=Arquivo;3=Fisico'										, ; //X3_CBOX
		'1=Directorio;2=Archivo;3=Físico'										, ; //X3_CBOXSPA
		'1=Directory.2=File.3=Physical'											, ; //X3_CBOXENG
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
		'G6H'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G6H_LAYOUT'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Layout'																, ; //X3_TITULO
		'Layout'																, ; //X3_TITSPA
		'Layout'																, ; //X3_TITENG
		'Layout da Fatura'														, ; //X3_DESCRIC
		'Layout de la factura'													, ; //X3_DESCSPA
		'Invoice Layout'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Pertence("1234567")'													, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IIf(!IsBlind(), "3", "")'												, ; //X3_RELACAO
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
		'1=BSP Detalhado;2=BSP Simplificado;3=Aereo Manual;4=Aereo Localizador;5=Outros;6=BSP AVIANCA;7=BSP TAM', ; //X3_CBOX
		'1=BSP Detallado;2=BSP Simplificado;3=Aéreo Manual;4=Aéreo Ubicador;5=Otros;6=BSP AVIANCA;7=BSP TAM', ; //X3_CBOXSPA
		'1=BSP Detailed;2=BSP Simplified;3=Air Manual;4=Air Localizer;5=Others;6=BSP AVIANCA;7=BSP TAM', ; //X3_CBOXENG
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
		'G6H'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'G6H_MES'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Mes'																	, ; //X3_TITULO
		'Mes'																	, ; //X3_TITSPA
		'Month'																	, ; //X3_TITENG
		'Mes de Referencia Fatura'												, ; //X3_DESCRIC
		'Mes de referencia factura'												, ; //X3_DESCSPA
		'Invoice Reference Month'												, ; //X3_DESCENG
		'99'																	, ; //X3_PICTURE
		'Val(M->G6H_MES) >= 1 .and. Val(M->G6H_MES) <= 12'						, ; //X3_VALID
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
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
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
		'G6H'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'G6H_ANO'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		4																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Ano'																	, ; //X3_TITULO
		'Año'																	, ; //X3_TITSPA
		'Year'																	, ; //X3_TITENG
		'Ano de Referencia Fatura'												, ; //X3_DESCRIC
		'Año Referencia Factura'												, ; //X3_DESCSPA
		'Invoice Reference Year'												, ; //X3_DESCENG
		'9999'																	, ; //X3_PICTURE
		'Iif(!IsInCallStack("TURA038IMP"),Val(M->G6H_ANO) >= Year(dDataBase) - 1,.T.)', ; //X3_VALID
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
		'G6H'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'G6H_PERCID'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Periodicidad'															, ; //X3_TITULO
		'Periodicidad'															, ; //X3_TITSPA
		'Periodicity'															, ; //X3_TITENG
		'Periodicidade'															, ; //X3_DESCRIC
		'Periodicidad'															, ; //X3_DESCSPA
		'Periodicity'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Pertence("12345")'														, ; //X3_VALID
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
		'1=Semanal;2=Decendial;3=Quinzenal;4=Mensal;5=Duo Decendial'			, ; //X3_CBOX
		'1=Semanal;2=Decenal;3=Quincenal;4=Mensual;5=Duo Decenal'				, ; //X3_CBOXSPA
		'1=Weekly;2=Every 10 Days;3=Fortnightly;4=Monthly;5=Every 20 Days'		, ; //X3_CBOXENG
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
		'G6H'																	, ; //X3_ARQUIVO
		'08'																	, ; //X3_ORDEM
		'G6H_PERIOD'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Periodo'																, ; //X3_TITULO
		'Periodo'																, ; //X3_TITSPA
		'Period'																, ; //X3_TITENG
		'Periodo da Fatura'														, ; //X3_DESCRIC
		'Período de la factura'													, ; //X3_DESCSPA
		'Invoice Period'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'IIf(FindFunction("TURA038PER"), TURA038Per(), .T.)'					, ; //X3_VALID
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
		'1=1;2=2;3=3;4=4;5=5'													, ; //X3_CBOX
		'1=1;2=2;3=3;4=4;5=5'													, ; //X3_CBOXSPA
		'1=1;2=2;3=3;4=4;5=5'													, ; //X3_CBOXENG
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
		'G6H'																	, ; //X3_ARQUIVO
		'09'																	, ; //X3_ORDEM
		'G6H_FATFOR'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		20																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Fatura Forne'															, ; //X3_TITULO
		'Fact. Provee'															, ; //X3_TITSPA
		'Supplier Inv'															, ; //X3_TITENG
		'Codigo Fatura Fornecedor'												, ; //X3_DESCRIC
		'Código Factura Proveedor'												, ; //X3_DESCSPA
		'Supplier Invoice Code'													, ; //X3_DESCENG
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
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6H'																	, ; //X3_ARQUIVO
		'10'																	, ; //X3_ORDEM
		'G6H_EMISSA'															, ; //X3_CAMPO
		'D'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Data Emissao'															, ; //X3_TITULO
		'Fch Emisión'															, ; //X3_TITSPA
		'Issue Date'															, ; //X3_TITENG
		'Data de Emissao da Fatura'												, ; //X3_DESCRIC
		'Fecha Emision de Factura'												, ; //X3_DESCSPA
		'Invoice Issue Date'													, ; //X3_DESCENG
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
		'G6H'																	, ; //X3_ARQUIVO
		'11'																	, ; //X3_ORDEM
		'G6H_VENCTO'															, ; //X3_CAMPO
		'D'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Vencimento'															, ; //X3_TITULO
		'Vencimiento'															, ; //X3_TITSPA
		'Due Date'																, ; //X3_TITENG
		'Vencimento da Fatura'													, ; //X3_DESCRIC
		'Vencimiento de la factura'												, ; //X3_DESCSPA
		'Invoice Due Date'														, ; //X3_DESCENG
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
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6H'																	, ; //X3_ARQUIVO
		'12'																	, ; //X3_ORDEM
		'G6H_VALOR'																, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		12																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Valor'																	, ; //X3_TITULO
		'Valor'																	, ; //X3_TITSPA
		'Value'																	, ; //X3_TITENG
		'Valor da Fatura'														, ; //X3_DESCRIC
		'Valor de la factura'													, ; //X3_DESCSPA
		'Value of Invoice'														, ; //X3_DESCENG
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
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6H'																	, ; //X3_ARQUIVO
		'13'																	, ; //X3_ORDEM
		'G6H_FORNEC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Fornecedor'															, ; //X3_TITULO
		'Proveedor'																, ; //X3_TITSPA
		'Provider'																, ; //X3_TITENG
		'Fornecedor da Fatura'													, ; //X3_DESCRIC
		'Proveedor de la factura'												, ; //X3_DESCSPA
		'Invoice Provider'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistCpo("SA2")'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'FOR'																	, ; //X3_F3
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
		'G6H'																	, ; //X3_ARQUIVO
		'14'																	, ; //X3_ORDEM
		'G6H_LOJA'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Loja Fornece'															, ; //X3_TITULO
		'Tienda Prov.'															, ; //X3_TITSPA
		'ProvidrStore'															, ; //X3_TITENG
		'Loja Fornecedor da Fatura'												, ; //X3_DESCRIC
		'Tienda Proveedor Factura'												, ; //X3_DESCSPA
		'Invoice Provider Store'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistCpo("SA2",M->G6H_FORNEC+M->G6H_LOJA)'								, ; //X3_VALID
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
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6H'																	, ; //X3_ARQUIVO
		'15'																	, ; //X3_ORDEM
		'G6H_NREDUZ'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		20																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Nome Reduz'															, ; //X3_TITULO
		'Nom. Reduc.'															, ; //X3_TITSPA
		'Reduc Name'															, ; //X3_TITENG
		'Nome do Fornecedor'													, ; //X3_DESCRIC
		'Nombre del proveedor'													, ; //X3_DESCSPA
		'Name of Supplier'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		'E_Field("G6H_FORNEC","A2_NREDUZ")'										, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)														, ; //X3_RESERV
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
		"Posicione('SA2',1,xFilial('SA2')+G6H->G6H_FORNEC+G6H->G6H_LOJA,'A2_NREDUZ')", ; //X3_INIBRW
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
		'G6H'																	, ; //X3_ARQUIVO
		'16'																	, ; //X3_ORDEM
		'G6H_REPORT'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Reporte'																, ; //X3_TITULO
		'Informe'																, ; //X3_TITSPA
		'Report'																, ; //X3_TITENG
		'Fornecedor de Reporte'													, ; //X3_DESCRIC
		'Proveedor del informe'													, ; //X3_DESCSPA
		'Report Provider'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Pertence("12")'														, ; //X3_VALID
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
		'1=Sim;2=Nao'															, ; //X3_CBOX
		'1=Si;2=No'																, ; //X3_CBOXSPA
		'1=Yes.2=No'															, ; //X3_CBOXENG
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
		'G6H'																	, ; //X3_ARQUIVO
		'17'																	, ; //X3_ORDEM
		'G6H_EFETIV'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Efetivada'																, ; //X3_TITULO
		'Realizada'																, ; //X3_TITSPA
		'Activated'																, ; //X3_TITENG
		'Fatura Efetivada'														, ; //X3_DESCRIC
		'Factura realizada'														, ; //X3_DESCSPA
		'Invoice Activated'														, ; //X3_DESCENG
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
		'1=Conciliada;2=Nao Conciliada'											, ; //X3_CBOX
		'1=Conciliada;2=No Conciliada'											, ; //X3_CBOXSPA
		'1=Reconciled;2=Not Reconciled'											, ; //X3_CBOXENG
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
		'G6H'																	, ; //X3_ARQUIVO
		'18'																	, ; //X3_ORDEM
		'G6H_DTIMP'																, ; //X3_CAMPO
		'D'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Importacao'															, ; //X3_TITULO
		'Importación'															, ; //X3_TITSPA
		'Importation'															, ; //X3_TITENG
		'Data de Importacao Fatura'												, ; //X3_DESCRIC
		'Fecha Importación Factura'												, ; //X3_DESCSPA
		'Invoice Import Date'													, ; //X3_DESCENG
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
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6H'																	, ; //X3_ARQUIVO
		'19'																	, ; //X3_ORDEM
		'G6H_ARQUIV'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		240																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Arquivo'																, ; //X3_TITULO
		'Archivo'																, ; //X3_TITSPA
		'File'																	, ; //X3_TITENG
		'Arquivo da Fatura'														, ; //X3_DESCRIC
		'Archivo de factura'													, ; //X3_DESCSPA
		'Invoice File'															, ; //X3_DESCENG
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
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6H'																	, ; //X3_ARQUIVO
		'20'																	, ; //X3_ORDEM
		'G6H_SERIE'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		3																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Série'																	, ; //X3_TITULO
		'Serie'																	, ; //X3_TITSPA
		'Series'																, ; //X3_TITENG
		'Série da Nota'															, ; //X3_DESCRIC
		'Serie de la factura'													, ; //X3_DESCSPA
		'Invoice Series'														, ; //X3_DESCENG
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
		'G6H'																	, ; //X3_ARQUIVO
		'21'																	, ; //X3_ORDEM
		'G6H_CONDPG'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		3																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cond.Pgto'																, ; //X3_TITULO
		'Cond.Pago'																, ; //X3_TITSPA
		'Paym Term'																, ; //X3_TITENG
		'Condição Pgto.'														, ; //X3_DESCRIC
		'Condición de pago'														, ; //X3_DESCSPA
		'Payment Term'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		'ExistCpo("SE4")'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'SE4'																	, ; //X3_F3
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
		'G6H'																	, ; //X3_ARQUIVO
		'22'																	, ; //X3_ORDEM
		'G6H_NATUR'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Natureza'																, ; //X3_TITULO
		'Modalidad'																, ; //X3_TITSPA
		'Class'																	, ; //X3_TITENG
		'Natureza'																, ; //X3_DESCRIC
		'Modalidad'																, ; //X3_DESCSPA
		'Class'																	, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		"TurVldNat( FwFldGet( 'G6H_NATUR' ) )"									, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'SED'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(198) + Chr(128)														, ; //X3_RESERV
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
		'S'																		} ) //X3_PYME
	
	//G6I - Itens de Fatura Aerea
	aAdd( aSX3, { ;
		'G6I'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G6I_FILIAL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Filial'																, ; //X3_TITULO
		'Sucursal'																, ; //X3_TITSPA
		'Branch'																, ; //X3_TITENG
		'Filial do Sistema'														, ; //X3_DESCRIC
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
		'G6I'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G6I_FATURA'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		9																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Fatura'																, ; //X3_TITULO
		'Factura'																, ; //X3_TITSPA
		'Invoice'																, ; //X3_TITENG
		'Fatura Aerea'															, ; //X3_DESCRIC
		'Factura aérea'															, ; //X3_DESCSPA
		'Air Invoice'															, ; //X3_DESCENG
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
	
	aAdd( aSX3, { ;
		'G6I'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G6I_ITEM'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Item Fatura'															, ; //X3_TITULO
		'Ítem factura'															, ; //X3_TITSPA
		'Invoice Item'															, ; //X3_TITENG
		'Item da Fatura Aerea'													, ; //X3_DESCRIC
		'Ítem factura aérea'													, ; //X3_DESCSPA
		'Air Invoice Item'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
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
		'G6I'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G6I_TIPOIT'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo do Item'															, ; //X3_TITULO
		'Tipo de ítem'															, ; //X3_TITSPA
		'Item Type'																, ; //X3_TITENG
		'Tipo do Item da Fatura'												, ; //X3_DESCRIC
		'Tipo de ítem de factura'												, ; //X3_DESCSPA
		'Invoice Item Type'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Pertence("012345679")'													, ; //X3_VALID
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
		'0=Doc. Cancelado;1=Venda Mista;2=TKT;3=Reembolso;4=ADM;5=ACM;6=TASF;7=VMPD/EMD;9=BSP', ; //X3_CBOX
		'0=Doc. Anulado;1=Venta mixta;2=TKT;3=Reembolso;4=ADM;5=ACM;6=TASF;7=VMPD/EMD;9=BSP', ; //X3_CBOXSPA
		'0=Canc Doc.;1=Mixed Sales;2=TKT;3=Reimburse;4=ADM;5=ACM;6=TASF;7=VMPD/EMD;9=BSP', ; //X3_CBOXENG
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
		'G6I'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'G6I_NUMLIN'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Linha Arquiv'															, ; //X3_TITULO
		'Línea Archiv'															, ; //X3_TITSPA
		'File Line'																, ; //X3_TITENG
		'Linha do Arquivo'														, ; //X3_DESCRIC
		'Línea del archivo'														, ; //X3_DESCSPA
		'File Line'																, ; //X3_DESCENG
		'999999'																, ; //X3_PICTURE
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
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6I'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'G6I_NUMCIA'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Num Cia Aer'															, ; //X3_TITULO
		'Nº Cía Aér'															, ; //X3_TITSPA
		'Air Co. No.'															, ; //X3_TITENG
		'Numero da Cia Aerea'													, ; //X3_DESCRIC
		'Número Cía Aérea'														, ; //X3_DESCSPA
		'Air Company Number'													, ; //X3_DESCENG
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
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6I'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'G6I_SRBILH'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Seri Bilhete'															, ; //X3_TITULO
		'Ser Boleto'															, ; //X3_TITSPA
		'TicketSeries'															, ; //X3_TITENG
		'Serie do Bilhete'														, ; //X3_DESCRIC
		'Serie del boleto'														, ; //X3_DESCSPA
		'Ticket Series'															, ; //X3_DESCENG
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
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6I'																	, ; //X3_ARQUIVO
		'08'																	, ; //X3_ORDEM
		'G6I_BILHET'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		20																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Bilhete'																, ; //X3_TITULO
		'Boleto'																, ; //X3_TITSPA
		'Ticket'																, ; //X3_TITENG
		'Numero do Bilhete'														, ; //X3_DESCRIC
		'Número del boleto'														, ; //X3_DESCSPA
		'Ticket Number'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(148) + Chr(128)														, ; //X3_RESERV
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
		'G6I'																	, ; //X3_ARQUIVO
		'09'																	, ; //X3_ORDEM
		'G6I_DGBILH'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Dig Bilhete'															, ; //X3_TITULO
		'Dig Boleto'															, ; //X3_TITSPA
		'Ticket Dig'															, ; //X3_TITENG
		'Serie do Bilhete'														, ; //X3_DESCRIC
		'Serie del boleto'														, ; //X3_DESCSPA
		'Ticket Series'															, ; //X3_DESCENG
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
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6I'																	, ; //X3_ARQUIVO
		'10'																	, ; //X3_ORDEM
		'G6I_LOCALI'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Localizador'															, ; //X3_TITULO
		'Localizador'															, ; //X3_TITSPA
		'Locator'																, ; //X3_TITENG
		'Localizador'															, ; //X3_DESCRIC
		'Localizador'															, ; //X3_DESCSPA
		'Locator'																, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(148) + Chr(128)														, ; //X3_RESERV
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
		'G6I'																	, ; //X3_ARQUIVO
		'11'																	, ; //X3_ORDEM
		'G6I_EMISSA'															, ; //X3_CAMPO
		'D'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Emissao'																, ; //X3_TITULO
		'Emisión'																, ; //X3_TITSPA
		'Issue'																	, ; //X3_TITENG
		'Data de Emissao Fatura'												, ; //X3_DESCRIC
		'Fecha emisión factura'													, ; //X3_DESCSPA
		'Invoice Issue Date'													, ; //X3_DESCENG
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
		'G6I'																	, ; //X3_ARQUIVO
		'12'																	, ; //X3_ORDEM
		'G6I_MOEDA'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Moeda'																	, ; //X3_TITULO
		'Moneda'																, ; //X3_TITSPA
		'Currency'																, ; //X3_TITENG
		'Moeda da Fatura'														, ; //X3_DESCRIC
		'Moneda factura'														, ; //X3_DESCSPA
		'Currency of Invoice'													, ; //X3_DESCENG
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
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6I'																	, ; //X3_ARQUIVO
		'13'																	, ; //X3_ORDEM
		'G6I_TARIFA'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		12																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Tarifa'																, ; //X3_TITULO
		'Tarifa'																, ; //X3_TITSPA
		'Fee'																	, ; //X3_TITENG
		'Valor da Tarifa'														, ; //X3_DESCRIC
		'Valor de la tarifa'													, ; //X3_DESCSPA
		'Fee Value'																, ; //X3_DESCENG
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
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6I'																	, ; //X3_ARQUIVO
		'14'																	, ; //X3_ORDEM
		'G6I_CODTAX'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Codigo Taxa'															, ; //X3_TITULO
		'Código Tasa'															, ; //X3_TITSPA
		'Rate Code'																, ; //X3_TITENG
		'Codigo da Taxa'														, ; //X3_DESCRIC
		'Código de la tasa'														, ; //X3_DESCSPA
		'Rate Code'																, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistCpo("G3A")'														, ; //X3_VALID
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
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		'FWFldGet("G6I_TIPOIT",,,.F.) == "4"'									, ; //X3_WHEN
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
		'G6I'																	, ; //X3_ARQUIVO
		'15'																	, ; //X3_ORDEM
		'G6I_TAXAS'																, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		12																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Taxas'																	, ; //X3_TITULO
		'Tasas'																	, ; //X3_TITSPA
		'Rates'																	, ; //X3_TITENG
		'Valor das Taxas'														, ; //X3_DESCRIC
		'Valor de las tasas'													, ; //X3_DESCSPA
		'Rates Value'															, ; //X3_DESCENG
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
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6I'																	, ; //X3_ARQUIVO
		'16'																	, ; //X3_ORDEM
		'G6I_TAXADU'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		12																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Taxa DU'																, ; //X3_TITULO
		'Tasa DU'																, ; //X3_TITSPA
		'DU Rate'																, ; //X3_TITENG
		'Valor da Taxa DU'														, ; //X3_DESCRIC
		'Valor tasa DU'															, ; //X3_DESCSPA
		'DU Rate Value'															, ; //X3_DESCENG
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
		'G6I'																	, ; //X3_ARQUIVO
		'17'																	, ; //X3_ORDEM
		'G6I_PERCOM'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		6																		, ; //X3_DECIMAL
		'% Comissao'															, ; //X3_TITULO
		'% Comisión'															, ; //X3_TITSPA
		'Commission %'															, ; //X3_TITENG
		'Percentual de Comissao'												, ; //X3_DESCRIC
		'Porcentaje de comisión'												, ; //X3_DESCSPA
		'Commission Percentage'													, ; //X3_DESCENG
		'@E 999.999999'															, ; //X3_PICTURE
		'Positivo()'															, ; //X3_VALID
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
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6I'																	, ; //X3_ARQUIVO
		'18'																	, ; //X3_ORDEM
		'G6I_VLRCOM'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		12																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vlr Comissao'															, ; //X3_TITULO
		'Val Comisión'															, ; //X3_TITSPA
		'CommissnVl.'															, ; //X3_TITENG
		'Valor da Comissao'														, ; //X3_DESCRIC
		'Valor de la comisión'													, ; //X3_DESCSPA
		'Commission Value'														, ; //X3_DESCENG
		'@E 999,999,999.99'														, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(150) + Chr(192)														, ; //X3_RESERV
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
		'G6I'																	, ; //X3_ARQUIVO
		'19'																	, ; //X3_ORDEM
		'G6I_VLRINC'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		12																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vlr Incentiv'															, ; //X3_TITULO
		'Val Incentiv'															, ; //X3_TITSPA
		'IncentvValue'															, ; //X3_TITENG
		'Valor do Inventivo'													, ; //X3_DESCRIC
		'Valor del incentivo'													, ; //X3_DESCSPA
		'Value of Incentive'													, ; //X3_DESCENG
		'@E 999,999,999.99'														, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(150) + Chr(192)														, ; //X3_RESERV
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
		'N'																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6I'																	, ; //X3_ARQUIVO
		'20'																	, ; //X3_ORDEM
		'G6I_VLRREE'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		12																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vlr Reembols'															, ; //X3_TITULO
		'Val. Reembol'															, ; //X3_TITSPA
		'Refund Value'															, ; //X3_TITENG
		'Valor do Reembolso'													, ; //X3_DESCRIC
		'Valor del reembolso'													, ; //X3_DESCSPA
		'Refund Value'															, ; //X3_DESCENG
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
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6I'																	, ; //X3_ARQUIVO
		'21'																	, ; //X3_ORDEM
		'G6I_VLRLIQ'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		12																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vlr Liquido'															, ; //X3_TITULO
		'Val. Neto'																, ; //X3_TITSPA
		'Net Value'																, ; //X3_TITENG
		'Valor Liquido'															, ; //X3_DESCRIC
		'Valor neto'															, ; //X3_DESCSPA
		'Net Value'																, ; //X3_DESCENG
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
		'G6I'																	, ; //X3_ARQUIVO
		'22'																	, ; //X3_ORDEM
		'G6I_TPOPER'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tp Operacao'															, ; //X3_TITULO
		'Tp Operación'															, ; //X3_TITSPA
		'Operatn Type'															, ; //X3_TITENG
		'Tipo de Operacao'														, ; //X3_DESCRIC
		'Tipo de operación'														, ; //X3_DESCSPA
		'Operation Type'														, ; //X3_DESCENG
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
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		'1=Debito;2=Credito'													, ; //X3_CBOX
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
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6I'																	, ; //X3_ARQUIVO
		'23'																	, ; //X3_ORDEM
		'G6I_TOURCD'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		15																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tour Code'																, ; //X3_TITULO
		'Tour Code'																, ; //X3_TITSPA
		'Tour Code'																, ; //X3_TITENG
		'Tour Code'																, ; //X3_DESCRIC
		'Tour Code'																, ; //X3_DESCSPA
		'Tour Code'																, ; //X3_DESCENG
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
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6I'																	, ; //X3_ARQUIVO
		'24'																	, ; //X3_ORDEM
		'G6I_DIVERG'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Divergencia'															, ; //X3_TITULO
		'Divergencia'															, ; //X3_TITSPA
		'Divergence'															, ; //X3_TITENG
		'Divergencia'															, ; //X3_DESCRIC
		'Divergencia'															, ; //X3_DESCSPA
		'Divergence'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Pertence("12")'														, ; //X3_VALID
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
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6I'																	, ; //X3_ARQUIVO
		'25'																	, ; //X3_ORDEM
		'G6I_CODDIV'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		250																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cod Divergen'															, ; //X3_TITULO
		'Cód Divergen'															, ; //X3_TITSPA
		'Diverg.Code'															, ; //X3_TITENG
		'Codigo das Divergencias'												, ; //X3_DESCRIC
		'Código de divergencias'												, ; //X3_DESCSPA
		'Divergences Code'														, ; //X3_DESCENG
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
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6I'																	, ; //X3_ARQUIVO
		'26'																	, ; //X3_ORDEM
		'G6I_ACERTO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Acerto'																, ; //X3_TITULO
		'Ajuste'																, ; //X3_TITSPA
		'Adjustment'															, ; //X3_TITENG
		'Acerto'																, ; //X3_DESCRIC
		'Ajuste'																, ; //X3_DESCSPA
		'Adjustment'															, ; //X3_DESCENG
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
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6I'																	, ; //X3_ARQUIVO
		'27'																	, ; //X3_ORDEM
		'G6I_SITUAC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Situacao'																, ; //X3_TITULO
		'Situación'																, ; //X3_TITSPA
		'Status'																, ; //X3_TITENG
		'Situacao'																, ; //X3_DESCRIC
		'Situación'																, ; //X3_DESCSPA
		'Status'																, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Pertence("12345")'														, ; //X3_VALID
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
		'1=Nao Associado;2=Associado;3=Aprovado;4=Pend. Aval. Automatica;5=Pend. Aval. Natureza', ; //X3_CBOX
		'1=No asociado;2=Asociado;3=Aprobado;4=Pend. Eval. Automática;5=Pend. Eval. Modalidad', ; //X3_CBOXSPA
		'1=Not Associated;2=Associated;3=Approved;4=Pend. Eval. Automatic;5=Pend. Eval. Class', ; //X3_CBOXENG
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
		'G6I'																	, ; //X3_ARQUIVO
		'28'																	, ; //X3_ORDEM
		'G6I_CONCIL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Conciliado'															, ; //X3_TITULO
		'Conciliado'															, ; //X3_TITSPA
		'Reconciled'															, ; //X3_TITENG
		'Codigo da Conciliacao'													, ; //X3_DESCRIC
		'Código de la conciliación'												, ; //X3_DESCSPA
		'Reconciliation Code'													, ; //X3_DESCENG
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
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6I'																	, ; //X3_ARQUIVO
		'29'																	, ; //X3_ORDEM
		'G6I_NUMID'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Num Ident'																, ; //X3_TITULO
		'Nº Ident'																, ; //X3_TITSPA
		'Id Numb'																, ; //X3_TITENG
		'Numero Identificacao RV'												, ; //X3_DESCRIC
		'Número identificación RV'												, ; //X3_DESCSPA
		'VR Identification Number'												, ; //X3_DESCENG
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
		'G6I'																	, ; //X3_ARQUIVO
		'30'																	, ; //X3_ORDEM
		'G6I_IDITEM'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		4																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Id Item'																, ; //X3_TITULO
		'Id Ítem'																, ; //X3_TITSPA
		'Item Id'																, ; //X3_TITENG
		'Sequencial do Item'													, ; //X3_DESCRIC
		'Secuencial del ítem'													, ; //X3_DESCSPA
		'Item Sequence'															, ; //X3_DESCENG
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
		'G6I'																	, ; //X3_ARQUIVO
		'31'																	, ; //X3_ORDEM
		'G6I_NUMSEQ'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Sequencial'															, ; //X3_TITULO
		'Secuencial'															, ; //X3_TITSPA
		'Sequence'																, ; //X3_TITENG
		'Seq Documento Reserva'													, ; //X3_DESCRIC
		'Sec Documento Reserva'													, ; //X3_DESCSPA
		'Reservation Document Sequ'												, ; //X3_DESCENG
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
		'G6I'																	, ; //X3_ARQUIVO
		'32'																	, ; //X3_ORDEM
		'G6I_TPFOP'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo Pagmto'															, ; //X3_TITULO
		'Tipo de pago'															, ; //X3_TITSPA
		'Pay Type'																, ; //X3_TITENG
		'Tipo de Forma de Pagament'												, ; //X3_DESCRIC
		'Tipo de forma de pago'													, ; //X3_DESCSPA
		'Payment Term Type'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'vazio() .or. pertence("012")'											, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'"0"'																	, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(215) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		'0=Desconhecida;1=Intermediação;2=Cartão'								, ; //X3_CBOX
		'0=Desconocida;1=Intermediación;2=Tarjeta'								, ; //X3_CBOXSPA
		'0=Unknown;1=Intermediation;2=Card'										, ; //X3_CBOXENG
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
		'G6I'																	, ; //X3_ARQUIVO
		'33'																	, ; //X3_ORDEM
		'G6I_ASSAUT'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Assoc. Aut.?'															, ; //X3_TITULO
		'¿Vínc. Aut.?'															, ; //X3_TITSPA
		'Autom Assoc'															, ; //X3_TITENG
		'Associação Automática?'												, ; //X3_DESCRIC
		'¿Vínculo automático?'													, ; //X3_DESCSPA
		'Automatic Association?'												, ; //X3_DESCENG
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
		'1=Sim;2=Não'															, ; //X3_CBOX
		'1=Sí;2=No'																, ; //X3_CBOXSPA
		'1=Yes;2=No'															, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		'"2"'																	, ; //X3_INIBRW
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
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6I'																	, ; //X3_ARQUIVO
		'34'																	, ; //X3_ORDEM
		'G6I_DIVFOP'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Diverg. FOP?'															, ; //X3_TITULO
		'¿Diverg?'																, ; //X3_TITSPA
		'Divergency?'															, ; //X3_TITENG
		'Divergência FOP?'														, ; //X3_DESCRIC
		'¿Tiene divergencia?'													, ; //X3_DESCSPA
		''																		, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'vazio() .or. pertence("012")'											, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'"0"'																	, ; //X3_RELACAO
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
		'0=Nao;1=FOP;2=Moeda'													, ; //X3_CBOX
		'0=No;1=FOP;2=Moneda'													, ; //X3_CBOXSPA
		'0=No;1=FOP;2=Currency'													, ; //X3_CBOXENG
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
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6I'																	, ; //X3_ARQUIVO
		'35'																	, ; //X3_ORDEM
		'G6I_TXREE'																, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		12																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Taxa Reemb.'															, ; //X3_TITULO
		'Tasa Reinteg'															, ; //X3_TITSPA
		'Refund Fee'															, ; //X3_TITENG
		'Taxa e multa no reembolso'												, ; //X3_DESCRIC
		'Tasa y multa reintegro'												, ; //X3_DESCSPA
		'Fee and Fina in Refund'												, ; //X3_DESCENG
		'@E 999,999,999.99'														, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(150) + Chr(192)														, ; //X3_RESERV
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
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6I'																	, ; //X3_ARQUIVO
		'36'																	, ; //X3_ORDEM
		'G6I_TXCCDU'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		12																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Taxa CC DU'															, ; //X3_TITULO
		'Tasa CC DU'															, ; //X3_TITSPA
		'Rate CC DU'															, ; //X3_TITENG
		'Taxa CC DU'															, ; //X3_DESCRIC
		'Tasa CC DU'															, ; //X3_DESCSPA
		'Rate CC DU'															, ; //X3_DESCENG
		'@E 999,999,999.99'														, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(150) + Chr(192)														, ; //X3_RESERV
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
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6I'																	, ; //X3_ARQUIVO
		'37'																	, ; //X3_ORDEM
		'G6I_STATUS'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Status'																, ; //X3_TITULO
		'Estatus'																, ; //X3_TITSPA
		'Status'																, ; //X3_TITENG
		'Status do Item'														, ; //X3_DESCRIC
		'Estatus del ítem'														, ; //X3_DESCSPA
		'Item Status'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		'Vazio() .OR. Pertence("12")'											, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'"1"'																	, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(214) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		'1=Ativo;2=Cancelado'													, ; //X3_CBOX
		'1=Activo;2=Anulado'													, ; //X3_CBOXSPA
		'1=Active;2=Canceled'													, ; //X3_CBOXENG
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
		'G6I'																	, ; //X3_ARQUIVO
		'38'																	, ; //X3_ORDEM
		'G6I_IATA'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'IATA'																	, ; //X3_TITULO
		'IATA'																	, ; //X3_TITSPA
		'IATA'																	, ; //X3_TITENG
		'IATA'																	, ; //X3_DESCRIC
		'IATA'																	, ; //X3_DESCSPA
		'IATA'																	, ; //X3_DESCENG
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
		'G6I'																	, ; //X3_ARQUIVO
		'39'																	, ; //X3_ORDEM
		'G6I_META'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Item de Meta'															, ; //X3_TITULO
		'Ítem de meta'															, ; //X3_TITSPA
		'Goal Item'																, ; //X3_TITENG
		'Item de Meta?'															, ; //X3_DESCRIC
		'Ítem de meta'															, ; //X3_DESCSPA
		'Goal Item?'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Pertence("12")'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(198) + Chr(192)														, ; //X3_RESERV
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
		'G6I'																	, ; //X3_ARQUIVO
		'40'																	, ; //X3_ORDEM
		'G6I_IDIFA'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		21																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'IF Apuração'															, ; //X3_TITULO
		'IF Cálculo'															, ; //X3_TITSPA
		'Calc FI'																, ; //X3_TITENG
		'Nro Item Financeiro'													, ; //X3_DESCRIC
		'Nº Ítem financiero'													, ; //X3_DESCSPA
		'Financial Item Number'													, ; //X3_DESCENG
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
		'G6I'																	, ; //X3_ARQUIVO
		'41'																	, ; //X3_ORDEM
		'G6I_FILDR'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Filial DR'																, ; //X3_TITULO
		'Suc DR'																, ; //X3_TITSPA
		'RD Branch'																, ; //X3_TITENG
		'Filial Doc. de reserva'												, ; //X3_DESCRIC
		'Sucursal Doc. de reserva'												, ; //X3_DESCSPA
		'Reserve Doc. Branch'													, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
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
		'G6I'																	, ; //X3_ARQUIVO
		'42'																	, ; //X3_ORDEM
		'G6I_PAGCC'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		130																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Pag. CC'																, ; //X3_TITULO
		'Pag. CC'																, ; //X3_TITSPA
		'CC Payment'															, ; //X3_TITENG
		'Pagamento CC'															, ; //X3_DESCRIC
		'Pago CC'																, ; //X3_DESCSPA
		'CC Payment'															, ; //X3_DESCENG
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
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6I'																	, ; //X3_ARQUIVO
		'43'																	, ; //X3_ORDEM
		'G6I_TARAVI'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		12																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Tar. a Vista'															, ; //X3_TITULO
		'Tar. Contado'															, ; //X3_TITSPA
		'Vl in Cash'															, ; //X3_TITENG
		'Valor da Tarifa a Vista'												, ; //X3_DESCRIC
		'Valor tarifa al contado'												, ; //X3_DESCSPA
		'Tariff Value in Cash'													, ; //X3_DESCENG
		'@E 999,999,999.99'														, ; //X3_PICTURE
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
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6I'																	, ; //X3_ARQUIVO
		'44'																	, ; //X3_ORDEM
		'G6I_TARCRE'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		12																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Tarifa CC'																, ; //X3_TITULO
		'Tarifa CC'																, ; //X3_TITSPA
		'CC Tariff'																, ; //X3_TITENG
		'Valor da Tarifa CC'													, ; //X3_DESCRIC
		'Valor de tarifa CC'													, ; //X3_DESCSPA
		'CC Tariff Value'														, ; //X3_DESCENG
		'@E 999,999,999.99'														, ; //X3_PICTURE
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
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6I'																	, ; //X3_ARQUIVO
		'45'																	, ; //X3_ORDEM
		'G6I_LIQCAL'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		12																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Liq. Forn.'															, ; //X3_TITULO
		'Neto Prov'																, ; //X3_TITSPA
		'Net Supplier'															, ; //X3_TITENG
		'Liquido Fornecedor'													, ; //X3_DESCRIC
		'Neto proveedor'														, ; //X3_DESCSPA
		'Net Supplier'															, ; //X3_DESCENG
		'@E 999,999,999.99'														, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		"IIF(!INCLUI, IIF(G6H->G6H_LAYOUT<>'6' .Or. G6I->G6I_TIPOIT $ '12',G6I->G6I_VLRLIQ,G6I->(G6I_VLRLIQ+G6I_TAXADU)),0)" , ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(214) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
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
	
	//G6J - Conciliacoes da Fatura Aerea
	aAdd( aSX3, { ;
		'G6J'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G6J_FILIAL'															, ; //X3_CAMPO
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
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6J'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G6J_CONCIL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Conciliacao'															, ; //X3_TITULO
		'Conciliación'															, ; //X3_TITSPA
		'Reconciliatn'															, ; //X3_TITENG
		'Codigo da Conciliacao'													, ; //X3_DESCRIC
		'Código de la conciliación'												, ; //X3_DESCSPA
		'Reconciliation Code'													, ; //X3_DESCENG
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
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6J'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G6J_NRIATA'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Numero IATA'															, ; //X3_TITULO
		'Número IATA'															, ; //X3_TITSPA
		'IATA Number'															, ; //X3_TITENG
		'Numero IATA'															, ; //X3_DESCRIC
		'Número IATA'															, ; //X3_DESCSPA
		'IATA Number'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(148) + Chr(128)														, ; //X3_RESERV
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
		'G6J'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G6J_CPIATA'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Posto IATA'															, ; //X3_TITULO
		'Puesto IATA'															, ; //X3_TITSPA
		'IATA Positn'															, ; //X3_TITENG
		'Codigo IATA do Posto'													, ; //X3_DESCRIC
		'Código IATA del puesto'												, ; //X3_DESCSPA
		'Serv.Station IATA Code'												, ; //X3_DESCENG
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
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6J'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'G6J_NOME'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		60																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Nome Posto'															, ; //X3_TITULO
		'Nomb Puesto'															, ; //X3_TITSPA
		'ServStatName'															, ; //X3_TITENG
		'Nome do Posto Atendimento'												, ; //X3_DESCRIC
		'Nombre puesto de atención'												, ; //X3_DESCSPA
		'Service Station Name'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IIF(!INCLUI,Alltrim(Posicione("G3M",1,xFilial("G3M")+G6J->G6J_CPIATA,"G3M_DESCR")),"")', ; //X3_RELACAO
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
		'Posicione("G3M",1,xFilial("G3M")+G6J->G6J_CPIATA,"G3M_DESCR")'			, ; //X3_INIBRW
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
		'G6J'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'G6J_ASSOCI'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Associado'																, ; //X3_TITULO
		'Asociado'																, ; //X3_TITSPA
		'Associated'															, ; //X3_TITENG
		'Associado'																, ; //X3_DESCRIC
		'Asociado'																, ; //X3_DESCSPA
		'Associated'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Pertence("123")'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		'"1"'																	, ; //X3_RELACAO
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
		'1=Nao Associado;2=Associado Parcial;3=Associado'						, ; //X3_CBOX
		'1=No asociado;2=Asociado parcial;3=Asociado'							, ; //X3_CBOXSPA
		'1=Non Associated.2=Partially Associated.3=Associated'					, ; //X3_CBOXENG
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
		'G6J'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'G6J_APROVA'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Aprovado'																, ; //X3_TITULO
		'Aprobado'																, ; //X3_TITSPA
		'Approved'																, ; //X3_TITENG
		'Aprovado'																, ; //X3_DESCRIC
		'Aprobado'																, ; //X3_DESCSPA
		'Approved'																, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Pertence("123")'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'"1"'																	, ; //X3_RELACAO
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
		'1=Nao Aprovado;2=Aprovado Parcial;3=Aprovado Total'					, ; //X3_CBOX
		'1=No aprobado;2=Aprobado parcial;3=Aprobado total'						, ; //X3_CBOXSPA
		'1=Not Approved.2=Partially Approved.3=Fully Approved'					, ; //X3_CBOXENG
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
		'G6J'																	, ; //X3_ARQUIVO
		'08'																	, ; //X3_ORDEM
		'G6J_FATURA'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		9																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Fatura'																, ; //X3_TITULO
		'Factura'																, ; //X3_TITSPA
		'Invoice'																, ; //X3_TITENG
		'Codigo da Fatura'														, ; //X3_DESCRIC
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
	
	aAdd( aSX3, { ;
		'G6J'																	, ; //X3_ARQUIVO
		'09'																	, ; //X3_ORDEM
		'G6J_TIPO'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo IF'																, ; //X3_TITULO
		'Tipo IF'																, ; //X3_TITSPA
		'FI Type'																, ; //X3_TITENG
		'Tipo Item Financeiro'													, ; //X3_DESCRIC
		'Tipo ítem financiero'													, ; //X3_DESCSPA
		'Financial Item Type'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Pertence("123")'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'"1"'																	, ; //X3_RELACAO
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
		'1=Servico;2=Reembolso;3=Metas'											, ; //X3_CBOX
		'1=Servicio;2=Reembolso;3=Metas'										, ; //X3_CBOXSPA
		'1=Service;2=Reimburse;3=Goals'											, ; //X3_CBOXENG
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
		'G6J'																	, ; //X3_ARQUIVO
		'10'																	, ; //X3_ORDEM
		'G6J_AUTO'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Automatico'															, ; //X3_TITULO
		'Automático'															, ; //X3_TITSPA
		'Automatic'																, ; //X3_TITENG
		'Automatico'															, ; //X3_DESCRIC
		'Automático'															, ; //X3_DESCSPA
		'Automatic'																, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Pertence("12")'														, ; //X3_VALID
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
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6J'																	, ; //X3_ARQUIVO
		'11'																	, ; //X3_ORDEM
		'G6J_EFETIV'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Efetivado?'															, ; //X3_TITULO
		'¿Efectuado?'															, ; //X3_TITSPA
		'Executed?'																, ; //X3_TITENG
		'Efetivado?'															, ; //X3_DESCRIC
		'¿Efectuado?'															, ; //X3_DESCSPA
		'Executed?'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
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
		'G6J'																	, ; //X3_ARQUIVO
		'12'																	, ; //X3_ORDEM
		'G6J_DIVERG'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Divergente'															, ; //X3_TITULO
		'Divergente'															, ; //X3_TITSPA
		'Divergent'																, ; //X3_TITENG
		'Divergente'															, ; //X3_DESCRIC
		'Divergente'															, ; //X3_DESCSPA
		'Divergent'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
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
		'N'																		, ; //X3_BROWSE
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
		'G6J'																	, ; //X3_ARQUIVO
		'13'																	, ; //X3_ORDEM
		'G6J_DTEFET'															, ; //X3_CAMPO
		'D'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Efetivação'															, ; //X3_TITULO
		'Concreción'															, ; //X3_TITSPA
		'Activation'															, ; //X3_TITENG
		'Data de Efetivação'													, ; //X3_DESCRIC
		'Fecha de concreción'													, ; //X3_DESCSPA
		'Activation Date'														, ; //X3_DESCENG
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
		'G6J'																	, ; //X3_ARQUIVO
		'14'																	, ; //X3_ORDEM
		'G6J_FORNEC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Fornecedor'															, ; //X3_TITULO
		'Proveedor'																, ; //X3_TITSPA
		'Supplier'																, ; //X3_TITENG
		'Fornecedor da Fatura'													, ; //X3_DESCRIC
		'Proveedor de la factura'												, ; //X3_DESCSPA
		'Invoice Supplier'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(192)														, ; //X3_RESERV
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
		'G6J'																	, ; //X3_ARQUIVO
		'15'																	, ; //X3_ORDEM
		'G6J_LOJA'																, ; //X3_CAMPO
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
		Chr(134) + Chr(192)														, ; //X3_RESERV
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
		'G6J'																	, ; //X3_ARQUIVO
		'16'																	, ; //X3_ORDEM
		'G6J_FORDES'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Nome Fornec'															, ; //X3_TITULO
		'Nomb Prov'																, ; //X3_TITSPA
		'Supp Name'																, ; //X3_TITENG
		'Nome do Fornecedor'													, ; //X3_DESCRIC
		'Nombre proveedor'														, ; //X3_DESCSPA
		'Supplier Name'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IF(!INCLUI,POSICIONE("SA2",1,XFILIAL("SA2")+G6J->G6J_FORNEC+G6J->G6J_LOJA,"A2_NOME"),"")', ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(192)														, ; //X3_RESERV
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
		'POSICIONE("SA2",1,XFILIAL("SA2")+G6J->G6J_FORNEC+G6J->G6J_LOJA,"A2_NOME")'	, ; //X3_INIBRW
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
		'G6J'																	, ; //X3_ARQUIVO
		'17'																	, ; //X3_ORDEM
		'G6J_FATFOR'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		20																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Fatura Forne'															, ; //X3_TITULO
		'Fact Prov'																, ; //X3_TITSPA
		'Supp Invoice'															, ; //X3_TITENG
		'Fatura do Fornecedor'													, ; //X3_DESCRIC
		'Factura del proveedor'													, ; //X3_DESCSPA
		'Supplier Invoice'														, ; //X3_DESCENG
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
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G6J'																	, ; //X3_ARQUIVO
		'18'																	, ; //X3_ORDEM
		'G6J_VENCTO'															, ; //X3_CAMPO
		'D'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Vencimento'															, ; //X3_TITULO
		'Vencimiento'															, ; //X3_TITSPA
		'Due Date'																, ; //X3_TITENG
		'Vencimento da Fatura'													, ; //X3_DESCRIC
		'Vencimiento de factura'												, ; //X3_DESCSPA
		'Bill Due Date'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(198) + Chr(192)														, ; //X3_RESERV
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
	
	//G8B - Classificacao de Acordos
	aAdd( aSX3, { ;
		'G8B'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G8B_FILIAL'															, ; //X3_CAMPO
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G8B'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G8B_CODIGO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		3																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Código'																, ; //X3_TITULO
		'Código'																, ; //X3_TITSPA
		'Code'																	, ; //X3_TITENG
		'Código da Classificação'												, ; //X3_DESCRIC
		'Código de clasificación'												, ; //X3_DESCSPA
		'Classification Code'													, ; //X3_DESCENG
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G8B'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G8B_DESCRI'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		30																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Descrição'																, ; //X3_TITULO
		'Descripción'															, ; //X3_TITSPA
		'Description'															, ; //X3_TITENG
		'Descrição Classificação'												, ; //X3_DESCRIC
		'Descripción clasificación'												, ; //X3_DESCSPA
		'Classification Descriptio'												, ; //X3_DESCENG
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G8B'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G8B_CLIFOR'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cli/For'																, ; //X3_TITULO
		'Cli/Prov'																, ; //X3_TITSPA
		'Cust/Supp'																, ; //X3_TITENG
		'Cliente / Fornecedor'													, ; //X3_DESCRIC
		'Cliente / Proveedor'													, ; //X3_DESCSPA
		'Customer?Supplier'														, ; //X3_DESCENG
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
		'1=Cliente;2=Fornecedor'												, ; //X3_CBOX
		'1=Cliente;2=Proveedor'													, ; //X3_CBOXSPA
		'1=Customer;2=Supplier'													, ; //X3_CBOXENG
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
		'G8B'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'G8B_TIPO'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo'																	, ; //X3_TITULO
		'Tipo'																	, ; //X3_TITSPA
		'Type'																	, ; //X3_TITENG
		'Tipo de Classificação'													, ; //X3_DESCRIC
		'Tipo de clasificación'													, ; //X3_DESCSPA
		'Classification Type'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Pertence("123")'														, ; //X3_VALID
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
		'1=Receita;2=Abat. Receita;3=Demonstrativo'								, ; //X3_CBOX
		'1=Ingreso;2=Desc. Ingreso;3=Informe'									, ; //X3_CBOXSPA
		'1=Revenue;2=Ded. Revenue;3=Statement'									, ; //X3_CBOXENG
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
		'G8B'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'G8B_NIVEL'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Nivel'																	, ; //X3_TITULO
		'Nivel'																	, ; //X3_TITSPA
		'Level'																	, ; //X3_TITENG
		'Nível da classificação'												, ; //X3_DESCRIC
		'Nivel de la clasificación'												, ; //X3_DESCSPA
		'Classification Level'													, ; //X3_DESCENG
		'99'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(199) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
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
		'G8B'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'G8B_DESTIN'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Destino'																, ; //X3_TITULO
		'Destino'																, ; //X3_TITSPA
		'Target'																, ; //X3_TITENG
		'Campo de destino no RV'												, ; //X3_DESCRIC
		'Campo de destino en RV'												, ; //X3_DESCSPA
		'Targer field in RV'													, ; //X3_DESCENG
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
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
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
		'G8B'																	, ; //X3_ARQUIVO
		'08'																	, ; //X3_ORDEM
		'G8B_OK'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'OK'																	, ; //X3_TITULO
		'OK'																	, ; //X3_TITSPA
		'OK'																	, ; //X3_TITENG
		'Marca/desmarca'														, ; //X3_DESCRIC
		'Marca/desmarca'														, ; //X3_DESCSPA
		'Select/Deselect'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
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
		'G8B'																	, ; //X3_ARQUIVO
		'09'																	, ; //X3_ORDEM
		'G8B_APLCRV'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Aplica RV?'															, ; //X3_TITULO
		'¿Aplica RV?'															, ; //X3_TITSPA
		'Apply RV?'																, ; //X3_TITENG
		'Determina se aplica no RV'												, ; //X3_DESCRIC
		'Determina si invierte RV'												, ; //X3_DESCSPA
		'Define if applied in RV'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Pertence("12")'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(199) + Chr(128)														, ; //X3_RESERV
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
		'G8B'																	, ; //X3_ARQUIVO
		'10'																	, ; //X3_ORDEM
		'G8B_MSBLQL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Bloqueado?'															, ; //X3_TITULO
		'Bloqueado?'															, ; //X3_TITSPA
		'Bloqueado?'															, ; //X3_TITENG
		'Registro bloqueado'													, ; //X3_DESCRIC
		'Registro bloqueado'													, ; //X3_DESCSPA
		'Registro bloqueado'													, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		"'2'"																	, ; //X3_RELACAO
		''																		, ; //X3_F3
		9																		, ; //X3_NIVEL
		Chr(254) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'L'																		, ; //X3_PROPRI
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
		''																		, ; //X3_IDXSRV
		'N'																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		''																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		''																		, ; //X3_MODAL
		''																		} ) //X3_PYME
	
	//G8M - Cadastro de Linhas Rodoviarias
	aAdd( aSX3, { ;
		'G8M'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G8M_FILIAL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Filial'																, ; //X3_TITULO
		'Sucursal'																, ; //X3_TITSPA
		'Branch'																, ; //X3_TITENG
		'Filial da Entidade'													, ; //X3_DESCRIC
		'Sucursal del ente'														, ; //X3_DESCSPA
		'Entity Branch'															, ; //X3_DESCENG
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
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G8M'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G8M_CODIGO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		3																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Código'																, ; //X3_TITULO
		'Código'																, ; //X3_TITSPA
		'Code'																	, ; //X3_TITENG
		'Código da Linha'														, ; //X3_DESCRIC
		'Código de la línea'													, ; //X3_DESCSPA
		'Line Code'																, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'GETSXENUM("G8M","G8M_CODIGO")'											, ; //X3_RELACAO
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
		'G8M'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G8M_SIGLA'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		4																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Sigla'																	, ; //X3_TITULO
		'Sigla'																	, ; //X3_TITSPA
		'Acronym'																, ; //X3_TITENG
		'Sigla da Linha'														, ; //X3_DESCRIC
		'Sigla de la línea'														, ; //X3_DESCSPA
		'Line Acronym'															, ; //X3_DESCENG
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
		'G8M'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G8M_DESCR'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Descrição'																, ; //X3_TITULO
		'Descripción'															, ; //X3_TITSPA
		'Description'															, ; //X3_TITENG
		'Descrição da Linha'													, ; //X3_DESCRIC
		'Descripción de la línea'												, ; //X3_DESCSPA
		'Line Description'														, ; //X3_DESCENG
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
		'G8M'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'G8M_CIDINI'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód.Cid.Emb.'															, ; //X3_TITULO
		'Cód.Ciu.Emb.'															, ; //X3_TITSPA
		'Ship City Cd'															, ; //X3_TITENG
		'Código Cidade Embarque'												, ; //X3_DESCRIC
		'Código Ciudad Embarque'												, ; //X3_DESCSPA
		'Shipment City Code'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Vazio() .Or. ExistCpo("G5S",FWFldGet("G8M_CIDINI"))'					, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'G5S'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)														, ; //X3_RESERV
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
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G8M'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'G8M_CIDINM'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		50																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Nome Cid.Emb'															, ; //X3_TITULO
		'Nom.Cid.Emb'															, ; //X3_TITSPA
		'Ship City Nm'															, ; //X3_TITENG
		'Nome Cidade de Embarque'												, ; //X3_DESCRIC
		'Nombre Ciuidad Embarque'												, ; //X3_DESCSPA
		'Shipment City Name'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		"IIF(!INCLUI,Posicione('G5S', 1, xFilial('G5S')+FWFLDGET('G8M_CIDINI'), 'G5S_CIDADE'),'')", ; //X3_RELACAO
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
		"Posicione('G5S', 1, xFilial('G5S')+G8M->G8M_CIDINI, 'G5S_CIDADE')"		, ; //X3_INIBRW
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
		'G8M'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'G8M_CIDFIM'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód.Cid.Des.'															, ; //X3_TITULO
		'Cód.Ciu.Des.'															, ; //X3_TITSPA
		'Land City Cd'															, ; //X3_TITENG
		'Código Cidade Desembarque'												, ; //X3_DESCRIC
		'Código Ciudad Desembarque'												, ; //X3_DESCSPA
		'Landing City Code'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Vazio() .Or. ExistCpo("G5S",FWFldGet("G8M_CIDFIM"))'					, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'G5S'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)														, ; //X3_RESERV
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
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G8M'																	, ; //X3_ARQUIVO
		'08'																	, ; //X3_ORDEM
		'G8M_CIDFNM'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		50																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Nome Cid.Des'															, ; //X3_TITULO
		'Nom.Cid.Des.'															, ; //X3_TITSPA
		'Land City De'															, ; //X3_TITENG
		'Nome Cidade Desembarque'												, ; //X3_DESCRIC
		'Nombre Ciudad Desembarque'												, ; //X3_DESCSPA
		'Landing City Name'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		"IIF(!INCLUI,Posicione('G5S', 1, xFilial('G5S')+FWFLDGET('G8M_CIDFIM'), 'G5S_CIDADE'),'')", ; //X3_RELACAO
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
		"Posicione('G5S', 1, xFilial('G5S')+G8M->G8M_CIDFIM, 'G5S_CIDADE')"		, ; //X3_INIBRW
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
		'G8M'																	, ; //X3_ARQUIVO
		'09'																	, ; //X3_ORDEM
		'G8M_DIST'																, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		1																		, ; //X3_DECIMAL
		'Distância'																, ; //X3_TITULO
		'Distancia'																, ; //X3_TITSPA
		'Distance'																, ; //X3_TITENG
		'Distância em KM'														, ; //X3_DESCRIC
		'Distancia en KM'														, ; //X3_DESCSPA
		'Distance in Mileage'													, ; //X3_DESCENG
		'@E 999,999.9'															, ; //X3_PICTURE
		'Positivo()'															, ; //X3_VALID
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
		'G8M'																	, ; //X3_ARQUIVO
		'10'																	, ; //X3_ORDEM
		'G8M_TEMPO'																, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Minutos'																, ; //X3_TITULO
		'Minutos'																, ; //X3_TITSPA
		'Minutes'																, ; //X3_TITENG
		'Tempo Gasto em Minutos'												, ; //X3_DESCRIC
		'Tiempo gastado en minutos'												, ; //X3_DESCSPA
		'Time Elapsed in Minutes'												, ; //X3_DESCENG
		'@E 999,999'															, ; //X3_PICTURE
		'Positivo()'															, ; //X3_VALID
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
		'G8M'																	, ; //X3_ARQUIVO
		'11'																	, ; //X3_ORDEM
		'G8M_CODFOR'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód. Fornec.'															, ; //X3_TITULO
		'Cód. Proveed'															, ; //X3_TITSPA
		'Supp Code'																, ; //X3_TITENG
		'Código do Fornecedor'													, ; //X3_DESCRIC
		'Código del proveedor'													, ; //X3_DESCSPA
		'Supplier Code'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Vazio() .Or. ExistCpo("SA2",FWFldGet("G8M_CODFOR"))'					, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'SA2A'																	, ; //X3_F3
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
		'G8M'																	, ; //X3_ARQUIVO
		'12'																	, ; //X3_ORDEM
		'G8M_LJFOR'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Loja Fornec.'															, ; //X3_TITULO
		'TIenda Prove'															, ; //X3_TITSPA
		'Supp Store'															, ; //X3_TITENG
		'Loja do Fornecedor'													, ; //X3_DESCRIC
		'Tienda del proveedor'													, ; //X3_DESCSPA
		'Supplier Store'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Vazio() .Or. ExistCpo("SA2",FWFldGet("G8M_CODFOR")+FWFldGet("G8M_LJFOR"))'	, ; //X3_VALID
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
		'G8M'																	, ; //X3_ARQUIVO
		'13'																	, ; //X3_ORDEM
		'G8M_FORNEC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Razão Social'															, ; //X3_TITULO
		'Razón Social'															, ; //X3_TITSPA
		'Trade Name'															, ; //X3_TITENG
		'Razão Social Fornecedor'												, ; //X3_DESCRIC
		'Razón Social Proveedor'												, ; //X3_DESCSPA
		'Supplier Trade Name'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IIF(!INCLUI,POSICIONE("SA2", 1, XFILIAL("SA2")+FWFLDGET("G8M_CODFOR")+FWFLDGET("G8M_LJFOR"), "A2_NOME"),"")', ; //X3_RELACAO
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
		"Posicione('SA2', 1, xFilial('SA2')+G8M->G8M_CODFOR+G8M->G8M_LJFOR, 'A2_NOME')", ; //X3_INIBRW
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
		'G8M'																	, ; //X3_ARQUIVO
		'14'																	, ; //X3_ORDEM
		'G8M_MSBLQL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Bloqueado'																, ; //X3_TITULO
		'Bloqueado'																, ; //X3_TITSPA
		'Blocked'																, ; //X3_TITENG
		'Registro Bloqueado'													, ; //X3_DESCRIC
		'Registro bloqueado'													, ; //X3_DESCSPA
		'Blocked Record'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		"Pertence('12')"														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		"'2'"																	, ; //X3_RELACAO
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
	
	//G8N - Cadastro de Trechos
	aAdd( aSX3, { ;
		'G8N'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G8N_FILIAL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Filial'																, ; //X3_TITULO
		'Sucursal'																, ; //X3_TITSPA
		'Branch'																, ; //X3_TITENG
		'Filial da Entidade'													, ; //X3_DESCRIC
		'Sucursal del ente'														, ; //X3_DESCSPA
		'Entity Branch'															, ; //X3_DESCENG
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
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G8N'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G8N_CODLIN'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		3																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód. Linha'															, ; //X3_TITULO
		'Cód. Línea'															, ; //X3_TITSPA
		'Line Part'																, ; //X3_TITENG
		'Código da Linha'														, ; //X3_DESCRIC
		'Código de la línea'													, ; //X3_DESCSPA
		'Line Code'																, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'FWFLDGET("G8M_CODIGO")'												, ; //X3_RELACAO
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
		'G8N'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G8N_CODIGO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		3																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód. Trecho'															, ; //X3_TITULO
		'Cód. Trecho'															, ; //X3_TITSPA
		'Part Code'																, ; //X3_TITENG
		'Código do Trecho'														, ; //X3_DESCRIC
		'Código del trecho'														, ; //X3_DESCSPA
		'Part Code'																, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(168)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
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
		'G8N'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G8N_CIDTRC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód.Cidade'															, ; //X3_TITULO
		'Cód.Ciudad'															, ; //X3_TITSPA
		'City Code'																, ; //X3_TITENG
		'Código Cidade do Trecho'												, ; //X3_DESCRIC
		'Código ciudad del trrecho'												, ; //X3_DESCSPA
		'Part City Code'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Vazio() .Or. ExistCpo("G5S",FWFldGet("G8N_CIDTRC"))'					, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'G5S'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)														, ; //X3_RESERV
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
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G8N'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'G8N_CIDTNM'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		50																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cidade'																, ; //X3_TITULO
		'Ciudad'																, ; //X3_TITSPA
		'City'																	, ; //X3_TITENG
		'Nome Cidade do Trecho'													, ; //X3_DESCRIC
		'Nombre Ciudad del trecho'												, ; //X3_DESCSPA
		'Part City Name'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		"IIF(!INCLUI,Posicione('G5S', 1, xFilial('G5S')+G8N->G8N_CIDTRC, 'G5S_CIDADE'),'')", ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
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
		"Posicione('G5S', 1, xFilial('G5S')+G8N->G8N_CIDTRC, 'G5S_CIDADE')"		, ; //X3_INIBRW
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
		'G8N'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'G8N_DIST'																, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		1																		, ; //X3_DECIMAL
		'Distância'																, ; //X3_TITULO
		'Distancia'																, ; //X3_TITSPA
		'Distance'																, ; //X3_TITENG
		'Distância entre cidades'												, ; //X3_DESCRIC
		'Distancia entre ciudades'												, ; //X3_DESCSPA
		'Distance between cities'												, ; //X3_DESCENG
		'@E 999,999.9'															, ; //X3_PICTURE
		'Positivo()'															, ; //X3_VALID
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
		'G8N'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'G8N_MSBLQL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Bloqueado'																, ; //X3_TITULO
		'Bloqueado'																, ; //X3_TITSPA
		'Blocked'																, ; //X3_TITENG
		'Registro Bloqueado?'													, ; //X3_DESCRIC
		'Registro bloqueado'													, ; //X3_DESCSPA
		'Blocked Record?'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		"Pertence('12')"														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		"'2'"																	, ; //X3_RELACAO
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
	
	//G8O - Sistemas de Broker
	aAdd( aSX3, { ;
		'G8O'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G8O_FILIAL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Filial'																, ; //X3_TITULO
		'Sucursal'																, ; //X3_TITSPA
		'Branch'																, ; //X3_TITENG
		'Filial da Entidade'													, ; //X3_DESCRIC
		'Sucursal de Entidad'													, ; //X3_DESCSPA
		'Entity Branch'															, ; //X3_DESCENG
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
		'G8O'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G8O_CODIGO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Código'																, ; //X3_TITULO
		'Código'																, ; //X3_TITSPA
		'Code'																	, ; //X3_TITENG
		'Código do Broker'														, ; //X3_DESCRIC
		'Código del Broker'														, ; //X3_DESCSPA
		'Broker Code'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistChav("G8O",M-> G8O_CODIGO)'										, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'GETSXENUM("G8O","G8O_CODIGO")'											, ; //X3_RELACAO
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
		'G8O'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G8O_DESCRI'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Descrição'																, ; //X3_TITULO
		'Descripción'															, ; //X3_TITSPA
		'Description'															, ; //X3_TITENG
		'Descrição do Broker'													, ; //X3_DESCRIC
		'Descripción del Broker'												, ; //X3_DESCSPA
		'Broker Description'													, ; //X3_DESCENG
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
		'G8O'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G8O_MSBLQL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Bloqueado'																, ; //X3_TITULO
		'Bloqueado'																, ; //X3_TITSPA
		'Blocked'																, ; //X3_TITENG
		'Registro Bloqueado?'													, ; //X3_DESCRIC
		'¿Registro Bloqueado?'													, ; //X3_DESCSPA
		'Blocked Record?'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Pertence("12")'														, ; //X3_VALID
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
		'S'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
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
	
	//G8P - Motivos de Reembolso
	aAdd( aSX3, { ;
		'G8P'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G8P_FILIAL'															, ; //X3_CAMPO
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
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G8P'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G8P_CODIGO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Código'																, ; //X3_TITULO
		'Código'																, ; //X3_TITSPA
		'Code'																	, ; //X3_TITENG
		'Código Motivo Reembolso'												, ; //X3_DESCRIC
		'Código'																, ; //X3_DESCSPA
		'Code'																	, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistChav("G8P",M-> G8P_CODIGO)'										, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		"GETSXENUM('G8P','G8P_CODIGO')"											, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(151) + Chr(128)														, ; //X3_RESERV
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
		'INCLUI'																, ; //X3_WHEN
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
		'G8P'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G8P_DESCR'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Descrição'																, ; //X3_TITULO
		'Descripción'															, ; //X3_TITSPA
		'Description'															, ; //X3_TITENG
		'Descr. Motivo Reembolso'												, ; //X3_DESCRIC
		'Descripción'															, ; //X3_DESCSPA
		'Description'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(151) + Chr(128)														, ; //X3_RESERV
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
		'G8P'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G8P_MSBLQL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Bloqueado?'															, ; //X3_TITULO
		'¿Bloqueado?'															, ; //X3_TITSPA
		'Blocked?'																, ; //X3_TITENG
		'Registro Bloqueado?'													, ; //X3_DESCRIC
		'¿Registro bloqueado?'													, ; //X3_DESCSPA
		'Blocked Record?'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Pertence("12")'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'"2"'																	, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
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
	
	//G8Q - Classificacao de Cartoes
	aAdd( aSX3, { ;
		'G8Q'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G8Q_FILIAL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Filial'																, ; //X3_TITULO
		'Sucursal'																, ; //X3_TITSPA
		'Branch'																, ; //X3_TITENG
		'Filial da Entidade'													, ; //X3_DESCRIC
		'Sucursal del ente'														, ; //X3_DESCSPA
		'Entity Branch'															, ; //X3_DESCENG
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
		'G8Q'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G8Q_CODIGO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Código'																, ; //X3_TITULO
		'Código'																, ; //X3_TITSPA
		'Code'																	, ; //X3_TITENG
		'Cód. Class. Cartão'													, ; //X3_DESCRIC
		'Cód. Clas. Tarjeta'													, ; //X3_DESCSPA
		'Card Classif. Code'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'GETSXENUM("G8Q","G8Q_CODIGO")'											, ; //X3_RELACAO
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
		'G8Q'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G8Q_DESCR'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Descrição'																, ; //X3_TITULO
		'Descripción'															, ; //X3_TITSPA
		'Description'															, ; //X3_TITENG
		'Desc. Class. Cartão'													, ; //X3_DESCRIC
		'Desc. Clas. Tarjeta'													, ; //X3_DESCSPA
		'Card Classif. Desc.'													, ; //X3_DESCENG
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
		'G8Q'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G8Q_MSBLQL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Bloqueado?'															, ; //X3_TITULO
		'¿Bloqueado?'															, ; //X3_TITSPA
		'Blocked?'																, ; //X3_TITENG
		'Registro bloqueado?'													, ; //X3_DESCRIC
		'¿Registro bloqueado?'													, ; //X3_DESCSPA
		'Record Blocked?'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		'Pertence("12")'														, ; //X3_VALID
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
		'S'																		, ; //X3_BROWSE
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
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	//G8R - Classif. Cartao X Grupo Prod.
	aAdd( aSX3, { ;
		'G8R'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G8R_FILIAL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Filial'																, ; //X3_TITULO
		'Sucursal'																, ; //X3_TITSPA
		'Branch'																, ; //X3_TITENG
		'Filial da Entidade'													, ; //X3_DESCRIC
		'Sucursal del ente'														, ; //X3_DESCSPA
		'Entity Branch'															, ; //X3_DESCENG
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
		'G8R'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G8R_CODCLS'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód. Class.'															, ; //X3_TITULO
		'Cód. Clas.'															, ; //X3_TITSPA
		'Classif Code'															, ; //X3_TITENG
		'Cód. da Class. Cartão'													, ; //X3_DESCRIC
		'Cód. de Clas. Tarjeta'													, ; //X3_DESCSPA
		'Card Classif Code'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		"ExistCpo('G8Q',FWFLDGET('G8R_CODCLS'))"								, ; //X3_VALID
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
		'G8R'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G8R_CODGRP'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		4																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód Grp Prod'															, ; //X3_TITULO
		'Cód Grp Prod'															, ; //X3_TITSPA
		'Prod Grp Cd'															, ; //X3_TITENG
		'Cód Grupo de Produto'													, ; //X3_DESCRIC
		'Cód Grupo de Producto'													, ; //X3_DESCSPA
		'Product Grp Code'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		"ExistCpo('SBM',FWFLDGET('G8R_CODGRP'))"								, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'SBM'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)														, ; //X3_RESERV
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
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G8R'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G8R_NOMGRP'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		30																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Grp. Produto'															, ; //X3_TITULO
		'Grp. Product'															, ; //X3_TITSPA
		'Product Grp'															, ; //X3_TITENG
		'Nome Grupo Produtos'													, ; //X3_DESCRIC
		'Nombre Grupo Productos'												, ; //X3_DESCSPA
		'Products Group Name'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		"IIF(!INCLUI,POSICIONE('SBM', 1, XFILIAL('SBM')+ G8R->G8R_CODGRP, 'BM_DESC'),'')", ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)														, ; //X3_RESERV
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
		"POSICIONE('SBM', 1, XFILIAL('SBM')+G8R->G8R_CODGRP, 'BM_DESC')"		, ; //X3_INIBRW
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