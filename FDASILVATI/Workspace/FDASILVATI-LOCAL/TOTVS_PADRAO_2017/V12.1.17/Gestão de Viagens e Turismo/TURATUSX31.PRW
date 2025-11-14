#Include 'Protheus.ch

//--------------------------------------------------------------------
/*/{Protheus.doc} TURATUSX31
Função de atualização da tabela SX3 da tabela G3A até a G5M

@author TOTVS Protheus
@since  22/09/2017
@version 1.0
/*/
//--------------------------------------------------------------------
Function TURATUSX31()
	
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
	Local nTamSeek 	:= Len( SX3->X3_CAMPO )
	Local lInDB		:= MPDicInDB()
	Local cCampos	  := "G3A_CODIGO|G3B_SIGLA|G3B_DESCR|G3B_TIPO|G3B_MSBLQL|G3C_CODIGO|G3C_DESCR|G3C_CODFOR|G3C_LJFOR|G3C_MSBLQL|G3D_CODIGO|G3D_DESCR|G3D_TIPO|G3D_NCARD|" + ;
						"G3D_NRESU|G3D_CODSEG|G3D_MVALID|G3D_AVALID|G3D_TITULA|G3D_CODBAN|G3D_CONC|G3D_DIADE|G3D_DIAATE|G3D_CODFOR|G3D_LJFOR|G3D_MSBLQL|G3E_CODIGO|G3E_DESCR|" + ;
						"G3F_CODCLI|G3F_LOJA|G3F_TIPO|G3F_COMPAR|G3F_OBRIGA|G3F_VALIDA|G3F_MSBLQL|G3G_ITEM|G3G_DESCR|G3G_MSBLQL|G3H_CODAGE|G3H_NOMEAG|G3H_TIPO|G3I_CODAGE|G3I_SEGMEN|" + ;
						"G3J_CODIGO|G3J_CODCLI|G3J_LOJA|G3J_DESCR|G3J_TIPO|G3J_NCARD|G3J_NRESU|G3J_MVALID|G3J_AVALID|G3J_TITULA|G3J_CODBAN|G3J_STATUS|G3J_MSBLQL|G3N_CODIGO|" + ;
						"G3N_DESCR|G3O_ITEM|G3O_TIPO|G3O_PERC|G4F_CODIGO|G4F_DESCR|G4G_FORNEC|G4G_LOJA|G4G_CODIGO|G4G_NOME|G4G_DESCR|G4H_FORNEC|G4H_LOJA|G4H_CODIGO|G4H_NOME|" + ;
						"G4H_DESCR|G4I_CODIGO|G4I_DESCR|G4J_CODIGO|G4J_DESCR|G4K_CODIGO|G4K_DESCR|G4L_CODIGO|G4L_CLIENT|G4L_LOJA|G4M_TPMERC|G4M_CODPOS|G4M_FILPOS|G4N_GRUPO|" + ;
						"G4O_FOP|G4P_ENVFAT|G4P_ENVNF|G4P_ENVBOL|G4P_ENVREF|G4P_ENVREA|G4P_ENVFOR|G4Q_CAMPO|G4R_FORNEC|G4R_LOJA|G4S_TIPO|G4T_GRUPO|G4T_COMINC|G4U_FOP|G4U_TIPEXC" + ;
						"|G4Y_CODIGO|G4Y_DESCR|G4Z_CODIGO|G4Z_DESCR|G50_CODIGO|G50_DESCR|G51_CODIGO|G51_DESCR|G5M_CODIGO|G5M_DESCR|G5M_TIPO"
	
	
	aEstrut := { { "X3_ARQUIVO", 0 }, { "X3_ORDEM"  , 0 }, { "X3_CAMPO"  , 0 }, { "X3_TIPO"   , 0 }, { "X3_TAMANHO", 0 }, { "X3_DECIMAL", 0 }, { "X3_TITULO" , 0 }, ;
             { "X3_TITSPA" , 0 }, { "X3_TITENG" , 0 }, { "X3_DESCRIC", 0 }, { "X3_DESCSPA", 0 }, { "X3_DESCENG", 0 }, { "X3_PICTURE", 0 }, { "X3_VALID"  , 0 }, ;
             { "X3_USADO"  , 0 }, { "X3_RELACAO", 0 }, { "X3_F3"     , 0 }, { "X3_NIVEL"  , 0 }, { "X3_RESERV" , 0 }, { "X3_CHECK"  , 0 }, { "X3_TRIGGER", 0 }, ;
             { "X3_PROPRI" , 0 }, { "X3_BROWSE" , 0 }, { "X3_VISUAL" , 0 }, { "X3_CONTEXT", 0 }, { "X3_OBRIGAT", 0 }, { "X3_VLDUSER", 0 }, { "X3_CBOX"   , 0 }, ;
             { "X3_CBOXSPA", 0 }, { "X3_CBOXENG", 0 }, { "X3_PICTVAR", 0 }, { "X3_WHEN"   , 0 }, { "X3_INIBRW" , 0 }, { "X3_GRPSXG" , 0 }, { "X3_FOLDER" , 0 }, ;
             { "X3_CONDSQL", 0 }, { "X3_CHKSQL" , 0 }, { "X3_IDXSRV" , 0 }, { "X3_ORTOGRA", 0 }, { "X3_TELA"   , 0 }, { "X3_POSLGT" , 0 }, { "X3_IDXFLD" , 0 }, ;
             { "X3_AGRUP"  , 0 }, { "X3_MODAL"  , 0 }, { "X3_PYME"   , 0 } }
	
	aEval( aEstrut, { |x| x[2] := SX3->( FieldPos( x[1] ) ) } )
	
	//G3A - Taxas
	aAdd( aSX3, { ;
		'G3A'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G3A_FILIAL'															, ; //X3_CAMPO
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
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'G3A'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G3A_CODIGO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Código'																, ; //X3_TITULO
		'Codigo'																, ; //X3_TITSPA
		'Code'																	, ; //X3_TITENG
		'Código da Taxa'														, ; //X3_DESCRIC
		'Codigo de la tasa'														, ; //X3_DESCSPA
		'Fee Code'																, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistChav("G3A",FwFldGet("G3A_CODIGO")) .Or. Vazio()'					, ; //X3_VALID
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
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3A'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G3A_DESCR'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Descrição'																, ; //X3_TITULO
		'Descripcion'															, ; //X3_TITSPA
		'Description'															, ; //X3_TITENG
		'Nome ou breve Descrição'												, ; //X3_DESCRIC
		'Nom. o breve descripcion'												, ; //X3_DESCSPA
		'Name or Short Description'												, ; //X3_DESCENG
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
	
	//G3B - Terminal de Passageiros
	aAdd( aSX3, { ;
		'G3B'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G3B_FILIAL'															, ; //X3_CAMPO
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
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3B'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G3B_CODIGO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Código'																, ; //X3_TITULO
		'Codigo'																, ; //X3_TITSPA
		'Code'																	, ; //X3_TITENG
		'Cód.Term.Passageiros'													, ; //X3_DESCRIC
		'Cod. Term. Pasajeros'													, ; //X3_DESCSPA
		'Passenger Term. Code'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'GETSXENUM("G3B","G3B_CODIGO")'											, ; //X3_RELACAO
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
		'G3B'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G3B_SIGLA'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		3																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Sigla'																	, ; //X3_TITULO
		'Sigla'																	, ; //X3_TITSPA
		'Abbrev.'																, ; //X3_TITENG
		'Sigla Term. Passageiros'												, ; //X3_DESCRIC
		'Sigla Term. Pasajeros'													, ; //X3_DESCSPA
		'Passenger Term. Abbrev.'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		"ExistChav('G3B',FwFldGet('G3B_SIGLA'),2)"								, ; //X3_VALID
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
		'G3B'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G3B_DESCR'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		100																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Descrição'																, ; //X3_TITULO
		'Descripcion'															, ; //X3_TITSPA
		'Description'															, ; //X3_TITENG
		'Descr. Term. Passageiros'												, ; //X3_DESCRIC
		'Descrip; Term. Pasajeros'												, ; //X3_DESCSPA
		'Descr. Passenger Term.'												, ; //X3_DESCENG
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
		'G3B'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'G3B_TIPO'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo'																	, ; //X3_TITULO
		'Tipo'																	, ; //X3_TITSPA
		'Type'																	, ; //X3_TITENG
		'Tipo Terminal'															, ; //X3_DESCRIC
		'Tipo Terminal'															, ; //X3_DESCSPA
		'Terminal Type'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Pertence("1234")'														, ; //X3_VALID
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
		'1=Aeroporto;2=Porto;3=Estação;4=Rodoviária'							, ; //X3_CBOX
		'1=Aeropuerto;2=Puerto;3=Estacion;4=Terminal omnibus'					, ; //X3_CBOXSPA
		'1=Airport;2=Port;3=Station;4=Bus Station'								, ; //X3_CBOXENG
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
		'G3B'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'G3B_PAIS'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		3																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód Pais'																, ; //X3_TITULO
		'Cod. Pais'																, ; //X3_TITSPA
		'Country Code'															, ; //X3_TITENG
		'Código do País'														, ; //X3_DESCRIC
		'Cod. del pais'															, ; //X3_DESCSPA
		'Country Code'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		"Vazio() .OR. ExistCpo('SYA',FwFldGet('G3B_PAIS'))"						, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'SYA'																	, ; //X3_F3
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3B'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'G3B_PAISDE'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		25																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'País'																	, ; //X3_TITULO
		'Pais'																	, ; //X3_TITSPA
		'Country'																, ; //X3_TITENG
		'Nome do País'															, ; //X3_DESCRIC
		'Nombre del pais'														, ; //X3_DESCSPA
		'Country Name'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		"IIF(!INCLUI,POSICIONE('SYA', 1, XFILIAL('SYA')+FWFLDGET('G3B_PAIS'), 'YA_DESCR'),'')", ; //X3_RELACAO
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
		"Posicione('SYA', 1, xFilial('SYA')+G3B->G3B_PAIS,'YA_DESCR')"			, ; //X3_INIBRW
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
		'G3B'																	, ; //X3_ARQUIVO
		'08'																	, ; //X3_ORDEM
		'G3B_EST'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'UF'																	, ; //X3_TITULO
		'UF'																	, ; //X3_TITSPA
		'FU'																	, ; //X3_TITENG
		'Sigla Estado'															, ; //X3_DESCRIC
		'Sigla Estado'															, ; //X3_DESCSPA
		'State Initials'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Vazio() .or. ExistCpo("SX5","12"+FWFldGet("G3B_EST"))'					, ; //X3_VALID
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
		'G3B'																	, ; //X3_ARQUIVO
		'09'																	, ; //X3_ORDEM
		'G3B_ESTADO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		20																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Nome UF'																, ; //X3_TITULO
		'Nombre UF'																, ; //X3_TITSPA
		'FU Name'																, ; //X3_TITENG
		'Nome do Estado'														, ; //X3_DESCRIC
		'Nombre del estado'														, ; //X3_DESCSPA
		'State Name'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		"IIF(!INCLUI,POSICIONE('SX5', 1, XFILIAL('SX5')+'12'+FWFLDGET('G3B_EST'), 'X5_DESCRI'),'')", ; //X3_RELACAO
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
		"POSICIONE('SX5', 1, XFILIAL('SX5')+'12'+G3B->G3B_EST, 'X5_DESCRI')"	, ; //X3_INIBRW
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
		'G3B'																	, ; //X3_ARQUIVO
		'10'																	, ; //X3_ORDEM
		'G3B_CODMUN'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód. Mun.'																, ; //X3_TITULO
		'Cod. Mun.'																, ; //X3_TITSPA
		'Code City'																, ; //X3_TITENG
		'Código Munícipio'														, ; //X3_DESCRIC
		'Codigo del municipio'													, ; //X3_DESCSPA
		'City Code'																, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		"Vazio() .or. ExistCpo('G5S',FwFldGet('G3B_CODMUN'))"					, ; //X3_VALID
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3B'																	, ; //X3_ARQUIVO
		'11'																	, ; //X3_ORDEM
		'G3B_NOMMUN'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		50																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Município'																, ; //X3_TITULO
		'Municipio'																, ; //X3_TITSPA
		'City'																	, ; //X3_TITENG
		'Nome do Município'														, ; //X3_DESCRIC
		'Nombre del municipio'													, ; //X3_DESCSPA
		'City Name'																, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		"IIF(!INCLUI,Posicione('G5S', 1, XFilial('G5S')+G3B->G3B_CODMUN, 'G5S_CIDADE'),'')", ; //X3_RELACAO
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
		"Posicione('G5S', 1, XFILIAL('G5S')+G3B->G3B_CODMUN, 'G5S_CIDADE')"		, ; //X3_INIBRW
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
		'G3B'																	, ; //X3_ARQUIVO
		'12'																	, ; //X3_ORDEM
		'G3B_MSBLQL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Bloqueado'																, ; //X3_TITULO
		'Bloqueado'																, ; //X3_TITSPA
		'Blocked'																, ; //X3_TITENG
		'Registro Bloqueado?'													, ; //X3_DESCRIC
		'¿Registro bloqueado?'													, ; //X3_DESCSPA
		'Blocked Record'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		"Pertence('12')"														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		"'2'"																	, ; //X3_RELACAO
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
	
	//G3C - Classe de Serviço
	aAdd( aSX3, { ;
		'G3C'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G3C_FILIAL'															, ; //X3_CAMPO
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
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3C'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G3C_CODIGO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Código'																, ; //X3_TITULO
		'Codigo'																, ; //X3_TITSPA
		'Code'																	, ; //X3_TITENG
		'Código Classe de Serviço'												, ; //X3_DESCRIC
		'Codigo clase de servicio'												, ; //X3_DESCSPA
		'Code Service Class'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		"ExistChav('G3C',FWFldGet('G3C_CODIGO'))"								, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		""																		, ; //X3_RELACAO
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
		'G3C'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G3C_DESCR'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Descrição'																, ; //X3_TITULO
		'Descripcion'															, ; //X3_TITSPA
		'Description'															, ; //X3_TITENG
		'Descr. Classe de Serviço'												, ; //X3_DESCRIC
		'Descr. Clase de servicio'												, ; //X3_DESCSPA
		'Descr. Service Class'													, ; //X3_DESCENG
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
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3C'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G3C_CODFOR'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód. Fornec.'															, ; //X3_TITULO
		'Cod. Proveed'															, ; //X3_TITSPA
		'Code Supp.'															, ; //X3_TITENG
		'Código Fornecedor'														, ; //X3_DESCRIC
		'Codigo del proveedor'													, ; //X3_DESCSPA
		'Supplier Code'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		"ExistCpo('SA2',FWFldGet('G3C_CODFOR'))"								, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'TA003CPFOR()'															, ; //X3_RELACAO
		'SA2A'																	, ; //X3_F3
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
		'G3C'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'G3C_LJFOR'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Loja'																	, ; //X3_TITULO
		'Tienda'																, ; //X3_TITSPA
		'Store'																	, ; //X3_TITENG
		'Loja Forncedor'														, ; //X3_DESCRIC
		'Tienda proveedor'														, ; //X3_DESCSPA
		'Supplier Store'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		"ExistCpo('SA2',FWFldGet('G3C_CODFOR')+FWFldGet('G3C_LJFOR'))"			, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'TA003CPFOR()'															, ; //X3_RELACAO
		'SA22'																	, ; //X3_F3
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
		'G3C'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'G3C_FORNEC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Fornecedor'															, ; //X3_TITULO
		'Proveedor'																, ; //X3_TITSPA
		'Supplier'																, ; //X3_TITENG
		'Razão Social Fornecedor'												, ; //X3_DESCRIC
		'Razon social proveedor'												, ; //X3_DESCSPA
		'Company Name Supplier'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		"IIF(!INCLUI,Posicione('SA2', 1, xFilial('SA2')+FWFldGet('G3C_CODFOR')+FWFldGet('G3C_LJFOR'), 'A2_NOME'),'')", ; //X3_RELACAO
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
		"POSICIONE('SA2', 1, XFILIAL('SA2')+G3C->G3C_CODFOR+G3C->G3C_LJFOR, 'A2_NOME')", ; //X3_INIBRW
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
		'G3C'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'G3C_MSBLQL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Bloquado'																, ; //X3_TITULO
		'Bloqueado'																, ; //X3_TITSPA
		'Blocked'																, ; //X3_TITENG
		'Registro Bloqueado'													, ; //X3_DESCRIC
		'Registro bloqueado'													, ; //X3_DESCSPA
		'Blocked Record'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		"Pertence('12')"														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		"'2'"																	, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(135) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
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
	
	//G3D - Cartão Turismo
	aAdd( aSX3, { ;
		'G3D'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G3D_FILIAL'															, ; //X3_CAMPO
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
		'G3D'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G3D_CODIGO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Código'																, ; //X3_TITULO
		'Codigo'																, ; //X3_TITSPA
		'Code'																	, ; //X3_TITENG
		'Código Cartão Turismo'													, ; //X3_DESCRIC
		'Codigo Tarjeta Turismo'												, ; //X3_DESCSPA
		'Code Tourism Card'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		"IIF(INCLUI, GETSXENUM('G3D','G3D_CODIGO'), )"							, ; //X3_RELACAO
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
		'001'																	, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3D'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G3D_DESCR'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		60																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Descrição'																, ; //X3_TITULO
		'Descripcion'															, ; //X3_TITSPA
		'Description'															, ; //X3_TITENG
		'Descrição Cartão Turismo'												, ; //X3_DESCRIC
		'Descripcion Tarjeta Turis'												, ; //X3_DESCSPA
		'Tourism Card Description'												, ; //X3_DESCENG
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
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		'001'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3D'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G3D_TIPO'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Classific.'															, ; //X3_TITULO
		'Clasific.'																, ; //X3_TITSPA
		'Classif.'																, ; //X3_TITENG
		'Classific. Cartão Turismo'												, ; //X3_DESCRIC
		'Clasific. Tarjeta Turismo'												, ; //X3_DESCSPA
		'Tourism Card Classific.'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		"ExistCpo('G8Q',FWFldGet('G3D_TIPO'))"									, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'G8Q'																	, ; //X3_F3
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
		'INCLUI'																, ; //X3_WHEN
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
		'001'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3D'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'G3D_NCARD'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Num. Cartão'															, ; //X3_TITULO
		'Num.Tarjeta'															, ; //X3_TITSPA
		'Card Number'															, ; //X3_TITENG
		'Número Cartão Turismo'													, ; //X3_DESCRIC
		'Numero Tarjeta Turismo'												, ; //X3_DESCSPA
		'Tourism Card Number'													, ; //X3_DESCENG
		'@R 9999.9999.9999.9999'												, ; //X3_PICTURE
		"Len (Alltrim (FWFLDGET('G3D_NCARD'))) >= 4"							, ; //X3_VALID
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
		'INCLUI'																, ; //X3_WHEN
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
		'001'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3D'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'G3D_NRESU'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		19																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Núm. Cartão'															, ; //X3_TITULO
		'Num Tarjeta'															, ; //X3_TITSPA
		'Card Number'															, ; //X3_TITENG
		'Número Resumido do Cartão'												, ; //X3_DESCRIC
		'Numero resumido tarjeta'												, ; //X3_DESCSPA
		'Card Summarized Number'												, ; //X3_DESCENG
		'@R****.****.****.9999'													, ; //X3_PICTURE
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
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		'001'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3D'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'G3D_CODSEG'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód. Segur.'															, ; //X3_TITULO
		'Cod. Segur.'															, ; //X3_TITSPA
		'Code Insur.'															, ; //X3_TITENG
		'Código Segurança Cartão'												, ; //X3_DESCRIC
		'Codigo Seguridad Tarjeta'												, ; //X3_DESCSPA
		'Code Security Card'													, ; //X3_DESCENG
		'@*'																	, ; //X3_PICTURE
		"Len (Alltrim (FWFLDGET('G3D_CODSEG'))) <= 4"							, ; //X3_VALID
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
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		'001'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3D'																	, ; //X3_ARQUIVO
		'08'																	, ; //X3_ORDEM
		'G3D_MVALID'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Mês Validade'															, ; //X3_TITULO
		'Mes Validez'															, ; //X3_TITSPA
		'Val. Month'															, ; //X3_TITENG
		'Mês Validade Cartão'													, ; //X3_DESCRIC
		'Mes Validez Tarjeta'													, ; //X3_DESCSPA
		'Card Validity Month'													, ; //X3_DESCENG
		'99'																	, ; //X3_PICTURE
		'Vazio() .Or. (Val(FWFldGet("G3D_MVALID"))>=1 .And. Val(FWFldGet("G3D_MVALID"))<=12)', ; //X3_VALID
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
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		'001'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3D'																	, ; //X3_ARQUIVO
		'09'																	, ; //X3_ORDEM
		'G3D_AVALID'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		4																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Ano Validade'															, ; //X3_TITULO
		'Ano Validez'															, ; //X3_TITSPA
		'Exp. Year'																, ; //X3_TITENG
		'Ano Validade Cartão'													, ; //X3_DESCRIC
		'Ano de validez tarjeta'												, ; //X3_DESCSPA
		'Validity Card Year'													, ; //X3_DESCENG
		'9999'																	, ; //X3_PICTURE
		'TA004VLDDT(FwFldGet("G3D_AVALID"))'									, ; //X3_VALID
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
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		'001'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3D'																	, ; //X3_ARQUIVO
		'10'																	, ; //X3_ORDEM
		'G3D_TITULA'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		60																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Titular'																, ; //X3_TITULO
		'Titular'																, ; //X3_TITSPA
		'Holder'																, ; //X3_TITENG
		'Nome Titular Cartão'													, ; //X3_DESCRIC
		'Nombre Titular Tarjeta'												, ; //X3_DESCSPA
		'Name Card Holder'														, ; //X3_DESCENG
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
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		'001'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3D'																	, ; //X3_ARQUIVO
		'11'																	, ; //X3_ORDEM
		'G3D_CODBAN'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód. Band.'															, ; //X3_TITULO
		'Cod. Band.'															, ; //X3_TITSPA
		'Code Brand'															, ; //X3_TITENG
		'Código Bandeira Cartão'												, ; //X3_DESCRIC
		'Codigo Logotipo Tarjeta'												, ; //X3_DESCSPA
		'Code Card Brand'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		"ExistCpo('SX5', 'L9'+ FWFldGet('G3D_CODBAN'))"							, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'L9'																	, ; //X3_F3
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
		'INCLUI'																, ; //X3_WHEN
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
		'001'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3D'																	, ; //X3_ARQUIVO
		'12'																	, ; //X3_ORDEM
		'G3D_BAND'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		20																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Bandeira'																, ; //X3_TITULO
		'Logotipo'																, ; //X3_TITSPA
		'Brand'																	, ; //X3_TITENG
		'Nome Bandeira Cartão'													, ; //X3_DESCRIC
		'Nombre Logotipo Tarjeta'												, ; //X3_DESCSPA
		'Name Card Brand'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		"IIF(!INCLUI,POSICIONE('SX5', 1, XFILIAL('SX5')+'L9'+G3D->G3D_CODBAN, 'X5_DESCRI' ),'')", ; //X3_RELACAO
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
		"Posicione('SX5',1,xFILIAL('SX5')+'L9'+G3D->G3D_CODBAN, 'X5_DESCRI' )"		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		'001'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3D'																	, ; //X3_ARQUIVO
		'13'																	, ; //X3_ORDEM
		'G3D_CONC'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Concilia'																, ; //X3_TITULO
		'Concilia'																, ; //X3_TITSPA
		'Concliates'															, ; //X3_TITENG
		'Concilia Cartão Turismo?'												, ; //X3_DESCRIC
		'¿Concilia Tarj. Turismo?'												, ; //X3_DESCSPA
		'Tourism Card Conc.'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		"Pertence('12')"														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		"'2'"																	, ; //X3_RELACAO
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
		'001'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3D'																	, ; //X3_ARQUIVO
		'14'																	, ; //X3_ORDEM
		'G3D_DCONC'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Dia Concilia'															, ; //X3_TITULO
		'Dia Concilia'															, ; //X3_TITSPA
		'Conc. Day'																, ; //X3_TITENG
		'Dia conciliação Cartão'												, ; //X3_DESCRIC
		'Dia conciliacion tarjeta'												, ; //X3_DESCSPA
		'Card Concliation Day'													, ; //X3_DESCENG
		'99'																	, ; //X3_PICTURE
		'Vazio() .Or. ( Val(M->G3D_DCONC) >= 1 .And. Val(M->G3D_DCONC)  <= 31 )'	, ; //X3_VALID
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
		"FwFldGet('G3D_CONC') == '1'"											, ; //X3_WHEN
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
		'001'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3D'																	, ; //X3_ARQUIVO
		'15'																	, ; //X3_ORDEM
		'G3D_PCONC'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		3																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Prazo Conc.'															, ; //X3_TITULO
		'Plazo Concil'															, ; //X3_TITSPA
		'Conc. Term'															, ; //X3_TITENG
		'Prazo conciliação Cartão'												, ; //X3_DESCRIC
		'Plazo conciliacion tarjet'												, ; //X3_DESCSPA
		'Card Conciliation Term'												, ; //X3_DESCENG
		'999'																	, ; //X3_PICTURE
		'Vazio() .Or. ( Val(M->G3D_PCONC) >= 1 .And. Val(M->G3D_PCONC)  <= 999 )'	, ; //X3_VALID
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
		"FWFldGet('G3D_CONC') == '1'"											, ; //X3_WHEN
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
		'001'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3D'																	, ; //X3_ARQUIVO
		'16'																	, ; //X3_ORDEM
		'G3D_DFECHA'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Dia Fecham.'															, ; //X3_TITULO
		'Dia Cierre'															, ; //X3_TITSPA
		'Closing Day'															, ; //X3_TITENG
		'Dia fechamento Cartão'													, ; //X3_DESCRIC
		'Dia Cierre Tarjeta'													, ; //X3_DESCSPA
		'Card closing day'														, ; //X3_DESCENG
		'99'																	, ; //X3_PICTURE
		"FWFldGet('G3D_DFECHA') >= 0 .and. FWFldGet('G3D_DFECHA') <= 31"		, ; //X3_VALID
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
		'001'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3D'																	, ; //X3_ARQUIVO
		'17'																	, ; //X3_ORDEM
		'G3D_DVENC'																, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Dia Vencto'															, ; //X3_TITULO
		'Dia Vencim.'															, ; //X3_TITSPA
		'Exp. Day'																, ; //X3_TITENG
		'Dia Vencimento'														, ; //X3_DESCRIC
		'Dia Vecimiento'														, ; //X3_DESCSPA
		'Expiration Day'														, ; //X3_DESCENG
		'99'																	, ; //X3_PICTURE
		"FWFldGet('G3D_DVENC') >= 0 .and. FWFldGet('G3D_DVENC') <= 31"			, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'0'																		, ; //X3_RELACAO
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
		'001'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3D'																	, ; //X3_ARQUIVO
		'18'																	, ; //X3_ORDEM
		'G3D_DIADE'																, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Dia De'																, ; //X3_TITULO
		'De Dia'																, ; //X3_TITSPA
		'From Day'																, ; //X3_TITENG
		'Dia inicial de utilizaçã'												, ; //X3_DESCRIC
		'Dia inicial de utilizacio'												, ; //X3_DESCSPA
		'Usage Start Day'														, ; //X3_DESCENG
		'99'																	, ; //X3_PICTURE
		"FWFldGet('G3D_DIADE') >= 1 .and. FWFldGet('G3D_DIADE') <= 31"			, ; //X3_VALID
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
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		'001'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3D'																	, ; //X3_ARQUIVO
		'19'																	, ; //X3_ORDEM
		'G3D_DIAATE'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Dia Até'																, ; //X3_TITULO
		'A Dia'																	, ; //X3_TITSPA
		'To Day'																, ; //X3_TITENG
		'Dia final de utilização'												, ; //X3_DESCRIC
		'Dia final de utilizacion'												, ; //X3_DESCSPA
		'Usage End Day'															, ; //X3_DESCENG
		'99'																	, ; //X3_PICTURE
		"FwFldGet('G3D_DIAATE') >= 1 .and. FwFldGet('G3D_DIAATE') <= 31"		, ; //X3_VALID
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
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		'001'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3D'																	, ; //X3_ARQUIVO
		'20'																	, ; //X3_ORDEM
		'G3D_CODFOR'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód. Fornec.'															, ; //X3_TITULO
		'Cod. Proveed'															, ; //X3_TITSPA
		'Code Supp.'															, ; //X3_TITENG
		'Código Fornecedor'														, ; //X3_DESCRIC
		'Codigo Proveedor'														, ; //X3_DESCSPA
		'Supplier Code'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		"ExistCpo('SA2',FWFldGet('G3D_CODFOR'))"								, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'SA2A'																	, ; //X3_F3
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
		'001'																	, ; //X3_GRPSXG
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
		'G3D'																	, ; //X3_ARQUIVO
		'21'																	, ; //X3_ORDEM
		'G3D_LJFOR'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Loja'																	, ; //X3_TITULO
		'Tienda'																, ; //X3_TITSPA
		'Store'																	, ; //X3_TITENG
		'Loja Fornecedor'														, ; //X3_DESCRIC
		'Tienda Proveedor'														, ; //X3_DESCSPA
		'Supplier Store'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		"ExistCpo('SA2',FWFldGet('G3D_CODFOR')+FWFldGet('G3D_LJFOR'))"			, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'SA22'																	, ; //X3_F3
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
		'002'																	, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		'001'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3D'																	, ; //X3_ARQUIVO
		'22'																	, ; //X3_ORDEM
		'G3D_FORNEC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Fornecedor'															, ; //X3_TITULO
		'Proveedor'																, ; //X3_TITSPA
		'Supplier'																, ; //X3_TITENG
		'Razão Social Fornecedor'												, ; //X3_DESCRIC
		'Razon Social Proveedor'												, ; //X3_DESCSPA
		'Company Name Supplier'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		"IIF(!INCLUI,POSICIONE('SA2', 1, XFILIAL('SA2')+G3D->G3D_CODFOR+G3D->G3D_LJFOR, 'A2_NOME'),'')", ; //X3_RELACAO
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
		"POSICIONE('SA2', 1, XFILIAL('SA2')+G3D->G3D_CODFOR+G3D->G3D_LJFOR, 'A2_NOME')", ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		'001'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3D'																	, ; //X3_ARQUIVO
		'23'																	, ; //X3_ORDEM
		'G3D_CODGRP'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		4																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód. Grupo'															, ; //X3_TITULO
		'Cod. Grupo'															, ; //X3_TITSPA
		'Code Group'															, ; //X3_TITENG
		'Código Grupo Produto'													, ; //X3_DESCRIC
		'Codigo Grupo Producto'													, ; //X3_DESCSPA
		'Product Group Code'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		"ExistCpo('SBM',FWFLDGET('G3D_CODGRP'))"								, ; //X3_VALID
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
		'001'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3D'																	, ; //X3_ARQUIVO
		'24'																	, ; //X3_ORDEM
		'G3D_NOMGRP'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		30																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Grp. Produto'															, ; //X3_TITULO
		'Grp. Product'															, ; //X3_TITSPA
		'Prod. Group'															, ; //X3_TITENG
		'Nome Grupo Produtos'													, ; //X3_DESCRIC
		'Nombre Grupo Productos'												, ; //X3_DESCSPA
		'Name Product Group'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		"IIF(!INCLUI,POSICIONE('SBM', 1, XFILIAL('SBM')+ FWFLDGET('G3D_CODGRP') , 'BM_DESC'),'')", ; //X3_RELACAO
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
		"POSICIONE('SBM', 1, XFILIAL('SBM')+G3D->G3D_CODGRP, 'BM_DESC')"		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		'001'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3D'																	, ; //X3_ARQUIVO
		'25'																	, ; //X3_ORDEM
		'G3D_CORP'																, ; //X3_CAMPO
		'L'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Corporativo'															, ; //X3_TITULO
		'Corporativo'															, ; //X3_TITSPA
		'Corporative'															, ; //X3_TITENG
		'Segmento Corporativo'													, ; //X3_DESCRIC
		'Segmento Corporativo'													, ; //X3_DESCSPA
		'Corporative Segment'													, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'.F.'																	, ; //X3_RELACAO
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
		'002'																	, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3D'																	, ; //X3_ARQUIVO
		'26'																	, ; //X3_ORDEM
		'G3D_EVENTO'															, ; //X3_CAMPO
		'L'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Eventos'																, ; //X3_TITULO
		'Eventos'																, ; //X3_TITSPA
		'Events'																, ; //X3_TITENG
		'Segmento Eventos'														, ; //X3_DESCRIC
		'Segmento Eventos'														, ; //X3_DESCSPA
		'Events Segment'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'.F.'																	, ; //X3_RELACAO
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
		'002'																	, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3D'																	, ; //X3_ARQUIVO
		'27'																	, ; //X3_ORDEM
		'G3D_LAZER'																, ; //X3_CAMPO
		'L'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'LAZER'																	, ; //X3_TITULO
		'Diversion'																, ; //X3_TITSPA
		'LEISURE'																, ; //X3_TITENG
		'Segmento Lazer'														, ; //X3_DESCRIC
		'Segmento Diversion'													, ; //X3_DESCSPA
		'Leisure Segment'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'.F.'																	, ; //X3_RELACAO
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
		'002'																	, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3D'																	, ; //X3_ARQUIVO
		'28'																	, ; //X3_ORDEM
		'G3D_STATUS'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Status'																, ; //X3_TITULO
		'Estatus'																, ; //X3_TITSPA
		'Status'																, ; //X3_TITENG
		'Status do Cartão'														, ; //X3_DESCRIC
		'Estatus de la tarjeta'													, ; //X3_DESCSPA
		'Card Status'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		"Pertence('123')"														, ; //X3_VALID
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
		'1=Ativo;2=Bloqueado;3=Vencido'											, ; //X3_CBOX
		'1=Activo;2=Bloqueado;3=Vencido'										, ; //X3_CBOXSPA
		'1=Active;2=Blocked;3=Expired'											, ; //X3_CBOXENG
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
		'G3D'																	, ; //X3_ARQUIVO
		'29'																	, ; //X3_ORDEM
		'G3D_DESCTP'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Desc. Classi'															, ; //X3_TITULO
		'Desc. Clas.'															, ; //X3_TITSPA
		'Classif Desc'															, ; //X3_TITENG
		'Desc. Class. de Cartão'												, ; //X3_DESCRIC
		'Desc. Clas. de Tarjeta'												, ; //X3_DESCSPA
		'Card Classif. Desc.'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		"IIF(!INCLUI,Posicione('G8Q', 1, xFilial('G8Q')+G3D->G3D_TIPO, 'G8Q_DESCR'),'')", ; //X3_RELACAO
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
		"Posicione('G8Q', 1, xFilial('G8Q')+G3D->G3D_TIPO, 'G8Q_DESCR')"		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		'001'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3D'																	, ; //X3_ARQUIVO
		'30'																	, ; //X3_ORDEM
		'G3D_MSBLQL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Bloqueado?'															, ; //X3_TITULO
		'¿Bloqueado?'															, ; //X3_TITSPA
		'Blocked?'																, ; //X3_TITENG
		'Registro bloqueado?'													, ; //X3_DESCRIC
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
		'001'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	//G3E - Tipo de Entidade
	aAdd( aSX3, { ;
		'G3E'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G3E_FILIAL'															, ; //X3_CAMPO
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
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3E'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G3E_CODIGO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Código'																, ; //X3_TITULO
		'Codigo'																, ; //X3_TITSPA
		'Code'																	, ; //X3_TITENG
		'Código do Tipo Entidade'												, ; //X3_DESCRIC
		'Codigo de Tipo ente'													, ; //X3_DESCSPA
		'Entity Type Code'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		"GETSXENUM('G3E','G3E_CODIGO')"											, ; //X3_RELACAO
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
		'G3E'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G3E_DESCR'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Descrição'																, ; //X3_TITULO
		'Descripcion'															, ; //X3_TITSPA
		'Description'															, ; //X3_TITENG
		'Nome ou breve descrição'												, ; //X3_DESCRIC
		'Nombre o breve descrpcion'												, ; //X3_DESCSPA
		'Name or short description'												, ; //X3_DESCENG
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
	
	//G3F - Entidades Adicionais
	aAdd( aSX3, { ;
		'G3F'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G3F_FILIAL'															, ; //X3_CAMPO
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
		''																		, ; //X3_BROWSE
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
		'G3F'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G3F_CODCLI'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód. Cliente'															, ; //X3_TITULO
		'Cod. Cliente'															, ; //X3_TITSPA
		'Code Cliente'															, ; //X3_TITENG
		'Código do Cliente'														, ; //X3_DESCRIC
		'Codigo del cliente'													, ; //X3_DESCSPA
		'Customer Code'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistCpo("SA1",FWFldGet("G3F_CODCLI"))'								, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'SA1'																	, ; //X3_F3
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
		'001'																	, ; //X3_GRPSXG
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
		'G3F'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G3F_LOJA'																, ; //X3_CAMPO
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
		'ExistCpo("SA1",FWFldGet("G3F_CODCLI")+FWFldGet("G3F_LOJA"))'			, ; //X3_VALID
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
		'INCLUI'																, ; //X3_WHEN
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
		'001'																	, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3F'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G3F_CLIENT'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Razao Social'															, ; //X3_TITULO
		'Razon socia'															, ; //X3_TITSPA
		'Company Name'															, ; //X3_TITENG
		'Razão Social Cliente'													, ; //X3_DESCRIC
		'Razon social cliente'													, ; //X3_DESCSPA
		'Customer Company Name'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IIF(!INCLUI,Posicione("SA1", 1, xFilial("SA1")+FWFldGet("G3F_CODCLI")+FWFldGet("G3F_LOJA"), "A1_NOME"),"")', ; //X3_RELACAO
		'G3E'																	, ; //X3_F3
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
		'Posicione("SA1", 1, xFilial("SA1")+G3F->G3F_CODCLI+G3F->G3F_LOJA, "A1_NOME")', ; //X3_INIBRW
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
		'G3F'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'G3F_TIPO'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód.Tipo'																, ; //X3_TITULO
		'Cod.Tipo'																, ; //X3_TITSPA
		'Type Code'																, ; //X3_TITENG
		'Código Tipo Entidade'													, ; //X3_DESCRIC
		'Codigo tipo ente'														, ; //X3_DESCSPA
		'Entity Type Code'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistCpo("G3E",FWFldGet("G3F_TIPO"))'									, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'G3E'																	, ; //X3_F3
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
		'001'																	, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3F'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'G3F_DESCR'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Descrição'																, ; //X3_TITULO
		'Descripcion'															, ; //X3_TITSPA
		'Description'															, ; //X3_TITENG
		'Nome Tipo de Entidade'													, ; //X3_DESCRIC
		'Nombre tipo de ente'													, ; //X3_DESCSPA
		'Entity Type Name'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IIF(!INCLUI, Posicione("G3E", 1, xFilial("G3E")+FwFldGet("G3F_TIPO"), "G3E_DESCR"), "")', ; //X3_RELACAO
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
		'Posicione("G3E", 1, xFilial("G3E")+G3F->G3F_TIPO, "G3E_DESCR")'		, ; //X3_INIBRW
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
		'G3F'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'G3F_COMPAR'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Compartilha'															, ; //X3_TITULO
		'Comparte'																, ; //X3_TITSPA
		'Share'																	, ; //X3_TITENG
		'Compartilha entre Lojas'												, ; //X3_DESCRIC
		'Comparte entre tiendas'												, ; //X3_DESCSPA
		'Share between Companies'												, ; //X3_DESCENG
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		'001'																	, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3F'																	, ; //X3_ARQUIVO
		'08'																	, ; //X3_ORDEM
		'G3F_OBRIGA'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Obrigatório'															, ; //X3_TITULO
		'Obligatorio'															, ; //X3_TITSPA
		'Mandatory'																, ; //X3_TITENG
		'Entidade Obrigatória'													, ; //X3_DESCRIC
		'Ente obligatorio'														, ; //X3_DESCSPA
		'Mandatory Entity'														, ; //X3_DESCENG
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
		'1=Sim;2= Não'															, ; //X3_CBOX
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
		'001'																	, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3F'																	, ; //X3_ARQUIVO
		'09'																	, ; //X3_ORDEM
		'G3F_MASCAR'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		50																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Máscara'																, ; //X3_TITULO
		'Mascara'																, ; //X3_TITSPA
		'Mask'																	, ; //X3_TITENG
		'Marcara de apresentação'												, ; //X3_DESCRIC
		'Marcara de presentacion'												, ; //X3_DESCSPA
		'Presentation Mask'														, ; //X3_DESCENG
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
		'001'																	, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3F'																	, ; //X3_ARQUIVO
		'10'																	, ; //X3_ORDEM
		'G3F_VALIDA'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Validação'																, ; //X3_TITULO
		'Validacion'															, ; //X3_TITSPA
		'Validation'															, ; //X3_TITENG
		'Valida Preench. Entidade'												, ; //X3_DESCRIC
		'Valida Cumpliment Ente'												, ; //X3_DESCSPA
		'Valid Fill. Entity'													, ; //X3_DESCENG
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
		'001'																	, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3F'																	, ; //X3_ARQUIVO
		'11'																	, ; //X3_ORDEM
		'G3F_CORP'																, ; //X3_CAMPO
		'L'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Corporativo'															, ; //X3_TITULO
		'Corporativo'															, ; //X3_TITSPA
		'Corporate'																, ; //X3_TITENG
		'Segmento Corporativo'													, ; //X3_DESCRIC
		'Segmento corporativo'													, ; //X3_DESCSPA
		'Corporate Segment'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'.F.'																	, ; //X3_RELACAO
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
		'002'																	, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3F'																	, ; //X3_ARQUIVO
		'12'																	, ; //X3_ORDEM
		'G3F_EVENTO'															, ; //X3_CAMPO
		'L'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Eventos'																, ; //X3_TITULO
		'Eventos'																, ; //X3_TITSPA
		'Events'																, ; //X3_TITENG
		'Segmento Evento'														, ; //X3_DESCRIC
		'Segmento evento'														, ; //X3_DESCSPA
		'Event Segment'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'.F.'																	, ; //X3_RELACAO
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
		'002'																	, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3F'																	, ; //X3_ARQUIVO
		'13'																	, ; //X3_ORDEM
		'G3F_LAZER'																, ; //X3_CAMPO
		'L'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Lazer'																	, ; //X3_TITULO
		'Ocio'																	, ; //X3_TITSPA
		'Leisure'																, ; //X3_TITENG
		'Segmento Lazer'														, ; //X3_DESCRIC
		'Segmento Ocio'															, ; //X3_DESCSPA
		'Leisure Segment'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'.F.'																	, ; //X3_RELACAO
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
		'002'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3F'																	, ; //X3_ARQUIVO
		'14'																	, ; //X3_ORDEM
		'G3F_MSBLQL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Bloqueado'																, ; //X3_TITULO
		'Bloqueado'																, ; //X3_TITSPA
		'Blocked'																, ; //X3_TITENG
		'Registro Bloqueado?'													, ; //X3_DESCRIC
		'¿Registro bloqueado?'													, ; //X3_DESCSPA
		'Blocked Register'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		"Pertence('12')"														, ; //X3_VALID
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
		'001'																	, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3F'																	, ; //X3_ARQUIVO
		'15'																	, ; //X3_ORDEM
		'G3F_IMPFAT'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Imp. Fatura?'															, ; //X3_TITULO
		'¿Imp.Fact?'															, ; //X3_TITSPA
		'Print Invc'															, ; //X3_TITENG
		'Imprimir na Fatura?'													, ; //X3_DESCRIC
		'¿Imprimir en la factura?'												, ; //X3_DESCSPA
		'Print in Invoice'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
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
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		'1=Sim;2=Nao'															, ; //X3_CBOX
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
	
	//G3G - Itens Entidades Adicionais
	aAdd( aSX3, { ;
		'G3G'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G3G_FILIAL'															, ; //X3_CAMPO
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
		'G3G'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G3G_CLIENT'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód. Cliente'															, ; //X3_TITULO
		'Cod. Cliente'															, ; //X3_TITSPA
		'CustomerCode'															, ; //X3_TITENG
		'Código do Cliente'														, ; //X3_DESCRIC
		'Codigo del cliente'													, ; //X3_DESCSPA
		'Customer Code'															, ; //X3_DESCENG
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
		'FwFldGet("G3F_VALIDA") == "1"'											, ; //X3_WHEN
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
		'G3G'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G3G_LOJA'																, ; //X3_CAMPO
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
		'FwFldGet("G3F_VALIDA") == "1"'											, ; //X3_WHEN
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
		'G3G'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G3G_TIPO'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód. Tipo'																, ; //X3_TITULO
		'Cod. Tipo'																, ; //X3_TITSPA
		'Type Code'																, ; //X3_TITENG
		'Tipo da Entidade'														, ; //X3_DESCRIC
		'Tipo del ente'															, ; //X3_DESCSPA
		'Entity Type'															, ; //X3_DESCENG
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
		'FwFldGet("G3F_VALIDA") == "1"'											, ; //X3_WHEN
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
		'G3G'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'G3G_ITEM'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		50																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Item'																	, ; //X3_TITULO
		'Item'																	, ; //X3_TITSPA
		'Item'																	, ; //X3_TITENG
		'Código do Item'														, ; //X3_DESCRIC
		'Codigo del item'														, ; //X3_DESCSPA
		'Item Code'																, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistChav("G3G",FwFldGet("G3F_CODCLI")+FwFldGet("G3F_LOJA")+ FwFldGet("G3F_TIPO")+FwFldGet("G3G_ITEM"),1)', ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(168)					, ; //X3_USADO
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
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		'TA006MASC()'															, ; //X3_PICTVAR
		'FwFldGet("G3F_VALIDA") == "1"'											, ; //X3_WHEN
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
		'G3G'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'G3G_DESCR'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Descrição'																, ; //X3_TITULO
		'Descripcion'															, ; //X3_TITSPA
		'Description'															, ; //X3_TITENG
		'Descrição do Item'														, ; //X3_DESCRIC
		'Descripcion del item'													, ; //X3_DESCSPA
		'Item Description'														, ; //X3_DESCENG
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
		'N'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		'FwFldGet("G3F_VALIDA") == "1"'											, ; //X3_WHEN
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
		'G3G'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'G3G_MSBLQL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Bloqueado'																, ; //X3_TITULO
		'Bloqueado'																, ; //X3_TITSPA
		'Blocked'																, ; //X3_TITENG
		'Registro Bloqueado?'													, ; //X3_DESCRIC
		'¿Registro bloqueado?'													, ; //X3_DESCSPA
		'Record Blocked'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		'Pertence("12")'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		"'2'"																	, ; //X3_RELACAO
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
		'FwFldGet("G3F_VALIDA") == "1"'											, ; //X3_WHEN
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
		'G3G'																	, ; //X3_ARQUIVO
		'08'																	, ; //X3_ORDEM
		'G3G_EMAIL'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		30																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Email'																	, ; //X3_TITULO
		'E-mail'																, ; //X3_TITSPA
		'E-mail'																, ; //X3_TITENG
		'Email'																	, ; //X3_DESCRIC
		'E-mail'																, ; //X3_DESCSPA
		'E-mail'																, ; //X3_DESCENG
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
	
	//G3H - Agentes de Viagens
	aAdd( aSX3, { ;
		'G3H'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G3H_FILIAL'															, ; //X3_CAMPO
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
		'G3H'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G3H_CODAGE'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód. Agente'															, ; //X3_TITULO
		'Cód. Agente'															, ; //X3_TITSPA
		'Agent Code'															, ; //X3_TITENG
		'Código do Agente'														, ; //X3_DESCRIC
		'Código del agente'														, ; //X3_DESCSPA
		'Agent Code'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistChav("G3H")'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(168)					, ; //X3_USADO
		'GETSXENUM("G3H","G3H_CODAGE")'											, ; //X3_RELACAO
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
	
	aAdd( aSX3, { ;
		'G3H'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G3H_NOMEAG'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Nome'																	, ; //X3_TITULO
		'Nombre'																, ; //X3_TITSPA
		'Name'																	, ; //X3_TITENG
		'Nome do Agente'														, ; //X3_DESCRIC
		'Nombre del agente'														, ; //X3_DESCSPA
		'Agent Name'															, ; //X3_DESCENG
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
	
	aAdd( aSX3, { ;
		'G3H'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G3H_CODVEN'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Vendedor'																, ; //X3_TITULO
		'Vendedor'																, ; //X3_TITSPA
		'Sales Rep'																, ; //X3_TITENG
		'Código do Vendedor'													, ; //X3_DESCRIC
		'Código del vendedor'													, ; //X3_DESCSPA
		'Sales Representative Code'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistCpo("SA3",FWFldGet("G3H_CODVEN"))'								, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'SA3'																	, ; //X3_F3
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
		'G3H'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'G3H_TIPO'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo'																	, ; //X3_TITULO
		'Tipo'																	, ; //X3_TITSPA
		'Type'																	, ; //X3_TITENG
		'Tipo de Agente'														, ; //X3_DESCRIC
		'Tipo de agente'														, ; //X3_DESCSPA
		'Agent Type'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Pertence("1234")'														, ; //X3_VALID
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
		'1=Consultor;2=Promotor;3=Gerente;4=Supervisor'							, ; //X3_CBOX
		'1=Consultor;2=Promotor;3=Gerente;4=Supervisor'							, ; //X3_CBOXSPA
		'1=Consultant;2=Promoter;3=Manager;4=Superviser'						, ; //X3_CBOXENG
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
		'G3H'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'G3H_INTEGR'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		30																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód. Integr.'															, ; //X3_TITULO
		'Cod. Integr.'															, ; //X3_TITSPA
		'Integr Code'															, ; //X3_TITENG
		'Código de Intregração'													, ; //X3_DESCRIC
		'Codigo de intregracion'												, ; //X3_DESCSPA
		'Integration Code'														, ; //X3_DESCENG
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
		'G3H'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'G3H_TPATCO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo Atend.'															, ; //X3_TITULO
		'Tipo Atenc.'															, ; //X3_TITSPA
		'Serv Tp'																, ; //X3_TITENG
		'Tipo de Atend. Corp'													, ; //X3_DESCRIC
		'Tipo de Atenc. Corp'													, ; //X3_DESCSPA
		'Corp Service Type'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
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
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		'1= Todos;2= Listados;3= Nenhum'										, ; //X3_CBOX
		'1= Todos;2= Listados;3= Ninguno'										, ; //X3_CBOXSPA
		'1= All; 2= Listed; 3= None'											, ; //X3_CBOXENG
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
		'G3H'																	, ; //X3_ARQUIVO
		'08'																	, ; //X3_ORDEM
		'G3H_TPATEV'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo Atend.'															, ; //X3_TITULO
		'Tipo Atenc.'															, ; //X3_TITSPA
		'Serv Tp'																, ; //X3_TITENG
		'Tipo Atendimento Eventos'												, ; //X3_DESCRIC
		'Tipo atencion eventos'													, ; //X3_DESCSPA
		'Events Service Tp'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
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
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		'1= Todos;2= Listados;3= Nenhum'										, ; //X3_CBOX
		'1= Todos;2= Listados;3= Ninguno'										, ; //X3_CBOXSPA
		'1= All; 2= Listed; 3= None'											, ; //X3_CBOXENG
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
		'G3H'																	, ; //X3_ARQUIVO
		'09'																	, ; //X3_ORDEM
		'G3H_TPATLZ'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo Atend.'															, ; //X3_TITULO
		'Tipo Atenc.'															, ; //X3_TITSPA
		'Serv Tp'																, ; //X3_TITENG
		'Tipo Atendimento Lazer'												, ; //X3_DESCRIC
		'Tipo atencion ocio'													, ; //X3_DESCSPA
		'Leisure Service Tp'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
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
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		'1= Todos; 2= Listados; 3= Nenhum'										, ; //X3_CBOX
		'1= Todos; 2= Listados; 3= Ninguno'										, ; //X3_CBOXSPA
		'1= All; 2= Listed; 3= None'											, ; //X3_CBOXENG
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
	
	//G3I - Agente X Posto
	aAdd( aSX3, { ;
		'G3I'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G3I_FILIAL'															, ; //X3_CAMPO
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
		'G3I'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G3I_CODAGE'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód. Agente'															, ; //X3_TITULO
		'Cod. Agente'															, ; //X3_TITSPA
		'Agent Code'															, ; //X3_TITENG
		'Código do Agente'														, ; //X3_DESCRIC
		'Codigo del agente'														, ; //X3_DESCSPA
		'Agent Code'															, ; //X3_DESCENG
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
		''																		, ; //X3_CBOX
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
		'G3I'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G3I_SEGMEN'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Segmento'																, ; //X3_TITULO
		'Segmento'																, ; //X3_TITSPA
		'Segment'																, ; //X3_TITENG
		'Tipo de Segmento'														, ; //X3_DESCRIC
		'Tipo de segmento'														, ; //X3_DESCSPA
		'Segment Type'															, ; //X3_DESCENG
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
		'N'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		'1= Corporativo;2= Evento;3= Lazer'										, ; //X3_CBOX
		'1= Corporativo;2= Evento;3= Ocio'										, ; //X3_CBOXSPA
		'1= Corporative;2= Event;3= Leisure'									, ; //X3_CBOXENG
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
		'G3I'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G3I_POSTO'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód. Posto'															, ; //X3_TITULO
		'Cod. Puesto'															, ; //X3_TITSPA
		'Position Cod'															, ; //X3_TITENG
		'Código do Posto'														, ; //X3_DESCRIC
		'Codigo del puesto'														, ; //X3_DESCSPA
		'Position Code'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		"TXVALPOSTO(FWFLDGET('G3I_FILPST'),FWFldGet('G3I_POSTO'), 'G3I')"		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'G3MPST'																, ; //X3_F3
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3I'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'G3I_DESCPO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		30																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Descrição'																, ; //X3_TITULO
		'Descripcion'															, ; //X3_TITSPA
		'Description'															, ; //X3_TITENG
		'Nome do Posto.'														, ; //X3_DESCRIC
		'Nombre del puesto.'													, ; //X3_DESCSPA
		'Position Name'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IIF(!INCLUI, Posicione("G3M", 1, xFilial("G3M")+G3I->G3I_POSTO,"G3M_DESCR"), "")', ; //X3_RELACAO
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
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3I'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'G3I_FILPST'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Filial Posto'															, ; //X3_TITULO
		'Suc. Puesto'															, ; //X3_TITSPA
		'Stat. Branch'															, ; //X3_TITENG
		'Filial do Posto'														, ; //X3_DESCRIC
		'Sucursal de puesto'													, ; //X3_DESCSPA
		'Station Branch'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		"TXVALPOSTO(FWFLDGET('G3I_FILPST'),FWFldGet('G3I_POSTO'), 'G3I')"		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		"xFilial('G3I')"														, ; //X3_RELACAO
		'G3MFIL'																, ; //X3_F3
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
	
	//G3J - Cartões de Clientes
	aAdd( aSX3, { ;
		'G3J'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G3J_FILIAL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Filial'																, ; //X3_TITULO
		'Sucursal'																, ; //X3_TITSPA
		'Branch'																, ; //X3_TITENG
		'Filial do Sistema'														, ; //X3_DESCRIC
		'Sucursal del sistema'													, ; //X3_DESCSPA
		'Branch System'															, ; //X3_DESCENG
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
		''																		, ; //X3_VISUAL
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
		'001'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3J'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G3J_CODIGO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Código'																, ; //X3_TITULO
		'Codigo'																, ; //X3_TITSPA
		'Code'																	, ; //X3_TITENG
		'Código sequencial.'													, ; //X3_DESCRIC
		'Codigo secuencial.'													, ; //X3_DESCSPA
		'Sequential Code'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'GETSXENUM("G3J","G3J_CODIGO")'											, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(151) + Chr(128)														, ; //X3_RESERV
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
		'001'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3J'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G3J_CODCLI'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cod.Cliente'															, ; //X3_TITULO
		'Cod.Cliente'															, ; //X3_TITSPA
		'Cust Code'																, ; //X3_TITENG
		'Código do Cliente'														, ; //X3_DESCRIC
		'Codigo del cliente'													, ; //X3_DESCSPA
		'Customer Code'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		"ExistCpo('SA1',FWFldGet('G3J_CODCLI'))"								, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'SA1'																	, ; //X3_F3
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
		'001'																	, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		'001'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3J'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G3J_LOJA'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Loja'																	, ; //X3_TITULO
		'Tienda'																, ; //X3_TITSPA
		'Store'																	, ; //X3_TITENG
		'Loja do Cliente.'														, ; //X3_DESCRIC
		'Tienda del cliente.'													, ; //X3_DESCSPA
		'Customer Store'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		"ExistCpo('SA1',FWFldGet('G3J_CODCLI')+FWFldGet('G3J_LOJA'))"			, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'SA1LJ'																	, ; //X3_F3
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
		'002'																	, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		'001'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3J'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'G3J_CLIENT'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Razao Social'															, ; //X3_TITULO
		'Razon social'															, ; //X3_TITSPA
		'Comp Name'																, ; //X3_TITENG
		'Razao Social Cliente.'													, ; //X3_DESCRIC
		'Razon social cliente.'													, ; //X3_DESCSPA
		'Customer Company Name'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		"IIF(!INCLUI,Posicione('SA1', 1, xFilial('SA1')+G3J->G3J_CODCLI+G3J->G3J_LOJA, 'A1_NOME'),'')", ; //X3_RELACAO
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
		'Posicione("SA1",1,xFilial("SA1")+G3J->G3J_CODCLI+G3J->G3J_LOJA,"A1_NOME")'	, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		'001'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3J'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'G3J_DESCR'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		60																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Descricao'																, ; //X3_TITULO
		'Descrpcion'															, ; //X3_TITSPA
		'Description'															, ; //X3_TITENG
		'Descr.Cartao do Cliente'												, ; //X3_DESCRIC
		'Descr. Tarjeta cliente'												, ; //X3_DESCSPA
		'Customer Card Description'												, ; //X3_DESCENG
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
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		'001'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3J'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'G3J_TIPO'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Classific.'															, ; //X3_TITULO
		'Clasific.'																, ; //X3_TITSPA
		'Classif'																, ; //X3_TITENG
		'Class.Cartao do Cliente'												, ; //X3_DESCRIC
		'Clas.Tarjeta de cliente'												, ; //X3_DESCSPA
		'Customer Card Classif'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		"ExistCpo('G8Q',FWFldGet('G3J_TIPO'))"									, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'G8Q'																	, ; //X3_F3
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
		'INCLUI'																, ; //X3_WHEN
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
		'001'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3J'																	, ; //X3_ARQUIVO
		'08'																	, ; //X3_ORDEM
		'G3J_NCARD'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		32																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Num.Cartao'															, ; //X3_TITULO
		'Nº Tarj.'																, ; //X3_TITSPA
		'Card Numb'																, ; //X3_TITENG
		'Numero Cartao do Cliente'												, ; //X3_DESCRIC
		'Numero tarjeta cliente'												, ; //X3_DESCSPA
		'Customer Card Number'													, ; //X3_DESCENG
		'@R 9999.9999.9999.9999'												, ; //X3_PICTURE
		'Len(Alltrim(FWFLDGET("G3J_NCARD"))) >= 4'								, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(151) + Chr(128)														, ; //X3_RESERV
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
		'Inclui'																, ; //X3_WHEN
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
		'001'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3J'																	, ; //X3_ARQUIVO
		'09'																	, ; //X3_ORDEM
		'G3J_NRESU'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		19																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'N.Res.Cartão'															, ; //X3_TITULO
		'Nº Res.Tarj.'															, ; //X3_TITSPA
		'Card Summ No'															, ; //X3_TITENG
		'Numero resumido do Cartao'												, ; //X3_DESCRIC
		'Numero resumido tarjeta'												, ; //X3_DESCSPA
		'Card Summary Number'													, ; //X3_DESCENG
		'@R ****.****.****.9999'																		, ; //X3_PICTURE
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
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		'Inclui'																, ; //X3_WHEN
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
		'001'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3J'																	, ; //X3_ARQUIVO
		'10'																	, ; //X3_ORDEM
		'G3J_CODSEG'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cod.Segur.'															, ; //X3_TITULO
		'Cod.Segur.'															, ; //X3_TITSPA
		'Insur Code'															, ; //X3_TITENG
		'Cod. seguranca Cartao'													, ; //X3_DESCRIC
		'Cod. Segur. Tarjeta'													, ; //X3_DESCSPA
		'Card Security Code'													, ; //X3_DESCENG
		'@*'																	, ; //X3_PICTURE
		"IF(LEN(ALLTRIM(FWFLDGET('G3J_CODSEG')))>4, .F.,.T.)"					, ; //X3_VALID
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
		'Inclui'																, ; //X3_WHEN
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
		'001'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3J'																	, ; //X3_ARQUIVO
		'11'																	, ; //X3_ORDEM
		'G3J_MVALID'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Mes Validade'															, ; //X3_TITULO
		'Mes Validez'															, ; //X3_TITSPA
		'Validity Mth'															, ; //X3_TITENG
		'Mes validade Cartao'													, ; //X3_DESCRIC
		'Mes validez tarjeta'													, ; //X3_DESCSPA
		'Card Validity Month'													, ; //X3_DESCENG
		'99'																	, ; //X3_PICTURE
		'Vazio() .Or. ((Val(FWFldGet("G3J_MVALID"))>=1 .And. Val(FWFldGet("G3J_MVALID"))<=12) .and. TA008VLDDT())', ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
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
		'001'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3J'																	, ; //X3_ARQUIVO
		'12'																	, ; //X3_ORDEM
		'G3J_AVALID'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		4																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Ano Validade'															, ; //X3_TITULO
		'Ano validez'															, ; //X3_TITSPA
		'Validity Yr'															, ; //X3_TITENG
		'Ano validade Cartao'													, ; //X3_DESCRIC
		'Ano validez tarjeta'													, ; //X3_DESCSPA
		'Card Validity Year'													, ; //X3_DESCENG
		'9999'																	, ; //X3_PICTURE
		'TA008VLDDT(FwFldGet("G3J_AVALID"))'									, ; //X3_VALID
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
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		'001'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3J'																	, ; //X3_ARQUIVO
		'13'																	, ; //X3_ORDEM
		'G3J_TITULA'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		60																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Titular'																, ; //X3_TITULO
		'Titular'																, ; //X3_TITSPA
		'Holder'																, ; //X3_TITENG
		'Nome titular Cartao'													, ; //X3_DESCRIC
		'Nombre titular tarjeta'												, ; //X3_DESCSPA
		'Card Holder Name'														, ; //X3_DESCENG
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
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		'001'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3J'																	, ; //X3_ARQUIVO
		'14'																	, ; //X3_ORDEM
		'G3J_CODBAN'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cod.Band.'																, ; //X3_TITULO
		'Cod.Marca'																, ; //X3_TITSPA
		'Flag Code'																, ; //X3_TITENG
		'Codigo bandeira Cartao'												, ; //X3_DESCRIC
		'Codigo marca tarjeta'													, ; //X3_DESCSPA
		'Card Flag Code'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistCpo("SX5","L9"+FWFldGet("G3J_CODBAN"))'							, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'L9'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(151) + Chr(128)														, ; //X3_RESERV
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
		'INCLUI'																, ; //X3_WHEN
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
		'001'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3J'																	, ; //X3_ARQUIVO
		'15'																	, ; //X3_ORDEM
		'G3J_BAND'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		20																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Bandeira'																, ; //X3_TITULO
		'Marca'																	, ; //X3_TITSPA
		'Flag'																	, ; //X3_TITENG
		'Nome bandeira Cartao'													, ; //X3_DESCRIC
		'Nombre marca tarjeta'													, ; //X3_DESCSPA
		'Card Flag Name'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		"IIF(!INCLUI,POSICIONE('SX5', 1, XFILIAL('SX5')+'L9'+G3J->G3J_CODBAN, 'X5_DESCRI'),'')", ; //X3_RELACAO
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
		"POSICIONE('SX5', 1, XFILIAL('SX5')+'L9'+G3J->G3J_CODBAN, 'X5_DESCRI')"	, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		'001'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3J'																	, ; //X3_ARQUIVO
		'16'																	, ; //X3_ORDEM
		'G3J_DFECHA'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Dia Fecha'																, ; //X3_TITULO
		'Dia Cierre'															, ; //X3_TITSPA
		'Close Day'																, ; //X3_TITENG
		'Dia fechamento Cartao'													, ; //X3_DESCRIC
		'Dia cierre de tarjeta'													, ; //X3_DESCSPA
		'Card Closing Day'														, ; //X3_DESCENG
		'99'																	, ; //X3_PICTURE
		'FWFldGet("G3J_DFECHA")>=0.and.FWFldGet("G3J_DFECHA")<=31'				, ; //X3_VALID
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
		'001'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3J'																	, ; //X3_ARQUIVO
		'17'																	, ; //X3_ORDEM
		'G3J_DVENC'																, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Dia Vencto'															, ; //X3_TITULO
		'Dia Vencto'															, ; //X3_TITSPA
		'Exp Day'																, ; //X3_TITENG
		'Dia vencimento Cartao'													, ; //X3_DESCRIC
		'Dia vencimiento tarjeta'												, ; //X3_DESCSPA
		'Card Expiration Date'													, ; //X3_DESCENG
		'99'																	, ; //X3_PICTURE
		'FWFldGet("G3J_DVENC")>=0.and.FWFldGet("G3J_DVENC")<=31'				, ; //X3_VALID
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
		'001'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3J'																	, ; //X3_ARQUIVO
		'18'																	, ; //X3_ORDEM
		'G3J_DIADE'																, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Dia De'																, ; //X3_TITULO
		'De dia'																, ; //X3_TITSPA
		'Day From'																, ; //X3_TITENG
		'Dia inicial de utilizacao'												, ; //X3_DESCRIC
		'Dia inicial de utilizacio'												, ; //X3_DESCSPA
		'Start day of use'														, ; //X3_DESCENG
		'99'																	, ; //X3_PICTURE
		"FWFldGet('G3J_DIADE') >=0 .And.FWFldGet('G3J_DIADE') <= 31"			, ; //X3_VALID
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
		'001'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3J'																	, ; //X3_ARQUIVO
		'19'																	, ; //X3_ORDEM
		'G3J_DIAATE'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Dia Ate'																, ; //X3_TITULO
		'A dia'																	, ; //X3_TITSPA
		'Day to'																, ; //X3_TITENG
		'Dia final de utilizacao'												, ; //X3_DESCRIC
		'Dia final de utilizacion'												, ; //X3_DESCSPA
		'Use End Date'															, ; //X3_DESCENG
		'99'																	, ; //X3_PICTURE
		"FWFldGet('G3J_DIAATE') >= 0 .And.FWFldGet('G3J_DIAATE') <= 31"			, ; //X3_VALID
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
		'001'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3J'																	, ; //X3_ARQUIVO
		'20'																	, ; //X3_ORDEM
		'G3J_CODFOR'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cod.Fornec.'															, ; //X3_TITULO
		'Cod.Prov.'																, ; //X3_TITSPA
		'Suppl Code'															, ; //X3_TITENG
		'Codigo do Fornecedor'													, ; //X3_DESCRIC
		'Codigo del proveedor'													, ; //X3_DESCSPA
		'Supplier Code'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Vazio() .Or. ExistCpo("SA2",FWFldGet("G3J_CODFOR"))'					, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'SA2A'																	, ; //X3_F3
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
		'001'																	, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		'001'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3J'																	, ; //X3_ARQUIVO
		'21'																	, ; //X3_ORDEM
		'G3J_LJFOR'																, ; //X3_CAMPO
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
		'Vazio() .Or. ExistCpo("SA2",FWFldGet("G3J_CODFOR")+FWFldGet("G3J_LJFOR"))'	, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'SA22'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(150) + Chr(128)														, ; //X3_RESERV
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
		'001'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3J'																	, ; //X3_ARQUIVO
		'22'																	, ; //X3_ORDEM
		'G3J_FORNEC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Fornecedor'															, ; //X3_TITULO
		'Proveedor'																, ; //X3_TITSPA
		'Supplier'																, ; //X3_TITENG
		'Razao Social do Fornecedo'												, ; //X3_DESCRIC
		'Razon social proveedor'												, ; //X3_DESCSPA
		'Supplier Company Name'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		"IIF(!INCLUI,POSICIONE('SA2', 1, XFILIAL('SA2')+G3J->G3J_CODFOR+G3J->G3J_LJFOR, 'A2_NOME'),'')", ; //X3_RELACAO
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
		"POSICIONE('SA2', 1, XFILIAL('SA2')+G3J->G3J_CODFOR+G3J->G3J_LJFOR, 'A2_NOME')", ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		'001'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3J'																	, ; //X3_ARQUIVO
		'23'																	, ; //X3_ORDEM
		'G3J_CODGRP'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		4																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cod.Grupo'																, ; //X3_TITULO
		'Cod.Grupo'																, ; //X3_TITSPA
		'Group Code'															, ; //X3_TITENG
		'Codigo Grupo Produto'													, ; //X3_DESCRIC
		'Codigo grupo producto'													, ; //X3_DESCSPA
		'Product Group Code'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		"ExistCpo('SBM',FWFLDGET('G3J_CODGRP'))"								, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'SBM'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(150) + Chr(128)														, ; //X3_RESERV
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
		'001'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3J'																	, ; //X3_ARQUIVO
		'24'																	, ; //X3_ORDEM
		'G3J_NOMGRP'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		30																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Grp.Produto'															, ; //X3_TITULO
		'Grup.Prod.'															, ; //X3_TITSPA
		'Prod Grp'																, ; //X3_TITENG
		'Nome Grupo Produto'													, ; //X3_DESCRIC
		'Nomb Grupo Producto'													, ; //X3_DESCSPA
		'Product Group Name'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'POSICIONE("SBM",1,XFILIAL("SBM")+FWFLDGET("G3J_CODGRP"),"BM_DESC")'	, ; //X3_RELACAO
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
		"POSICIONE('SBM',1, XFILIAL('SBM')+G3J->G3J_CODGRP, 'BM_DESC')"			, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		'001'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3J'																	, ; //X3_ARQUIVO
		'25'																	, ; //X3_ORDEM
		'G3J_CORP'																, ; //X3_CAMPO
		'L'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Corporativo'															, ; //X3_TITULO
		'Corporativo'															, ; //X3_TITSPA
		'Coorporative'															, ; //X3_TITENG
		'Segmento Corporativo'													, ; //X3_DESCRIC
		'Segmento corporativo'													, ; //X3_DESCSPA
		'Coorporative Segment'													, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'.F.'																	, ; //X3_RELACAO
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
		'002'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3J'																	, ; //X3_ARQUIVO
		'26'																	, ; //X3_ORDEM
		'G3J_EVENTO'															, ; //X3_CAMPO
		'L'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Eventos'																, ; //X3_TITULO
		'Eventos'																, ; //X3_TITSPA
		'Event'																	, ; //X3_TITENG
		'Segmento Eventos'														, ; //X3_DESCRIC
		'Segmento eventos'														, ; //X3_DESCSPA
		'Events Segment'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'.F.'																	, ; //X3_RELACAO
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
		'002'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3J'																	, ; //X3_ARQUIVO
		'27'																	, ; //X3_ORDEM
		'G3J_LAZER'																, ; //X3_CAMPO
		'L'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Lazer'																	, ; //X3_TITULO
		'Ocio'																	, ; //X3_TITSPA
		'Leisure'																, ; //X3_TITENG
		'Segmento Lazer'														, ; //X3_DESCRIC
		'Segmento ocio'															, ; //X3_DESCSPA
		'Leisure Segment'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'.F.'																	, ; //X3_RELACAO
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
		'002'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3J'																	, ; //X3_ARQUIVO
		'28'																	, ; //X3_ORDEM
		'G3J_STATUS'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Status'																, ; //X3_TITULO
		'Estatus'																, ; //X3_TITSPA
		'Status'																, ; //X3_TITENG
		'Status do cartao'														, ; //X3_DESCRIC
		'Estatus de tarjeta'													, ; //X3_DESCSPA
		'Card Status'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		"Pertence('123')"														, ; //X3_VALID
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
		'1=Ativo; 2=Bloqueado; 3=Vencido'										, ; //X3_CBOX
		'1=Activo; 2=Bloqueado; 3=Vencido'										, ; //X3_CBOXSPA
		'1=Active; 2=Blocked; 3=Due'											, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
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
		'001'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3J'																	, ; //X3_ARQUIVO
		'29'																	, ; //X3_ORDEM
		'G3J_DESCTP'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Desc Classi'															, ; //X3_TITULO
		'Desc Clasif'															, ; //X3_TITSPA
		'Classif Desc'															, ; //X3_TITENG
		'Desc. Class. de Cartão'												, ; //X3_DESCRIC
		'Desc. Clas. de tarjeta'												, ; //X3_DESCSPA
		'Card Classif. Desc.'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		"IIF(!INCLUI,Posicione('G8Q', 1, xFilial('G8Q')+G3J->G3J_TIPO, 'G8Q_DESCR'),'')", ; //X3_RELACAO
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
		"Posicione('G8Q', 1, xFilial('G8Q')+G3J->G3J_TIPO, 'G8Q_DESCR')"		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		'001'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3J'																	, ; //X3_ARQUIVO
		'30'																	, ; //X3_ORDEM
		'G3J_MSBLQL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Bloqueado?'															, ; //X3_TITULO
		'¿Bloqueado?'															, ; //X3_TITSPA
		'Blocked?'																, ; //X3_TITENG
		'Registro bloqueado?'													, ; //X3_DESCRIC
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
		'001'																	, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	//G3L - Agente X Unidade
	aAdd( aSX3, { ;
		'G3L'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G3L_FILIAL'															, ; //X3_CAMPO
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
		'G3L'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G3L_CODAGE'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód. Agente'															, ; //X3_TITULO
		'Cod. Agente'															, ; //X3_TITSPA
		'Agent Cd'																, ; //X3_TITENG
		'Código do Agente'														, ; //X3_DESCRIC
		'Codigo del agente'														, ; //X3_DESCSPA
		'Agent Code'															, ; //X3_DESCENG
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3L'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G3L_SEGMEN'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Segmento'																, ; //X3_TITULO
		'Segmento'																, ; //X3_TITSPA
		'Segment'																, ; //X3_TITENG
		'Tipo de Segmento'														, ; //X3_DESCRIC
		'Tipo de segmento'														, ; //X3_DESCSPA
		'Segment Type'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Pertence("123")'														, ; //X3_VALID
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
		'1= Corporativo;2= Evento;3= Lazer'										, ; //X3_CBOX
		'1= Corporativo;2= Evento;3= Ocio'										, ; //X3_CBOXSPA
		'1= Corporative;2= Event;3= Leisure'									, ; //X3_CBOXENG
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
		'G3L'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G3L_UNIDAD'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód. Unidade'															, ; //X3_TITULO
		'Cod. Unidad'															, ; //X3_TITSPA
		'Unit Code'																, ; //X3_TITENG
		'Código da Unidade'														, ; //X3_DESCRIC
		'Codigo de la unidad'													, ; //X3_DESCSPA
		'Unit Code'																, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Vazio() .OR. ExistCpo("ADK",FWFldGet("G3L_UNIDAD"))'					, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'ADK'																	, ; //X3_F3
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3L'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'G3L_NOMUNI'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Unidade'																, ; //X3_TITULO
		'Unidad'																, ; //X3_TITSPA
		'Unit'																	, ; //X3_TITENG
		'Nome da Unidade'														, ; //X3_DESCRIC
		'Nombre de la unidad'													, ; //X3_DESCSPA
		'Unit Name'																, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IIF(!INCLUI,Posicione("ADK",1,xFilial("ADK")+G3L->G3L_UNIDAD, "ADK_NOME"),"")', ; //X3_RELACAO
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
		'G3L'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'G3L_PADRAO'															, ; //X3_CAMPO
		'L'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Padrao?'																, ; //X3_TITULO
		'¿Estándar?'															, ; //X3_TITSPA
		'Default?'																, ; //X3_TITENG
		'Padrão?'																, ; //X3_DESCRIC
		'¿Estándar?'															, ; //X3_DESCSPA
		'Default'																, ; //X3_DESCENG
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
	
	//G3N - Formas de Pagamentos
	aAdd( aSX3, { ;
		'G3N'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G3N_FILIAL'															, ; //X3_CAMPO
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
		'G3N'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G3N_CODIGO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Código'																, ; //X3_TITULO
		'Código'																, ; //X3_TITSPA
		'Code'																	, ; //X3_TITENG
		'Código Forma de Pagamento'												, ; //X3_DESCRIC
		'Código forma de pago'													, ; //X3_DESCSPA
		'Payment Term Code'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistChav("G3N",M-> G3N_CODIGO)'										, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'GETSXENUM("G3N","G3N_CODIGO")'											, ; //X3_RELACAO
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3N'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G3N_DESCR'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Descrição'																, ; //X3_TITULO
		'Descripción'															, ; //X3_TITSPA
		'Description'															, ; //X3_TITENG
		'Descrição Forma Pagamento'												, ; //X3_DESCRIC
		'Descripción forma pago'												, ; //X3_DESCSPA
		'Payment Term Description'												, ; //X3_DESCENG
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3N'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G3N_MSBLQL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Bloqueado?'															, ; //X3_TITULO
		'¿Bloqueado?'															, ; //X3_TITSPA
		'Blocked?'																, ; //X3_TITENG
		'Registro bloqueado'													, ; //X3_DESCRIC
		'Registro bloqueado'													, ; //X3_DESCSPA
		'Blocked Record'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		'Pertence("12")'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'"2"'																	, ; //X3_RELACAO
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3N'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'G3N_CORP'																, ; //X3_CAMPO
		'L'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Corporativo'															, ; //X3_TITULO
		'Corporativo'															, ; //X3_TITSPA
		'Corporative'															, ; //X3_TITENG
		'FOP p/ RV Corporativo'													, ; //X3_DESCRIC
		'FOP p/ RV Corporativo'													, ; //X3_DESCSPA
		'FOP for Corporative RV'												, ; //X3_DESCENG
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
		'G3N'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'G3N_EVENTO'															, ; //X3_CAMPO
		'L'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Evento'																, ; //X3_TITULO
		'Evento'																, ; //X3_TITSPA
		'Event'																	, ; //X3_TITENG
		'FOP p/ RV Evento'														, ; //X3_DESCRIC
		'FOP p/ RV Evento'														, ; //X3_DESCSPA
		'FOP for Event RV'														, ; //X3_DESCENG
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
		'G3N'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'G3N_LAZER'																, ; //X3_CAMPO
		'L'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Lazer'																	, ; //X3_TITULO
		'Diversión'																, ; //X3_TITSPA
		'Leisure'																, ; //X3_TITENG
		'FOP p/ RV Lazer'														, ; //X3_DESCRIC
		'FOP p/ RV Diversión'													, ; //X3_DESCSPA
		'FOP for Leisure RV'													, ; //X3_DESCENG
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
	
	//G3O - Itens de Formas de Pagamento
	aAdd( aSX3, { ;
		'G3O'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G3O_FILIAL'															, ; //X3_CAMPO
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
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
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
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3O'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G3O_CODIGO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód. FOP'																, ; //X3_TITULO
		'Cód. FOP'																, ; //X3_TITSPA
		'FOP Code'																, ; //X3_TITENG
		'Código da FOP'															, ; //X3_DESCRIC
		'Código de la FOP'														, ; //X3_DESCSPA
		'FOP Code'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G3O'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G3O_ITEM'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Item'																	, ; //X3_TITULO
		'Ítem'																	, ; //X3_TITSPA
		'Item'																	, ; //X3_TITENG
		'Item da FOP'															, ; //X3_DESCRIC
		'Ítem de la FOP'														, ; //X3_DESCSPA
		'FOP Item'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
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
		'G3O'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G3O_TIPO'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo FOP'																, ; //X3_TITULO
		'Tipo FOP'																, ; //X3_TITSPA
		'FOP Type'																, ; //X3_TITENG
		'Tipo Forma de Pagamento'												, ; //X3_DESCRIC
		'Tipo forma de pago'													, ; //X3_DESCSPA
		'Payment Term Type'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		'Vazio() .Or. Pertence("1234")'											, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																	, ; //X3_RELACAO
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
		'1=Intermediacao;2=Direto Agencia;3=Pag. Direto;4=Cartao Cliente'		, ; //X3_CBOX
		'1=Intermediación;2=Directo Agencia;3=Pag. Directo;4=Tarjeta Cliente'		, ; //X3_CBOXSPA
		'1=Intermediation;2=Agency Direct;3=Direct Payment;4=Customer Card'		, ; //X3_CBOXENG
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
		'G3O'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'G3O_PERC'																, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		5																		, ; //X3_TAMANHO
		1																		, ; //X3_DECIMAL
		'%'																		, ; //X3_TITULO
		'%'																		, ; //X3_TITSPA
		'%'																		, ; //X3_TITENG
		'Percentual da FOP'														, ; //X3_DESCRIC
		'Porcentaje de la FOP'													, ; //X3_DESCSPA
		'FOP Percentage'														, ; //X3_DESCENG
		'@E 999.9'																, ; //X3_PICTURE
		'Positivo()'															, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(159) + Chr(128)														, ; //X3_RESERV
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
		'G3O'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'G3O_ORICP'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Orig. Pag.'															, ; //X3_TITULO
		'Orig. Pagp'															, ; //X3_TITSPA
		'Pay Source'															, ; //X3_TITENG
		'Origem Cond. Pgto'														, ; //X3_DESCRIC
		'Origen Cond. Pago'														, ; //X3_DESCSPA
		'Payment Term Source'													, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		"Vazio() .Or. Pertence('1234')"											, ; //X3_VALID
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
		'1=Fornecedor;2=Fixa;3=Venda;4=Cartao Proprio'							, ; //X3_CBOX
		'1=Proveedor;2=Fija;3=Venta;4=Tarjeta Propia'							, ; //X3_CBOXSPA
		'1=Supplier;2=Fixed;3=Sale;4=Own Card'									, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		'FwFldGet("G3O_TIPO") == "1"'											, ; //X3_WHEN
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
		'G3O'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'G3O_CONDCP'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		3																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cond. Pag.'															, ; //X3_TITULO
		'Cond. Pago'															, ; //X3_TITSPA
		'Pay Term'																, ; //X3_TITENG
		'Condição de Pagamento'													, ; //X3_DESCRIC
		'Condición de pago'														, ; //X3_DESCSPA
		'Payment Term'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		"Vazio() .Or. ExistCpo('SE4',M->G3O_CONDCP)"							, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'SE4'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(150) + Chr(128)														, ; //X3_RESERV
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
		'FwFldGet("G3O_ORICP") == "2"'											, ; //X3_WHEN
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
		'G3O'																	, ; //X3_ARQUIVO
		'08'																	, ; //X3_ORDEM
		'G3O_NATCP'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Nat. Pag.'																, ; //X3_TITULO
		'Nat. Pago'																, ; //X3_TITSPA
		'Pay Nature'															, ; //X3_TITENG
		'Natureza de Pagamento'													, ; //X3_DESCRIC
		'Naturaleza de pago'													, ; //X3_DESCSPA
		'Payment Nature'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		"Vazio().Or.(ExistCpo('SED',M->G3O_NATCP).And.TA011VLDNT())"			, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'SEDD'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(150) + Chr(128)														, ; //X3_RESERV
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
		'FwFldGet("G3O_ORICP") == "2"'											, ; //X3_WHEN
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
		'G3O'																	, ; //X3_ARQUIVO
		'09'																	, ; //X3_ORDEM
		'G3O_ORICR'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Orig. Rec.'															, ; //X3_TITULO
		'Orig. Cobro'															, ; //X3_TITSPA
		'Rec Source'															, ; //X3_TITENG
		'Origem Cond. Recb.'													, ; //X3_DESCRIC
		'Origen condición cobro'												, ; //X3_DESCSPA
		'Receipt Term Source'													, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		'Vazio() .Or. Pertence("1234")'											, ; //X3_VALID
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
		'1=Cliente;2=Fixa;3=Venda;4=POS'										, ; //X3_CBOX
		'1=Cliente;2=Fija;3=Venta;4=POS'										, ; //X3_CBOXSPA
		'1=Customer;2=Fixed;3=Sale;4=POS'										, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		'FwFldGet("G3O_TIPO") $ "12"'											, ; //X3_WHEN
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
		'G3O'																	, ; //X3_ARQUIVO
		'10'																	, ; //X3_ORDEM
		'G3O_CONDCR'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		3																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cond. Rec.'															, ; //X3_TITULO
		'Cond. Cobro'															, ; //X3_TITSPA
		'Receipt Term'															, ; //X3_TITENG
		'Condição de Recebimento'												, ; //X3_DESCRIC
		'Condicion de cobro'													, ; //X3_DESCSPA
		'Receipt Term'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		"Vazio() .Or. ExistCpo('SE4',M->G3O_CONDCR)"							, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'SE4'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(150) + Chr(128)														, ; //X3_RESERV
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
		'FwFldGet("G3O_ORICR") == "2"'											, ; //X3_WHEN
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
		'G3O'																	, ; //X3_ARQUIVO
		'11'																	, ; //X3_ORDEM
		'G3O_NATCR'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Nat. Rec.'																, ; //X3_TITULO
		'Nat. Cobro'															, ; //X3_TITSPA
		'Rec Nature'															, ; //X3_TITENG
		'Natureza de Recebimento'												, ; //X3_DESCRIC
		'Naturaleza de cobro'													, ; //X3_DESCSPA
		'Receipt Nature'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		"Vazio().Or.(ExistCpo('SED',M->G3O_NATCR).And.TA011VLDNT())"			, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'SEDR'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(150) + Chr(128)														, ; //X3_RESERV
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
		'FwFldGet("G3O_ORICR") == "2"'											, ; //X3_WHEN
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
		'G3O'																	, ; //X3_ARQUIVO
		'12'																	, ; //X3_ORDEM
		'G3O_MSBLQL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Bloqueado'																, ; //X3_TITULO
		'Bloqueado'																, ; //X3_TITSPA
		'Blocked'																, ; //X3_TITENG
		'Registro Bloqueado?'													, ; //X3_DESCRIC
		'¿Registro bloqueado?'													, ; //X3_DESCSPA
		'Blocked Register'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		"Pertence('12')"														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		"'2'"																	, ; //X3_RELACAO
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
		'G3O'																	, ; //X3_ARQUIVO
		'13'																	, ; //X3_ORDEM
		'G3O_DSCCP'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		15																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Desc. Condiç'															, ; //X3_TITULO
		'Desc. Condic'															, ; //X3_TITSPA
		'Term Descr'															, ; //X3_TITENG
		'Desc. Condição'														, ; //X3_DESCRIC
		'Desc. Condición'														, ; //X3_DESCSPA
		'Term Description'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IIF(!INCLUI,Posicione("SE4",1,xFilial("SE4")+G3O->G3O_CONDCP, "E4_DESCRI"),"")', ; //X3_RELACAO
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
		'G3O'																	, ; //X3_ARQUIVO
		'14'																	, ; //X3_ORDEM
		'G3O_DSCNP'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		30																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Desc. Nature'															, ; //X3_TITULO
		'Desc. Modali'															, ; //X3_TITSPA
		'Nature Descr'															, ; //X3_TITENG
		'Descrição da Natureza'													, ; //X3_DESCRIC
		'Descripción de modalidad'												, ; //X3_DESCSPA
		'Nature Description'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IIF(!INCLUI,Posicione("SED",1,xFilial("SED")+G3O->G3O_NATCP, "ED_DESCRIC"),"")', ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(214) + Chr(192)														, ; //X3_RESERV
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
	
	aAdd( aSX3, { ;
		'G3O'																	, ; //X3_ARQUIVO
		'15'																	, ; //X3_ORDEM
		'G3O_DSCCR'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		15																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Desc. Condiç'															, ; //X3_TITULO
		'Desc. Condic'															, ; //X3_TITSPA
		'Term Descr'															, ; //X3_TITENG
		'Desc. Condição'														, ; //X3_DESCRIC
		'Desc. Condición'														, ; //X3_DESCSPA
		'Term Description'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IIF(!INCLUI,Posicione("SE4",1,xFilial("SE4")+G3O->G3O_CONDCR, "E4_DESCRI"),"")', ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(214) + Chr(192)														, ; //X3_RESERV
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
	
	aAdd( aSX3, { ;
		'G3O'																	, ; //X3_ARQUIVO
		'16'																	, ; //X3_ORDEM
		'G3O_DSCNR'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		30																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Desc. Nat.'															, ; //X3_TITULO
		'Desc. Mod.'															, ; //X3_TITSPA
		'Nature Descr'															, ; //X3_TITENG
		'Descrição da Natureza'													, ; //X3_DESCRIC
		'Descripción Modalidad'													, ; //X3_DESCSPA
		'Nature Description'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IIF(!INCLUI,Posicione("SED",1,xFilial("SED")+G3O->G3O_NATCR, "ED_DESCRIC"),"")', ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(214) + Chr(192)														, ; //X3_RESERV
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
	
	//G4F - Tipos de Vistos
	aAdd( aSX3, { ;
		'G4F'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G4F_FILIAL'															, ; //X3_CAMPO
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
		'G4F'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G4F_CODIGO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Código'																, ; //X3_TITULO
		'Código'																, ; //X3_TITSPA
		'Code'																	, ; //X3_TITENG
		'Código do Tipo de Visto'												, ; //X3_DESCRIC
		'Código del tipo de visa'												, ; //X3_DESCSPA
		'Visa Type Code'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistChav("G4F",M-> G4F_CODIGO)'										, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'GETSXENUM("G4F","G4F_CODIGO")'											, ; //X3_RELACAO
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G4F'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G4F_DESCR'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Descrição'																, ; //X3_TITULO
		'Descripción'															, ; //X3_TITSPA
		'Description'															, ; //X3_TITENG
		'Descrição Tipo de Visto'												, ; //X3_DESCRIC
		'Descripción tipo de visa'												, ; //X3_DESCSPA
		'Visa Type Description'													, ; //X3_DESCENG
		'@!'																		, ; //X3_PICTURE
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	//G4G - Planos de Seguro
	aAdd( aSX3, { ;
		'G4G'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G4G_FILIAL'															, ; //X3_CAMPO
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
		'G4G'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G4G_FORNEC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cod. Forn.'															, ; //X3_TITULO
		'Cod. Proveed'															, ; //X3_TITSPA
		'Supp Code'																, ; //X3_TITENG
		'Código do Fornecedor'													, ; //X3_DESCRIC
		'Código del proveedor'													, ; //X3_DESCSPA
		'Supplier Code'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		"Vazio() .or. ExistCpo('SA2',M->G4G_FORNECE)"							, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		"TURXCPFOR('G4G', 'G4G_FORNEC')"										, ; //X3_RELACAO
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
		'INCLUI'																, ; //X3_WHEN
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
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G4G'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G4G_LOJA'																, ; //X3_CAMPO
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
		"Vazio() .Or. ExistCpo('SA2',M->G4G_FORNECE+M->G4G_LOJA)"				, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		"TURXCPFOR('G4G', 'G4G_LOJA')"											, ; //X3_RELACAO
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
		'INCLUI'																, ; //X3_WHEN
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
		'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G4G'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G4G_NOMFOR'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Fornecedor'															, ; //X3_TITULO
		'Proveedor'																, ; //X3_TITSPA
		'Supplier'																, ; //X3_TITENG
		'Nome do Fornecedor'													, ; //X3_DESCRIC
		'Nombre del proveedor'													, ; //X3_DESCSPA
		'Supplier Name'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IF(!INCLUI,POSICIONE("SA2",1,XFILIAL("SA2")+G4G->G4G_FORNECE+G4G->G4G_LOJA,"A2_NOME"),"")', ; //X3_RELACAO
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
		'POSICIONE("SA2",1,XFILIAL("SA2")+G4G->G4G_FORNECE+G4G->G4G_LOJA,"A2_NOME")', ; //X3_INIBRW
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
		'G4G'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'G4G_CODIGO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Código'																, ; //X3_TITULO
		'Código'																, ; //X3_TITSPA
		'Code'																	, ; //X3_TITENG
		'Código do Plano de Seguro'												, ; //X3_DESCRIC
		'Código del plan de seguro'												, ; //X3_DESCSPA
		'Insurance Plan Code'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'GETSXENUM("G4G","G4G_CODIGO")'											, ; //X3_RELACAO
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G4G'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'G4G_NOME'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Nome'																	, ; //X3_TITULO
		'Nombre'																, ; //X3_TITSPA
		'Name'																	, ; //X3_TITENG
		'Nome do Plano de Seguro'												, ; //X3_DESCRIC
		'Nombre plan del seguro'												, ; //X3_DESCSPA
		'Insurance Plan Name'													, ; //X3_DESCENG
		'@!'																		, ; //X3_PICTURE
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G4G'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'G4G_DESCR'																, ; //X3_CAMPO
		'M'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Descrição'																, ; //X3_TITULO
		'Descripción'															, ; //X3_TITSPA
		'Description'															, ; //X3_TITENG
		'Descrição Plano de Seguro'												, ; //X3_DESCRIC
		'Descripción plan seguro'												, ; //X3_DESCSPA
		'Insurance Plan Descriptio'												, ; //X3_DESCENG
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
	
	//G4H - Navios
	aAdd( aSX3, { ;
		'G4H'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G4H_FILIAL'															, ; //X3_CAMPO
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
		'G4H'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G4H_FORNEC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cod. Forn.'															, ; //X3_TITULO
		'Cod. Proveed'															, ; //X3_TITSPA
		'Supp Code'																, ; //X3_TITENG
		'Código do Fornecedor'													, ; //X3_DESCRIC
		'Código del proveedor'													, ; //X3_DESCSPA
		'Supplier Code'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		"Vazio() .or. ExistCpo('SA2',M->G4H_FORNECE)"							, ; //X3_VALID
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
		'INCLUI'																, ; //X3_WHEN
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
		'G4H'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G4H_LOJA'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Loja'																	, ; //X3_TITULO
		'TIenda'																, ; //X3_TITSPA
		'Store'																	, ; //X3_TITENG
		'Loja do Fornecedor'													, ; //X3_DESCRIC
		'Tienda del proveedor'													, ; //X3_DESCSPA
		'Supplier Store'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		"Vazio() .Or. ExistCpo('SA2',M->G4H_FORNECE+M->G4H_LOJA)"				, ; //X3_VALID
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
		'INCLUI'																, ; //X3_WHEN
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
		'G4H'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G4H_NOMFOR'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Fornecedor'															, ; //X3_TITULO
		'Proveedor'																, ; //X3_TITSPA
		'Supplier'																, ; //X3_TITENG
		'Nome do Fornecedor'													, ; //X3_DESCRIC
		'Nombre del proveedor'													, ; //X3_DESCSPA
		'Supplier Name'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IF(!INCLUI,POSICIONE("SA2",1,XFILIAL("SA2")+G4H->G4H_FORNECE+G4H->G4H_LOJA,"A2_NOME"),"")', ; //X3_RELACAO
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
		'POSICIONE("SA2",1,XFILIAL("SA2")+G4H->G4H_FORNECE+G4H->G4H_LOJA,"A2_NOME")', ; //X3_INIBRW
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
		'G4H'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'G4H_CODIGO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Código'																, ; //X3_TITULO
		'Código'																, ; //X3_TITSPA
		'Code'																	, ; //X3_TITENG
		'Codigo do Navio'														, ; //X3_DESCRIC
		'Codigo del barco'														, ; //X3_DESCSPA
		'Ship Code'																, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistChav("G4H") .Or. Vazio()'											, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'GETSXENUM("G4H","G4H_CODIGO")'											, ; //X3_RELACAO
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G4H'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'G4H_NOME'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Nome'																	, ; //X3_TITULO
		'Nombre'																, ; //X3_TITSPA
		'Name'																	, ; //X3_TITENG
		'Nome do Navio'															, ; //X3_DESCRIC
		'Nombre del barco'														, ; //X3_DESCSPA
		'Ship Name'																, ; //X3_DESCENG
		'@!'																		, ; //X3_PICTURE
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G4H'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'G4H_DESCR'																, ; //X3_CAMPO
		'M'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Descrição'																, ; //X3_TITULO
		'Descripción'															, ; //X3_TITSPA
		'Description'															, ; //X3_TITENG
		'Descricao do Navio'													, ; //X3_DESCRIC
		'Descripción del barco'													, ; //X3_DESCSPA
		'Ship Description'														, ; //X3_DESCENG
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
	
	//G4I - Tipos de Cabines
	aAdd( aSX3, { ;
		'G4I'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G4I_FILIAL'															, ; //X3_CAMPO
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
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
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
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G4I'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G4I_CODIGO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Código'																, ; //X3_TITULO
		'Código'																, ; //X3_TITSPA
		'Code'																	, ; //X3_TITENG
		'Código do Tipo de Cabine'												, ; //X3_DESCRIC
		'Código del tipo de cabina'												, ; //X3_DESCSPA
		'Cabin Type Code'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistChav("G4I",M-> G4I_CODIGO)'										, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'GETSXENUM("G4I","G4I_CODIGO")'											, ; //X3_RELACAO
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G4I'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G4I_DESCR'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Descrição'																, ; //X3_TITULO
		'Descripción'															, ; //X3_TITSPA
		'Description'															, ; //X3_TITENG
		'Descrição Tipo de Cabine'												, ; //X3_DESCRIC
		'Descripcion tipo cabina'												, ; //X3_DESCSPA
		'Cabin Type Description'												, ; //X3_DESCENG
		'@!'																		, ; //X3_PICTURE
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	//G4J - Tipos de Apartamento
	aAdd( aSX3, { ;
		'G4J'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G4J_FILIAL'															, ; //X3_CAMPO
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
		'G4J'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G4J_CODIGO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Código'																, ; //X3_TITULO
		'Código'																, ; //X3_TITSPA
		'Code'																	, ; //X3_TITENG
		'Código Tipo Apartamento'												, ; //X3_DESCRIC
		'Código tipo departamento'												, ; //X3_DESCSPA
		'Apartment Type Code'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistChav("G4J",M-> G4J_CODIGO)'										, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'GETSXENUM("G4J","G4J_CODIGO")'											, ; //X3_RELACAO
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G4J'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G4J_DESCR'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Descrição'																, ; //X3_TITULO
		'Descripción'															, ; //X3_TITSPA
		'Description'															, ; //X3_TITENG
		'Descrição Tipo Apartament'												, ; //X3_DESCRIC
		'Descripción tipo departam'												, ; //X3_DESCSPA
		'Apartment Type Descr'													, ; //X3_DESCENG
		'@!'																		, ; //X3_PICTURE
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	//G4K - Sistemas de Origem
	aAdd( aSX3, { ;
		'G4K'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G4K_FILIAL'															, ; //X3_CAMPO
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
		'G4K'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G4K_CODIGO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Código'																, ; //X3_TITULO
		'Código'																, ; //X3_TITSPA
		'Code'																	, ; //X3_TITENG
		'Código do Tipo de Sistema'												, ; //X3_DESCRIC
		'Código de tipo de sistema'												, ; //X3_DESCSPA
		'System Type Code'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistChav("G4K",M-> G4K_CODIGO)'										, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'GETSXENUM("G4K","G4K_CODIGO")'											, ; //X3_RELACAO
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G4K'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G4K_DESCR'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Descrição'																, ; //X3_TITULO
		'Descripción'															, ; //X3_TITSPA
		'Description'															, ; //X3_TITENG
		'Descrição Tipo Sistema'												, ; //X3_DESCRIC
		'Descripción tipo sistema'												, ; //X3_DESCSPA
		'System Type Description'												, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	//G4L - Complemento de Clientes
	aAdd( aSX3, { ;
		'G4L'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G4L_FILIAL'															, ; //X3_CAMPO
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
		'G4L'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G4L_CODIGO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Código'																, ; //X3_TITULO
		'Código'																, ; //X3_TITSPA
		'Code'																	, ; //X3_TITENG
		'Código Complem Cliente'												, ; //X3_DESCRIC
		'Código Complem Cliente'												, ; //X3_DESCSPA
		'Cust Compl Code'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistChav("G4L",M->G4L_CODIGO) .Or. Vazio()'							, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)					, ; //X3_USADO
		"GETSXENUM('G4L','G4L_CODIGO')"											, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(151) + Chr(128)														, ; //X3_RESERV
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
		'G4L'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G4L_CLIENT'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód. Cliente'															, ; //X3_TITULO
		'Cód. Cliente'															, ; //X3_TITSPA
		'Cust Code'																, ; //X3_TITENG
		'Cód. Cliente'															, ; //X3_DESCRIC
		'Cód. Cliente'															, ; //X3_DESCSPA
		'Customer Code'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Vazio() .Or. ExistCpo("SA1",M->G4L_CLIENT)'							, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'SA1'																	, ; //X3_F3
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
		'INCLUI'																, ; //X3_WHEN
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
		'G4L'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G4L_LOJA'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Loja'																	, ; //X3_TITULO
		'Tienda'																, ; //X3_TITSPA
		'Store'																	, ; //X3_TITENG
		'Loja do Cliente'														, ; //X3_DESCRIC
		'Tienda de cliente'														, ; //X3_DESCSPA
		'Customer Store'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Vazio() .Or. ExistCpo("SA1",M->G4L_CLIENT+M->G4L_LOJA)'				, ; //X3_VALID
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
		'INCLUI'																, ; //X3_WHEN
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
		'G4L'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'G4L_NOME'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Nome Cliente'															, ; //X3_TITULO
		'Nomb Cliente'															, ; //X3_TITSPA
		'Customer Nam'															, ; //X3_TITENG
		'Nome do Cliente'														, ; //X3_DESCRIC
		'Nombre del cliente'													, ; //X3_DESCSPA
		'Customer Name'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IF(!INCLUI,POSICIONE("SA1",1,XFILIAL("SA1")+G4L->G4L_CLIENT+G4L->G4L_LOJA,"A1_NOME"),"")', ; //X3_RELACAO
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
		"POSICIONE('SA1', 1, XFILIAL('SA1')+G4L->G4L_CLIENT+G4L->G4L_LOJA,'A1_NOME')", ; //X3_INIBRW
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
		'G4L'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'G4L_CORP'																, ; //X3_CAMPO
		'L'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Corporativo'															, ; //X3_TITULO
		'Corporativo'															, ; //X3_TITSPA
		'Corporative'															, ; //X3_TITENG
		'Compl. Corporativo'													, ; //X3_DESCRIC
		'Compl. Corporativo'													, ; //X3_DESCSPA
		'Corporative Compl'														, ; //X3_DESCENG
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
		'G4L'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'G4L_EVENTO'															, ; //X3_CAMPO
		'L'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Evento'																, ; //X3_TITULO
		'Evento'																, ; //X3_TITSPA
		'Event'																	, ; //X3_TITENG
		'Compl. Eventos'														, ; //X3_DESCRIC
		'Compl. Eventos'														, ; //X3_DESCSPA
		'Events Compl'															, ; //X3_DESCENG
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
		'G4L'																	, ; //X3_ARQUIVO
		'08'																	, ; //X3_ORDEM
		'G4L_LAZER'																, ; //X3_CAMPO
		'L'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Lazer'																	, ; //X3_TITULO
		'Ocio'																	, ; //X3_TITSPA
		'Leisure'																, ; //X3_TITENG
		'Compl. Lazer'															, ; //X3_DESCRIC
		'Compl. Ocio'															, ; //X3_DESCSPA
		'Leisure Compl'															, ; //X3_DESCENG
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
		'G4L'																	, ; //X3_ARQUIVO
		'09'																	, ; //X3_ORDEM
		'G4L_COMPAR'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Compartilha'															, ; //X3_TITULO
		'Compartido'															, ; //X3_TITSPA
		'Share'																	, ; //X3_TITENG
		'Compartilhado entre Lojas'												, ; //X3_DESCRIC
		'Compartido entre tiendas'												, ; //X3_DESCSPA
		'Shared among Stores'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'"2"'																	, ; //X3_RELACAO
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
	
	//G4M - Inform s/ Turismo Compl Client
	aAdd( aSX3, { ;
		'G4M'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G4M_FILIAL'															, ; //X3_CAMPO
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
		'G4M'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G4M_CODIGO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Código'																, ; //X3_TITULO
		'Código'																, ; //X3_TITSPA
		'Code'																	, ; //X3_TITENG
		'Código Complem Cliente'												, ; //X3_DESCRIC
		'Código Complem Cliente'												, ; //X3_DESCSPA
		'Customer Complem Code'													, ; //X3_DESCENG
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
		'G4M'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G4M_TPMERC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tp. Merc.'																, ; //X3_TITULO
		'Tp. Merc.'																, ; //X3_TITSPA
		'Market Type'															, ; //X3_TITENG
		'Tipo de Mercado'														, ; //X3_DESCRIC
		'Tipo de mercado'														, ; //X3_DESCSPA
		'Market Type'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		'Pertence("123")'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		"'1'"																	, ; //X3_RELACAO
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
	
	aAdd( aSX3, { ;
		'G4M'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G4M_CODPRO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cod. Prom.'															, ; //X3_TITULO
		'Cod. Prom.'															, ; //X3_TITSPA
		'Prom Code'																, ; //X3_TITENG
		'Código Promotor'														, ; //X3_DESCRIC
		'Código Promotor'														, ; //X3_DESCSPA
		'Promoter Code'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistCpo("G3H",M->G4M_CODPRO + "2",3) .Or. Vazio()'					, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'G3HPRO'																, ; //X3_F3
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
		'G4M'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'G4M_NOMPRO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Nome Prom.'															, ; //X3_TITULO
		'Nombre Prom.'															, ; //X3_TITSPA
		'Prom Name'																, ; //X3_TITENG
		'Nome do Promotor'														, ; //X3_DESCRIC
		'Nombre del promotor'													, ; //X3_DESCSPA
		'Promoter Name'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IF(!INCLUI,POSICIONE("G3H",1,XFILIAL("G3H")+G4M->G4M_CODPRO,"G3H_NOMEAG"),"")', ; //X3_RELACAO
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
		'POSICIONE("G3H",1,XFILIAL("G3H")+G4M->G4M_CODPRO,"G3H_NOMEAG")'		, ; //X3_INIBRW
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
		'G4M'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'G4M_QTFUNC'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		5																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Quant. Func.'															, ; //X3_TITULO
		'Cantid. Empl'															, ; //X3_TITSPA
		'Empl Qty'																, ; //X3_TITENG
		'Quantidade de Funcionário'												, ; //X3_DESCRIC
		'Cantidad de empleados'													, ; //X3_DESCSPA
		'Employee Quantity'														, ; //X3_DESCENG
		'@E 99,999'																, ; //X3_PICTURE
		'Positivo()'															, ; //X3_VALID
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G4M'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'G4M_FATURA'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		12																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Fatur. Ano'															, ; //X3_TITULO
		'Factur.  Año'															, ; //X3_TITSPA
		'Year Invoic'															, ; //X3_TITENG
		'Faturamento Ano'														, ; //X3_DESCRIC
		'Facturación del año'													, ; //X3_DESCSPA
		'Year Invoicing'														, ; //X3_DESCENG
		'@E 999,999,999.99'														, ; //X3_PICTURE
		'Positivo()'															, ; //X3_VALID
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G4M'																	, ; //X3_ARQUIVO
		'08'																	, ; //X3_ORDEM
		'G4M_ANOFAT'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		4																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Ano Fatur.'															, ; //X3_TITULO
		'Año Factur.'															, ; //X3_TITSPA
		'Inv Year'																, ; //X3_TITENG
		'Ano Faturamento'														, ; //X3_DESCRIC
		'Año de facturación'													, ; //X3_DESCSPA
		'Invoicing Year'														, ; //X3_DESCENG
		'@E 9,999'																, ; //X3_PICTURE
		'Positivo()'															, ; //X3_VALID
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
		'G4M'																	, ; //X3_ARQUIVO
		'09'																	, ; //X3_ORDEM
		'G4M_CODPOS'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Post. Atend.'															, ; //X3_TITULO
		'Posta Médica'															, ; //X3_TITSPA
		'Serv Station'															, ; //X3_TITENG
		'Posto de Atendimento'													, ; //X3_DESCRIC
		'Puesto de atención'													, ; //X3_DESCSPA
		'Service Station'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		"TXVALPOSTO(FWFLDGET('G4M_FILPOS'),FWFLDGET('G4M_CODPOS'),'G4M') .OR. Vazio()", ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'G3MPST'																, ; //X3_F3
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G4M'																	, ; //X3_ARQUIVO
		'10'																	, ; //X3_ORDEM
		'G4M_NOMPOS'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Desc. Posto'															, ; //X3_TITULO
		'Desc. Puesto'															, ; //X3_TITSPA
		'Station Desc'															, ; //X3_TITENG
		'Desc Posto Atendimento'												, ; //X3_DESCRIC
		'Desc. puesto de atención'												, ; //X3_DESCSPA
		'Service Station Descr'													, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IF(!INCLUI,POSICIONE("G3M",1,XFILIAL("G3M")+G4M->G4M_CODPOS,"G3M_DESCR"),"")', ; //X3_RELACAO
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
		'POSICIONE("G3M",1,G4M->G4M_FILPOS+G4M->G4M_CODPOS,"G3M_DESCR")'		, ; //X3_INIBRW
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
		'G4M'																	, ; //X3_ARQUIVO
		'11'																	, ; //X3_ORDEM
		'G4M_UNINEG'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Unid. Neg.'															, ; //X3_TITULO
		'Unid. Neg.'															, ; //X3_TITSPA
		'Bus. Unit'																, ; //X3_TITENG
		'Unidade de Negocio'													, ; //X3_DESCRIC
		'Unidad de negocio'														, ; //X3_DESCSPA
		'Business Unit'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistCpo("ADK",M->G4M_UNINEG) .Or. Vazio()'							, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'ADK'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(150) + Chr(128)														, ; //X3_RESERV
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
		'G4M'																	, ; //X3_ARQUIVO
		'12'																	, ; //X3_ORDEM
		'G4M_NOMUNG'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Desc. Un. Ne'															, ; //X3_TITULO
		'Desc. Un. Ne'															, ; //X3_TITSPA
		'Bus Unit Des'															, ; //X3_TITENG
		'Desc unidade negocio'													, ; //X3_DESCRIC
		'Desc unidad negocio'													, ; //X3_DESCSPA
		'Business Unit Desc'													, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IF(!INCLUI,POSICIONE("ADK",1,XFILIAL("ADK")+G4M->G4M_UNINEG,"ADK_NOME"),"")', ; //X3_RELACAO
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
		'POSICIONE("ADK",1,XFILIAL("ADK")+G4M->G4M_UNINEG,"ADK_NOME")'			, ; //X3_INIBRW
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
		'G4M'																	, ; //X3_ARQUIVO
		'13'																	, ; //X3_ORDEM
		'G4M_FILPOS'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Filial Posto'															, ; //X3_TITULO
		'Sucur Puesto'															, ; //X3_TITSPA
		'Station Bran'															, ; //X3_TITENG
		'Filial do Posto de Atendi'												, ; //X3_DESCRIC
		'Sucursal Puesto de Atendi'												, ; //X3_DESCSPA
		'Service Station Branch'												, ; //X3_DESCENG
		'@!'																		, ; //X3_PICTURE
		"TXVALPOSTO(FWFLDGET('G4M_FILPOS'),FWFLDGET('G4M_CODPOS'),'G4M') .OR. Vazio()", ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		"xFilial('G3M')"														, ; //X3_RELACAO
		'G3MFIL'																, ; //X3_F3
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
		'G4M'																	, ; //X3_ARQUIVO
		'14'																	, ; //X3_ORDEM
		'G4M_FILFAT'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Filial Fat.'															, ; //X3_TITULO
		'Sucur Fact.'															, ; //X3_TITSPA
		'Bill Branch'															, ; //X3_TITENG
		'Filial de Faturamento'													, ; //X3_DESCRIC
		'Sucursal de facturación'												, ; //X3_DESCSPA
		'Billing Branch'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'SM0'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(150) + Chr(128)														, ; //X3_RESERV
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
		"FWModeAccess('G4M',3)=='C'"                                  			, ; //X3_WHEN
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
	
	//G4N - Grupo de Prod X Compl Clientes
	aAdd( aSX3, { ;
		'G4N'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G4N_FILIAL'															, ; //X3_CAMPO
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
		'G4N'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G4N_CODIGO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Código'																, ; //X3_TITULO
		'Código'																, ; //X3_TITSPA
		'Code'																	, ; //X3_TITENG
		'Código Compl Cliente'													, ; //X3_DESCRIC
		'Código Compl Cliente'													, ; //X3_DESCSPA
		'Customer Compl Code'													, ; //X3_DESCENG
		'@!'																		, ; //X3_PICTURE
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G4N'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G4N_GRUPO'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		4																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Grupo Prod.'															, ; //X3_TITULO
		'Grupo Prod.'															, ; //X3_TITSPA
		'Prod Group'															, ; //X3_TITENG
		'Grupo de Produto'														, ; //X3_DESCRIC
		'Grupo de producto'														, ; //X3_DESCSPA
		'Product Group'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistCpo("SBM",M->G4N_GRUPO)'											, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'SBM'																	, ; //X3_F3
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G4N'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G4N_DESC'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		30																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Nome'																	, ; //X3_TITULO
		'Nombre'																, ; //X3_TITSPA
		'Name'																	, ; //X3_TITENG
		'Nome Grupo Produto'													, ; //X3_DESCRIC
		'Nombre grupo producto'													, ; //X3_DESCSPA
		'Product Group Name'													, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IF(!INCLUI,POSICIONE("SBM",1,XFILIAL("SBM")+G4N->G4N_GRUPO,"BM_DESC"),"")'	, ; //X3_RELACAO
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
		'POSICIONE("SBM", 1, XFILIAL("SBM")+G4N->G4N_GRUPO, "BM_DESC")'			, ; //X3_INIBRW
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
		'G4N'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'G4N_MSBLQL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Bloqueado?'															, ; //X3_TITULO
		'¿Bloqueado?'															, ; //X3_TITSPA
		'Blocked?'																, ; //X3_TITENG
		'Registro bloqueado'													, ; //X3_DESCRIC
		'Registro bloqueado'													, ; //X3_DESCSPA
		'Blocked Record'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		'Pertence("12")'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		'"2"'																	, ; //X3_RELACAO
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	//G4O - FOP Exceção
	aAdd( aSX3, { ;
		'G4O'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G4O_FILIAL'															, ; //X3_CAMPO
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
		'G4O'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G4O_CODIGO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Código'																, ; //X3_TITULO
		'Código'																, ; //X3_TITSPA
		'Code'																	, ; //X3_TITENG
		'Código Complem Cliente'												, ; //X3_DESCRIC
		'Código Complem Cliente'												, ; //X3_DESCSPA
		'Customer Compl Code'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G4O'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G4O_FOP'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'FOP'																	, ; //X3_TITULO
		'FOP'																	, ; //X3_TITSPA
		'FOP'																	, ; //X3_TITENG
		'Foma de Pagamento'														, ; //X3_DESCRIC
		'Forma de pago'															, ; //X3_DESCSPA
		'Payment Term'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistCpo("G3N",M->G4O_FOP)'											, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'G3N'																	, ; //X3_F3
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G4O'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G4O_DSCFOP'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Descrição'																, ; //X3_TITULO
		'Descripción'															, ; //X3_TITSPA
		'Description'															, ; //X3_TITENG
		'Descrição FOP'															, ; //X3_DESCRIC
		'Descripción FOP'														, ; //X3_DESCSPA
		'FOP Description'														, ; //X3_DESCENG
		'@!'																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IF(!INCLUI,POSICIONE("G3N",1,XFILIAL("G3N")+G4O->G4O_FOP,"G3N_DESCR"),"")'	, ; //X3_RELACAO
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
		'POSICIONE("G3N",1,XFILIAL("G3N")+G4O->G4O_FOP,"G3N_DESCR")'			, ; //X3_INIBRW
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
		'G4O'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'G4O_TIPEXC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tp. Exceção'															, ; //X3_TITULO
		'Tp. Excep.'															, ; //X3_TITSPA
		'Except Tp'																, ; //X3_TITENG
		'Tipo de Exceção'														, ; //X3_DESCRIC
		'Tipo de excepción'														, ; //X3_DESCSPA
		'Exception Type'														, ; //X3_DESCENG
		'@!'																		, ; //X3_PICTURE
		'Pertence("12")'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(246) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		'1=Retrição;2=Adição'													, ; //X3_CBOX
		'1=Retricción;2=Adición'												, ; //X3_CBOXSPA
		'1=Restriction;2=Addition'												, ; //X3_CBOXENG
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
		'G4O'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'G4O_CODGRP'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		4																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód. Grupo'															, ; //X3_TITULO
		'Cód. Grupo'															, ; //X3_TITSPA
		'Group Code'															, ; //X3_TITENG
		'Codigo Grupo Produtos'													, ; //X3_DESCRIC
		'Código Grupo Productos'												, ; //X3_DESCSPA
		'Products Group Code'													, ; //X3_DESCENG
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
	
	//G4P - Definições de Cobrança
	aAdd( aSX3, { ;
		'G4P'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G4P_FILIAL'															, ; //X3_CAMPO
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
		'G4P'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G4P_CODIGO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Código'																, ; //X3_TITULO
		'Código'																, ; //X3_TITSPA
		'Code'																	, ; //X3_TITENG
		'Código Complem Cliente'												, ; //X3_DESCRIC
		'Código Complem Cliente'												, ; //X3_DESCSPA
		'Customer Compl Code'													, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G4P'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G4P_ENDER'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'End de Cobr'															, ; //X3_TITULO
		'Direc cobro'															, ; //X3_TITSPA
		'Collect Addr'															, ; //X3_TITENG
		'Endereço de Cobrança'													, ; //X3_DESCRIC
		'Dirección de cobro'													, ; //X3_DESCSPA
		'Collection Address'													, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G4P'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G4P_BAIRRO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		20																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Bairro Cobr'															, ; //X3_TITULO
		'Barrio cobro'															, ; //X3_TITSPA
		'Collect Dist'															, ; //X3_TITENG
		'Bairro de Cobrança'													, ; //X3_DESCRIC
		'Barrio de cobro'														, ; //X3_DESCSPA
		'Collection District'													, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G4P'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'G4P_CEP'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'CEP de Cobr'															, ; //X3_TITULO
		'CEP de Cobr'															, ; //X3_TITSPA
		'Collect Zip'															, ; //X3_TITENG
		'CEP de Cobrança'														, ; //X3_DESCRIC
		'CEP de cobro'															, ; //X3_DESCSPA
		'Collection ZIP Code'													, ; //X3_DESCENG
		'@R 99999-999'															, ; //X3_PICTURE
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G4P'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'G4P_UF'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'UF de Cobr.'															, ; //X3_TITULO
		'UF de Cobr.'															, ; //X3_TITSPA
		'Coll FU'																, ; //X3_TITENG
		'UF de cobrança'														, ; //X3_DESCRIC
		'UF de cobro'															, ; //X3_DESCSPA
		'Collection FU'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistCpo("SX5","12"+M->G4P_UF) .Or. Vazio()'							, ; //X3_VALID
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
		'G4P'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'G4P_NOMUF'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		20																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Nome UF'																, ; //X3_TITULO
		'Nom. UF'																, ; //X3_TITSPA
		'FU Name'																, ; //X3_TITENG
		'Nome UF de Cobrança'													, ; //X3_DESCRIC
		'Nombre UF de cobro'													, ; //X3_DESCSPA
		'Collection FU Name'													, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IF(!INCLUI,POSICIONE("SX5",1,XFILIAL("SX5")+"12"+G4P->G4P_UF,"X5_DESCRI"),"")', ; //X3_RELACAO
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
		'POSICIONE("SX5",1,XFILIAL("SX5")+"12"+G4P->G4P_UF,"X5_DESCRI")'		, ; //X3_INIBRW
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
		'G4P'																	, ; //X3_ARQUIVO
		'08'																	, ; //X3_ORDEM
		'G4P_MUNIC'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód. Mun.'																, ; //X3_TITULO
		'Cód. Mun.'																, ; //X3_TITSPA
		'City Code'																, ; //X3_TITENG
		'Munic. endereço cobrança'												, ; //X3_DESCRIC
		'Mun. direccion cobro'													, ; //X3_DESCSPA
		'Collection Address City'												, ; //X3_DESCENG
		'@9'																	, ; //X3_PICTURE
		"Vazio() .or. ExistCpo('G5S',FwFldGet('G4P_MUNIC'))"					, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'G5S'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(150) + Chr(128)														, ; //X3_RESERV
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
		'G4P'																	, ; //X3_ARQUIVO
		'09'																	, ; //X3_ORDEM
		'G4P_NOMMUN'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		60																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Nome Munic.'															, ; //X3_TITULO
		'Nom. Munic.'															, ; //X3_TITSPA
		'City Name'																, ; //X3_TITENG
		'Nome Municipio Cobrança'												, ; //X3_DESCRIC
		'Nombre municipio de cobro'												, ; //X3_DESCSPA
		'Collection City Name'													, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		"IIF(!INCLUI,Posicione('G5S', 1, XFilial('G5S')+G4P->G4P_MUNIC, 'G5S_CIDADE'),'')"	, ; //X3_RELACAO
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
		"Posicione('G5S', 1, XFILIAL('G5S')+G4P->G4P_MUNIC, 'G5S_CIDADE')"		, ; //X3_INIBRW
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
		'G4P'																	, ; //X3_ARQUIVO
		'10'																	, ; //X3_ORDEM
		'G4P_PAIS'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		3																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód. País'																, ; //X3_TITULO
		'Cód. País'																, ; //X3_TITSPA
		'Country Code'															, ; //X3_TITENG
		'País endereço cobrança'												, ; //X3_DESCRIC
		'País dirección de cobro'												, ; //X3_DESCSPA
		'Collection address countr'												, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		'ExistCpo("SYA",M->G4P_PAIS) .Or. Vazio()'								, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'SYA'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(150) + Chr(128)														, ; //X3_RESERV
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
		'G4P'																	, ; //X3_ARQUIVO
		'11'																	, ; //X3_ORDEM
		'G4P_NMPAIS'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		25																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Nome País'																, ; //X3_TITULO
		'Nom país'																, ; //X3_TITSPA
		'Country Name'															, ; //X3_TITENG
		'Nome país de Cobrança'													, ; //X3_DESCRIC
		'Nombre pais de cobro'													, ; //X3_DESCSPA
		'Collection Country Name'												, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IF(!INCLUI,POSICIONE("SYA",1,XFILIAL("SYA")+G4P->G4P_PAIS,"YA_DESCR"),"")'	, ; //X3_RELACAO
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
		'POSICIONE("SYA",1,XFILIAL("SYA")+G4P->G4P_PAIS,"YA_DESCR")'			, ; //X3_INIBRW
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
		'G4P'																	, ; //X3_ARQUIVO
		'12'																	, ; //X3_ORDEM
		'G4P_EMAIL'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		30																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'E-mail'																, ; //X3_TITULO
		'E-mail venta'															, ; //X3_TITSPA
		'Sale E-mail'															, ; //X3_TITENG
		'E-mail de Cobrança'													, ; //X3_DESCRIC
		'E-mail de venta'														, ; //X3_DESCSPA
		'Sale E-mail'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G4P'																	, ; //X3_ARQUIVO
		'13'																	, ; //X3_ORDEM
		'G4P_ENVELE'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Env. Eletron'															, ; //X3_TITULO
		'Env. Electró'															, ; //X3_TITSPA
		'Elec. Send'															, ; //X3_TITENG
		'Envio Eletronico'														, ; //X3_DESCRIC
		'Envío electrónico'														, ; //X3_DESCSPA
		'Electronic Sending'													, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		'pertence("12")'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'"1"'																	, ; //X3_RELACAO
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
		'G4P'																	, ; //X3_ARQUIVO
		'14'																	, ; //X3_ORDEM
		'G4P_EMAILR'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		120																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'E-mail Apur.'															, ; //X3_TITULO
		'E-mail Cálc.'															, ; //X3_TITSPA
		'Calc E-mail'															, ; //X3_TITENG
		'E-mail de Apuração'													, ; //X3_DESCRIC
		'E-mail de cálculo'														, ; //X3_DESCSPA
		'Calculation E-mail'													, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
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
		'G4P'																	, ; //X3_ARQUIVO
		'15'																	, ; //X3_ORDEM
		'G4P_EMAILV'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		120																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'E-mail Envio'															, ; //X3_TITULO
		'E-mail envío'															, ; //X3_TITSPA
		'Send. E-mail'															, ; //X3_TITENG
		'E-mail de Envio'														, ; //X3_DESCRIC
		'E-mail de envío'														, ; //X3_DESCSPA
		'Sending E-mail'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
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
		'G4P'																	, ; //X3_ARQUIVO
		'16'																	, ; //X3_ORDEM
		'G4P_ENVFAT'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Envia Fat.?'															, ; //X3_TITULO
		'¿Envía Fact?'															, ; //X3_TITSPA
		'Send Inv.'																, ; //X3_TITENG
		'Envia Fatura?'															, ; //X3_DESCRIC
		'¿Envía factura?'														, ; //X3_DESCSPA
		'Send Invoice'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		'Pertence("12")'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'"1"'																	, ; //X3_RELACAO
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
		'G4P'																	, ; //X3_ARQUIVO
		'17'																	, ; //X3_ORDEM
		'G4P_ENVNF'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Envia NF?'																, ; //X3_TITULO
		'¿Envía Fact?'															, ; //X3_TITSPA
		'Send NF'																, ; //X3_TITENG
		'Envia NF?'																, ; //X3_DESCRIC
		'¿Envía Fact?'															, ; //X3_DESCSPA
		'Send NF'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		'Pertence("12")'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'"1"'																	, ; //X3_RELACAO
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
		'G4P'																	, ; //X3_ARQUIVO
		'18'																	, ; //X3_ORDEM
		'G4P_ENVBOL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Envia Bol.'															, ; //X3_TITULO
		'Envia Bol.'															, ; //X3_TITSPA
		'Send Slip'																, ; //X3_TITENG
		'Envia Boleto?'															, ; //X3_DESCRIC
		'¿Envía boleta?'														, ; //X3_DESCSPA
		'Send Paym. Slip'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		'Pertence("12")'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'"1"'																	, ; //X3_RELACAO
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
		'G4P'																	, ; //X3_ARQUIVO
		'19'																	, ; //X3_ORDEM
		'G4P_ENVREF'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Env.Rel.Fat.'															, ; //X3_TITULO
		'Env.Rel.Fact'															, ; //X3_TITSPA
		'SendInvRep'															, ; //X3_TITENG
		'Envia Rel. de Faturamento'												, ; //X3_DESCRIC
		'Envía Rel. de facturación'												, ; //X3_DESCSPA
		'Send Invoicing Report'													, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		'Pertence("12")'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'"1"'																	, ; //X3_RELACAO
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
		'G4P'																	, ; //X3_ARQUIVO
		'20'																	, ; //X3_ORDEM
		'G4P_ENVREA'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Env.Apuração'															, ; //X3_TITULO
		'Env.Cálc.'																, ; //X3_TITSPA
		'Send Calc'																, ; //X3_TITENG
		'Envia Apuração?'														, ; //X3_DESCRIC
		'¿Envía cálculo?'														, ; //X3_DESCSPA
		'Send Calculation'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		'Pertence("12")'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'"1"'																	, ; //X3_RELACAO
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
		'G4P'																	, ; //X3_ARQUIVO
		'21'																	, ; //X3_ORDEM
		'G4P_ENVFOR'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Env.Doc.For.'															, ; //X3_TITULO
		'Env.Doc.Prov'															, ; //X3_TITSPA
		'SendSuppDoc'															, ; //X3_TITENG
		'Env. Docs. Fornecedor'													, ; //X3_DESCRIC
		'Env. Docs. Proveedor'													, ; //X3_DESCSPA
		'Send Supplier Docum.'													, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		'Pertence("12")'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'"1"'																	, ; //X3_RELACAO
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
		'G4P'																	, ; //X3_ARQUIVO
		'22'																	, ; //X3_ORDEM
		'G4P_COMPL'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		50																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Complemento'															, ; //X3_TITULO
		'Complemento'															, ; //X3_TITSPA
		'Complement'															, ; //X3_TITENG
		'Complemento do Endereço'												, ; //X3_DESCRIC
		'Complemento de dirección'												, ; //X3_DESCSPA
		'Address Complement'													, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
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
	
	//G4Q - Obrigatoriedades
	aAdd( aSX3, { ;
		'G4Q'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G4Q_FILIAL'															, ; //X3_CAMPO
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
		'G4Q'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G4Q_CODIGO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Código'																, ; //X3_TITULO
		'Código'																, ; //X3_TITSPA
		'Code'																	, ; //X3_TITENG
		'Código Compl Cliente'													, ; //X3_DESCRIC
		'Código Compl Cliente'													, ; //X3_DESCSPA
		'Customer Compl Code'													, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G4Q'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G4Q_ENTID'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Entidade'																, ; //X3_TITULO
		'Ente'																	, ; //X3_TITSPA
		'Entity'																, ; //X3_TITENG
		'Entidade Obrigatoriedade'												, ; //X3_DESCRIC
		'Ente de obligatoriedad'												, ; //X3_DESCSPA
		'Obligation Entity'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		'Pertence("123")'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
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
		'1=Item de Venda;2=Documento;3=Passageiros'								, ; //X3_CBOX
		'1=Ítem de venta;2=Documento;3=Pasajeros'								, ; //X3_CBOXSPA
		'1=Sales Item;2=Document;3=Passengers'									, ; //X3_CBOXENG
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
		'G4Q'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G4Q_CAMPO'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Campo'																	, ; //X3_TITULO
		'Campo'																	, ; //X3_TITSPA
		'Field'																	, ; //X3_TITENG
		'Nome Técnico do Campo'													, ; //X3_DESCRIC
		'Nombre técnico del campo'												, ; //X3_DESCSPA
		'Field Technician Name'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistCpo("SX3",M->G4Q_CAMPO,2)'										, ; //X3_VALID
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G4Q'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'G4Q_TITULO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		12																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Título'																, ; //X3_TITULO
		'Título'																, ; //X3_TITSPA
		'Bill'																	, ; //X3_TITENG
		'Título do Campo'														, ; //X3_DESCRIC
		'Título del campo'														, ; //X3_DESCSPA
		'Field Bill'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		"IF(!INCLUI,TRX3TITDSC(G4Q->G4Q_CAMPO,1),'')"							, ; //X3_RELACAO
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
		'TRX3TitDsc(G4Q->G4Q_CAMPO,1)'											, ; //X3_INIBRW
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
		'G4Q'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'G4Q_DESCR'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		25																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Descrição'																, ; //X3_TITULO
		'Descripción'															, ; //X3_TITSPA
		'Description'															, ; //X3_TITENG
		'Descrição do Campo'													, ; //X3_DESCRIC
		'Descripción del campo'													, ; //X3_DESCSPA
		'Field Description'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IF(!INCLUI,TRX3TITDSC(G4Q->G4Q_CAMPO,2),"")'							, ; //X3_RELACAO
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
		'TRX3TitDsc(G4Q->G4Q_CAMPO,2)'											, ; //X3_INIBRW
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
	
	//G4R - Complemento de Fornecedores
	aAdd( aSX3, { ;
		'G4R'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G4R_FILIAL'															, ; //X3_CAMPO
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
		'G4R'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G4R_FORNEC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód. Fornec.'															, ; //X3_TITULO
		'Cód. Proveed'															, ; //X3_TITSPA
		'Supplier Cod'															, ; //X3_TITENG
		'Código do Fornecedor'													, ; //X3_DESCRIC
		'Código del proveedor'													, ; //X3_DESCSPA
		'Supplier Code'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		"Vazio() .Or. ( ExistCpo('SA2',M->G4R_FORNEC) .And. ExistChav('G4R', FwFldGet('G4R_FORNEC')+FwFldGet('G4R_LOJA')) )", ; //X3_VALID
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
		'INCLUI'																, ; //X3_WHEN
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
		'G4R'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G4R_LOJA'																, ; //X3_CAMPO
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
		"(Vazio() .Or. ExistCpo('SA2',M->G4R_FORNEC+M->G4R_LOJA)) .and. ExistChav('G8L', FwFldGet('G4R_FORNEC') + FwFldGet('G4R_LOJA') )", ; //X3_VALID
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
		'INCLUI'																, ; //X3_WHEN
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
		'G4R'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G4R_NOME'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Fornecedor'															, ; //X3_TITULO
		'Proveedor'																, ; //X3_TITSPA
		'Supplier'																, ; //X3_TITENG
		'Nome do Fornecedor'													, ; //X3_DESCRIC
		'Nombre del proveedor'													, ; //X3_DESCSPA
		'Supplier Name'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IF(!INCLUI,POSICIONE("SA2",1,XFILIAL("SA2")+G4R->G4R_FORNEC+G4R->G4R_LOJA,"A2_NOME"),"")', ; //X3_RELACAO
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
		'POSICIONE("SA2", 1, XFILIAL("SA2")+G4R->G4R_FORNEC+G4R->G4R_LOJA,"A2_NOME")', ; //X3_INIBRW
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
	
	//G4S - Inform s/ Turismo Compl Fornec
	aAdd( aSX3, { ;
		'G4S'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G4S_FILIAL'															, ; //X3_CAMPO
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
		'G4S'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G4S_FORNEC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód. Fornec.'															, ; //X3_TITULO
		'Cód. Proveed'															, ; //X3_TITSPA
		'Supplier Cod'															, ; //X3_TITENG
		'Código Fornecedor'														, ; //X3_DESCRIC
		'Código del proveedor'													, ; //X3_DESCSPA
		'Supplier Code'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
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
		'G4S'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G4S_LOJA'																, ; //X3_CAMPO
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
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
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
		'G4S'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G4S_TIPO'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo Fornec.'															, ; //X3_TITULO
		'Tipo Proveed'															, ; //X3_TITSPA
		'Supplier Tp'															, ; //X3_TITENG
		'Tipo de Fornecedor'													, ; //X3_DESCRIC
		'Tipo de proveedor'														, ; //X3_DESCSPA
		'Supplier Type'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		"Pertence('1234567')"													, ; //X3_VALID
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
		'1=Cia Aérea;2=Hotel;3=Locadora de Veículos;4=Cia Marítima;5=Cia Rodoviária;6=Eventos;7=Outros', ; //X3_CBOX
		'1=Cia Aérea;2=Hotel;3=Arrendadora de vehículos;4=Cia Marítima;5=Cia Carreteras;6=Eventos;7=Otros', ; //X3_CBOXSPA
		'1=Air Company;2=Hotel;3=Vehicles Rental;4=Maritime Comp;5=Bus Station Comp;6=Events;7=Others', ; //X3_CBOXENG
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
		'G4S'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'G4S_IATA'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Núm. IATA'																, ; //X3_TITULO
		'Núm. IATA'																, ; //X3_TITSPA
		'IATA Number'															, ; //X3_TITENG
		'Número IATA'															, ; //X3_DESCRIC
		'Número IATA'															, ; //X3_DESCSPA
		'IATA Number'															, ; //X3_DESCENG
		'@!'																		, ; //X3_PICTURE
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G4S'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'G4S_ABIATA'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Abrev. IATA'															, ; //X3_TITULO
		'Abrev. IATA'															, ; //X3_TITSPA
		'IATA Abbrevi'															, ; //X3_TITENG
		'Abreviação IATA'														, ; //X3_DESCRIC
		'Abreviación IATA'														, ; //X3_DESCSPA
		'IATA Abbreviation'														, ; //X3_DESCENG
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G4S'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'G4S_BSP'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Pert. BSP'																, ; //X3_TITULO
		'Pert. BSP'																, ; //X3_TITSPA
		'Belong BSP'															, ; //X3_TITENG
		'Pertence BSP'															, ; //X3_DESCRIC
		'Pertenece BSP'															, ; //X3_DESCSPA
		'Belong BSP'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		'Pertence("12")'														, ; //X3_VALID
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
		'G4S'																	, ; //X3_ARQUIVO
		'08'																	, ; //X3_ORDEM
		'G4S_REPORT'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Reporte'																, ; //X3_TITULO
		'Reporte'																, ; //X3_TITSPA
		'Report'																, ; //X3_TITENG
		'Fornecedor Reporte'													, ; //X3_DESCRIC
		'Proveedor reporte'														, ; //X3_DESCSPA
		'Report Supplier'														, ; //X3_DESCENG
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
		'G4S'																	, ; //X3_ARQUIVO
		'09'																	, ; //X3_ORDEM
		'G4S_FONE'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Fone D. Res.'															, ; //X3_TITULO
		'Telf. D. Res'															, ; //X3_TITSPA
		'Res D Phone'															, ; //X3_TITENG
		'Fone Dep. Res.'														, ; //X3_DESCRIC
		'Telf. Dep. Res.'														, ; //X3_DESCSPA
		'Res Dep Phone'															, ; //X3_DESCENG
		'@R (99)9999-9999'														, ; //X3_PICTURE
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
		'G4S'																	, ; //X3_ARQUIVO
		'10'																	, ; //X3_ORDEM
		'G4S_FAX'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Fax D. Res'															, ; //X3_TITULO
		'Fax D. Res'															, ; //X3_TITSPA
		'Res D Fax'																, ; //X3_TITENG
		'Fax Dep. Res.'															, ; //X3_DESCRIC
		'Fax Dep. Res.'															, ; //X3_DESCSPA
		'Res Dep Fax'															, ; //X3_DESCENG
		'@R (99)9999-9999'														, ; //X3_PICTURE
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
		'G4S'																	, ; //X3_ARQUIVO
		'11'																	, ; //X3_ORDEM
		'G4S_EMAIL'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		30																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Email D. Res'															, ; //X3_TITULO
		'Email D. Res'															, ; //X3_TITSPA
		'Res D Email'															, ; //X3_TITENG
		'Email Dep. Res.'														, ; //X3_DESCRIC
		'Email Dep. Res.'														, ; //X3_DESCSPA
		'Res Dep Email'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G4S'																	, ; //X3_ARQUIVO
		'12'																	, ; //X3_ORDEM
		'G4S_REPCOD'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cod.Reporte'															, ; //X3_TITULO
		'Cód.Informe'															, ; //X3_TITSPA
		'Report Code'															, ; //X3_TITENG
		'Código Forncedor Reporte'												, ; //X3_DESCRIC
		'Código Proveedor Informe'												, ; //X3_DESCSPA
		'Reporte Supplier Code'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		"VldFornTur(FWFldGet('G4S_REPCOD'),FWFldGet('G4S_REPLOJ'),.T.,.T.)"		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'SA2RPT'																, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(254) + Chr(192)														, ; //X3_RESERV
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
		'FwFldGet("G4S_REPORT") == "2"'											, ; //X3_WHEN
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
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G4S'																	, ; //X3_ARQUIVO
		'13'																	, ; //X3_ORDEM
		'G4S_REPLOJ'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Loja Reporte'															, ; //X3_TITULO
		'Tda Informe'															, ; //X3_TITSPA
		'Report Store'															, ; //X3_TITENG
		'Loja Fornecedor Reporte'												, ; //X3_DESCRIC
		'Tienda Prov. Informe'													, ; //X3_DESCSPA
		'Report Supplier Store'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		"VldFornTur(FWFldGet('G4S_REPCOD'),FWFldGet('G4S_REPLOJ'),.T.,.T.)"		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(254) + Chr(192)														, ; //X3_RESERV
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
		'FwFldGet("G4S_REPORT") == "2"'											, ; //X3_WHEN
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
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G4S'																	, ; //X3_ARQUIVO
		'14'																	, ; //X3_ORDEM
		'G4S_REPNOM'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Nome Reporte'															, ; //X3_TITULO
		'Nomb Informe'															, ; //X3_TITSPA
		'Report Name'															, ; //X3_TITENG
		'Nome Fornecedor Reporte'												, ; //X3_DESCRIC
		'Nombre Prov Informe'													, ; //X3_DESCSPA
		'Report Supplier Name'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IIF(!INCLUI,ALLTRIM(POSICIONE("SA2",1,XFILIAL("SA2")+G4S->G4S_REPCOD+G4S->G4S_REPLOJ,"A2_NOME")),"")', ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(254) + Chr(192)														, ; //X3_RESERV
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
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	//G4T - Grupo de Prod X Compl Forneced
	aAdd( aSX3, { ;
		'G4T'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G4T_FILIAL'															, ; //X3_CAMPO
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
		'G4T'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G4T_FORNEC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód. Fornec.'															, ; //X3_TITULO
		'Cód. Proveed'															, ; //X3_TITSPA
		'Supplier Cod'															, ; //X3_TITENG
		'Código Fornecedor'														, ; //X3_DESCRIC
		'Código del proveedor'													, ; //X3_DESCSPA
		'Supplier Code'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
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
		'G4T'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G4T_LOJA'																, ; //X3_CAMPO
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
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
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
		'G4T'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G4T_GRUPO'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		4																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Grupo Prod.'															, ; //X3_TITULO
		'Grupo Prod.'															, ; //X3_TITSPA
		'Prod Group'															, ; //X3_TITENG
		'Grupo de Produto'														, ; //X3_DESCRIC
		'Grupo de producto'														, ; //X3_DESCSPA
		'Product Group'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistCpo("SBM",M->G4T_GRUPO)'											, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'SBM'																	, ; //X3_F3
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
		'G4T'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'G4T_DESC'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		30																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Nome'																	, ; //X3_TITULO
		'Nombre'																, ; //X3_TITSPA
		'Name'																	, ; //X3_TITENG
		'Nome do Grupo de Produto'												, ; //X3_DESCRIC
		'Nombre grupo de producto'												, ; //X3_DESCSPA
		'Product Group Name'													, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IF(!INCLUI,POSICIONE("SBM",1,XFILIAL("SBM")+G4T->G4T_GRUPO,"BM_DESC"),"")'	, ; //X3_RELACAO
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
		'POSICIONE("SBM", 1, XFILIAL("SBM")+G4T->G4T_GRUPO,"BM_DESC")'			, ; //X3_INIBRW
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
		'G4T'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'G4T_COMINC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Pg Com/Inc ?'															, ; //X3_TITULO
		'¿Pg Com/Inc?'															, ; //X3_TITSPA
		'Pay Com/Inc'															, ; //X3_TITENG
		'Paga Comissão/Incentivo ?'												, ; //X3_DESCRIC
		'¿Paga Comisión/Incentivo?'												, ; //X3_DESCSPA
		'Pay Commiss/Incentive?'												, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		'Pertence("12")'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		"'2'"																	, ; //X3_RELACAO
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
		'G4T'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'G4T_REEMB'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Reembolso ?'															, ; //X3_TITULO
		'¿Reembolso?'															, ; //X3_TITSPA
		'Reimburse?'															, ; //X3_TITENG
		'Reembolso ?'															, ; //X3_DESCRIC
		'¿Reembolso?'															, ; //X3_DESCSPA
		'Reimburse?'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		'Pertence("12")'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		"'2'"																	, ; //X3_RELACAO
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G4T'																	, ; //X3_ARQUIVO
		'08'																	, ; //X3_ORDEM
		'G4T_PRAZO'																, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		3																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Prazo Reemb.'															, ; //X3_TITULO
		'Plazo Reemb.'															, ; //X3_TITSPA
		'Reimb Deadli'															, ; //X3_TITENG
		'Prazo Reembolso'														, ; //X3_DESCRIC
		'Plazo reembolso'														, ; //X3_DESCSPA
		'Reimburse Deadline'													, ; //X3_DESCENG
		'@E 999'																, ; //X3_PICTURE
		'Positivo()'															, ; //X3_VALID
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G4T'																	, ; //X3_ARQUIVO
		'09'																	, ; //X3_ORDEM
		'G4T_TIPO'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tp. Prazo'																, ; //X3_TITULO
		'Tp. Plazo'																, ; //X3_TITSPA
		'Deadline Tp'															, ; //X3_TITENG
		'Tipo de Prazo'															, ; //X3_DESCRIC
		'Tipo de plazo'															, ; //X3_DESCSPA
		'Deadline Type'															, ; //X3_DESCENG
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
		'S'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		'1=Dia;2=Mês;3=Ano'														, ; //X3_CBOX
		'1=Día;2=Mes;3=Año'														, ; //X3_CBOXSPA
		'1=Day;2=Month;3=Year'													, ; //X3_CBOXENG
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
	
	//G4U - FOP Exceção
	aAdd( aSX3, { ;
		'G4U'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G4U_FILIAL'															, ; //X3_CAMPO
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
		'G4U'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G4U_FORNEC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód. Fornec.'															, ; //X3_TITULO
		'Cód. Proveed'															, ; //X3_TITSPA
		'Supplier Cod'															, ; //X3_TITENG
		'Código Fornecedor'														, ; //X3_DESCRIC
		'Código proveedor'														, ; //X3_DESCSPA
		'Supplier Code'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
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
		'G4U'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G4U_LOJA'																, ; //X3_CAMPO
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
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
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
		'G4U'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G4U_FOP'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'FOP'																	, ; //X3_TITULO
		'FOP'																	, ; //X3_TITSPA
		'FOP'																	, ; //X3_TITENG
		'Forma de Pagamento'													, ; //X3_DESCRIC
		'Forma de pago'															, ; //X3_DESCSPA
		'Payment Term'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		'ExistCpo("G3N",M->G4U_FOP)'											, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'G3N'																	, ; //X3_F3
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G4U'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'G4U_DSCFOP'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Descrição'																, ; //X3_TITULO
		'Descripción'															, ; //X3_TITSPA
		'Description'															, ; //X3_TITENG
		'Descrição FOP'															, ; //X3_DESCRIC
		'Descripción FOP'														, ; //X3_DESCSPA
		'FOP Description'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IF(!INCLUI,POSICIONE("G3N",1,XFILIAL("G3N")+G4U->G4U_FOP,"G3N_DESCR"),"")'	, ; //X3_RELACAO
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
		'POSICIONE("G3N",1,XFILIAL("G3N")+G4U->G4U_FOP,"G3N_DESCR")'			, ; //X3_INIBRW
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
		'G4U'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'G4U_DESTIN'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Destino'																, ; //X3_TITULO
		'Destino'																, ; //X3_TITSPA
		'Target'																, ; //X3_TITENG
		'Destino'																, ; //X3_DESCRIC
		'Destino'																, ; //X3_DESCSPA
		'Target'																, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		'Pertence ("123")'														, ; //X3_VALID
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
		'1=Internacional;2=Nacional;3=Ambos'									, ; //X3_CBOX
		'1=Internacional;2=Nacional;3=Ambos'									, ; //X3_CBOXSPA
		'1=International;2=National;3=Both'										, ; //X3_CBOXENG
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
		'G4U'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'G4U_TIPCLI'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tp. Cliente'															, ; //X3_TITULO
		'Tp. Cliente'															, ; //X3_TITSPA
		'Cust Type'																, ; //X3_TITENG
		'Tipo Cliente'															, ; //X3_DESCRIC
		'Tipo cliente'															, ; //X3_DESCSPA
		'Customer Type'															, ; //X3_DESCENG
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
		'S'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		'1=P. Jurídica;2=P. Física;3=Ambos'										, ; //X3_CBOX
		'1=P. Jurídica;2=P. Física;3=Ambos'										, ; //X3_CBOXSPA
		'1=Legal Entity;2=Natural Person;3=Both'								, ; //X3_CBOXENG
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
		'G4U'																	, ; //X3_ARQUIVO
		'08'																	, ; //X3_ORDEM
		'G4U_TIPEXC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tp. Exceção'															, ; //X3_TITULO
		'Tp. Excepcio'															, ; //X3_TITSPA
		'Exception Tp'															, ; //X3_TITENG
		'Tipo de Exceção'														, ; //X3_DESCRIC
		'Tipo de excepción'														, ; //X3_DESCSPA
		'Exception Type'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		'Pertence ("12")'														, ; //X3_VALID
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
		'1=Restrição;2=Adição'													, ; //X3_CBOX
		'1=Restricción;2=Adición'												, ; //X3_CBOXSPA
		'1=Restriction;2=Addition'												, ; //X3_CBOXENG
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
		'G4U'																	, ; //X3_ARQUIVO
		'09'																	, ; //X3_ORDEM
		'G4U_CODGRP'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		4																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód. Grupo'															, ; //X3_TITULO
		'Cód. Grupo'															, ; //X3_TITSPA
		'Group Code'															, ; //X3_TITENG
		'Codigo Grupo Produtos'													, ; //X3_DESCRIC
		'Código Grupo Productos'												, ; //X3_DESCSPA
		'Products Group Code'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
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
	
	//G4V - Definições de Cobrança
	aAdd( aSX3, { ;
		'G4V'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G4V_FILIAL'															, ; //X3_CAMPO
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
		'G4V'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G4V_FORNEC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód. Fornec.'															, ; //X3_TITULO
		'Cód. Proveed'															, ; //X3_TITSPA
		'Supplier Cod'															, ; //X3_TITENG
		'Código Fornecedor'														, ; //X3_DESCRIC
		'Código del proveedor'													, ; //X3_DESCSPA
		'Supplier Code'															, ; //X3_DESCENG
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
		'G4V'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G4V_LOJA'																, ; //X3_CAMPO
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
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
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
		'G4V'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G4V_ENDER'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'End de Cobr'															, ; //X3_TITULO
		'Direc. cobro'															, ; //X3_TITSPA
		'Coll Address'															, ; //X3_TITENG
		'Endereço de Cobrança'													, ; //X3_DESCRIC
		'Dirección de cobro'													, ; //X3_DESCSPA
		'Collection Address'													, ; //X3_DESCENG
		'@!'																		, ; //X3_PICTURE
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G4V'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'G4V_BAIRRO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		20																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Bairro Cobr'															, ; //X3_TITULO
		'Barrio Cobro'															, ; //X3_TITSPA
		'Coll Distr'															, ; //X3_TITENG
		'Bairro de Cobrança'													, ; //X3_DESCRIC
		'Bairro de cobro'														, ; //X3_DESCSPA
		'Collection District'													, ; //X3_DESCENG
		'@!'																		, ; //X3_PICTURE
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G4V'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'G4V_CEP'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'CEP de Cobr'															, ; //X3_TITULO
		'CEP de Cobr'															, ; //X3_TITSPA
		'Collect Zip'															, ; //X3_TITENG
		'CEP de Cobrança'														, ; //X3_DESCRIC
		'CEP de cobro'															, ; //X3_DESCSPA
		'Collection Zip'														, ; //X3_DESCENG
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
		'G4V'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'G4V_UF'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'UF de Cobr.'															, ; //X3_TITULO
		'UF de Cobr.'															, ; //X3_TITSPA
		'Collect FU'															, ; //X3_TITENG
		'UF de cobrança'														, ; //X3_DESCRIC
		'UF de cobro'															, ; //X3_DESCSPA
		'Collection FU'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistCpo("SX5","12"+M->G4V_UF) .Or. Vazio()'							, ; //X3_VALID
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
		'2'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G4V'																	, ; //X3_ARQUIVO
		'08'																	, ; //X3_ORDEM
		'G4V_NOMUF'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		20																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Nome UF'																, ; //X3_TITULO
		'Nombre UF'																, ; //X3_TITSPA
		'FU Name'																, ; //X3_TITENG
		'Nome UF de Cobrança'													, ; //X3_DESCRIC
		'Nombre UF de cobro'													, ; //X3_DESCSPA
		'Collection FU Name'													, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IF(!INCLUI,POSICIONE("SX5",1,XFILIAL("SX5")+"12"+G4V->G4V_UF,"X5_DESCRI"),"")', ; //X3_RELACAO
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
		'POSICIONE("SX5",1,XFILIAL("SX5")+"12"+G4V->G4V_UF,"X5_DESCRI")'		, ; //X3_INIBRW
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
		'G4V'																	, ; //X3_ARQUIVO
		'09'																	, ; //X3_ORDEM
		'G4V_MUNIC'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód. Mun.'																, ; //X3_TITULO
		'Cód. Mun.'																, ; //X3_TITSPA
		'City Code'																, ; //X3_TITENG
		'Munic. endereço cobrança'												, ; //X3_DESCRIC
		'Mun. direccion de cobro'												, ; //X3_DESCSPA
		'Collection address city'												, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		"Vazio() .or. ExistCpo('G5S',FwFldGet('G4V_MUNIC'))"					, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'G5S'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(150) + Chr(128)														, ; //X3_RESERV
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
		'G4V'																	, ; //X3_ARQUIVO
		'10'																	, ; //X3_ORDEM
		'G4V_NOMMUN'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		60																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Nome Munic.'															, ; //X3_TITULO
		'Nom. Munic.'															, ; //X3_TITSPA
		'City Name'																, ; //X3_TITENG
		'Nome Município Cobrança'												, ; //X3_DESCRIC
		'Nombre municipio de cobro'												, ; //X3_DESCSPA
		'Collection city name'													, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		"IIF(!INCLUI,Posicione('G5S', 1, XFilial('G5S')+G4V->G4V_MUNIC, 'G5S_CIDADE'),'')"	, ; //X3_RELACAO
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
		"Posicione('G5S', 1, XFILIAL('G5S')+G4V->G4V_MUNIC, 'G5S_CIDADE')"		, ; //X3_INIBRW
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
		'G4V'																	, ; //X3_ARQUIVO
		'11'																	, ; //X3_ORDEM
		'G4V_PAIS'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		3																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cód. País'																, ; //X3_TITULO
		'Cód. País'																, ; //X3_TITSPA
		'Country Code'															, ; //X3_TITENG
		'País endereço cobrança'												, ; //X3_DESCRIC
		'País dirección de cobro'												, ; //X3_DESCSPA
		'Collection address countr'												, ; //X3_DESCENG
		'@!'																		, ; //X3_PICTURE
		'ExistCpo("SYA",M->G4V_PAIS) .Or. Vazio()'								, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'SYA'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(150) + Chr(128)														, ; //X3_RESERV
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
		'G4V'																	, ; //X3_ARQUIVO
		'12'																	, ; //X3_ORDEM
		'G4V_NMPAIS'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		25																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Nome País'																, ; //X3_TITULO
		'Nom. país'																, ; //X3_TITSPA
		'Country Name'															, ; //X3_TITENG
		'Nome país de Cobrança'													, ; //X3_DESCRIC
		'Nombre país de cobro'													, ; //X3_DESCSPA
		'Collection country name'												, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IF(!INCLUI,POSICIONE("SYA",1,XFILIAL("SYA")+G4V->G4V_PAIS,"YA_DESCR"),"")'	, ; //X3_RELACAO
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
		'POSICIONE("SYA",1,XFILIAL("SYA")+G4V->G4V_PAIS,"YA_DESCR")'			, ; //X3_INIBRW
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
		'G4V'																	, ; //X3_ARQUIVO
		'13'																	, ; //X3_ORDEM
		'G4V_EMAIL'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		30																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'E-mail'																, ; //X3_TITULO
		'E-mail'																, ; //X3_TITSPA
		'E-mail'																, ; //X3_TITENG
		'E-mail de Cobrança'													, ; //X3_DESCRIC
		'E-mail de cobro'														, ; //X3_DESCSPA
		'Collection E-mail'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G4V'																	, ; //X3_ARQUIVO
		'14'																	, ; //X3_ORDEM
		'G4V_ENVIO'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Envio Eletr.'															, ; //X3_TITULO
		'Envio Eletr.'															, ; //X3_TITSPA
		'Electr Deliv'															, ; //X3_TITENG
		'Envio Eletrônico'														, ; //X3_DESCRIC
		'Envio electrónico'														, ; //X3_DESCSPA
		'Electronic Delivery'													, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		'Pertence("12")'														, ; //X3_VALID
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
	
	//G4Y - Categoria de Veículos
	aAdd( aSX3, { ;
		'G4Y'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G4Y_FILIAL'															, ; //X3_CAMPO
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
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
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
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G4Y'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G4Y_CODIGO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Código'																, ; //X3_TITULO
		'Código'																, ; //X3_TITSPA
		'Code'																	, ; //X3_TITENG
		'Código Categoria Veículo'												, ; //X3_DESCRIC
		'Código categoría vehículo'												, ; //X3_DESCSPA
		'Vehicle Category Code'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		"ExistChav('G4Y',M->G4Y_CODIGO)"										, ; //X3_VALID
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
		'G4Y'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G4Y_DESCR'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		30																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Descrição'																, ; //X3_TITULO
		'Descripción'															, ; //X3_TITSPA
		'Description'															, ; //X3_TITENG
		'Descrição Categ Veículo'												, ; //X3_DESCRIC
		'Descrip. categoria vehícu'												, ; //X3_DESCSPA
		'Vehicle Category Descr'												, ; //X3_DESCENG
		'@!'																		, ; //X3_PICTURE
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	//G4Z - Tipo de Veículos
	aAdd( aSX3, { ;
		'G4Z'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G4Z_FILIAL'															, ; //X3_CAMPO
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
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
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
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G4Z'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G4Z_CODIGO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Código'																, ; //X3_TITULO
		'Código'																, ; //X3_TITSPA
		'Code'																	, ; //X3_TITENG
		'Código do Tipo de Veículo'												, ; //X3_DESCRIC
		'Código del tipo vehículo'												, ; //X3_DESCSPA
		'Vehicle Type Code'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		"ExistChav('G4Z',M->G4Z_CODIGO)"										, ; //X3_VALID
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
		'G4Z'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G4Z_DESCR'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		30																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Descrição'																, ; //X3_TITULO
		'Descripción'															, ; //X3_TITSPA
		'Description'															, ; //X3_TITENG
		'Descrição Tipo de Veículo'												, ; //X3_DESCRIC
		'Descripción tipo vehículo'												, ; //X3_DESCSPA
		'Vehicle Type Description'												, ; //X3_DESCENG
		'@!'																		, ; //X3_PICTURE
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	//G50 - Transmissão / Direção de Veículo
	aAdd( aSX3, { ;
		'G50'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G50_FILIAL'															, ; //X3_CAMPO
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
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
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
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G50'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G50_CODIGO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Código'																, ; //X3_TITULO
		'Código'																, ; //X3_TITSPA
		'Code'																	, ; //X3_TITENG
		'Cód Transm/Direç Veículos'												, ; //X3_DESCRIC
		'Cód. Transm/Direc. Vehíc.'												, ; //X3_DESCSPA
		'Vehicles Dir/Transm Code'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		"ExistChav('G50',M->G50_CODIGO)"										, ; //X3_VALID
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
		'G50'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G50_DESCR'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		30																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Descrição'																, ; //X3_TITULO
		'Descripción'															, ; //X3_TITSPA
		'Description'															, ; //X3_TITENG
		'Desc Transm/Direç Veículo'												, ; //X3_DESCRIC
		'Desc Transm/Direc. Vehíc.'												, ; //X3_DESCSPA
		'Vehicles Dir/Transm Descr'												, ; //X3_DESCENG
		'@!'																		, ; //X3_PICTURE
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	//G51 - Combustível / Ar
	aAdd( aSX3, { ;
		'G51'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G51_FILIAL'															, ; //X3_CAMPO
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
		'G51'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G51_CODIGO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Código'																, ; //X3_TITULO
		'Código'																, ; //X3_TITSPA
		'Code'																	, ; //X3_TITENG
		'Cód Tipo Combustível/Ar'												, ; //X3_DESCRIC
		'Cód Tipo Combustible/Ar'												, ; //X3_DESCSPA
		'Ar/Fuel Type Code'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		"ExistChav('G51',M->G51_CODIGO)"										, ; //X3_VALID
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
		'G51'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G51_DESCR'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		30																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Descrição'																, ; //X3_TITULO
		'Descripción'															, ; //X3_TITSPA
		'Description'															, ; //X3_TITENG
		'Descr Tipo Combustível/Ar'												, ; //X3_DESCRIC
		'Descr Tipo Combustible/Ar'												, ; //X3_DESCSPA
		'Ar/Fuel Type Description'												, ; //X3_DESCENG
		'@!'																		, ; //X3_PICTURE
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	//G5M - Grupo de Fornecedores
	aAdd( aSX3, { ;
		'G5M'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'G5M_FILIAL'															, ; //X3_CAMPO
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
		'G5M'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'G5M_CODIGO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Código'																, ; //X3_TITULO
		'Código'																, ; //X3_TITSPA
		'Code'																	, ; //X3_TITENG
		'Código Grupo Fornecedores'												, ; //X3_DESCRIC
		'Código grupo proveedores'												, ; //X3_DESCSPA
		'Suppliers Group Code'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		"ExistChav('G5M',M->G5M_CODIGO) .Or. Vazio()"							, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'GETSXENUM("G5M","G5M_CODIGO")'											, ; //X3_RELACAO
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G5M'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'G5M_DESCR'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		30																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Descrição'																, ; //X3_TITULO
		'Descripción'															, ; //X3_TITSPA
		'Description'															, ; //X3_TITENG
		'Descr Grupo Fornecedores'												, ; //X3_DESCRIC
		'Descr grupo proveedores'												, ; //X3_DESCSPA
		'Suppliers Group Descr'													, ; //X3_DESCENG
		'@!'																		, ; //X3_PICTURE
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
		'S'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'S'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'G5M'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'G5M_TIPO'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo'																	, ; //X3_TITULO
		'Tipo'																	, ; //X3_TITSPA
		'Type'																	, ; //X3_TITENG
		'Tipo Grupo Fornecedores'												, ; //X3_DESCRIC
		'Tipo grupo proveedores'												, ; //X3_DESCSPA
		'Suppliers Group Type'													, ; //X3_DESCENG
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
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		'1=Grupo;2=Rede'														, ; //X3_CBOX
		'1=Grupo;2=Red'															, ; //X3_CBOXSPA
		'1=Group;2=Net'															, ; //X3_CBOXENG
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
		'G5M'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'G5M_PORPRD'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Por Prod. ?'															, ; //X3_TITULO
		'¿Por Prod.?'															, ; //X3_TITSPA
		'Per Prod?'																, ; //X3_TITENG
		'Por Produto ?'															, ; //X3_DESCRIC
		'¿Por producto?'														, ; //X3_DESCSPA
		'Per Product?'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		'Pertence("12")'														, ; //X3_VALID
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
		'1=Sim;2=Não'															, ; //X3_CBOX
		'1=Si;2=No'																, ; //X3_CBOXSPA
		'1=Yes.2=No'															, ; //X3_CBOXENG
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
		'G5M'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'G5M_GRPPRD'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Grp. Prod.'															, ; //X3_TITULO
		'Grp. Prod.'															, ; //X3_TITSPA
		'Prod Grp'																, ; //X3_TITENG
		'Grupo de Produto'														, ; //X3_DESCRIC
		'Grupo de producto'														, ; //X3_DESCSPA
		'Product Group'															, ; //X3_DESCENG
		'@!'																		, ; //X3_PICTURE
		"ExistCpo('SBM',M->G5M_GRPPRD) .Or. Vazio()"							, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'SBM'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(150) + Chr(128)														, ; //X3_RESERV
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
		"M->G5M_PORPRD == '1'"													, ; //X3_WHEN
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
		'G5M'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'G5M_NOMGRP'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Nom Grp Prod'															, ; //X3_TITULO
		'Nom Grp Prod'															, ; //X3_TITSPA
		'Prod Grp Nam'															, ; //X3_TITENG
		'Nome do Grupo de Produto'												, ; //X3_DESCRIC
		'Nombre grupo de producto'												, ; //X3_DESCSPA
		'Product Group Name'													, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		"IF(!INCLUI,POSICIONE('SBM',1,XFILIAL('SBM')+G5M->G5M_GRPPRD,'BM_DESC'),'')", ; //X3_RELACAO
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
		"POSICIONE('SBM',1,XFILIAL('SBM')+G5M->G5M_GRPPRD,'BM_DESC')"			, ; //X3_INIBRW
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
				If nJ == nPosOrd  // Ordem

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