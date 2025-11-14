#INCLUDE "PROTHEUS.CH"
#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

Static  nTamCpo	:= Len(SX3->X3_CAMPO)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS11R197º Autor ³ Eduardo Alberti    º Data ³  06/Jul/2015º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Atualizações referente Integração EAI - Venture.           ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ UPDFST     - Gerado por EXPORDIC / Upd. V.4.10.4 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R197()

	Local aRet      := { {}, {}, {}, {}, {}, {}, {}, {}, {} }

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ ESTRUTURA DO ARRAY aRET:                                             ³
	//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
	//³ aRet[01] - Array com os dados SX2                                    ³
	//³ aRet[02] - Array com os dados SIX                                    ³
	//³ aRet[03] - Array com os dados SX3                                    ³
	//³ aRet[04] - Array com os dados SX5                                    ³
	//³ aRet[05] - Array com os dados SX7                                    ³
	//³ aRet[06] - Array com os dados SXA                                    ³
	//³ aRet[07] - Array com os dados SXB                                    ³
	//³ aRet[09] - Array com os dados SX6                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	TMS11R197Des()

	aRet[1] := TMS197SX2()
	aRet[2] := TMS197SIX()
	aRet[3] := TMS197SX3()
	//aRet[4] := TMS197SX5()
	aRet[5] := TMS197SX7()
	aRet[6] := TMS197SXA()
	aRet[7] := TMS197SXB()
	aRet[9] := TMS197SX6()

	TMS197HLP() // Atualização Helps Campos

	//Atualiza perguntas
	TMSAtuSx1()

Return( aRet )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS197SX2º Autor ³ Eduardo Alberti    º Data ³  26/03/2015 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX2 - Arquivos      ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMS197SX2  - Gerado por EXPORDIC / Upd. V.4.10.4 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS197SX2()

	Local aSX2      := {}

	dbSelectArea( "SX2" )
	SX2->( dbSetOrder( 1 ) )
	SX2->( dbGoTop() )
	cPath := SX2->X2_PATH
	cPath := IIf( Right( AllTrim( cPath ), 1 ) <> "\", PadR( AllTrim( cPath ) + "\", Len( cPath ) ), cPath )
	cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

	//
	// Tabela DDR
	//
	aAdd( aSX2, { ;
		'DDR'																, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'DDR'+cEmpr															, ; //X2_ARQUIVO
	'Etiquetas de Volume'												, ; //X2_NOME
	''																		, ; //X2_NOMESPA
	''																		, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'DDR_FILIAL+DDR_FILORI+DDR_CODETI'									, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	43																		} ) //X2_MODULO

	//
	// Tabela DDW
	//
	aAdd( aSX2, { ;
		'DDW'																, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'DDW'+cEmpr															, ; //X2_ARQUIVO
	'Movimento de Etiquetas'												, ; //X2_NOME
	''																		, ; //X2_NOMESPA
	''																		, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	'DDW_FILIAL+DDW_FILORI+DDW_CODETI+DTOS(DDW_DATMOV)+DDW_HORETI+DDW_CODUSR+DDW_STATUS+DDW_FILOCO+DDW_NUMOCO', ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	43																		} ) //X2_MODULO

Return(aSX2)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS197SX3º Autor ³ Eduardo Alberti    º Data ³  26/03/2015 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMS197SX3  - Gerado por EXPORDIC / Upd. V.4.10.4 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS197SX3()

	Local aSX3      	:= {}
	Local lSeek		:= .f.
	Local aOrds		:= {}
	
	//
	// Tabela DDR
	//
	aAdd( aSX3, { ;
		'DDR'																, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DDR_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("A1_FILIAL")[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial do Sistema'													, ; //X3_DESCRIC
	'Sucursal'																, ; //X3_DESCSPA
	'Branch of the System'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(65)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	''																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDR'																, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DDR_FILORI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("A1_FILIAL")[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fil.Ori.'																, ; //X3_TITULO
	'Suc.Ori.'																, ; //X3_TITSPA
	'Sourc Bran'															, ; //X3_TITENG
	'Filial de Origem'													, ; //X3_DESCRIC
	'Sucursal de origen'													, ; //X3_DESCSPA
	'Source Branch'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistCPO("SM0", cEmpAnt+M->DDR_FILORI)'							, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	'cFilAnt'																, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(151) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'S'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDR'																, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DDR_CODETI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod.Etiqueta'														, ; //X3_TITULO
	'Cod.Etiqueta'														, ; //X3_TITSPA
	'Label Code'															, ; //X3_TITENG
	'Codigo da Etiqueta'													, ; //X3_DESCRIC
	'Codigo de la etiqueta'												, ; //X3_DESCSPA
	'Label Code'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(151) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'S'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDR'																, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'DDR_FILNFC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("A1_FILIAL")[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial NFC.'															, ; //X3_TITULO
	'Suc.FactCl'															, ; //X3_TITSPA
	'NCF Branch'															, ; //X3_TITENG
	'Filial Nota Fis. Cliente'											, ; //X3_DESCRIC
	'Sucursal factura cliente'											, ; //X3_DESCSPA
	'Customer Invoice Branch'											, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	'DTC->DTC_FILORI'														, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDR'																, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'DDR_NUMNFC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	Posicione("SXG",1,"019","XG_SIZE")									, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Doc.Cliente'															, ; //X3_TITULO
	'Doc.Cliente'															, ; //X3_TITSPA
	'Cust Doc'																, ; //X3_TITENG
	'Doc.Cliente'															, ; //X3_DESCRIC
	'Doc.Cliente'															, ; //X3_DESCSPA
	'Customer Document'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	'DTC->DTC_NUMNFC'														, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'019'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDR'																, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'DDR_SERNFC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Serie Dc.Cli'														, ; //X3_TITULO
	'Serie doc.cl'														, ; //X3_TITSPA
	'Cust Doc Ser'														, ; //X3_TITENG
	'Serie Docto. Cliente'												, ; //X3_DESCRIC
	'Serie doc.cliente'													, ; //X3_DESCSPA
	'Customer Document Series'											, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	'DTC->DTC_SERNFC'														, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'S'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDR'																, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'DDR_LOTNFC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'No.Lote'																, ; //X3_TITULO
	'No.Lote'																, ; //X3_TITSPA
	'Batch No.'															, ; //X3_TITENG
	'No.Lote'																, ; //X3_DESCRIC
	'No.Lote'																, ; //X3_DESCSPA
	'Batch Number'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	'DTC->DTC_LOTNFC'														, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'N'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDR'																, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'DDR_CODPRO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	Posicione("SXG",1,"030","XG_SIZE")									, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod.Produto'															, ; //X3_TITULO
	'Cod.Producto'														, ; //X3_TITSPA
	'Prod Code'															, ; //X3_TITENG
	'Codigo do Produto'													, ; //X3_DESCRIC
	'Codigo del producto'												, ; //X3_DESCSPA
	'Product Code'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistCPO("SB1", M->DDR_CODPRO)'									, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'030'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDR'																, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'DDR_CLIREM'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	Posicione("SXG",1,"001","XG_SIZE")									, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Remetente'															, ; //X3_TITULO
	'Remitente'															, ; //X3_TITSPA
	'Recipient'															, ; //X3_TITENG
	'Cliente Remetente'													, ; //X3_DESCRIC
	'Cliente remitente'													, ; //X3_DESCSPA
	'Recipient Customer'													, ; //X3_DESCENG
	Posicione("SXG",1,"001","XG_PICTURE")								, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	'DTC->DTC_CLIREM'														, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(151) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'S'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDR'																, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'DDR_LOJREM'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	Posicione("SXG",1,"002","XG_SIZE")									, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Loja Remet.'															, ; //X3_TITULO
	'Tienda remit'														, ; //X3_TITSPA
	'Recip Store'															, ; //X3_TITENG
	'Loja Remetente'														, ; //X3_DESCRIC
	'Tienda remitente'													, ; //X3_DESCSPA
	'Recipient Store'														, ; //X3_DESCENG
	Posicione("SXG",1,"002","XG_PICTURE")								, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	'DTC->DTC_LOJREM'														, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(151) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'S'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDR'																, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'DDR_FIMP'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Flag de Imp.'														, ; //X3_TITULO
	'Flag de imp.'														, ; //X3_TITSPA
	'Print Flag'															, ; //X3_TITENG
	'Flag de Impressão'													, ; //X3_DESCRIC
	'Flag de impresion'													, ; //X3_DESCSPA
	'Printing Flag'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	'"0"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'0=Não Impresso;1=Impresso'											, ; //X3_CBOX
	'0=No impreso;1=Impreso'												, ; //X3_CBOXSPA
	'0=Not printed;1=Printed'											, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDR'																, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'DDR_STATUS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Status'																, ; //X3_TITULO
	'Estatus'																, ; //X3_TITSPA
	'Status'																, ; //X3_TITENG
	'Status da Etiqueta'													, ; //X3_DESCRIC
	'Estatus de la etiqueta'												, ; //X3_DESCSPA
	'Label Status'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'PERTENCE("0123456789ABCDEFG")'										, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'#RetDDRStat()'														, ; //X3_CBOX
	'#RetDDRStat()'														, ; //X3_CBOXSPA
	'#RetDDRStat()'														, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDR'																, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'DDR_ORIGEM'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Origem'																, ; //X3_TITULO
	'Origen'																, ; //X3_TITSPA
	'Source'																, ; //X3_TITENG
	'Origem da Etiqueta'													, ; //X3_DESCRIC
	'Origen de la etiqueta'												, ; //X3_DESCSPA
	'Label Source'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	"Pertence('01')"														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	"'1'"																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'0=Automático;1=Manual'												, ; //X3_CBOX
	'0=Automatico;1=Manual'												, ; //X3_CBOXSPA
	'0=Automatic;1=Manual'												, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

	

	aAdd( aSX3, { ;
		'DDR'																, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'DDR_SEQIMP'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Seq. Imp.'															, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Sequencia de Impressao'												, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'99999'																, ; //X3_PICTURE
	'Positivo()'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'N'																		} ) //X3_PYME

	//
	// Tabela DDW
	//
	aAdd( aSX3, { ;
		'DDW'																, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DDW_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("A1_FILIAL")[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial do Sistema'													, ; //X3_DESCRIC
	'Sucursal'																, ; //X3_DESCSPA
	'Branch of the System'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(65)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	''																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDW'																, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DDW_FILORI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("A1_FILIAL")[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fil.Ori.'																, ; //X3_TITULO
	'Suc.Orig.'															, ; //X3_TITSPA
	'Sourc Br'																, ; //X3_TITENG
	'Filial de Origem'													, ; //X3_DESCRIC
	'Sucursal de origen'													, ; //X3_DESCSPA
	'Source Branch'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(135) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'S'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDW'																, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DDW_FILATU'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("A1_FILIAL")[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial Atual'														, ; //X3_TITULO
	'Filial Atual'														, ; //X3_TITSPA
	'Filial Atual'														, ; //X3_TITENG
	'Filial Atual'														, ; //X3_DESCRIC
	'Filial Atual'														, ; //X3_DESCSPA
	'Filial Atual'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	'CFILANT'																, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	''																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDW'																, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'DDW_CODETI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod.Etiqueta'														, ; //X3_TITULO
	'Cod.Etiqueta'														, ; //X3_TITSPA
	'Label Cod'															, ; //X3_TITENG
	'Codigo da Etiqueta'													, ; //X3_DESCRIC
	'Codigo etiqueta'														, ; //X3_DESCSPA
	'Label Code'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(135) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'S'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDW'																, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'DDW_CODOPE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod.Operação'														, ; //X3_TITULO
	'Cod.Operac.'															, ; //X3_TITSPA
	'Oper Cod'																, ; //X3_TITENG
	'Codigo da Operação'													, ; //X3_DESCRIC
	'Codigo operacion'													, ; //X3_DESCSPA
	'Operation Code'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	"Pertence('01')"														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(135) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'0=Inclusão;1=Movimentação'											, ; //X3_CBOX
	'0=Inclusion;1=Movimiento'											, ; //X3_CBOXSPA
	'0=Addition;1=Transaction'											, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDW'																, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'DDW_FILVGM'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("A1_FILIAL")[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fil.Viagem'															, ; //X3_TITULO
	'Suc.Viaje'															, ; //X3_TITSPA
	'Trip Branch'															, ; //X3_TITENG
	'Filial da Viagem'													, ; //X3_DESCRIC
	'Sucursal del viaje'													, ; //X3_DESCSPA
	'Trip Branch'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'S'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDW'																, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'DDW_VIAGEM'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Viagem'																, ; //X3_TITULO
	'Viaje'																, ; //X3_TITSPA
	'Trip'																	, ; //X3_TITENG
	'Numero da Viagem'													, ; //X3_DESCRIC
	'Numero de viaje'														, ; //X3_DESCSPA
	'Trip Number'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'S'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDW'																, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'DDW_FILDOC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("A1_FILIAL")[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fil.Docto.'															, ; //X3_TITULO
	'Sucursal doc'														, ; //X3_TITSPA
	'Doc Branch'															, ; //X3_TITENG
	'Filial do documento'												, ; //X3_DESCRIC
	'Sucursal del documento'												, ; //X3_DESCSPA
	'Document branch'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'S'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDW'																, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'DDW_DOC'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	Posicione("SXG",1,"018","XG_SIZE")									, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Documento'															, ; //X3_TITULO
	'Documento'															, ; //X3_TITSPA
	'Document'																, ; //X3_TITENG
	'Numero do documento'												, ; //X3_DESCRIC
	'Numero del documento'												, ; //X3_DESCSPA
	'Document number'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'S'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDW'																, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'DDW_SERIE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Serie Docto.'														, ; //X3_TITULO
	'Serie Docto.'														, ; //X3_TITSPA
	'Inv. Series'															, ; //X3_TITENG
	'Serie do Documento'													, ; //X3_DESCRIC
	'Serie del documento'												, ; //X3_DESCSPA
	'Invoice Series'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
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
		'DDW'																, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'DDW_DATMOV'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Dt.Etiqueta'															, ; //X3_TITULO
	'Fch.Etiq.'															, ; //X3_TITSPA
	'label Dt'																, ; //X3_TITENG
	'Data da etiqueta'													, ; //X3_DESCRIC
	'Fecha etiqueta'														, ; //X3_DESCSPA
	'Label Date'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'S'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDW'																, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'DDW_HORETI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Hr.Etiqueta'															, ; //X3_TITULO
	'Hr.Etiqueta'															, ; //X3_TITSPA
	'Label Time'															, ; //X3_TITENG
	'Hora'																	, ; //X3_DESCRIC
	'Hora'																	, ; //X3_DESCSPA
	'Time'																	, ; //X3_DESCENG
	'99:99'																, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'S'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDW'																, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'DDW_CODUSR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod.Usuario'															, ; //X3_TITULO
	'Cod.Usuario'															, ; //X3_TITSPA
	'User Cod'																, ; //X3_TITENG
	'Codigo do usuário'													, ; //X3_DESCRIC
	'Codigo del usuario'													, ; //X3_DESCSPA
	'User Code'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'S'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDW'																, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'DDW_NOMUSR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nome Usuario'															, ; //X3_TITULO
	'Nombre usuar'															, ; //X3_TITSPA
	'User Name'																, ; //X3_TITENG
	'Nome Usuario'															, ; //X3_DESCRIC
	'Nombre usuario'														, ; //X3_DESCSPA
	'User Name'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'S'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDW'																, ; //X3_ARQUIVO
	'15'																	, ; //X3_ORDEM
	'DDW_FUNCAO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Func.Origem'															, ; //X3_TITULO
	'Func.origen'															, ; //X3_TITSPA
	'Source Role'															, ; //X3_TITENG
	'Funcao de Origem'														, ; //X3_DESCRIC
	'Funcion origen'														, ; //X3_DESCSPA
	'Source Role'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'S'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDW'																, ; //X3_ARQUIVO
	'16'																	, ; //X3_ORDEM
	'DDW_STATUS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Status'																, ; //X3_TITULO
	'Estatus'																, ; //X3_TITSPA
	'Status'																, ; //X3_TITENG
	'Status da Etiqueta'													, ; //X3_DESCRIC
	'Estatus de la etiqueta'												, ; //X3_DESCSPA
	'Label Status'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	"PERTENCE('0123456789ABCDEFG')"											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'#RetDDRStat()'															, ; //X3_CBOX
	'#RetDDRStat()'															, ; //X3_CBOXSPA
	'#RetDDRStat()'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
		'DDW'																, ; //X3_ARQUIVO
	'17'																	, ; //X3_ORDEM
	'DDW_CODOCO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod. Ocorre.'															, ; //X3_TITULO
	'Cod. Ocorre.'															, ; //X3_TITSPA
	'Cod. Ocorre.'															, ; //X3_TITENG
	'Codigo da Ocorrencia'													, ; //X3_DESCRIC
	'Codigo da Ocorrencia'													, ; //X3_DESCSPA
	'Codigo da Ocorrencia'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
	'DDW'																	, ; //X3_ARQUIVO
	'18'																	, ; //X3_ORDEM
	'DDW_DESOCO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc. Ocorr.'															, ; //X3_TITULO
	'Desc. Ocorr.'															, ; //X3_TITSPA
	'Desc. Ocorr.'															, ; //X3_TITENG
	'Descricao da Ocorrencia'												, ; //X3_DESCRIC
	'Descricao da Ocorrencia'												, ; //X3_DESCSPA
	'Descricao da Ocorrencia'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
	'IIF( !EMPTY(DDW->DDW_CODOCO), POSICIONE("DT2",1,FWXFILIAL("DT2")+DDW->DDW_CODOCO ,"DT2_DESCRI"),"")' , ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'N'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDW'																, ; //X3_ARQUIVO
	'19'																	, ; //X3_ORDEM
	'DDW_FILOCO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("A1_FILIAL")[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fil. Ocorre.'															, ; //X3_TITULO
	'Fil. Ocorre.'															, ; //X3_TITSPA
	'Fil. Ocorre.'															, ; //X3_TITENG
	'Filial da Ocorrencia'													, ; //X3_DESCRIC
	'Filial da Ocorrencia'													, ; //X3_DESCSPA
	'Filial da Ocorrencia'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
	'DDW'																	, ; //X3_ARQUIVO
	'20'																	, ; //X3_ORDEM
	'DDW_NUMOCO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Num. Ocorr.'															, ; //X3_TITULO
	'Num. Ocorr.'															, ; //X3_TITSPA
	'Num. Ocorr.'															, ; //X3_TITENG
	'Numero da Ocorrencia'													, ; //X3_DESCRIC
	'Numero da Ocorrencia'													, ; //X3_DESCSPA
	'Numero da Ocorrencia'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'N'																		} ) //X3_PYME
	
	lSeek := fSeekFld('DTA_STATUS')

	//
	// Tabela DTA
	//
	aAdd( aSX3, { ;
		'DTA'																, ; //X3_ARQUIVO
	Iif(lSeek,SX3->X3_ORDEM,fOrdTab(@aOrds,'DTA'))					, ; //X3_ORDEM
	'DTA_STATUS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	Iif(lSeek,SX3->X3_TAMANHO,1)										, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Pos. Carreg.'														, ; //X3_TITULO
	'Estatus'																, ; //X3_TITSPA
	'Status'																, ; //X3_TITENG
	'Posicao do Carregamento'											, ; //X3_DESCRIC
	'Estatus del cargamento'												, ; //X3_DESCSPA
	'Load Status'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	"Pertence('012345678')"												, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	'Iif(SuperGetMv( "MV_INTVENT" , .F. , .F.,  ),"1","0")'			, ; //X3_RELACAO
	''																		, ; //X3_F3
	Iif(lSeek,SX3->X3_NIVEL,1)											, ; //X3_NIVEL
	Chr(134) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	Iif(lSeek,SX3->X3_TRIGGER,'')										, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	Iif(lSeek,SX3->X3_VLDUSER,'')											, ; //X3_VLDUSER
	'#RetDTAStat()'															, ; //X3_CBOX
	'#RetDTAStat()'															, ; //X3_CBOXSPA
	'#RetDTAStat()'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	Iif(lSeek,SX3->X3_FOLDER,'')										, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

	lSeek := fSeekFld('DTA_ETIIMP')

	aAdd( aSX3, { ;
		'DTA'																, ; //X3_ARQUIVO
	Iif(lSeek,SX3->X3_ORDEM,fOrdTab(@aOrds,'DTA'))					, ; //X3_ORDEM
	'DTA_ETIIMP'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	Iif(lSeek,SX3->X3_TAMANHO,1)										, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Etiq.Imp?'															, ; //X3_TITULO
	'Etiq.Imp?'															, ; //X3_TITSPA
	'Etiq.Imp?'															, ; //X3_TITENG
	'Etiq.de Conf.Imp?'													, ; //X3_DESCRIC
	'Etiq.de Conf.Imp?'													, ; //X3_DESCSPA
	'Etiq.de Conf.Imp?'													, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'Pertence("123")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)			, ; //X3_USADO
	"'3'"																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	Iif(lSeek,SX3->X3_NIVEL,1)											, ; //X3_NIVEL
	Chr(134) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	Iif(lSeek,SX3->X3_TRIGGER,'')										, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	Iif(lSeek,SX3->X3_VLDUSER,'')										, ; //X3_VLDUSER
	'1=Sim;2=Nao;3=Nao Utiliza'											, ; //X3_CBOX
	'1=Sim;2=Nao;3=Nao Utiliza'											, ; //X3_CBOXSPA
	'1=Sim;2=Nao;3=Nao Utiliza'											, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	Iif(lSeek,SX3->X3_FOLDER,'')										, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

	lSeek := fSeekFld('DTA_FLDCEV')

	aAdd( aSX3, { ;
		'DTA'																, ; //X3_ARQUIVO
	Iif(lSeek,SX3->X3_ORDEM,fOrdTab(@aOrds,'DTA'))					, ; //X3_ORDEM
	'DTA_FLDCEV'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("A1_FILIAL")[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fil Des Even'														, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Filial Descarga Eventual'											, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	Iif(lSeek,SX3->X3_NIVEL,1)											, ; //X3_NIVEL
	Chr(150) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	Iif(lSeek,SX3->X3_TRIGGER,'')										, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	Iif(lSeek,SX3->X3_VLDUSER,'')										, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'033'																	, ; //X3_GRPSXG
	Iif(lSeek,SX3->X3_FOLDER,'')										, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

	lSeek := fSeekFld('DTA_FILDOC') //--> Específico Para Informar Campo X3_TRIGGER = 'S' (Novo Gatilho)

	aAdd( aSX3, { ;
	'DTA'																	, ; //X3_ARQUIVO
	Iif(lSeek,SX3->X3_ORDEM,fOrdTab(@aOrds,'DTA'))					, ; //X3_ORDEM
	'DTA_FILDOC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("A1_FILIAL")[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fil.Docto.'															, ; //X3_TITULO
	'Suc. Dcto.'															, ; //X3_TITSPA
	'Doc. branch'															, ; //X3_TITENG
	'Filial do Documento'												, ; //X3_DESCRIC
	'Sucursal del Documento'												, ; //X3_DESCSPA
	'Document branch'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'TmsA210Val()'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DL6'																	, ; //X3_F3
	Iif(lSeek,SX3->X3_NIVEL,1)											, ; //X3_NIVEL	
	Chr(147) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	Iif(lSeek,SX3->X3_VLDUSER,'')										, ; //X3_VLDUSER	
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'TMSA210Whe()'														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'033'																	, ; //X3_GRPSXG
	Iif(lSeek,SX3->X3_FOLDER,'')										, ; //X3_FOLDER	
	'N'																		} ) //X3_PYME

	lSeek := fSeekFld('DTA_DOC') //--> Específico Para Informar Campo X3_TRIGGER = 'S' (Novo Gatilho)

	aAdd( aSX3, { ;
		'DTA'																, ; //X3_ARQUIVO
	Iif(lSeek,SX3->X3_ORDEM,fOrdTab(@aOrds,'DTA'))					, ; //X3_ORDEM	
	'DTA_DOC'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	Iif(lSeek,SX3->X3_TAMANHO,9)										, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'No.Docto.'															, ; //X3_TITULO
	'Nº Dcto.'																, ; //X3_TITSPA
	'Doc. number'															, ; //X3_TITENG
	'Numero do Documento'												, ; //X3_DESCRIC
	'Numero de Documento'												, ; //X3_DESCSPA
	'Document number'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'TmsA210Val()'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	Iif(lSeek,SX3->X3_NIVEL,1)											, ; //X3_NIVEL	
	Chr(131) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	Iif(lSeek,SX3->X3_VLDUSER,'')										, ; //X3_VLDUSER	
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'TMSA210Whe()'														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'018'																	, ; //X3_GRPSXG
	Iif(lSeek,SX3->X3_FOLDER,'')										, ; //X3_FOLDER	
	'N'																		} ) //X3_PYME

	lSeek := fSeekFld('DTA_SERIE') //--> Específico Para Informar Campo X3_TRIGGER = 'S' (Novo Gatilho)

	aAdd( aSX3, { ;
		'DTA'																, ; //X3_ARQUIVO
	Iif(lSeek,SX3->X3_ORDEM,fOrdTab(@aOrds,'DTA'))					, ; //X3_ORDEM	
	'DTA_SERIE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	Iif(lSeek,SX3->X3_TAMANHO,3)										, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Serie Docto.'														, ; //X3_TITULO
	'Serie Docto.'														, ; //X3_TITSPA
	'Docum.Series'														, ; //X3_TITENG
	'Serie do Documento'													, ; //X3_DESCRIC
	'Serie Documento'														, ; //X3_DESCSPA
	'Document series'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'TmsA210Val()'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	Iif(lSeek,SX3->X3_NIVEL,1)											, ; //X3_NIVEL	
	Chr(131) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	Iif(lSeek,SX3->X3_VLDUSER,'')										, ; //X3_VLDUSER	
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'TMSA210Whe()'														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	Iif(lSeek,SX3->X3_FOLDER,'')										, ; //X3_FOLDER	
	'N'																		} ) //X3_PYME

	//
	// Tabela DTC
	//

	lSeek := fSeekFld('DTC_NUMNFC')
	
	aAdd( aSX3, { ;
		'DTC'																, ; //X3_ARQUIVO
	Iif(lSeek,SX3->X3_ORDEM,fOrdTab(@aOrds,'DTC'))					, ; //X3_ORDEM
	'DTC_NUMNFC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	Posicione("SXG",1,"019","XG_SIZE")									, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Doc.Cliente'															, ; //X3_TITULO
	'Doc.Cliente'															, ; //X3_TITSPA
	'Doc.Customer'														, ; //X3_TITENG
	'Doc.Cliente'															, ; //X3_DESCRIC
	'Doc.Cliente'															, ; //X3_DESCSPA
	'Doc.Customer'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'TMSA050NF()'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	Iif(lSeek,SX3->X3_NIVEL,1)											, ; //X3_NIVEL
	Chr(147) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	Iif(lSeek,SX3->X3_TRIGGER,'')										, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	Iif(lSeek,SX3->X3_VLDUSER,'')										, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'TMSA050Whe()'														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'019'																	, ; //X3_GRPSXG
	Iif(lSeek,SX3->X3_FOLDER,'1')										, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

	lSeek := fSeekFld('DTC_SERNFC')

	aAdd( aSX3, { ;
		'DTC'																, ; //X3_ARQUIVO
	Iif(lSeek,SX3->X3_ORDEM,fOrdTab(@aOrds,'DTC'))					, ; //X3_ORDEM
	'DTC_SERNFC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	Iif(lSeek,SX3->X3_TAMANHO,3)										, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Serie Dc.Cli'														, ; //X3_TITULO
	'Serie Dc.Cli'														, ; //X3_TITSPA
	'Cust.Ser.Doc'														, ; //X3_TITENG
	'Serie Docto. Cliente'												, ; //X3_DESCRIC
	'Serie Docto. Cliente'												, ; //X3_DESCSPA
	'Series Customer Doc.'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'TMSA050NF()'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	Iif(lSeek,SX3->X3_NIVEL,1)											, ; //X3_NIVEL
	Chr(150) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	Iif(lSeek,SX3->X3_TRIGGER,'')										, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	Iif(lSeek,SX3->X3_VLDUSER,'')										, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'TMSA050Whe()'														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	Iif(lSeek,SX3->X3_FOLDER,'')										, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

	lSeek := fSeekFld('DTC_CLIREM')

	aAdd( aSX3, { ;
		'DTC'																, ; //X3_ARQUIVO
	Iif(lSeek,SX3->X3_ORDEM,fOrdTab(@aOrds,'DTC'))					, ; //X3_ORDEM
	'DTC_CLIREM'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	Posicione("SXG",1,"001","XG_SIZE")									, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Remetente'															, ; //X3_TITULO
	'Remitente'															, ; //X3_TITSPA
	'Sender'																, ; //X3_TITENG
	'Remetente'															, ; //X3_DESCRIC
	'Remitente'															, ; //X3_DESCSPA
	'Sender'																, ; //X3_DESCENG
	Posicione("SXG",1,"001","XG_PICTURE")								, ; //X3_PICTURE
	'TMSA050Vld() .And. TMSA050NF() .And. TMSA050EDI()'				, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(144)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SA1'																	, ; //X3_F3
	Iif(lSeek,SX3->X3_NIVEL,1)											, ; //X3_NIVEL
	Chr(147) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	Iif(lSeek,SX3->X3_TRIGGER,'')										, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	Iif(lSeek,SX3->X3_VLDUSER,'')										, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'TMSA050Whe()'														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'001'																	, ; //X3_GRPSXG
	Iif(lSeek,SX3->X3_FOLDER,'')										, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

	lSeek := fSeekFld('DTC_LOJREM')

	aAdd( aSX3, { ;
		'DTC'																, ; //X3_ARQUIVO
	Iif(lSeek,SX3->X3_ORDEM,fOrdTab(@aOrds,'DTC'))					, ; //X3_ORDEM
	'DTC_LOJREM'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	Posicione("SXG",1,"002","XG_SIZE")									, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Loja Remet.'															, ; //X3_TITULO
	'Tda Remit.'															, ; //X3_TITSPA
	'Send.Unit'															, ; //X3_TITENG
	'Loja Remetente'														, ; //X3_DESCRIC
	'Tienda Remitente'													, ; //X3_DESCSPA
	'Sender Unit'															, ; //X3_DESCENG
	Posicione("SXG",1,"002","XG_PICTURE")								, ; //X3_PICTURE
	'TMSA050Vld() .And. TMSA050NF() .And. TMSA050EDI()'				, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(144)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	Iif(lSeek,SX3->X3_NIVEL,1)											, ; //X3_NIVEL
	Chr(147) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	Iif(lSeek,SX3->X3_TRIGGER,'')										, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	Iif(lSeek,SX3->X3_VLDUSER,'')										, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'TMSA050Whe()'														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'002'																	, ; //X3_GRPSXG
	Iif(lSeek,SX3->X3_FOLDER,'') 										, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

	lSeek := fSeekFld('DTC_QTDETI')

	aAdd( aSX3, { ;
		'DTC'																, ; //X3_ARQUIVO
	Iif(lSeek,SX3->X3_ORDEM,fOrdTab(@aOrds,'DTC'))					, ; //X3_ORDEM
	'DTC_QTDETI'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	TAMSX3("DTC_QTDVOL")[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Qtd.Etiquet.'														, ; //X3_TITULO
	'Ctd.Etiquet'															, ; //X3_TITSPA
	'Label Qty'															, ; //X3_TITENG
	'Quantidade de Etiquetas'											, ; //X3_DESCRIC
	'Cantidad de etiquetas'												, ; //X3_DESCSPA
	'Label Quantity'														, ; //X3_DESCENG
	'99999'																, ; //X3_PICTURE
	'Positivo()  .AND. TMSA050Vld()'									, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	Iif(lSeek,SX3->X3_NIVEL,1)											, ; //X3_NIVEL
	Chr(150) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	Iif(lSeek,SX3->X3_TRIGGER,'')										, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	Iif(lSeek,SX3->X3_VLDUSER,'')										, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	Iif(lSeek,SX3->X3_FOLDER,'')										, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

	lSeek := fSeekFld('DTC_CNFCOL')
	
	aAdd( aSX3, { ;
	'DTC'																    , ; //X3_ARQUIVO
	Iif(lSeek,SX3->X3_ORDEM,fOrdTab(@aOrds,'DTC'))							, ; //X3_ORDEM
	'DTC_CNFCOL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Conf. Colet.'															, ; //X3_TITULO
	'Conf. Colle.'															, ; //X3_TITSPA
	'Conf. Colle.'															, ; //X3_TITENG
	'Conferencia por Coletor'												, ; //X3_DESCRIC
	'Conferencia por Collector'												, ; //X3_DESCSPA
	'Conference by Collector'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'0=Não Utiliza;1=Utiliza'												, ; //X3_CBOX
	'0=No utiliza;1=Usa'													, ; //X3_CBOXSPA
	'0=Not used;1=Used'														, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

	lSeek := fSeekFld('DTC_QTDVOL')
	//
	// Tabela DTC --> Específico Para Informar Campo X3_TRIGGER = 'S' (Novo Gatilho)
	//
	aAdd( aSX3, { ;
		'DTC'																, ; //X3_ARQUIVO
	Iif(lSeek,SX3->X3_ORDEM,fOrdTab(@aOrds,'DTC'))					, ; //X3_ORDEM
	'DTC_QTDVOL'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	Iif(lSeek,SX3->X3_TAMANHO,5)										, ; //X3_TAMANHO
	Iif(lSeek,SX3->X3_DECIMAL,0)										, ; //X3_DECIMAL
	'Qtd.Volumes'															, ; //X3_TITULO
	'Cant.Volum.'															, ; //X3_TITSPA
	'Vol. Amt.'															, ; //X3_TITENG
	'Qtd.Volumes'															, ; //X3_DESCRIC
	'Cant.Volumenes'														, ; //X3_DESCSPA
	'Amt.Volume'															, ; //X3_DESCENG
	Iif(lSeek,SX3->X3_PICTURE,'99999')									, ; //X3_PICTURE
	Iif(lSeek,SX3->X3_VALID,'Positivo() .And. TMSA050Vld()')		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(154) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	Iif(lSeek,SX3->X3_VLDUSER,'')										, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	Iif(lSeek,SX3->X3_WHEN,'')											, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	Iif(lSeek,SX3->X3_FOLDER,'1')										, ; //X3_FOLDER
	'S'																		} ) //X3_PYME
	

	//
	// Tabela DTP
	//
	lSeek := fSeekFld('DTP_STATUS')
	
	aAdd( aSX3, { ;
		'DTP'																, ; //X3_ARQUIVO
	Iif(lSeek,SX3->X3_ORDEM,fOrdTab(@aOrds,'DTP'))					, ; //X3_ORDEM
	'DTP_STATUS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	Iif(lSeek,SX3->X3_TAMANHO,'1')										, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Status Lote'															, ; //X3_TITULO
	'Estatus Lote'														, ; //X3_TITSPA
	'Batch Status'														, ; //X3_TITENG
	'Status do Lote'														, ; //X3_DESCRIC
	'Estatus del Lote'													, ; //X3_DESCSPA
	'Batch Status'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("1234567")'												, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)			, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	Iif(lSeek,SX3->X3_NIVEL,1)											, ; //X3_NIVEL
	Chr(146) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	Iif(lSeek,SX3->X3_TRIGGER,'')										, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	Iif(lSeek,SX3->X3_VLDUSER,'')										, ; //X3_VLDUSER
	'1=Aberto;2=Digitado;3=Calculado;4=Bloqueado;5=Erro de Gravacao;6=Bloqueado p.conferência;7=Bloqueado p.falha', ; //X3_CBOX
	'1=Pendiente;2=Digitado;3=Calculado;4=Bloqueado;5=Error de Grabacion'		, ; //X3_CBOXSPA
	'1=Open;2=Typed;3=Calculated;4=Blocked;5=Write Error'			, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	Iif(lSeek,SX3->X3_FOLDER,'')										, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

	//
	// Tabela DDU
	//
	
	lSeek := fSeekFld('DDU_CODIGO')	
	
	aAdd( aSX3, { ;
	'DDU'																	, ; //X3_ARQUIVO
	Iif(lSeek,SX3->X3_ORDEM,fOrdTab(@aOrds,'DDU'))							, ; //X3_ORDEM
	'DDU_CODIGO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	20																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Codigo'																, ; //X3_TITULO
	'Codigo'																, ; //X3_TITSPA
	'Codigo'																, ; //X3_TITENG
	'Codigo da Entidade Bloqu.'												, ; //X3_DESCRIC
	'Codigo da Entidade Bloqu.'												, ; //X3_DESCSPA
	'Codigo da Entidade Bloqu.'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	Iif(lSeek,SX3->X3_NIVEL,1)												, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	Iif(lSeek,SX3->X3_TRIGGER,'')											, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	Iif(lSeek,SX3->X3_VLDUSER,'')											, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	Iif(lSeek,SX3->X3_FOLDER,'')											, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
	// Tabela DTQ
	lSeek := fSeekFld('DTQ_CNFCOL')
	
	aAdd( aSX3, { ;
	'DTQ'																    , ; //X3_ARQUIVO
	Iif(lSeek,SX3->X3_ORDEM,fOrdTab(@aOrds,'DTQ'))							, ; //X3_ORDEM
	'DTQ_CNFCOL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Conf. Colet.'															, ; //X3_TITULO
	'Conf. Colle.'															, ; //X3_TITSPA
	'Conf. Colle.'															, ; //X3_TITENG
	'Conferencia por Coletor'												, ; //X3_DESCRIC
	'Conferencia por Collector'												, ; //X3_DESCSPA
	'Conference by Collector'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'0=Não Utiliza;1=Utiliza'												, ; //X3_CBOX
	'0=No utiliza;1=Usa'													, ; //X3_CBOXSPA
	'0=Not used;1=Used'														, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME
	
Return(aSX3)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS197SIX º Autor ³ Eduardo Alberti    º Data ³  06/07/2015 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SIX - Indices       ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMS197SIX   - Gerado por EXPORDIC / Upd. V.4.10.4 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS197SIX()

	Local aSIX      := {}

	//
	// Tabela DDR
	//
	aAdd( aSIX, { ;
		'DDR'																		, ; //INDICE
	'1'																				, ; //ORDEM
	'DDR_FILIAL+DDR_FILORI+DDR_CODETI'											, ; //CHAVE
	'Fil.Ori. + Cod.Etiqueta'													, ; //DESCRICAO
	'Suc.Ori. + Cod.Etiqueta'													, ; //DESCSPA
	'Sourc Bran + Label Code'													, ; //DESCENG
	'S'																				, ; //PROPRI
	''																				, ; //F3
	''																				, ; //NICKNAME
	'S'																				} ) //SHOWPESQ

	aAdd( aSIX, { ;
		'DDR'																		, ; //INDICE
	'2'																				, ; //ORDEM
	'DDR_FILIAL+DDR_FILNFC+DDR_NUMNFC+DDR_SERNFC+DDR_LOTNFC+DDR_CODPRO'	, ; //CHAVE
	'Filial NFC. + Doc.Cliente + Serie Dc.Cli + No.Lote + Cod.Produto'		, ; //DESCRICAO
	'Suc.FactCl + Doc.Cliente + Serie doc.cl + No.Lote + Cod.Producto'		, ; //DESCSPA
	'NCF Branch + Cust Doc + Cust Doc Ser + Batch No. + Prod Code'			, ; //DESCENG
	'S'																				, ; //PROPRI
	''																				, ; //F3
	''																				, ; //NICKNAME
	'S'																				} ) //SHOWPESQ

	aAdd( aSIX, { ;
		'DDR'																		, ; //INDICE
	'3'																				, ; //ORDEM
	'DDR_FILIAL+DDR_CODETI'														, ; //CHAVE
	'Cod.Etiqueta'																, ; //DESCRICAO
	'Cod.Etiqueta'																, ; //DESCSPA
	'Label Code'																	, ; //DESCENG
	'S'																				, ; //PROPRI
	''																				, ; //F3
	''																				, ; //NICKNAME
	'S'																				} ) //SHOWPESQ

	aAdd( aSIX, { ;
		'DDR'																		, ; //INDICE
	'4'																				, ; //ORDEM
	'DDR_FILIAL+DDR_FILORI+DDR_LOTNFC'											, ; //CHAVE
	'Fil.Ori. + No.Lote'															, ; //DESCRICAO
	'Suc.Ori. + No.Lote'															, ; //DESCSPA
	'Sourc Bran + Batch No.'														, ; //DESCENG
	'S'																				, ; //PROPRI
	''																				, ; //F3
	''																				, ; //NICKNAME
	'S'																				} ) //SHOWPESQ

	//
	// Tabela DDW
	//
	aAdd( aSIX, { ;
		'DDW'																		, ; //INDICE
	'1'																				, ; //ORDEM
	'DDW_FILIAL+DDW_FILORI+DDW_CODETI+DTOS(DDW_DATMOV)+DDW_HORETI+DDW_CODUSR+DDW_STATUS+DDW_FILOCO+DDW_NUMOCO', ; //CHAVE
	'Fil.Ori. + Cod.Etiqueta + Dt.Etiqueta + Hr.Etiqueta + Cod.Usuario + St + Fil.Oco + Num.Oco'		, ; //DESCRICAO
	'Suc.Orig. + Cod.Etiqueta + Fch.Etiq. + Hr.Etiqueta + Cod.Usuario + Est'		, ; //DESCSPA
	'Sourc Br + Label Cod + label Dt + Label Time + User Cod + Status'				, ; //DESCENG
	'S'																				, ; //PROPRI
	''																				, ; //F3
	''																				, ; //NICKNAME
	'S'																				} ) //SHOWPESQ

	aAdd( aSIX, { ;
		'DDW'																		, ; //INDICE
	'2'																				, ; //ORDEM
	'DDW_FILIAL+DDW_FILVGM+DDW_VIAGEM'												, ; //CHAVE
	'Fil.Viagem + Viagem'															, ; //DESCRICAO
	'Suc.Viaje + Viaje'																, ; //DESCSPA
	'Trip Branch + Trip'															, ; //DESCENG
	'S'																				, ; //PROPRI
	''																				, ; //F3
	''																				, ; //NICKNAME
	'S'																				} ) //SHOWPESQ
	
	aAdd( aSIX, { ;
		'DDW'																		, ; //INDICE
	'3'																				, ; //ORDEM
	'DDW_FILIAL+DDW_FILOCO+DDW_NUMOCO'												, ; //CHAVE
	'Fil. Ocorre.+Num. Ocorr.'														, ; //DESCRICAO
	'Suc.Ocurre. + Num. Ocurr.'														, ; //DESCSPA
	'Trip Occurr. + Occur. Numb.'													, ; //DESCENG
	'S'																				, ; //PROPRI
	''																				, ; //F3
	''																				, ; //NICKNAME
	'S'																				} ) //SHOWPESQ

Return(aSIX)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS197SX6º Autor ³ Eduardo Alberti    º Data ³  06/07/2015 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX6 - Parâmetros    ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMS197SX6   - Gerado por EXPORDIC / Upd. V.4.10.4 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS197SX6()

	Local aSX6      := {}


Return(aSX6)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS197SX7 º Autor ³ Eduardo Alberti   º Data ³  06/07/2015 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX7 - Gatilhos      ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMS197SX7   - Gerado por EXPORDIC / Upd. V.4.10.4 EFS      ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS197SX7()

	Local aSX7      := {}

	//
	// Campo DTA_DOC
	//
	aAdd( aSX7, { ;
		'DTA_DOC'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	"Iif(FindFunction('A210CarImp'),A210CarImp(),)"					, ; //X7_REGRA
	'DTA_ETIIMP'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	''																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

	//
	// Campo DTA_FILDOC
	//
	aAdd( aSX7, { ;
		'DTA_FILDOC'														, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	"Iif(FindFunction('A210CarImp'),A210CarImp(),)"					, ; //X7_REGRA
	'DTA_ETIIMP'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	''																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

	//
	// Campo DTA_SERIE
	//
	aAdd( aSX7, { ;
		'DTA_SERIE'														, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	"Iif(FindFunction('A210CarImp'),A210CarImp(),)"					, ; //X7_REGRA
	'DTA_ETIIMP'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	''																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

	//
	// Campo DTC_QTDVOL
	//

	aAdd( aSX7, { ;
		'DTC_QTDVOL'														, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'M->DTC_QTDVOL'														, ; //X7_REGRA
	'DTC_QTDETI'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	'DTC'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	'A050VldQEt()'															} ) //X7_CONDIC

	
Return(aSX7)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS197SXA º Autor ³ Eduardo Alberti   º Data ³  06/07/2015 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SXA - Pastas        ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMS197SXA   - Gerado por EXPORDIC / Upd. V.4.10.4 EFS      ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS197SXA()

	Local aSXA      := {}

	//
	// Tabela DTC
	//
	/*
	aAdd( aSXA, { ;
	'DTC'																	, ; //XA_ALIAS
	'1'																		, ; //XA_ORDEM
	'Documento'																, ; //XA_DESCRIC
	'Documento'																, ; //XA_DESCSPA
	'Document'																, ; //XA_DESCENG
	'S'																		} ) //XA_PROPRI

	aAdd( aSXA, { ;
	'DTC'																	, ; //XA_ALIAS
	'2'																		, ; //XA_ORDEM
	'Coleta/Entrega'														, ; //XA_DESCRIC
	'Recoleccion/Entrega'													, ; //XA_DESCSPA
	'Collect./Deliv.'														, ; //XA_DESCENG
	'S'																		} ) //XA_PROPRI
	*/

Return(aSXA)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS197SXB º Autor ³ Eduardo Alberti   º Data ³  06/07/2015 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SXB - Consultas Pad ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMS197SXB   - Gerado por EXPORDIC / Upd. V.4.10.4 EFS      ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS197SXB()

	Local aSXB      := {}

	//
	// Consulta DTCDDR
	//
	aAdd( aSXB, { ;
		'DTCDDR'															, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Busca Produtos da NC'													, ; //XB_DESCRI
	'Busqueda Prod de NC'													, ; //XB_DESCSPA
	'NC Product Search'														, ; //XB_DESCENG
	'DTC'																	} ) //XB_CONTEM

	aAdd( aSXB, { ;
		'DTCDDR'															, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'.T.'																		} ) //XB_CONTEM
	
	aAdd( aSXB, { ;
		'DTCDDR'															, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'A055ProdNF()'															} ) //XB_CONTEM
	
	//
	// Consulta CB5TMS
	//
	aAdd( aSXB, { ;
		'CB5TMS'																, ; //XB_ALIAS
		'1'																		, ; //XB_TIPO
		'01'																	, ; //XB_SEQ
		'DB'																	, ; //XB_COLUNA
		'Locais de Impressão'													, ; //XB_DESCRI
		'Locales de Impres'														, ; //XB_DESCSPA
		'Print Locations'														, ; //XB_DESCENG
		'CB5A'																	} ) //XB_CONTEM
	
	aAdd( aSXB, { ;
		'CB5TMS'																, ; //XB_ALIAS
		'2'																		, ; //XB_TIPO
		'01'																	, ; //XB_SEQ
		'01'																	, ; //XB_COLUNA
		'Filial + Codigo'														, ; //XB_DESCRI
		'Sucursal + Codigo'														, ; //XB_DESCSPA
		'Branch + Code'															, ; //XB_DESCENG
		''																		} ) //XB_CONTEM
	
	aAdd( aSXB, { ;
		'CB5TMS'																, ; //XB_ALIAS
		'3'																		, ; //XB_TIPO
		'01'																	, ; //XB_SEQ
		'01'																	, ; //XB_COLUNA
		'Cadastra Novo'															, ; //XB_DESCRI
		'Incluye Nuevo'															, ; //XB_DESCSPA
		'Add New'																, ; //XB_DESCENG
		'01'																	} ) //XB_CONTEM
	
	aAdd( aSXB, { ;
		'CB5TMS'																, ; //XB_ALIAS
		'4'																		, ; //XB_TIPO
		'01'																	, ; //XB_SEQ
		'01'																	, ; //XB_COLUNA
		'Filial'																, ; //XB_DESCRI
		'Sucursal'																, ; //XB_DESCSPA
		'Branch'																, ; //XB_DESCENG
		'CB5_FILIAL'															} ) //XB_CONTEM
	
	aAdd( aSXB, { ;
		'CB5TMS'																, ; //XB_ALIAS
		'4'																		, ; //XB_TIPO
		'01'																	, ; //XB_SEQ
		'02'																	, ; //XB_COLUNA
		'Codigo'																, ; //XB_DESCRI
		'Codigo'																, ; //XB_DESCSPA
		'Code'																	, ; //XB_DESCENG
		'CB5_CODIGO'															} ) //XB_CONTEM
	
	aAdd( aSXB, { ;
		'CB5TMS'																, ; //XB_ALIAS
		'4'																		, ; //XB_TIPO
		'01'																	, ; //XB_SEQ
		'03'																	, ; //XB_COLUNA
		'Descrição'																, ; //XB_DESCRI
		'Descripcion'															, ; //XB_DESCSPA
		'Description'															, ; //XB_DESCENG
		'CB5_DESCRI'															} ) //XB_CONTEM
	
	aAdd( aSXB, { ;
		'CB5TMS'																, ; //XB_ALIAS
		'4'																		, ; //XB_TIPO
		'01'																	, ; //XB_SEQ
		'04'																	, ; //XB_COLUNA
		'Modelo'																, ; //XB_DESCRI
		'Modelo'																, ; //XB_DESCSPA
		'Model'																	, ; //XB_DESCENG
		'CB5_MODELO'															} ) //XB_CONTEM
	
	aAdd( aSXB, { ;
		'CB5TMS'																, ; //XB_ALIAS
		'5'																		, ; //XB_TIPO
		'01'																	, ; //XB_SEQ
		''																		, ; //XB_COLUNA
		''																		, ; //XB_DESCRI
		''																		, ; //XB_DESCSPA
		''																		, ; //XB_DESCENG
		'CB5->CB5_CODIGO'														} ) //XB_CONTEM
	
	aAdd( aSXB, { ;
		'CB5TMS'																, ; //XB_ALIAS
		'9'																		, ; //XB_TIPO
		'01'																	, ; //XB_SEQ
		'AC'																	, ; //XB_COLUNA
		''																		, ; //XB_DESCRI
		''																		, ; //XB_DESCSPA
		''																		, ; //XB_DESCENG
		'RTMSR29'																} ) //XB_CONTEM

Return(aSXB)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³TMS11R197Desº Autor ³ Eduardo Alberti  º Data ³  06/07/2015 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Retorna a Descricao do Update                              ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³TMS11R197Des- Gerado por EXPORDIC / Upd. V.4.10.4 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R197Des()

	Local aRet := {}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ ESTRUTURA DO ARRAY aRET:                                             ³
	//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
	//³ aRet[01] - (C) Nome da Function                                      ³
	//³ aRet[02] - (C) Descritivo do Update                                  ³
	//³ aRet[03] - (L) Situacao para determinar se o Update ja foi executado ³
	//³ aRet[04] - (C) Projeto Lógico                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAdd( aRet, "TMS11R197")
	aAdd( aRet, "Integração TMS X EAI (Mensagem Unica - Pack Locator).")
	aAdd( aRet, .F.  )//AliasInDic("DDR") .And. AliasInDic("DDW")
	aAdd( aRet, "BETA01" )	//-- Verificar
	aAdd( aRet, "" )

Return( aRet )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³TMS197HLP º Autor ³ Eduardo Alberti    º Data ³  07/07/2015 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao dos Helps de Campos    ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMS197HLP  - Gerado por EXPORDIC / Upd. V.4.10.4 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS197HLP( )

	Local aHlpPor   := {}
	Local aHlpEng   := {}
	Local aHlpSpa   := {}

	//
	// Helps Tabela DDR
	//
	aHlpPor := {}
	aAdd( aHlpPor, 'Filial do Sistema' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDR_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Filial de Origem da Etiqueta.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDR_FILORI", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Codigo da etiqueta de volumes gerado' )
	aAdd( aHlpPor, 'automaticamente pelo sistema.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDR_CODETI", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Recebe a Filial correspondente a Nota' )
	aAdd( aHlpPor, 'Fiscal do Cliente.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDR_FILNFC", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Numero da nota fiscal do cliente que' )
	aAdd( aHlpPor, 'utilizara a etiqueta.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDR_NUMNFC", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Serie da nota fiscal do cliente que' )
	aAdd( aHlpPor, 'utilizara a etiqueta.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDR_SERNFC", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Recebe o Numero do Lote da Nota Fiscal' )
	aAdd( aHlpPor, 'de Cliente' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDR_LOTNFC", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Codigo do produto da nota fiscal que foi' )
	aAdd( aHlpPor, 'gerado a etiqueta.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDR_CODPRO", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Codigo do cliente emissor da nota fiscal' )
	aAdd( aHlpPor, 'que utilizará a etiqueta.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDR_CLIREM", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Loja do cliente emissor da nota fiscal' )
	aAdd( aHlpPor, 'que utilizará a etiqueta.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDR_LOJREM", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Flag que indica se a etiqueta já foi' )
	aAdd( aHlpPor, 'impressa.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDR_FIMP  ", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Status da etiqueta:' )
	aAdd( aHlpPor, '0=Sem Conferência' )
	aAdd( aHlpPor, '1=Aguardando Conferência NF' )
	aAdd( aHlpPor, '2=Em Conferência' )
	aAdd( aHlpPor, '3=Conferido NF' )
	aAdd( aHlpPor, '4=Falha Conferência NF' )
	aAdd( aHlpPor, '5=Aguard.Envio Carregamento' )
	aAdd( aHlpPor, '6=Aguardando Conferência Carregamento' )
	aAdd( aHlpPor, '7=Carregado' )
	aAdd( aHlpPor, '8=Falha Carregamento' )
	aAdd( aHlpPor, '9=Aguardando Envio Descarregamento' )
	aAdd( aHlpPor, 'A=Aguardando Conferência Descarregamento' )
	aAdd( aHlpPor, 'B=Descarregado' )
	aAdd( aHlpPor, 'C=Falha Descarregamento' )
	aAdd( aHlpPor, 'D=Carregado com Falha' )
	aAdd( aHlpPor, 'E=Descarregado com Falha' )
	aAdd( aHlpPor, 'F=Entregue' )
	aAdd( aHlpPor, 'G=Não Entregue' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDR_STATUS", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Origem da geração da etiqueta.' )
	aAdd( aHlpPor, '0=Automatíco' )
	aAdd( aHlpPor, '1=Manual' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDR_ORIGEM", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Recebe a Sequencia de Impressão da' )
	aAdd( aHlpPor, 'Etiqueta.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDR_SEQIMP", aHlpPor, aHlpEng, aHlpSpa, .T. )

	//
	// Helps Tabela DDW
	//
	aHlpPor := {}
	aAdd( aHlpPor, 'Filial do Sistema.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDW_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Filial de Origem da etiqueta.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDW_FILORI", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Código da etiqueta de volumes gerado' )
	aAdd( aHlpPor, 'automaticamente pelo sistema, referente ' )
	aAdd( aHlpPor, 'a tabela DDR (Etiquetas de Volume).' )
	
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDW_CODETI", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Operação realizada na etiqueta:' )
	aAdd( aHlpPor, '0=Inclusão.' )
	aAdd( aHlpPor, '1=Movimentação.' )                
	  
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDW_CODOPE", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Filial da Viagem onde o volume da' )
	aAdd( aHlpPor, 'etiqueta foi embarcado.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDW_FILVGM", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Viagem onde o volume da' )
	aAdd( aHlpPor, 'etiqueta foi embarcado.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDW_VIAGEM", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Filial do documento onde o volume da' )
	aAdd( aHlpPor, 'etiqueta foi inserido.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDW_FILDOC", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Numero do documento onde o volume da' )
	aAdd( aHlpPor, 'etiqueta foi inserido.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDW_DOC   ", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Serie do documento onde o volume da' )
	aAdd( aHlpPor, 'etiqueta foi inserido.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDW_SERIE ", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Data em que o registro de etiqueta foi' )
	aAdd( aHlpPor, 'gerado.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDW_DATMOV", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Hora em que o registro de etiqueta foi' )
	aAdd( aHlpPor, 'gerado.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDW_HORETI", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Código do usuário responsável pela' )
	aAdd( aHlpPor, 'movimentação da etiqueta.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDW_CODUSR", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Nome do usuário responsável pela ' )
	aAdd( aHlpPor, 'movimentação do registro da etiqueta.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDW_NOMUSR", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Recebe a Função pela qual originou a' )
	aAdd( aHlpPor, 'manutenção da Etiqueta.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDW_FUNCAO", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Status da Etiqueta' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDW_STATUS", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Filial Atual Do Sistema.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDW_FILATU", aHlpPor, aHlpEng, aHlpSpa, .T. )
	
	aHlpPor := {}
	aAdd( aHlpPor, 'Recebe o Código da Ocorrência informada' )
	aAdd( aHlpPor, 'na integração do EAI, após a' )
	aAdd( aHlpPor, 'conferencia de Etiquetas, no caso de' )
	aAdd( aHlpPor, 'falha.' )
	aHlpEng := {}
	aHlpSpa := {}
	PutHelp( "PDDW_CODOCO", aHlpPor, aHlpEng, aHlpSpa, .T. )
	
	aHlpPor := {}
	aAdd( aHlpPor, 'Recebe a Descrição da Ocorrência.' )
	aHlpEng := {}
	aHlpSpa := {}
	PutHelp( "PDDW_DESOCO", aHlpPor, aHlpEng, aHlpSpa, .T. )
	
	aHlpPor := {}
	aAdd( aHlpPor, 'Recebe a Filial da Ocorrência gerada' )
	aAdd( aHlpPor, 'após a liberação de bloqueio de viagem' )
	aAdd( aHlpPor, 'referente a uma Falha de Conferencia de' )
	aAdd( aHlpPor, 'Etiquetas ou a da Ocorrência gerada na ' )
	aAdd( aHlpPor, 'Chegada da Viagem de Entrega.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDW_FILOCO", aHlpPor, aHlpEng, aHlpSpa, .T. )
	
	aHlpPor := {}
	aAdd( aHlpPor, 'Recebe o número da Ocorrência gerada' )
	aAdd( aHlpPor, 'após a liberação de bloqueio de viagem' )
	aAdd( aHlpPor, 'referente a uma Falha de Conferencia de' )
	aAdd( aHlpPor, 'Etiquetas ou a da Ocorrência gerada na ' )
	aAdd( aHlpPor, 'Chegada da Viagem de Entrega.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDW_NUMOCO", aHlpPor, aHlpEng, aHlpSpa, .T. )

	//
	// Helps Tabela DTA
	//
	aHlpPor := {}
	aAdd( aHlpPor, 'Posição do Carregamento, utilizado  ' )
	aAdd( aHlpPor, 'para a integração com o PackLocator.' )
	aAdd( aHlpPor, 'Status:                             ' )
	aAdd( aHlpPor, '0=Não Utiliza                       ' )
	aAdd( aHlpPor, '1=Aguardando Carregamento           ' )
	aAdd( aHlpPor, '2=Carregado                         ' )
	aAdd( aHlpPor, '3=Aguardando Descarregamento        ' )
	aAdd( aHlpPor, '4=Falha Carregamento                ' )
	aAdd( aHlpPor, '5=Descarregado                      ' )
	aAdd( aHlpPor, '6=Falha Descarregamento             ' )
	aAdd( aHlpPor, '7=Carregado com Falha               ' )
	aAdd( aHlpPor, '8=Descarregado com Falha            ' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDTA_STATUS", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Exibe se todas as etiqueta do documento' )
	aAdd( aHlpPor, 'se encontram impressa.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDTA_ETIIMP", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Recebe a Filial de Descarga para chegada ' )
	aAdd( aHlpPor, 'Eventual.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDTA_FLDCEV", aHlpPor, aHlpEng, aHlpSpa, .T. )

	//
	// Helps Tabela DTC
	//
	aHlpPor := {}
	aAdd( aHlpPor, 'Informe o No. do documento do cliente' )
	aAdd( aHlpPor, 'para Transporte.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDTC_NUMNFC", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Informe a Série do Documento do Cliente' )
	aAdd( aHlpPor, 'para Transporte.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDTC_SERNFC", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Informe o Código do Cliente Remetente.' )
	aAdd( aHlpPor, 'Caso o Remetente tenha mais de uma' )
	aAdd( aHlpPor, 'Inscrição Estadual cadastrada, será' )
	aAdd( aHlpPor, 'exibida uma lista contendo as' )
	aAdd( aHlpPor, 'inscrições disponiveis, permitindo a' )
	aAdd( aHlpPor, 'escolha da    inscrição desejada. Caso' )
	aAdd( aHlpPor, 'não seja       selecionada nenhuma' )
	aAdd( aHlpPor, 'inscrição da lista, o campo será' )
	aAdd( aHlpPor, 'preenchido com a inscrição do cadastro' )
	aAdd( aHlpPor, 'do cliente.                 Poderão' )
	aAdd( aHlpPor, 'existir Notas Fiscais enviadas  por EDI' )
	aAdd( aHlpPor, '(Electronic Data Interchange);  Neste' )
	aAdd( aHlpPor, 'caso, ao informar o remetente' )
	aAdd( aHlpPor, 'seráexibida uma lista contendo as Notas' )
	aAdd( aHlpPor, 'Fiscais que foram transmitidas pelo' )
	aAdd( aHlpPor, 'Remetente. Nesta lista, poderão ser' )
	aAdd( aHlpPor, 'selecionadas várias Notas Fiscais do' )
	aAdd( aHlpPor, 'Remetente para o mesmo destinatário e' )
	aAdd( aHlpPor, 'mesmo produto; Após a seleção, os dados' )
	aAdd( aHlpPor, 'de todas as Notas Fiscais do Cliente' )
	aAdd( aHlpPor, 'serão preenchidas automaticamente.' )
	aAdd( aHlpPor, 'Sua localidade poderá determinar a' )
	aAdd( aHlpPor, 'Origem do Frete.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDTC_CLIREM", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Loja do Cliente Remetente.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDTC_LOJREM", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Quantidade de etiquetas que serão' )
	aAdd( aHlpPor, 'impressas.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDTC_QTDETI", aHlpPor, aHlpEng, aHlpSpa, .T. )
	
	aHlpPor := {}
	aAdd( aHlpPor, 'Indica se haverá conferencia no coletor ' )
	aAdd( aHlpPor, 'de dados para a nota digitada.')
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDTC_CNFCOL", aHlpPor, aHlpEng, aHlpSpa, .T. )
	//
	// Helps Tabela DTP
	//
	aHlpPor := {}
	aAdd( aHlpPor, 'Este campo será atualizado' )
	aAdd( aHlpPor, 'automaticamente mudando o status de' )
	aAdd( aHlpPor, 'acordo com as movimentações que' )
	aAdd( aHlpPor, 'ocorrerem com o lote.' )
	aAdd( aHlpPor, 'Os valores possíveis são:' )
	aAdd( aHlpPor, '1 - Em Aberto:' )
	aAdd( aHlpPor, 'Ao incluir um lote o status ficará em' )
	aAdd( aHlpPor, 'aberto.' )
	aAdd( aHlpPor, '2 - Digitado:' )
	aAdd( aHlpPor, 'Após a digitação de todas as notas' )
	aAdd( aHlpPor, 'fiscais do lote, o status ficará' )
	aAdd( aHlpPor, 'digitado. Nesta situação, o lote estará' )
	aAdd( aHlpPor, 'apto para ser calculado o frete das' )
	aAdd( aHlpPor, 'notas fiscais envolvidas.' )
	aAdd( aHlpPor, '3 - Calculado:' )
	aAdd( aHlpPor, 'Após o cálculo do frete de um lote, o' )
	aAdd( aHlpPor, 'status ficará calculado.' )
	aAdd( aHlpPor, '4 - Bloqueado:' )
	aAdd( aHlpPor, 'Caso tenha ocorrido bloqueio de' )
	aAdd( aHlpPor, 'crédito,comercial ou operacional durante' )
	aAdd( aHlpPor, 'o      cálculo do frete para algumas' )
	aAdd( aHlpPor, 'notas     fiscais de clientes envolvidos' )
	aAdd( aHlpPor, 'no lote, o status ficará bloqueado.' )
	aAdd( aHlpPor, 'Neste caso   são gerados documentos que' )
	aAdd( aHlpPor, 'não estavam  bloqueados e os que estavam' )
	aAdd( aHlpPor, 'ficarão     aguardando uma liberação.' )
	aAdd( aHlpPor, 'Após          liberação, as notas' )
	aAdd( aHlpPor, 'fiscais bloqueadas  poderão ser' )
	aAdd( aHlpPor, 'recalculadas na opção de    recálculo.' )
	aAdd( aHlpPor, '5 - Erro de' )
	aAdd( aHlpPor, 'gravação:                   Caso tenha' )
	aAdd( aHlpPor, 'ocorrido algum erro durante agravação da' )
	aAdd( aHlpPor, 'nota fiscal digitada, o     status do' )
	aAdd( aHlpPor, 'lote ficará com erro de       gravação.' )
	aAdd( aHlpPor, 'Neste caso, o problema deveráser' )
	aAdd( aHlpPor, 'resolvido: estornar a nota e' )
	aAdd( aHlpPor, 'digita-la novamente.' )
	aAdd( aHlpPor, 'Existe ainda a possibilidade de efetuar' )
	aAdd( aHlpPor, 'a digitação do lote determinando um' )
	aAdd( aHlpPor, 'serviço que deverá conter tarefas e' )
	aAdd( aHlpPor, 'atividades relacionadas à conferência' )
	aAdd( aHlpPor, 'dolote. Isto é feito através do' )
	aAdd( aHlpPor, 'parâmetro MV_SVCLOT (Serviço de' )
	aAdd( aHlpPor, 'conferência do    lote). Isto' )
	aAdd( aHlpPor, 'possibilita, por exemplo,   informar  o' )
	aAdd( aHlpPor, 'tempo e o funcionário       envolvido na' )
	aAdd( aHlpPor, 'conferência do lote.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDTP_STATUS", aHlpPor, aHlpEng, aHlpSpa, .T. )

	//
	// Helps Tabela DTQ
	//
	aHlpPor := {}
	aAdd( aHlpPor, 'Indica se haverá conferencia no coletor ' )
	aAdd( aHlpPor, 'de dados para a viagem digitada.')
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDTQ_CNFCOL", aHlpPor, aHlpEng, aHlpSpa, .T. )
	
Return {}
//-----------------------------------------------------------
/*/{Protheus.doc} TMSAtuSx1
@author	: Eduardo Alberti
@descricao	: Cria Grupo De Perguntas No SX1
@since		: 23/Jul/2015
@using		: TmsP11R1
@sample	: TMSAtuSx1()
@version	: 1.0
/*/
//-----------------------------------------------------------
Static Function TMSAtuSx1()

	Local aArea    := GetArea()
	Local aAreaDic := SX1->( GetArea() )
	Local aEstrut  := {}
	Local aStruDic := SX1->( dbStruct() )
	Local aDados   := {}
	Local nI       := 0
	Local nJ       := 0
	Local nTam1    := Len( SX1->X1_GRUPO )
	Local nTam2    := Len( SX1->X1_ORDEM )

	aEstrut := { "X1_GRUPO"  , "X1_ORDEM"  , "X1_PERGUNT", "X1_PERSPA" , "X1_PERENG" , "X1_VARIAVL", "X1_TIPO"   , ;
		"X1_TAMANHO", "X1_DECIMAL", "X1_PRESEL" , "X1_GSC"    , "X1_VALID"  , "X1_VAR01"  , "X1_DEF01"  , ;
		"X1_DEFSPA1", "X1_DEFENG1", "X1_CNT01"  , "X1_VAR02"  , "X1_DEF02"  , "X1_DEFSPA2", "X1_DEFENG2", ;
		"X1_CNT02"  , "X1_VAR03"  , "X1_DEF03"  , "X1_DEFSPA3", "X1_DEFENG3", "X1_CNT03"  , "X1_VAR04"  , ;
		"X1_DEF04"  , "X1_DEFSPA4", "X1_DEFENG4", "X1_CNT04"  , "X1_VAR05"  , "X1_DEF05"  , "X1_DEFSPA5", ;
		"X1_DEFENG5", "X1_CNT05"  , "X1_F3"     , "X1_PYME"   , "X1_GRPSXG" , "X1_HELP"   , "X1_PICTURE", ;
		"X1_IDFIL"   }

	//
	// Perguntas RTMSR29
	//
	aAdd( aDados, {'RTMSR29','1','Data de Movimentacao De ?','¿De Fecha de movimiento ?','Transaction Date From ?','MV_CH1','D',8,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
	aAdd( aDados, {'RTMSR29','2','Data de Movimentacao Ate ?','¿A Fecha de movimiento ?','Transaction Date To ?','MV_CH2','D',8,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
	aAdd( aDados, {'RTMSR29','3','Cliente Remetente De ?','¿De cliente remitente ?','Issue Client From ?','MV_CH3','C',6,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','','','','','SA1','','001','','',''} )
	aAdd( aDados, {'RTMSR29','4','Loja Remetente De ?','¿A cliente remitente ?','Issue Store From ?','MV_CH4','C',2,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','','','','','','','002','','',''} )
	aAdd( aDados, {'RTMSR29','5','Cliente Remetente Ate ?','¿A cliente remitente ?','Issue Client To ?','MV_CH5','C',6,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','','','','','SA1','','001','','',''} )
	aAdd( aDados, {'RTMSR29','6','Loja Remetente Ate ?','¿A tienda remitente ?','Issue Store To ?','MV_CH6','C',2,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','','','','','','','','002','','',''} )
	aAdd( aDados, {'RTMSR29','7','Codigo da Etiqueta De ?','¿De codigo de etiqueta ?','Label Code From ?','MV_CH7','C',10,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
	aAdd( aDados, {'RTMSR29','8','Codigo da Etiqueta Ate ?','¿A codigo de etiqueta ?','Label Code To ?','MV_CH8','C',10,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
	aAdd( aDados, {'RTMSR29','9','Filial NFC De ?','¿De sucursal FactC ?','NFC Branch From ?','MV_CH9','C',2,0,0,'G','','MV_PAR09','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
	aAdd( aDados, {'RTMSR29','10','Codigo NFC De ?','¿De codigo FactC ?','NFC Code From ?','MV_CHA','C',9,0,0,'G','','MV_PAR10','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
	aAdd( aDados, {'RTMSR29','11','Serie NFC De ?','¿De serie FactC ?','NFC Series From ?','MV_CHB','C',3,0,0,'G','','MV_PAR11','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
	aAdd( aDados, {'RTMSR29','12','Filial NFC Ate ?','¿A sucursal FactC ?','NFC Branch To ?','MV_CHC','C',2,0,0,'G','','MV_PAR12','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
	aAdd( aDados, {'RTMSR29','13','Codigo NFC Ate ?','¿A codigo FactC ?','NFC Code To ?','MV_CHD','C',9,0,0,'G','','MV_PAR13','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
	aAdd( aDados, {'RTMSR29','14','Serie NFC Ate ?','¿A serie FactC ?','NFC Series To ?','MV_CHE','C',3,0,0,'G','','MV_PAR14','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
	aAdd( aDados, {'RTMSR29','15','Ordenacao ?','¿Orden ?','Order ?','MV_CHF','C',1,0,0,'C','','MV_PAR15','Nota+Produto','Factura+Product','Invoice+Product','','','Cli.Rem+NFC+Prd','Cli.Rem+FactC+P','Rem.Cli+NFC+Prd','','','Produto','Producto','Product','','','','','','','','','','','','','','','','',''} )
	
	//
	// Atualizando dicionário
	//
	dbSelectArea( "SX1" )
	SX1->( dbSetOrder( 1 ) )

	For nI := 1 To Len( aDados )
		If !SX1->( dbSeek( PadR( aDados[nI][1], nTam1 ) + PadR( aDados[nI][2], nTam2 ) ) )
			RecLock( "SX1", .T. )
			For nJ := 1 To Len( aDados[nI] )
				If aScan( aStruDic, { |aX| PadR( aX[1], 10 ) == PadR( aEstrut[nJ], 10 ) } ) > 0
					SX1->( FieldPut( FieldPos( aEstrut[nJ] ), aDados[nI][nJ] ) )
				EndIf
			Next nJ
			MsUnLock()
		EndIf
	Next nI

	// Atualiza Helps
	AtuSX1Hlp()

	RestArea( aAreaDic )
	RestArea( aArea )

Return NIL

//-----------------------------------------------------------
/*/{Protheus.doc} AtuSX1Hlp
@author	: Eduardo Alberti
@descricao	: Funcao de processamento da gravacao dos Helps de Perguntas
@since		: 23/Jul/2015
@using		: TmsP11R1
@sample	: AtuSX1Hlp()
@version	: 1.0
/*/
//-----------------------------------------------------------
Static Function AtuSX1Hlp()

	//Local aHlpPor   := {}
	//Local aHlpEng   := {}
	//Local aHlpSpa   := {}

	//
	// Helps Perguntas RTMSR29
	//

Return NIL
//-----------------------------------------------------------
/*/{Protheus.doc} fOrdTab
@author	: Eduardo Alberti
@descricao	: Controla Sequencia Dos Novos Campos No SX3
@since		: 08/Jul/2015
@using		: TmsP11R1
@sample	: fOrdTab(aOrds,cTab)
@version	: 1.0
/*/
//-----------------------------------------------------------
Static Function fOrdTab(aOrds,cTab)

	Local aArea:= GetArea()
	Local cOrd := "00"
	Local nPos := 0
	
	//-- Proteção Contra Erro Da Rotina
	If aOrds == Nil .Or. cTab == Nil .Or. Empty(cTab)
		Return('00')
	EndIf
	
	cTab := Upper(Alltrim(cTab))				//-- Formata Variavel
	nPos := aScan(aOrds ,{|x| x[1] == cTab })	//-- Verifica No Vetor

	If nPos == 0

		cOrd := "00"
		dbSelectArea("SX3")
		SX3->(DbSetOrder(1))
		SX3->(MsSeek(cTab + "z" ,.T.))
		SX3->(dbSkip(-1))
		If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == cTab
			cOrd  := SX3->X3_ORDEM
		EndIf
		
		cOrd := Val(RetAsc(cOrd,2,.F.)) + 1 	//-- Converte Ordem Em Numerico e Soma Um
		cOrd := RetAsc(Str(cOrd),2,.T.)			//-- Reconverte Em Asc o Numero
		
		aAdd(aOrds,{cTab,cOrd})
			
	Else
	
		aOrds[nPos,2] := Soma1(aOrds[nPos,2],2)
		cOrd := aOrds[nPos,2]
	
	EndIf

	RestArea(aArea)

Return(cOrd)
//-----------------------------------------------------------
/*/{Protheus.doc} fSeekFld
@author	: Eduardo Alberti
@descricao	: Posiciona Tabela SX3 No Campo Informado
@since		: 08/Jul/2015
@using		: TmsP11R1
@sample	: fSeekFld(cField)
@version	: 1.0
/*/
//-----------------------------------------------------------
Static Function fSeekFld(cField)

	Local lSeek := .f.

	DbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	If SX3->(MsSeek(PadR(cField,nTamCpo)))
		lSeek := .t.
	EndIf
	
Return(lSeek) //-- Devolve Com SX3 Posicionado
