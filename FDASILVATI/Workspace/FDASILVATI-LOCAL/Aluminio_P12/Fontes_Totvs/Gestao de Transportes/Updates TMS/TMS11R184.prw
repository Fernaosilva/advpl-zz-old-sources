#INCLUDE "PROTHEUS.CH"
#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS11R184º Autor ³ Eduardo Alberti    º Data ³  13/11/2014 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Atualizações referente Incompatibilidades de Produtos.     ³±±
±±º          ³ VERSAO COMPLETA TABELAS DDS,DDT,DDU,DDV,DDX,DDY            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ UPDFST     - Gerado por EXPORDIC / Upd. V.4.10.4 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R184()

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
//³ aRet[08] - Array com os dados SX6                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	TMS11R184Des()

	aRet[1] := TMS184SX2()
	aRet[2] := TMS184SIX()
	aRet[3] := TMS184SX3()
	aRet[4] := TMS184SX5()
	aRet[5] := TMS184SX7()
	//aRet[6] := TMS184SXA()	//-- No TMS os Parametros Sao Criados Manualmente
	aRet[7] := TMS184SXB()

	TMS184HLP() // Atualização Helps Campos

Return( aRet )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS184SX2º Autor ³ TOTVS Protheus     º Data ³  26/03/2015 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX2 - Arquivos      ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMS184SX2  - Gerado por EXPORDIC / Upd. V.4.10.4 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS184SX2()
	Local aSX2      := {}

	dbSelectArea( "SX2" )
	SX2->( dbSetOrder( 1 ) )
	SX2->( dbGoTop() )
	cPath := SX2->X2_PATH
	cPath := IIf( Right( AllTrim( cPath ), 1 ) <> "\", PadR( AllTrim( cPath ) + "\", Len( cPath ) ), cPath )
	cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

	//
	// Tabela DDS
	//
	aAdd( aSX2, { ;
		'DDS'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'DDS'+cEmpr																, ; //X2_ARQUIVO
	'Classes De Risco'														, ; //X2_NOME
	'Clases de riesgo'														, ; //X2_NOMESPA
	'Risk Class'															, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'DDS_FILIAL+DDS_CLRISC'													, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	43																		} ) //X2_MODULO

	//
	// Tabela DDT
	//
	aAdd( aSX2, { ;
		'DDT'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'DDT'+cEmpr																, ; //X2_ARQUIVO
	'Divergencias Das Classes Risco'										, ; //X2_NOME
	'Divergencias de clases riesgo'											, ; //X2_NOMESPA
	'Risk Class Divergences'												, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'DDT_FILIAL+DDT_RISCOP+DDT_GREMBP+DDT_RISCOI+DDT_GREMBI'				, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	43																		} ) //X2_MODULO

	//
	// Tabela DDU
	//
	aAdd( aSX2, { ;
		'DDU'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'DDU'+cEmpr																, ; //X2_ARQUIVO
	'Registros De Bloqueios TMS'											, ; //X2_NOME
	'Registros de bloqueos TMS'												, ; //X2_NOMESPA
	'TMS Block Registrations'												, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'E'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'DDU_FILIAL+DDU_ALIAS+DDU_CHAVE+DDU_TIPBLQ+STR(DDU_NIVBLQ)'				, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	43																		} ) //X2_MODULO

	//
	// Tabela DDV
	//
	aAdd( aSX2, { ;
		'DDV'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'DDV'+cEmpr																, ; //X2_ARQUIVO
	'Rotinas X Bloqueios'													, ; //X2_NOME
	'Proced. vs. Bloqueos'													, ; //X2_NOMESPA
	'Routine x Block'														, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'DDV_FILIAL+DDV_ROTINA+DDV_CODBLQ'										, ; //X2_UNICO
	'C'																		, ; //X2_MODOEMP
	'C'																		, ; //X2_MODOUN
	43																		} ) //X2_MODULO

	//
	// Tabela DDX
	//
	aAdd( aSX2, { ;
		'DDX'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'DDX'+cEmpr																, ; //X2_ARQUIVO
	'Regras Liberação Por Rotina'											, ; //X2_NOME
	'Reglas autorizac.por proced.'											, ; //X2_NOMESPA
	'Release Rules by Routine'												, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'E'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'DDX_FILIAL+DDX_ROTINA'													, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	43																		} ) //X2_MODULO

	//
	// Tabela DDY
	//
	aAdd( aSX2, { ;
		'DDY'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'DDY'+cEmpr																, ; //X2_ARQUIVO
	'Aprovadores TMS'														, ; //X2_NOME
	'Aprobadores TMS'														, ; //X2_NOMESPA
	'TMS Approvers'															, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'E'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'DDY_FILIAL+DDY_USUARI+DDY_ROTINA'										, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	43																		} ) //X2_MODULO

Return(aSx2)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS184SX3º Autor ³ TOTVS Protheus     º Data ³  26/03/2015 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMS184SX3  - Gerado por EXPORDIC / Upd. V.4.10.4 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS184SX3()
	Local aSX3      := {}

	//
	// Tabela DDS
	//
	aAdd( aSX3, { ;
		'DDS'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DDS_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("A1_FILIAL")[1]												, ; //X3_TAMANHO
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
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDS'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DDS_CLRISC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Clas.Risco'															, ; //X3_TITULO
	'Clas.Riesgo'															, ; //X3_TITSPA
	'Risk Class'															, ; //X3_TITENG
	'Codigo Classificacao Risc'												, ; //X3_DESCRIC
	'Codigo clasificacion Ries'												, ; //X3_DESCSPA
	'Risk Classification Code'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistChav("DDS") .And. FreeForUse("DDS",M->DDS_CLRISC)'				, ; //X3_VALID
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
	'N'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDS'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DDS_DESCRI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	200																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Descricao'																, ; //X3_TITULO
	'Descripcion'															, ; //X3_TITSPA
	'Description'															, ; //X3_TITENG
	'Descricao Classe Risco'												, ; //X3_DESCRIC
	'Descripcion Clase Riesgo'												, ; //X3_DESCSPA
	'Risk Class Description'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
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
	'N'																		} ) //X3_PYME

	//
	// Tabela DDT
	//
	aAdd( aSX3, { ;
		'DDT'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DDT_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("A1_FILIAL")[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial Do Sistema'														, ; //X3_DESCRIC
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
	'N'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDT'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DDT_RISCOP'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Risco Princ.'															, ; //X3_TITULO
	'Riesgo Princ'															, ; //X3_TITSPA
	'Main Risk'																, ; //X3_TITENG
	'Risco Principal'														, ; //X3_DESCRIC
	'Riesgo principal'														, ; //X3_DESCSPA
	'Main Risk'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("DDS")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DDS'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(151) + Chr(192)														, ; //X3_RESERV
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
	'Inclui'																, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDT'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DDT_DESCRP'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	100																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Descr. Princ'															, ; //X3_TITULO
	'Descr. Princ'															, ; //X3_TITSPA
	'Mn. Desc.'																, ; //X3_TITENG
	'Descricao Cod. Principal'												, ; //X3_DESCRIC
	'Descripcion Cod. Princip'												, ; //X3_DESCSPA
	'Main Cd Desc'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'IIF(!INCLUI,POSICIONE("DDS",1,XFILIAL("DDS") + DDT->DDT_RISCOP,"DDS_DESCRI")," ")', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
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
	'Posicione("DDS",1,xFilial("DDS") + DDT->DDT_RISCOP,"DDS_DESCRI")'		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDT'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'DDT_GREMBP'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Grp.Embalag.'															, ; //X3_TITULO
	'Grp.Embala.'															, ; //X3_TITSPA
	'Pck.Grp'																, ; //X3_TITENG
	'Grupo Embalagem Principal'												, ; //X3_DESCRIC
	'Grupo Embalaje Principal'												, ; //X3_DESCSPA
	'Main Packaging Group'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio() .Or. (ExistCpo("SX5","LX"+M->DDT_GREMBP) .And. DDTPosVl())'	, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'XLX'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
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
	'Inclui'																, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDT'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'DDT_DCEMBP'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc.Emb.Pr.'															, ; //X3_TITULO
	'Desc.Emb.Pr.'															, ; //X3_TITSPA
	'Mn.Pck.Desc.'															, ; //X3_TITENG
	'Decr. Embalagem Principal'												, ; //X3_DESCRIC
	'Descr. Embalaje Principal'												, ; //X3_DESCSPA
	'Main Packaging Desc'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'IIF(!INCLUI,POSICIONE("SX5",1,XFILIAL("SX5")+"LX"+DDT->DDT_GREMBP,"X5_DESCRI")," ")', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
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
	'Posicione("SX5",1,xFilial("SX5")+"LX"+DDT->DDT_GREMBP,"X5_DESCRI")'	, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDT'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'DDT_RISCOI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Risco Incomp'															, ; //X3_TITULO
	'Riesgo Incom'															, ; //X3_TITSPA
	'Incp. Risk'															, ; //X3_TITENG
	'Risco Incompativel'													, ; //X3_DESCRIC
	'Riesgo incompatible'													, ; //X3_DESCSPA
	'Incompatible Risk'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("DDS")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DDS'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(151) + Chr(192)														, ; //X3_RESERV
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
	'N'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDT'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'DDT_DESCRI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	100																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Descr.Incomp'															, ; //X3_TITULO
	'Descr.Incomp'															, ; //X3_TITSPA
	'Imc.Desc.'																, ; //X3_TITENG
	'Descricao Cod.Incompativ.'												, ; //X3_DESCRIC
	'Descripcion Cod.Incompat.'												, ; //X3_DESCSPA
	'Imcompat Cd Desc'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'IIF(!INCLUI,POSICIONE("DDS",1,XFILIAL("DDS") + DDT->DDT_RISCOI,"DDS_DESCRI")," ")', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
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
	'Posicione("DDS",1,xFilial("DDS") + DDT->DDT_RISCOI,"DDS_DESCRI")'		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDT'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'DDT_GREMBI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Gr.Emb.Incom'															, ; //X3_TITULO
	'Gr.Emb.Incom'															, ; //X3_TITSPA
	'Inc.Pck.Grp'															, ; //X3_TITENG
	'Grupo Emb. Incompativel'												, ; //X3_DESCRIC
	'Grupo Emb. Incompatible'												, ; //X3_DESCSPA
	'Incompatible Packaging Gr'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio() .Or. ExistCpo("SX5","LX"+M->DDT_GREMBI)'						, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'XLX'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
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
	'N'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDT'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'DDT_DCEMBI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc.Emb.Inc'															, ; //X3_TITULO
	'Desc.Emb.Inc'															, ; //X3_TITSPA
	'Inc.Pck.Desc'															, ; //X3_TITENG
	'Descr. Embalagem Incompat'												, ; //X3_DESCRIC
	'Descr. Embalaje Incompat.'												, ; //X3_DESCSPA
	'Incompat Packaging Desc'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'IIF(!INCLUI,POSICIONE("SX5",1,XFILIAL("SX5")+"LX"+DDT->DDT_GREMBI,"X5_DESCRI")," ")', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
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
	'Posicione("SX5",1,xFilial("SX5")+"LX"+DDT->DDT_GREMBI,"X5_DESCRI")'	, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

	//
	// Tabela DDU
	//
	aAdd( aSX3, { ;
		'DDU'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DDU_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("A1_FILIAL")[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'End'																	, ; //X3_TITENG
	'Filial Do Sistema'														, ; //X3_DESCRIC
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
	'N'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDU'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DDU_FILORI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("A1_FILIAL")[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fil.Origem'															, ; //X3_TITULO
	'Fil.Origem'															, ; //X3_TITSPA
	'Fil.Origem'															, ; //X3_TITENG
	'Fil.Origem'															, ; //X3_DESCRIC
	'Fil.Origem'															, ; //X3_DESCSPA
	'Fil.Origem'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDU'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DDU_SEQ'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Sequencia'																, ; //X3_TITULO
	'Secuencia'																, ; //X3_TITSPA
	'Sequence'																, ; //X3_TITENG
	'Sequencia Exibicao'													, ; //X3_DESCRIC
	'Secuencia exibicion'													, ; //X3_DESCSPA
	'Display Sequence'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(151) + Chr(192)														, ; //X3_RESERV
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
	'N'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDU'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'DDU_ROTINA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Rotina Gerac'															, ; //X3_TITULO
	'Rutina Gener'															, ; //X3_TITSPA
	'Rtne Gnrtd'															, ; //X3_TITENG
	'Rotina Que Gerou Bloqueio'												, ; //X3_DESCRIC
	'Rutina que genero bloqueo'												, ; //X3_DESCSPA
	'Routine Generating Blocka'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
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
	'N'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDU'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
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
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDU'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'DDU_STATUS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Status'																, ; //X3_TITULO
	'Estatus'																, ; //X3_TITSPA
	'Status'																, ; //X3_TITENG
	'Status Do Registro'													, ; //X3_DESCRIC
	'Estatus del registro'													, ; //X3_DESCSPA
	'Registration Status'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(151) + Chr(192)														, ; //X3_RESERV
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
	'N'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDU'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'DDU_TIPBLQ'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo Bloq.'															, ; //X3_TITULO
	'Tipo Bloq.'															, ; //X3_TITSPA
	'Blck Type'																, ; //X3_TITENG
	'Tipo Bloqueio'															, ; //X3_DESCRIC
	'Tipo Bloqueo'															, ; //X3_DESCSPA
	'Blockage Type'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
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
	'N'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDU'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'DDU_NIVBLQ'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nivel Bloqu.'															, ; //X3_TITULO
	'Nivel Bloqu.'															, ; //X3_TITSPA
	'Nivel Bloqu.'															, ; //X3_TITENG
	'Nivel Bloqueio'														, ; //X3_DESCRIC
	'Nivel Bloqueio'														, ; //X3_DESCSPA
	'Nivel Bloqueio'														, ; //X3_DESCENG
	'9'																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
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
	''																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDU'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'DDU_USRBLQ'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'ID Usuario'															, ; //X3_TITULO
	'ID Usuario'															, ; //X3_TITSPA
	'User ID'																, ; //X3_TITENG
	'ID Usuario Gerou Bloqueio'												, ; //X3_DESCRIC
	'ID Usuario genero bloqueo'												, ; //X3_DESCSPA
	'ID User Generated Blockag'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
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
	'N'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDU'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'DDU_NOMBLQ'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nome Usuario'															, ; //X3_TITULO
	'Nomb Usuario'															, ; //X3_TITSPA
	'User Name'																, ; //X3_TITENG
	'Nome Usuario Bloqueio'													, ; //X3_DESCRIC
	'Nombre Usuario Bloqueo'												, ; //X3_DESCSPA
	'Blockage User Name'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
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
	'N'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDU'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'DDU_DATBLQ'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Data Blq'																, ; //X3_TITULO
	'Fecha Blq'																, ; //X3_TITSPA
	'Blck Dt'																, ; //X3_TITENG
	'Data Bloqueio'															, ; //X3_DESCRIC
	'Fecha Bloqueo'															, ; //X3_DESCSPA
	'Blockage Date'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDU'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'DDU_HORBLQ'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Hora Bloq'																, ; //X3_TITULO
	'Hora Bloq'																, ; //X3_TITSPA
	'Blck Time'																, ; //X3_TITENG
	'Hora Do Bloqueio'														, ; //X3_DESCRIC
	'Hora del bloqueo'														, ; //X3_DESCSPA
	'Blockage Time'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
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
	'N'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDU'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'DDU_DETALH'															, ; //X3_CAMPO
	'M'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Detalhe Bloq'															, ; //X3_TITULO
	'Detalle Bloq'															, ; //X3_TITSPA
	'Blck Detail'															, ; //X3_TITENG
	'Detalhes Do Bloqueio'													, ; //X3_DESCRIC
	'Detalles del bloqueo'													, ; //X3_DESCSPA
	'Blockage Details'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)														, ; //X3_RESERV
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
	'N'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDU'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'DDU_USRLIB'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Usu. Liberou'															, ; //X3_TITULO
	'Usu. Libero'															, ; //X3_TITSPA
	'Rls User'																, ; //X3_TITENG
	'ID Usuario Liberou'													, ; //X3_DESCRIC
	'ID Usuario libero'														, ; //X3_DESCSPA
	'ID User Released'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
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
	'N'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDU'																	, ; //X3_ARQUIVO
	'15'																	, ; //X3_ORDEM
	'DDU_NOMLIB'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nome Liberou'															, ; //X3_TITULO
	'Nomb Libero'															, ; //X3_TITSPA
	'Rls Name'																, ; //X3_TITENG
	'Nome Usuario Liberou'													, ; //X3_DESCRIC
	'Nombre Usuario Libero'													, ; //X3_DESCSPA
	'Release User Name'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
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
	'N'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDU'																	, ; //X3_ARQUIVO
	'16'																	, ; //X3_ORDEM
	'DDU_DATLIB'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Data Liberac'															, ; //X3_TITULO
	'Fecha Liber'															, ; //X3_TITSPA
	'Release Dt'															, ; //X3_TITENG
	'Data da Liberacao'														, ; //X3_DESCRIC
	'Fecha de liberacion'													, ; //X3_DESCSPA
	'Release Date'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDU'																	, ; //X3_ARQUIVO
	'17'																	, ; //X3_ORDEM
	'DDU_HORLIB'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Hora Liberac'															, ; //X3_TITULO
	'Hora Liberac'															, ; //X3_TITSPA
	'Release Time'															, ; //X3_TITENG
	'Hora Da Liberacao'														, ; //X3_DESCRIC
	'Hora de la liberacion'													, ; //X3_DESCSPA
	'Release Time'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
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
	'N'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDU'																	, ; //X3_ARQUIVO
	'18'																	, ; //X3_ORDEM
	'DDU_MTVLIB'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	60																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Motivo Liber'															, ; //X3_TITULO
	'Motivo Liber'															, ; //X3_TITSPA
	'Release Rsn'															, ; //X3_TITENG
	'Motivo da Liberacao'													, ; //X3_DESCRIC
	'Motivo de la liberacion'												, ; //X3_DESCSPA
	'Release Reason'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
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
	'N'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDU'																	, ; //X3_ARQUIVO
	'19'																	, ; //X3_ORDEM
	'DDU_ALIAS'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Alias'																	, ; //X3_TITULO
	'Alias'																	, ; //X3_TITSPA
	'Alias'																	, ; //X3_TITENG
	'Alias Da Chave De Busca'												, ; //X3_DESCRIC
	'Alias de la clave de Busq'												, ; //X3_DESCSPA
	'Search key alias'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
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
	'N'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDU'																	, ; //X3_ARQUIVO
	'20'																	, ; //X3_ORDEM
	'DDU_CHAVE'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Chave'																	, ; //X3_TITULO
	'Clave'																	, ; //X3_TITSPA
	'Key'																	, ; //X3_TITENG
	'Chave Indexacao'														, ; //X3_DESCRIC
	'Clave Indexacion'														, ; //X3_DESCSPA
	'Indexation Key'														, ; //X3_DESCENG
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
		'DDU'																	, ; //X3_ARQUIVO
	'21'																	, ; //X3_ORDEM
	'DDU_INDEX'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Indice'																, ; //X3_TITULO
	'Indice'																, ; //X3_TITSPA
	'Index'																	, ; //X3_TITENG
	'Indice Posicionament'													, ; //X3_DESCRIC
	'Indice Posicionamiento'												, ; //X3_DESCSPA
	'Positioning Index'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(151) + Chr(192)														, ; //X3_RESERV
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
	'N'																		} ) //X3_PYME

	//
	// Tabela DDV
	//
	aAdd( aSX3, { ;
		'DDV'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DDV_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("A1_FILIAL")[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial Do Sistema'														, ; //X3_DESCRIC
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
		'DDV'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DDV_ROTINA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Rotina'																, ; //X3_TITULO
	'Rutina'																, ; //X3_TITSPA
	'Routine'																, ; //X3_TITENG
	'Rotina TMS'															, ; //X3_DESCRIC
	'Rutina TMS'															, ; //X3_DESCSPA
	'TMS Routine'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DDV'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(148) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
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
		'DDV'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DDV_CODBLQ'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cód.Bloqueio'															, ; //X3_TITULO
	'Cod.Bloqueo'															, ; //X3_TITSPA
	'Block Cod'																, ; //X3_TITENG
	'Código Bloqueio'														, ; //X3_DESCRIC
	'Codigo Bloqueo'														, ; //X3_DESCSPA
	'Block Code'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'NaoVazio()'															, ; //X3_VALID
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
	'N'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDV'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'DDV_DESCB'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Descr.Bloqu.'															, ; //X3_TITULO
	'Descr.Bloqu.'															, ; //X3_TITSPA
	'Block Descr'															, ; //X3_TITENG
	'Descrição Bloqueio'													, ; //X3_DESCRIC
	'Descripcion Bloqueo'													, ; //X3_DESCSPA
	'Block Description'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'NaoVazio() .And. TmsVlDDV()'											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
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
	'N'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDV'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'DDV_PROPRI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Proprietário'															, ; //X3_TITULO
	'Propietario'															, ; //X3_TITSPA
	'Owner'																	, ; //X3_TITENG
	'Proprietário Do Registro'												, ; //X3_DESCRIC
	'Propietario del registro'												, ; //X3_DESCSPA
	'Record Owner'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'"2"'																	, ; //X3_RELACAO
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
	'2=Usuário;1=Sistema'													, ; //X3_CBOX
	'2=Usuario;1=Sistema'													, ; //X3_CBOXSPA
	'2=User;1=System'														, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

	//
	// Tabela DDX
	//
	aAdd( aSX3, { ;
		'DDX'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DDX_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("A1_FILIAL")[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial Do Sistema'														, ; //X3_DESCRIC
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
	'N'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDX'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DDX_ROTINA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Rotina'																, ; //X3_TITULO
	'Rutina'																, ; //X3_TITSPA
	'Routine'																, ; //X3_TITENG
	'Rotina Do Sistema'														, ; //X3_DESCRIC
	'Rutina del sistema'													, ; //X3_DESCSPA
	'System Routine'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'IIF(FindFunction("TmsVlDDX"),TmsVlDDX("DDX_ROTINA","V"),.T.)'	, ; //X3_VALID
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
	'Inclui'																, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDX'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DDX_DESCR'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Descricao'																, ; //X3_TITULO
	'Descricao'																, ; //X3_TITSPA
	'Descricao'																, ; //X3_TITENG
	'Descricao'																, ; //X3_DESCRIC
	'Descricao'																, ; //X3_DESCSPA
	'Descricao'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDX'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'DDX_DESCRS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	12																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Descr.Sint.'															, ; //X3_TITULO
	'Descr.Sint.'															, ; //X3_TITSPA
	'Descr.Sint.'															, ; //X3_TITENG
	'Descr.Sint.'															, ; //X3_DESCRIC
	'Descr.Sint.'															, ; //X3_DESCSPA
	'Descr.Sint.'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDX'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'DDX_TPLIB'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo Liberac'															, ; //X3_TITULO
	'Tipo Liberac'															, ; //X3_TITSPA
	'Release Tp'															, ; //X3_TITENG
	'Tipo Liberação'														, ; //X3_DESCRIC
	'Tipo de liberacion'													, ; //X3_DESCSPA
	'Release Tp'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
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
	'1=Simples;2=Hierarquia'												, ; //X3_CBOX
	'1=Simples;2=Jerarquia'													, ; //X3_CBOXSPA
	'1=Simple;2=Hierarchy'													, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDX'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'DDX_NIVEIS'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Niveis Liber'															, ; //X3_TITULO
	'Nivel Liber.'															, ; //X3_TITSPA
	'Releas Lev'															, ; //X3_TITENG
	'Quant. Niveis Liberação'												, ; //X3_DESCRIC
	'Cant. Niveles Liberacion'												, ; //X3_DESCSPA
	'Release Level Qty'														, ; //X3_DESCENG
	'9'																		, ; //X3_PICTURE
	'Positivo() .And. M->DDX_NIVEIS > 1'									, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(65)														, ; //X3_RESERV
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
	'M->DDX_TPLIB = "2"'													, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDX'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'DDX_REGRA'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	128																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Regra Bloq.'															, ; //X3_TITULO
	'Regla Bloq.'															, ; //X3_TITSPA
	'Block Rule'															, ; //X3_TITENG
	'Regra De Bloqueio'														, ; //X3_DESCRIC
	'Regla de bloqueo'														, ; //X3_DESCSPA
	'Block Rule'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'A370VerFor()'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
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
	'N'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDX'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'DDX_ATIVO'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Ativo ?'																, ; //X3_TITULO
	'Ativo ?'																, ; //X3_TITSPA
	'Ativo ?'																, ; //X3_TITENG
	'Rotina Ativa ?      '													, ; //X3_DESCRIC
	'                    '													, ; //X3_DESCSPA
	'                    '													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("12") .And. IIF(FindFunction("TmsVlDDX"),TmsVlDDX("DDX_ATIVO","V"),.T.)'	, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"2"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Sim;2=Nao'															, ; //X3_CBOX
	'1=Sim;2=Nao'															, ; //X3_CBOXSPA
	'1=Sim;2=Nao'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

	//
	// Tabela DDY
	//
	aAdd( aSX3, { ;
		'DDY'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DDY_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("A1_FILIAL")[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial Do Sistema'														, ; //X3_DESCRIC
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
	'N'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDY'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DDY_USUARI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Usuário'																, ; //X3_TITULO
	'Usuario'																, ; //X3_TITSPA
	'User'																	, ; //X3_TITENG
	'Usuário'																, ; //X3_DESCRIC
	'Usuario'																, ; //X3_DESCSPA
	'User'																	, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'ExistChav("DDY") .And. UsrExist(M->DDY_USUARI)'						, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'USR'																	, ; //X3_F3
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
	'Inclui'																, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDY'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DDY_NOME'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nome'																	, ; //X3_TITULO
	'Nombre'																, ; //X3_TITSPA
	'Name'																	, ; //X3_TITENG
	'Nome Liberador'														, ; //X3_DESCRIC
	'Nombre Liberado'														, ; //X3_DESCSPA
	'Release Name'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'IIF(!INCLUI,AllTrim(UsrFullName(DDY->DDY_USUARI))," ")'				, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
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
	'AllTrim(UsrFullName(DDY->DDY_USUARI))'									, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDY'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'DDY_ROTINA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Rotina'																, ; //X3_TITULO
	'Rutina'																, ; //X3_TITSPA
	'Routine'																, ; //X3_TITENG
	'Rotina'																, ; //X3_DESCRIC
	'Rutina'																, ; //X3_DESCSPA
	'Routine'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("DDV")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DDX'																	, ; //X3_F3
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
	'N'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDY'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'DDY_DESCR'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Descrição'																, ; //X3_TITULO
	'Descripcion'															, ; //X3_TITSPA
	'Description'															, ; //X3_TITENG
	'Descrição da Rotina'													, ; //X3_DESCRIC
	'Descripcion de la rutina'												, ; //X3_DESCSPA
	'Routine Description'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'IIF(!INCLUI,POSICIONE("DDX",1,XFILIAL("DDX") + DDY->DDY_ROTINA,"DDX_DESCR")," ")', ; //X3_RELACAO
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
	'Posicione("DDX",1,xFilial("DDX") + DDY->DDY_ROTINA,"DDX_DESCR")'		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDY'																, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'DDY_TPBLQ'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	200																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipos Bloqu.'														, ; //X3_TITULO
	'Tipos Bloqu.'														, ; //X3_TITSPA
	'Block Types'															, ; //X3_TITENG
	'Tipos Bloqueio'														, ; //X3_DESCRIC
	'Tipos Bloqueo'														, ; //X3_DESCSPA
	'Block Types'															, ; //X3_DESCENG
	'@S30'																	, ; //X3_PICTURE
	'NaoVazio() .And. TmsVLDDY("DDY_TPBLQ","V")'						, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DDV'																	, ; //X3_F3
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
	'N'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDY'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'DDY_TIPLIB'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo Liberac'															, ; //X3_TITULO
	'Tipo Liberac'															, ; //X3_TITSPA
	'Releas Type'															, ; //X3_TITENG
	'Tipo Liberação'														, ; //X3_DESCRIC
	'Tipo LIberacion'														, ; //X3_DESCSPA
	'Release Type'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("123") .And. TmsVLDDY("DDY_TIPLIB","V")'						, ; //X3_VALID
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
	'1=Simples;2=Hierarquia;3=Libera Todos Niveis'							, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	'1=Simple;2=Hierarchy;3=Release All Levels'								, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDY'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'DDY_NIVEL'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nível Liber.'															, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	'Releas Level'															, ; //X3_TITENG
	'Nível Liberação'														, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	'Release Level'															, ; //X3_DESCENG
	'9'																		, ; //X3_PICTURE
	'Positivo() .And. TmsVLDDY("DDY_NIVEL","V")'							, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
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
	'N'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDY'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'DDY_STATUS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Status'																, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	'Status'																, ; //X3_TITENG
	'Status Liberador'														, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	'Release Status'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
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
	'1=Ativo;2=Inativo'														, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	'1=Active;2=Inactive'													, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDY'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'DDY_NOTIF'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Notifica ?'															, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	'Notify?'																, ; //X3_TITENG
	'Notifica Por E-Mail?'													, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	'Notifies by E-Mail?'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Não Notifica;2=Notifica Por E-Mail'									, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	'1=Not Notify;2=Notify By E-Mail'										, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DDY'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'DDY_EMAIL'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	120																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'E-Mail Sec.'															, ; //X3_TITULO
	'E-Mail Sec.'															, ; //X3_TITSPA
	'Sec E-mail'															, ; //X3_TITENG
	'E-Mail Secundário'														, ; //X3_DESCRIC
	'E-Mail Secundario'														, ; //X3_DESCSPA
	'Secundary E-Mail'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'Vazio() .Or.("@" $ M->DDY_EMAIL)'										, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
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
	'S'																		} ) //X3_PYME

//
// Tabela DUO
//
	aAdd( aSX3, { ;
		'DUO'																	, ; //X3_ARQUIVO
	'66'																	, ; //X3_ORDEM
	'DUO_INCOMP'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Incompatib.'															, ; //X3_TITULO
	'Incompatib.'															, ; //X3_TITSPA
	'Incompatib.'															, ; //X3_TITENG
	''																		, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	"Pertence('12')"														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	"'2'"																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Bloqueia Docto; 2=Separa Doctos'										, ; //X3_CBOX
	'1=Bloqueia Docto; 2=Separa Doctos'										, ; //X3_CBOXSPA
	'1=Bloqueia Docto; 2=Separa Doctos'										, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'2'																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

	//
	// Tabela DY3
	//
	aAdd( aSX3, { ;
		'DY3'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DY3_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("A1_FILIAL")[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial do Sistema'														, ; //X3_DESCRIC
	'Sucursal del Sistema'													, ; //X3_DESCSPA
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
		'DY3'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DY3_ONU'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nº ONU'																, ; //X3_TITULO
	'Nº ONU'																, ; //X3_TITSPA
	'ONU N°'																, ; //X3_TITENG
	'Nº ONU'																, ; //X3_DESCRIC
	'Nº ONU'																, ; //X3_DESCSPA
	'ONU N°'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Existchav("DY3",M->DY3_ONU)'											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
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
	'S'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DY3'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DY3_ITEM'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Item'																	, ; //X3_TITULO
	'Item'																	, ; //X3_TITSPA
	'Item'																	, ; //X3_TITENG
	'Item'																	, ; //X3_DESCRIC
	'Item'																	, ; //X3_DESCSPA
	'Item'																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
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
	'S'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DY3'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'DY3_DESCRI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	254																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Descrição'																, ; //X3_TITULO
	'Descripcion'															, ; //X3_TITSPA
	'Description'															, ; //X3_TITENG
	'Descrição'																, ; //X3_DESCRIC
	'Descripcion'															, ; //X3_DESCSPA
	'Description'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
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
	'S'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DY3'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'DY3_NRISCO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Risco'																	, ; //X3_TITULO
	'Riesgo'																, ; //X3_TITSPA
	'Risk'																	, ; //X3_TITENG
	'Risco'																	, ; //X3_DESCRIC
	'Riesgo'																, ; //X3_DESCSPA
	'Risk'																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio() .Or. ExistCPO("DDS")'											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DDS'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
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
	'S'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DY3'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'DY3_GRPEMB'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Grupo Emba.'															, ; //X3_TITULO
	'Grupo Emba.'															, ; //X3_TITSPA
	'Pack. Group'															, ; //X3_TITENG
	'Grupo Embalagem'														, ; //X3_DESCRIC
	'Grupo Embalaje'														, ; //X3_DESCSPA
	'Packing Group'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio() .Or. ExistCpo("SX5","LX"+M->DY3_GRPEMB)'						, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'XLX'																	, ; //X3_F3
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
	'S'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DY3'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'DY3_CLASSE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Descr.Classe'															, ; //X3_TITULO
	'Clase'																	, ; //X3_TITSPA
	'Class'																	, ; //X3_TITENG
	'Classe'																, ; //X3_DESCRIC
	'Clase'																	, ; //X3_DESCSPA
	'Class'																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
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
	'S'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DY3'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'DY3_LIMVEI'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	17																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Limite Veic'															, ; //X3_TITULO
	'Limite Vehic'															, ; //X3_TITSPA
	'Vehic. Limit'															, ; //X3_TITENG
	'Limite Veic por cod. ONU'												, ; //X3_DESCRIC
	'Limite Vehic por cod. ONU'												, ; //X3_DESCSPA
	'Vehicle limit per ONU cd'												, ; //X3_DESCENG
	'@E 99,999,999,999.99'													, ; //X3_PICTURE
	'Positivo()'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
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
	'S'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DY3'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'DY3_LIMEMB'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	17																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Limite Embal'															, ; //X3_TITULO
	'Limite Embal'															, ; //X3_TITSPA
	'Pack. Limit'															, ; //X3_TITENG
	'Limite por Embalagem'													, ; //X3_DESCRIC
	'Limite por Embalaje'													, ; //X3_DESCSPA
	'Limit per Package'														, ; //X3_DESCENG
	'@E 99,999,999,999.99'													, ; //X3_PICTURE
	'Positivo()'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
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
	'S'																		} ) //X3_PYME

	aAdd( aSX3, { ;
		'DY3'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'DY3_UN'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'UN'																	, ; //X3_TITULO
	'UM'																	, ; //X3_TITSPA
	'UM'																	, ; //X3_TITENG
	'Unidade de Medida'														, ; //X3_DESCRIC
	'Unidad de Medida'														, ; //X3_DESCSPA
	'Unit of Measurement'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SAH'																	, ; //X3_F3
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
	'S'																		} ) //X3_PYME


Return(aSX3)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS184SIXº Autor ³ TOTVS Protheus     º Data ³  26/03/2015 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SIX - Indices       ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMS184SIX  - Gerado por EXPORDIC / Upd. V.4.10.4 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS184SIX()
	Local aSIX      := {}

	//
	// Tabela DDS
	//
	aAdd( aSIX, { ;
		'DDS'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'DDS_FILIAL+DDS_CLRISC'													, ; //CHAVE
	'Clas.Risco'															, ; //DESCRICAO
	'Clas.Riesgo'															, ; //DESCSPA
	'Risk Class'															, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

	aAdd( aSIX, { ;
		'DDS'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'DDS_FILIAL+DDS_DESCRI'													, ; //CHAVE
	'Descricao'																, ; //DESCRICAO
	'Descripcion'															, ; //DESCSPA
	'Description'															, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

	//
	// Tabela DDT
	//
	aAdd( aSIX, { ;
		'DDT'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'DDT_FILIAL+DDT_RISCOP+DDT_GREMBP+DDT_RISCOI+DDT_GREMBI'				, ; //CHAVE
	'Risco Princ. + Grp.Embalag. + Risco Incomp + Gr.Emb.Incom'				, ; //DESCRICAO
	'Riesgo Princ + Grp.Embala. + Riesgo Incom + Gr.Emb.Incom'				, ; //DESCSPA
	'Main Risk + Pck.Grp + Incp. Risk + Inc.Pck.Grp'						, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

	//
	// Tabela DDU
	//
	aAdd( aSIX, { ;
		'DDU'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'DDU_FILIAL+DDU_ROTINA+DDU_CHAVE+DDU_TIPBLQ+DDU_NIVBLQ'					, ; //CHAVE
	'Rotina+Chave+Tipo Bloq.+Nivel Bloqu.'									, ; //DESCRICAO
	'Rutina+Clave+Tipo Bloq.+Nivel Bloqu.'									, ; //DESCSPA
	'Routine+Clave+Tipo Bloq.+Nivel Bloqu.'									, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

	aAdd( aSIX, { ;
		'DDU'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'DDU_FILIAL+DDU_ALIAS+DDU_CHAVE+DDU_TIPBLQ+DDU_NIVBLQ+DDU_FILORI'		, ; //CHAVE
	'Alias + Chave + Tipo + Nivel+Fil.Origem'								, ; //DESCRICAO
	'Alias + Clave+Fil.Origem'												, ; //DESCSPA
	'Alias + Key+Fil.Origem'												, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

	//
	// Tabela DDV
	//
	aAdd( aSIX, { ;
		'DDV'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'DDV_FILIAL+DDV_ROTINA+DDV_CODBLQ'										, ; //CHAVE
	'Rotina + Cód.Bloqueio'													, ; //DESCRICAO
	'Rutina + Cod.Bloqueo'													, ; //DESCSPA
	'Routine + Block Cod'													, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

	//
	// Tabela DDX
	//
	aAdd( aSIX, { ;
		'DDX'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'DDX_FILIAL+DDX_ROTINA'													, ; //CHAVE
	'Rotina'																, ; //DESCRICAO
	'Rutina'																, ; //DESCSPA
	'Routine'																, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

	//
	// Tabela DDY
	//
	aAdd( aSIX, { ;
		'DDY'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'DDY_FILIAL+DDY_USUARI+DDY_ROTINA'										, ; //CHAVE
	'Usuário + Rotina'														, ; //DESCRICAO
	'Usuario + Rutina'														, ; //DESCSPA
	'User + Routine'														, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

	aAdd( aSIX, { ;
		'DDY'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'DDY_FILIAL+DDY_ROTINA+DDY_USUARI'										, ; //CHAVE
	'Rotina + Usuário'														, ; //DESCRICAO
	'Rutina + Usuario'														, ; //DESCSPA
	'Routine + User'														, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

	//
	// Tabela DY3
	//
	aAdd( aSIX, { ;
		'DY3'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'DY3_FILIAL+DY3_ONU+DY3_ITEM'											, ; //CHAVE
	'Nº ONU + Item'															, ; //DESCRICAO
	'Nº ONU + Item'															, ; //DESCSPA
	'ONU N° + Item'															, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

	aAdd( aSIX, { ;
		'DY3'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'DY3_FILIAL+DY3_ONU+DY3_CLASSE+DY3_GRPEMB'								, ; //CHAVE
	'Nº ONU + Classe + Grupo Emba.'											, ; //DESCRICAO
	'Nº ONU + Clase + Grupo Emba.'											, ; //DESCSPA
	'ONU N° + Class + Pack. Group'											, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ


Return(aSIX)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS184SX7º Autor ³ TOTVS Protheus     º Data ³  26/03/2015 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX7 - Gatilhos      ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMS184SX7  - Gerado por EXPORDIC / Upd. V.4.10.4 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS184SX7()
	Local aSX7      := {}

	//
	// Campo DDT_GREMBI
	//
	aAdd( aSX7, { ;
		'DDT_GREMBI'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SubStr(SX5->X5_DESCRI,1,TamSx3("DDT_DCEMBI")[1])'						, ; //X7_REGRA
	'DDT_DCEMBI'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SX5'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("SX5") + "LX" + M->DDT_GREMBI'									, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

	//
	// Campo DDT_GREMBP
	//
	aAdd( aSX7, { ;
		'DDT_GREMBP'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SubStr(SX5->X5_DESCRI,1,TamSx3("DDT_DCEMBP")[1])'						, ; //X7_REGRA
	'DDT_DCEMBP'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SX5'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("SX5") + "LX" + M->DDT_GREMBP'									, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

	//
	// Campo DDT_RISCOI
	//
	aAdd( aSX7, { ;
		'DDT_RISCOI'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SubStr(DDS->DDS_DESCRI,1,TamSx3("DDT_DESCRI")[1])'						, ; //X7_REGRA
	'DDT_DESCRI'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'DDS'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("DDS") + M->DDT_RISCOI'										, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

	//
	// Campo DDT_RISCOP
	//
	aAdd( aSX7, { ;
		'DDT_RISCOP'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SubStr(DDS->DDS_DESCRI,1,TamSx3("DDT_DESCRP")[1])'						, ; //X7_REGRA
	'DDT_DESCRP'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'DDS'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("DDS") + M->DDT_RISCOP'										, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

	//
	// Campo DDY_ROTINA
	//
	aAdd( aSX7, { ;
		'DDY_ROTINA'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'Space(TamSX3("DDY_TPBLQ")[1])'											, ; //X7_REGRA
	'DDY_TPBLQ'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

	aAdd( aSX7, { ;
		'DDY_ROTINA'															, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'DDX->DDX_DESCR'														, ; //X7_REGRA
	'DDY_DESCR'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'DDX'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("DDX") + M->DDY_ROTINA'										, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

	aAdd( aSX7, { ;
		'DDY_ROTINA'															, ; //X7_CAMPO
	'003'																	, ; //X7_SEQUENC
	'TmsVlDDY("DDY_TIPLIB","G")'											, ; //X7_REGRA
	'DDY_TIPLIB'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

	//
	// Campo DDY_USUARI
	//
	aAdd( aSX7, { ;
		'DDY_USUARI'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'UsrFullName(M->DDY_USUARI)'											, ; //X7_REGRA
	'DDY_NOME'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

	aAdd( aSX7, { ;
		'DDY_USUARI'															, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'UsrRetMail(M->DDY_USUARI)'												, ; //X7_REGRA
	'DDY_EMAIL'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

	//
	// Campo DY3_NRISCO
	//
	aAdd( aSX7, { ;
		'DY3_NRISCO'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'DDS->DDS_DESCRI'														, ; //X7_REGRA
	'DY3_CLASSE'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'DDS'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("DDS") + M->DY3_NRISCO'										, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	'ALIASINDIC("DDS")'														} ) //X7_CONDIC

	//
	// Campo DDX_TPLIB
	//
	aAdd( aSX7, { ;
		'DDX_TPLIB'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'0'              														, ; //X7_REGRA
	'DDX_NIVEIS'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	'M->DDX_TPLIB == "1"'												} ) //X7_CONDIC

Return(aSX7)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS184SXBº Autor ³ TOTVS Protheus     º Data ³  26/03/2015 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SXB - Consultas Pad ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMS184SXB  - Gerado por EXPORDIC / Upd. V.4.10.4 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS184SXB()
	Local aSXB      := {}

	//
	// Consulta DDS
	//
	aAdd( aSXB, { ;
		'DDS'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Classes Risco (ONU)'													, ; //XB_DESCRI
	'Clases riesgo (ONU)'													, ; //XB_DESCSPA
	'Risk Class (ONU)'														, ; //XB_DESCENG
	'DDS'																	} ) //XB_CONTEM

	aAdd( aSXB, { ;
		'DDS'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Classe Risco'															, ; //XB_DESCRI
	'Clase riesgo'															, ; //XB_DESCSPA
	'Risk Class'															, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

	aAdd( aSXB, { ;
		'DDS'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

	aAdd( aSXB, { ;
		'DDS'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Classe Risco'															, ; //XB_DESCRI
	'Clase riesgo'															, ; //XB_DESCSPA
	'Risk Class'															, ; //XB_DESCENG
	'DDS_CLRISC'															} ) //XB_CONTEM

	aAdd( aSXB, { ;
		'DDS'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	'DDS_DESCRI'															} ) //XB_CONTEM

	aAdd( aSXB, { ;
		'DDS'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Classe Risco'															, ; //XB_DESCRI
	'Clase riesgo'															, ; //XB_DESCSPA
	'Risk Class'															, ; //XB_DESCENG
	'DDS_CLRISC'															} ) //XB_CONTEM

	aAdd( aSXB, { ;
		'DDS'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	'DDS_DESCRI'															} ) //XB_CONTEM

	aAdd( aSXB, { ;
		'DDS'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'DDS->DDS_CLRISC'															} ) //XB_CONTEM

	//
	// Consulta DDV
	//
	aAdd( aSXB, { ;
		'DDV'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Códigos Bloqueio TMS'													, ; //XB_DESCRI
	'Codigos Bloqueo TMS'													, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'DDV'																	} ) //XB_CONTEM

	aAdd( aSXB, { ;
		'DDV'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'TmsDDYTpBl()'															} ) //XB_CONTEM

	aAdd( aSXB, { ;
		'DDV'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'M->DDY_TPBLQ'															} ) //XB_CONTEM

	//
	// Consulta DDVBLQ
	//
	aAdd( aSXB, { ;
		'DDVBLQ'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Cod.Bloqueios DDV'														, ; //XB_DESCRI
	'Cod.Bloqueos DDV'														, ; //XB_DESCSPA
	'DDV Block Code'														, ; //XB_DESCENG
	'DDV'																	} ) //XB_CONTEM

	aAdd( aSXB, { ;
		'DDVBLQ'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'TmsDDYTpBl()'															} ) //XB_CONTEM

	aAdd( aSXB, { ;
		'DDVBLQ'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'M->DDY_TPBLQ'															} ) //XB_CONTEM

	//
	// Consulta DDX
	//
	aAdd( aSXB, { ;
		'DDX'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Rotinas TMS'															, ; //XB_DESCRI
	'Rutinas TMS'															, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'DDX'																	} ) //XB_CONTEM

	aAdd( aSXB, { ;
		'DDX'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Rotinas'																, ; //XB_DESCRI
	'Rutinas'																, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

	aAdd( aSXB, { ;
		'DDX'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Rotina'																, ; //XB_DESCRI
	'Rutina'																, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'DDX_ROTINA'															} ) //XB_CONTEM

	aAdd( aSXB, { ;
		'DDX'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'DDX_DESCR'																} ) //XB_CONTEM

	aAdd( aSXB, { ;
		'DDX'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Descr.Sintetica'														, ; //XB_DESCRI
	'Descr.Sintetica'														, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'DDX_DESCRS'															} ) //XB_CONTEM

	aAdd( aSXB, { ;
		'DDX'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'DDX->DDX_ROTINA'															} ) //XB_CONTEM

	//
	// Consulta DY3
	//
	aAdd( aSXB, { ;
		'DY3'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Classificacao ONU'														, ; //XB_DESCRI
	'Clasificacion ONU'														, ; //XB_DESCSPA
	'ONU Classific.'														, ; //XB_DESCENG
	'DY3'																	} ) //XB_CONTEM

	aAdd( aSXB, { ;
		'DY3'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Nº Onu+Item'															, ; //XB_DESCRI
	'Nº Onu+Item'															, ; //XB_DESCSPA
	'ONU No.+Item'															, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

	aAdd( aSXB, { ;
		'DY3'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Nº Onu'																, ; //XB_DESCRI
	'Nº Onu'																, ; //XB_DESCSPA
	'ONU No.'																, ; //XB_DESCENG
	'DY3_ONU'																} ) //XB_CONTEM

	aAdd( aSXB, { ;
		'DY3'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Item'																	, ; //XB_DESCRI
	'Item'																	, ; //XB_DESCSPA
	'Item'																	, ; //XB_DESCENG
	'DY3_ITEM'																} ) //XB_CONTEM

	aAdd( aSXB, { ;
		'DY3'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	'DY3_DESCRI'															} ) //XB_CONTEM

	aAdd( aSXB, { ;
		'DY3'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'DY3->DY3_ONU'																} ) //XB_CONTEM

	aAdd( aSXB, { ;
		'DY3'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'DY3->DY3_ITEM'																} ) //XB_CONTEM

	//
	// Consulta XLX
	//
	aAdd( aSXB, { ;
		'XLX'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Grupo Embalag. (ONU)'													, ; //XB_DESCRI
	'Grupo embalaj. (ONU)'													, ; //XB_DESCSPA
	'Packg Group (ONU)'														, ; //XB_DESCENG
	'SX5'																	} ) //XB_CONTEM

	aAdd( aSXB, { ;
		'XLX'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Grupo Embalagens'														, ; //XB_DESCRI
	'Grupo embalajes'														, ; //XB_DESCSPA
	'Packaging Group'														, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

	aAdd( aSXB, { ;
		'XLX'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	'X5_CHAVE'																} ) //XB_CONTEM

	aAdd( aSXB, { ;
		'XLX'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	'X5_DESCRI'																} ) //XB_CONTEM

	aAdd( aSXB, { ;
		'XLX'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'SX5->X5_CHAVE'																} ) //XB_CONTEM

	aAdd( aSXB, { ;
		'XLX'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'LX'																	} ) //XB_CONTEM


Return(aSXB)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS184SX5º Autor ³ TOTVS Protheus     º Data ³  26/03/2015 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX5 - Indices       ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMS184SX5  - Gerado por EXPORDIC / Upd. V.4.10.4 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS184SX5()

	Local aSX5      := {}

	//
	// Tabela 00
	//
	SX5->(dbSetOrder(1))
	If SX5->(!MsSeek(xFilial('SX5')+'00LX'))
		aAdd( aSX5, { ;
		'00'																	, ; //X5_TABELA
		'LX'																	, ; //X5_CHAVE
		'Grupo De Embalagens (ONU)'											, ; //X5_DESCRI
		''																		, ; //X5_DESCSPA
		'Packaging Group (ONU)'												} ) //X5_DESCENG
	EndIf

	//
	// Tabela LX
	//
	If SX5->(!MsSeek(xFilial('SX5')+'LXI  '))
		aAdd( aSX5, { ;
		'LX'																	, ; //X5_TABELA
		'I'																		, ; //X5_CHAVE
		'Alto Risco'															, ; //X5_DESCRI
		''																		, ; //X5_DESCSPA
		'High Risk'															} ) //X5_DESCENG
	EndIf

	If SX5->(!MsSeek(xFilial('SX5')+'LXII '))
		aAdd( aSX5, { ;
		'LX'																	, ; //X5_TABELA
		'II'																	, ; //X5_CHAVE
		'Medio Risco'															, ; //X5_DESCRI
		''																		, ; //X5_DESCSPA
		'Medium Risk'															} ) //X5_DESCENG
	EndIf

	If SX5->(!MsSeek(xFilial('SX5')+'LXIII'))
		aAdd( aSX5, { ;
		'LX'																	, ; //X5_TABELA
		'III'																	, ; //X5_CHAVE
		'Baixo Risco'															, ; //X5_DESCRI
		''																		, ; //X5_DESCSPA
		'Low Risk'																} ) //X5_DESCENG
	EndIf

	//
	// Tabela MB
	//
	SX5->(dbSetOrder(1))
	If SX5->(!MsSeek(xFilial('SX5')+'MBRR'))
		aAdd( aSX5, { ;
			'MB'																	, ; //X5_TABELA
			'CR'																	, ; //X5_CHAVE
			'BLQ. CLASSE RISCO PRODUTOS (ONU)'									, ; //X5_DESCRI
			'BLQ. CLASSE RISCO PRODUTOS (ONU)'									, ; //X5_DESCSPA
			'BLQ. CLASSE RISCO PRODUTOS (ONU)'									} ) //X5_DESCENG
	EndIf

Return(aSX5)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS184HLPº Autor ³ TOTVS Protheus     º Data ³  09/12/2014 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao dos Helps de Campos    ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMS184HLP  - Gerado por EXPORDIC / Upd. V.4.10.4 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS184HLP( )

	Local aHlpPor   := {}
	Local aHlpEng   := {}
	Local aHlpSpa   := {}

	//
	// Helps Tabela DDS
	//
	aHlpPor := {}
	aAdd( aHlpPor, 'Filial do Sistema' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDS_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Informe o codigo da classe de risco de' )
	aAdd( aHlpPor, 'produtos perigosos. Normalmente este' )
	aAdd( aHlpPor, 'código obedece a padronizacao definida' )
	aAdd( aHlpPor, 'pela Organizacao Das Nacoes Unidas' )
	aAdd( aHlpPor, '(ONU).' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDS_CLRISC", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Descricao da classe de risco.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDS_DESCRI", aHlpPor, aHlpEng, aHlpSpa, .T. )

	//
	// Helps Tabela DDT
	//
	aHlpPor := {}
	aAdd( aHlpPor, 'Filial Do Sistema' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDT_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Informe o codigo do risco principal. O' )
	aAdd( aHlpPor, 'Risco Principal será incompativel com' )
	aAdd( aHlpPor, 'todos os riscos informados na tela' )
	aAdd( aHlpPor, 'abaixo campo DDT_RISCOI.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDT_RISCOP", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Descricao Risco Principal.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDT_DESCRP", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Grupo De Embalagens Principal.' )
	aAdd( aHlpPor, 'Se deixar em branco, o sistema assume' )
	aAdd( aHlpPor, 'que que e valido para todos os grupos de' )
	aAdd( aHlpPor, 'embalagens.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDT_GREMBP", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Descricao da Embalagem Principal.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDT_DCEMBP", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Informe a classe de risco cujo codigo e' )
	aAdd( aHlpPor, 'incompativel com a classe de risco' )
	aAdd( aHlpPor, 'principal.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDT_RISCOI", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Descricao da Classe De Risco que e' )
	aAdd( aHlpPor, 'incompativel com a classe de risco' )
	aAdd( aHlpPor, 'principal.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDT_DESCRI", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Grupo de Embalagem que é incompativel' )
	aAdd( aHlpPor, 'com o grupo de embalagens principal. Se' )
	aAdd( aHlpPor, 'deixado em branco o sistema assume que' )
	aAdd( aHlpPor, 'todas as embalagens são incompativeis' )
	aAdd( aHlpPor, 'com o grupo de embalagens principal.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDT_GREMBI", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Descricao do grupo de embalagens que e' )
	aAdd( aHlpPor, 'incompativel com o grupo de embalagens' )
	aAdd( aHlpPor, 'principal.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDT_DCEMBI", aHlpPor, aHlpEng, aHlpSpa, .T. )

	//
	// Helps Tabela DDU
	//
	aHlpPor := {}
	aAdd( aHlpPor, 'Filial Do Sistema' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDU_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Fil.Origem' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDU_FILORI", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Sequencia De Exibicao.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDU_SEQ   ", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Rotina Que Gerou o Bloqueio.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDU_ROTINA", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Codigo da Entidade Bloqueada.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDU_CODIGO", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Status Do Registro.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDU_STATUS", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Tipo De Bloqueio.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDU_TIPBLQ", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Nivel Bloqueio' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDU_NIVBLQ", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'ID Do Usuario Que Gerou o Bloqueio.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDU_USRBLQ", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Nome Do Usuario Que Provocou o Registro' )
	aAdd( aHlpPor, 'De Bloqueio.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDU_NOMBLQ", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Data Do Bloqueio.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDU_DATBLQ", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Horario Que Foi Gerado o Bloqueio.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDU_HORBLQ", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Detalhes do bloqueio do registro' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDU_DETALH", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'ID Do Usuario Que Efetuou a Liberacao.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDU_USRLIB", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Nome Do Usuario Que Liberou o Bloqueio.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDU_NOMLIB", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Data Da Liberacao Do Bloqueio.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDU_DATLIB", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Hora Da Liberação Do Bloqueio.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDU_HORLIB", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Motivo da Liberacao Do Bloqueio.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDU_MTVLIB", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Alias Do Arquivo Chave De' )
	aAdd( aHlpPor, 'Posicionamento.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDU_ALIAS ", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Chave de indexacao a tabela que gerou o' )
	aAdd( aHlpPor, 'registro.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDU_CHAVE ", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Indice Que Sera Utilizado Na Tabela Base' )
	aAdd( aHlpPor, 'De Posicionamento.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDU_INDEX ", aHlpPor, aHlpEng, aHlpSpa, .T. )

	//
	// Helps Tabela DDV
	//
	aHlpPor := {}
	aAdd( aHlpPor, 'Filial Do Sistema.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDV_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Rotina do sistema cujo registro fará o' )
	aAdd( aHlpPor, 'controle de bloqueios. Ex: TMSA200' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDV_ROTINA", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Código de Bloqueio Relacionado a Rotina.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDV_CODBLQ", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Descrição Do Código De Bloqueio' )
	aAdd( aHlpPor, 'Relacionado a Rotina Informada.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDV_DESCB ", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Identifica a Quem Pertence o Cadastro. 1' )
	aAdd( aHlpPor, '= Sistema; 2= Usuário.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDV_PROPRI", aHlpPor, aHlpEng, aHlpSpa, .T. )

	//
	// Helps Tabela DDX
	//
	aHlpPor := {}
	aAdd( aHlpPor, 'Filial Do Sistema' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDX_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Nome e Descrição Da Rotina.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDX_ROTINA", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Descrição Da Rotina' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDX_DESCR ", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Descrição Sintética da Rotina.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDX_DESCRS", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Define como será o tipo de liberação da' )
	aAdd( aHlpPor, 'rotina 1 = Simples, um único liberador' )
	aAdd( aHlpPor, 'acessa a rotina e libera totalmente o' )
	aAdd( aHlpPor, 'registro, 2 = Liberação por hierarquia,' )
	aAdd( aHlpPor, 'onde são definidos quantos niveis de' )
	aAdd( aHlpPor, 'liberação devem ser feitos para o' )
	aAdd( aHlpPor, 'desbloqueio do registro.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDX_TPLIB ", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Define a quantidade de níveis de' )
	aAdd( aHlpPor, 'liberação que existirá para este tipo de' )
	aAdd( aHlpPor, 'bloqueio. Informar valores entre 2 e 9.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDX_NIVEIS", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Expressão xBase Para Aplicação De Regra' )
	aAdd( aHlpPor, 'De Gravação Do Registro De Bloqueio.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDX_REGRA ", aHlpPor, aHlpEng, aHlpSpa, .T. )

	//
	// Helps Tabela DDY
	//
	aHlpPor := {}
	aAdd( aHlpPor, 'Filial Do Sistema' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDY_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Código do Usuário Que Será Cadastrado' )
	aAdd( aHlpPor, 'Como Liberador.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDY_USUARI", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Nome Do Liberador Cadastrado.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDY_NOME  ", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Código da Rotina Cujos Bloqueios  o' )
	aAdd( aHlpPor, 'Aprovador Terá Acesso De Liberação.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDY_ROTINA", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Descrição Da Rotina.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDY_DESCR ", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Selecione Os Códigos De Bloqueio Cujo' )
	aAdd( aHlpPor, 'Usuário Terá Acesso De Liberação.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDY_TPBLQ ", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Define Se Liberador Efetua Liberações' )
	aAdd( aHlpPor, 'Simples (1) Ou Por Hierarquia (2) Ou' )
	aAdd( aHlpPor, 'Libera Todos Os Niveis Hierarquicos (3).' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDY_TIPLIB", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Define o Nível Hierarquico Do Aprovador.' )
	aAdd( aHlpPor, 'Obedece As Regras Do Cadastro TMSA026 -' )
	aAdd( aHlpPor, 'Regras Liberação Por Rotina.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDY_NIVEL ", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Define o Status Do Liberador Para a' )
	aAdd( aHlpPor, 'Rotina Específica. 1 = Ativo (Tem Acesso' )
	aAdd( aHlpPor, 'De Liberação), 2 = Inativo (Não Tem' )
	aAdd( aHlpPor, 'Acesso Para Liberar).' )
	aAdd( aHlpPor, 'Desta Forma o Sistema Permite Bloquear o' )
	aAdd( aHlpPor, 'Acesso De Um Usuário a Uma Determinada' )
	aAdd( aHlpPor, 'Sem a Necessidade De Excluir o Cadastro' )
	aAdd( aHlpPor, 'Efetuado Anteriormente.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDY_STATUS", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Define Se Liberador Será Notificado' )
	aAdd( aHlpPor, 'Sempre Que Um Novo Bloqueio For Incluído' )
	aAdd( aHlpPor, 'No Sistema.' )
	aAdd( aHlpPor, '1 = Não Notifica, 2 = Notifica Por' )
	aAdd( aHlpPor, 'E-Mail.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDY_NOTIF ", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'O Sistema Utiliza o E-Mail Padrão Do' )
	aAdd( aHlpPor, 'Usuário Constante No Configurador,' )
	aAdd( aHlpPor, 'Informe Somente Se E-Mail De Notificação' )
	aAdd( aHlpPor, 'For Diferente Deste.' )
	aHlpEng := {}
	aHlpSpa := {}

	PutHelp( "PDDY_EMAIL ", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
	aAdd( aHlpPor, 'Utilize a Rotina TMSA029 Para Liberação !' )
	aHlpEng := {}
	aAdd( aHlpEng, 'Use routine TMSA029 For Release !' )
	aHlpSpa := {}
	aAdd( aHlpSpa, '¡Utilice la Rutina TMSA029 Para liberacion!' )

	PutHelp( "PTMSA46024", aHlpPor, aHlpEng, aHlpSpa, .T. )

Return {}

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS11R184Desº Autor ³ TOTVS Protheus  º Data ³  26/03/2015 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Retorna a Descricao do Update                              ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMS11R184Des - Gerado por EXPORDIC / Upd. V.4.10.4 EFS     ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R184Des()
	Local aRet := {}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ ESTRUTURA DO ARRAY aRET:                                             ³
	//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
	//³ aRet[01] - (C) Nome da Function                                      ³
	//³ aRet[02] - (C) Descritivo do Update                                  ³
	//³ aRet[03] - (L) Situacao para determinar se o Update ja foi executado ³
	//³ aRet[04] - (C) Projeto Lógico                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAdd( aRet, "TMS11R184")
	aAdd( aRet, "Incompatibilidade Produtos (Full) + Nova Rotina Liberação (TMSA029).")
	aAdd( aRet, AliasInDic("DDT") .And. DUO->(FieldPos('DUO_INCOMP')) > 0 )
	aAdd( aRet, "TRFSF8" )
	aAdd( aRet, "" )

Return( aRet )
