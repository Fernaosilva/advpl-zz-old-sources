#INCLUDE "PROTHEUS.CH"
#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

//--------------------------------------------------------------------
/*/{Protheus.doc} TMS11R178
Atualizações referente Projeto Controle de Unitizadores nas viagens de Coleta e Entregas - PCREQ-134

@author TOTVS Protheus
@since  06/08/2014
@obs    Gerado por EXPORDIC - V.4.21.9.5 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Function TMS11R178()

Local aRet      := { {}, {}, {}, {}, {}, {}, {}, {}, {}, {} }

//------------------------------------------------------------------------
//  ESTRUTURA DO ARRAY aRET
//------------------------------------------------------------------------
// aRet[01] - Array com os dados SX2
// aRet[02] - Array com os dados SIX
// aRet[03] - Array com os dados SX3
// aRet[04] - Array com os dados SX5
// aRet[05] - Array com os dados SX7
// aRet[06] - Array com os dados SXA
// aRet[07] - Array com os dados SXB
// aRet[09] - Array com os dados SX6
//------------------------------------------------------------------------

TMS11R178Des()

TMS178SX1()

aRet[1] := TMS178SX2()
aRet[2] := TMS178SIX()
aRet[3] := TMS178SX3()
aRet[5] := TMS178SX7()
aRet[7] := TMS178SXB()
aRet[9] := TMS178SX6()

TMSAtuHlp()

Return( aRet )

//--------------------------------------------------------------------
/*/{Protheus.doc} TMS178SX2
Função de processamento da gravação do SX2 - Arquivos

@author TOTVS Protheus
@since  06/08/2014
@obs    Gerado por EXPORDIC - V.4.21.9.5 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function TMS178SX2()

Local aSX2      := {}

dbSelectArea( "SX2" )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cPath := IIf( Right( AllTrim( cPath ), 1 ) <> "\", PadR( AllTrim( cPath ) + "\", Len( cPath ) ), cPath )
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

// Tabela DIZ
aAdd( aSX2, { ;
	'DIZ'																		, ; //X2_CHAVE
	cPath																		, ; //X2_PATH
	'DIZ'+cEmpr																, ; //X2_ARQUIVO
	'Unitizadores da Viagem'													, ; //X2_NOME
	'Unitizadores del Viaje'													, ; //X2_NOMESPA
	'Trip Starters'															, ; //X2_NOMEENG
	0																			, ; //X2_DELET
	'C'																			, ; //X2_MODO
	''																			, ; //X2_TTS
	''																			, ; //X2_ROTINA
	'N'																			, ; //X2_PYME
	'DIZ_FILIAL+DIZ_FILORI+DIZ_VIAGEM+DIZ_CODUNI+DIZ_CODANA+DIZ_STATUS', ; //X2_UNICO
	'E'																			, ; //X2_MODOEMP
	'C'																			, ; //X2_MODOUN
	43																			} ) //X2_MODULO

Return aSX2


//--------------------------------------------------------------------
/*/{Protheus.doc} TMS178SX3
Função de processamento da gravação do SX3 - Campos

@author TOTVS Protheus
@since  06/08/2014
@obs    Gerado por EXPORDIC - V.4.21.9.5 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function TMS178SX3()
Local aSX3      := {}

//
// Campos Tabela DCO
//
aAdd( aSX3, { ;
	'DCO'																	, ; //X3_ARQUIVO
	'23'																	, ; //X3_ORDEM
	'DCO_CODCLI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("A1_COD")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod. Cliente'															, ; //X3_TITULO
	'Cod. Cliente'															, ; //X3_TITSPA
	'Cust Code'																, ; //X3_TITENG
	'Código do Cliente'														, ; //X3_DESCRIC
	'Codigo del cliente'													, ; //X3_DESCSPA
	'Customer Code'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio().Or. ExistCpo("SA1",M->DCO_CODCLI)'						, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SA1'																	, ; //X3_F3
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
	'Wmsa010whe()'														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'001'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DCO'																	, ; //X3_ARQUIVO
	'24'																	, ; //X3_ORDEM
	'DCO_LOJCLI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("A1_LOJA")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Loj. Cliente'															, ; //X3_TITULO
	'Tienda clien'															, ; //X3_TITSPA
	'Cust Store'															, ; //X3_TITENG
	'Loja do Cliente'														, ; //X3_DESCRIC
	'Tienda del cliente'													, ; //X3_DESCSPA
	'Customer Store'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio().Or. A149vldcod()'											, ; //X3_VALID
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
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'Wmsa010whe()'														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'002'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DCO'																	, ; //X3_ARQUIVO
	'25'																	, ; //X3_ORDEM
	'DCO_NOMCLI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nome Cliente'															, ; //X3_TITULO
	'Nombre clien'															, ; //X3_TITSPA
	'Cust Name'																, ; //X3_TITENG
	'Nome do Cliente'														, ; //X3_DESCRIC
	'Nombre del cliente'													, ; //X3_DESCSPA
	'Customer Name'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	"IIF(INCLUI,'',POSICIONE('SA1',1,XFILIAL('SA1')+ DCO->DCO_CODCLI+ DCO ->DCO_LOJCLI,'A1_NOME'))", ; //X3_RELACAO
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
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DCO'																	, ; //X3_ARQUIVO
	'26'																	, ; //X3_ORDEM
	'DCO_CODFOR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("A2_COD")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod Parceiro'														, ; //X3_TITULO
	'Cod Parceiro'														, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Código do Parceiro'													, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio().Or. ExistCpo("SA2",M->DCO_CODFOR)'						, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SA2A'																	, ; //X3_F3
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
	'Wmsa010whe()'														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'001'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DCO'																	, ; //X3_ARQUIVO
	'27'																	, ; //X3_ORDEM
	'DCO_LOJFOR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("A2_LOJA")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Loj Parceiro'														, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Loja do Parceiro'													, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio().Or. A149vldcod()'											, ; //X3_VALID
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
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'Wmsa010whe()'														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'002'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DCO'																	, ; //X3_ARQUIVO
	'28'																	, ; //X3_ORDEM
	'DCO_NOMFOR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nome Parceiro'														, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Nome do Parceiro'														, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	"IIF(INCLUI,'',POSICIONE('SA2',1,XFILIAL('SA2')+ DCO->DCO_CODFOR+DCO->DCO_LOJFOR,'A2_NOME'))", ; //X3_RELACAO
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
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

// Campos Tabela DIZ
aAdd( aSX3, { ;
	'DIZ'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DIZ_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DTQ_FILIAL")[1]  											, ; //X3_TAMANHO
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
	'DIZ'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DIZ_FILORI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DTQ_FILORI")[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fil. Origem'															, ; //X3_TITULO
	'Suc. Origen'															, ; //X3_TITSPA
	'Branch Origi'															, ; //X3_TITENG
	'Filial Origem da Viagem'												, ; //X3_DESCRIC
	'Sucursal Origen del Viaje'												, ; //X3_DESCSPA
	'Trip Origin Branch'													, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DL5'																	, ; //X3_F3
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
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DIZ'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DIZ_VIAGEM'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Viagem'																, ; //X3_TITULO
	'Viaje'																	, ; //X3_TITSPA
	'Trip'																	, ; //X3_TITENG
	'Numero da Viagem'														, ; //X3_DESCRIC
	'Numero del Viaje'														, ; //X3_DESCSPA
	'Trip Number'															, ; //X3_DESCENG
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DIZ'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'DIZ_CODUNI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Unitizador'															, ; //X3_TITULO
	'Unitizador'															, ; //X3_TITSPA
	'Starter'																, ; //X3_TITENG
	'Código do unitizador'													, ; //X3_DESCRIC
	'Codigo del unitizador'													, ; //X3_DESCSPA
	'Starter Code'															, ; //X3_DESCENG
	'999999'																, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DCO1'																	, ; //X3_F3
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DIZ'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'DIZ_CODANA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod.Analític'															, ; //X3_TITULO
	'Cod.Analitic'															, ; //X3_TITSPA
	'Analytic Cod'															, ; //X3_TITENG
	'Cod.Analitico Unitizador'												, ; //X3_DESCRIC
	'Cod.Analitico Unitizador'												, ; //X3_DESCSPA
	'Starter Analytic Code'													, ; //X3_DESCENG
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DIZ'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'DIZ_DESUNI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc unitiz'															, ; //X3_TITULO
	'Desc unitiz'															, ; //X3_TITSPA
	'Starter Desc'															, ; //X3_TITENG
	'Descricao do Unitizador'												, ; //X3_DESCRIC
	'Descripcion de Unitizador'												, ; //X3_DESCSPA
	'User Description'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'Iif( Inclui,"",Posicione("DC1",1,xFilial("DC1")+DIZ->DIZ_CODUNI,"DC1_DESUNI"))', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(151) + Chr(128)														, ; //X3_RESERV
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DIZ'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'DIZ_CODCLI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("A1_COD")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod. Cliente'															, ; //X3_TITULO
	'Cod. Cliente'															, ; //X3_TITSPA
	'Client Code'															, ; //X3_TITENG
	'Código do Cliente'														, ; //X3_DESCRIC
	'Codigo del Cliente'													, ; //X3_DESCSPA
	'Client Code'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio().Or. ExistCpo("SA1",M->DIZ_CODCLI)'						, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SA1'																	, ; //X3_F3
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
	'A149vldret()'														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'001'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DIZ'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'DIZ_LOJCLI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("A1_LOJA")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Loj. Cliente'															, ; //X3_TITULO
	'Tienda Clien'															, ; //X3_TITSPA
	'Client Store'															, ; //X3_TITENG
	'Loja do Cliente'														, ; //X3_DESCRIC
	'Tienda del Cliente'													, ; //X3_DESCSPA
	'Client Store'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio().Or. A149vldcod()'											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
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
	'A149vldret()'														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'002'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME
	
aAdd( aSX3, { ;
	'DIZ'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'DIZ_NOMCLI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nome Cliente'															, ; //X3_TITULO
	'Nombre Clien'															, ; //X3_TITSPA
	'Client Name'															, ; //X3_TITENG
	'Nome do Cliente'														, ; //X3_DESCRIC
	'Nombre del Cliente'													, ; //X3_DESCSPA
	'Client Name'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	"Iif(Inclui,'',Posicione('SA1',1,xFilial('SA1')+ DIZ->DIZ_CODCLI+DIZ->DIZ_LOJCLI,'A1_NOME'))", ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DIZ'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'DIZ_CODFOR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("A2_COD")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod Parceiro'														, ; //X3_TITULO
	'Cod Parceiro'														, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Código do Parceiro'													, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio().Or. ExistCpo("SA2",M->DIZ_CODFOR)'						, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SA2A'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)													, ; //X3_RESERV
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
	'A149vldret()'														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'001'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DIZ'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'DIZ_LOJFOR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("A2_LOJA")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Loj Parceiro'														, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Loja do Parceiro'													, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio().Or. A149vldcod()'											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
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
	'A149vldret()'														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'002'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DIZ'																	, ; //X3_ARQUIVO
	'12' 																	, ; //X3_ORDEM
	'DIZ_NOMFOR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nome Parceiro'														, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Nome do Parceiro'    												, ; //X3_DESCRIC
	''								  										, ; //X3_DESCSPA
	''						 												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	"Iif(Inclui,'',Posicione('SA2',1,XFilial('SA2')+ DIZ->DIZ_CODFOR+DIZ->DIZ_LOJFOR,'A2_NOME'))", ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DIZ'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'DIZ_STATUS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Status'																, ; //X3_TITULO
	'Estatus'																, ; //X3_TITSPA
	'Status'																, ; //X3_TITENG
	'Status do Unitizador'													, ; //X3_DESCRIC
	'Estatus del unitizador'												, ; //X3_DESCSPA
	'Unitizer Status'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	"Pertence('123')"														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	"'1'"																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Saida;2=Chegada;3=Movimentacao'										, ; //X3_CBOX
	'1=Salida;2=Llegada;3=Movimiento'										, ; //X3_CBOXSPA
	'1=Departure;2=Arrival;3=Transaction'									, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DIZ'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'DIZ_DATA'																, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Data'																	, ; //X3_TITULO
	'Fecha'																	, ; //X3_TITSPA
	'Date'																	, ; //X3_TITENG
	'Data'																	, ; //X3_DESCRIC
	'Fecha'																	, ; //X3_DESCSPA
	'Date'																	, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'dDataBase'																, ; //X3_RELACAO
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
	'DIZ'																	, ; //X3_ARQUIVO
	'15'																	, ; //X3_ORDEM
	'DIZ_HORA'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Hora'																	, ; //X3_TITULO
	'Hora'																	, ; //X3_TITSPA
	'Time'																	, ; //X3_TITENG
	'Hora'																	, ; //X3_DESCRIC
	'Hora'																	, ; //X3_DESCSPA
	'Time'																	, ; //X3_DESCENG
	'99:99'																, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'left(time(),5)'																, ; //X3_RELACAO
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
	'DIZ'																	, ; //X3_ARQUIVO
	'16'																	, ; //X3_ORDEM
	'DIZ_FILATU'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DTQ_FILIAL")[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial Atual'															, ; //X3_TITULO
	'Suc.Actual'															, ; //X3_TITSPA
	'Curr Branch'															, ; //X3_TITENG
	'Filial Atual'															, ; //X3_DESCRIC
	'Sucursal actual'														, ; //X3_DESCSPA
	'Curr Branch'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'cFilAnt'																, ; //X3_RELACAO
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
	'DIZ'																	, ; //X3_ARQUIVO
	'17'																	, ; //X3_ORDEM
	'DIZ_STADCO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Status DCO'															, ; //X3_TITULO
	'Estatus DCO'															, ; //X3_TITSPA
	'DCO Status'															, ; //X3_TITENG
	'Status DCO'															, ; //X3_DESCRIC
	'Estatus DCO'															, ; //X3_DESCSPA
	'DCO Status'															, ; //X3_DESCENG
	'9'																		, ; //X3_PICTURE
	"Pertence('123')"														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	"'1'"																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Disponivel;2=Em Uso;3=Indisponivel'									, ; //X3_CBOX
	'1=Disponible;2=En uso;3=Indisponible'									, ; //X3_CBOXSPA
	'1=Available;2=In Use;3=Unavailable'									, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

Return aSX3


//--------------------------------------------------------------------
/*/{Protheus.doc} TMS178SIX
Função de processamento da gravação do SIX - Indices

@author TOTVS Protheus
@since  06/08/2014
@obs    Gerado por EXPORDIC - V.4.21.9.5 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function TMS178SIX()
Local aSIX      := {}

aAdd( aSIX, { ;
	'DIZ'																			, ; //INDICE
	'1'																				, ; //ORDEM
	'DIZ_FILIAL+DIZ_FILORI+DIZ_VIAGEM+DIZ_CODUNI+DIZ_CODANA+DIZ_STATUS'	, ; //CHAVE
	'Fil. Origem + Viagem + Unitizador + Cod.Analític + Status'				, ; //DESCRICAO
	'Suc. Origen + Viaje + Unitizador + Cod.Analitic + Estatus'				, ; //DESCSPA
	'Branch Origi + Trip + Starter + Analytic Cod + Status'					, ; //DESCENG
	'S'																				, ; //PROPRI
	''																				, ; //F3
	''																				, ; //NICKNAME
	'S'																				} ) //SHOWPESQ

aAdd( aSIX, { ;
	'DIZ'																			, ; //INDICE
	'2'																				, ; //ORDEM
	'DIZ_FILIAL+DIZ_CODUNI+DIZ_CODANA'											, ; //CHAVE
	'Unitizador + Cod.Analític'													, ; //DESCRICAO
	'Unitizador + Cod.Analitic'													, ; //DESCSPA
	'Starter + Analytic Cod'														, ; //DESCENG
	'S'																				, ; //PROPRI
	''																				, ; //F3
	''																				, ; //NICKNAME
	'S'																				} ) //SHOWPESQ


Return aSIX


//--------------------------------------------------------------------
/*/{Protheus.doc} TMS158SX6
Função de processamento da gravação do SX6 - Parâmetros

@author TOTVS Protheus
@since  06/08/2014
@obs    Gerado por EXPORDIC - V.4.21.9.5 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function TMS178SX6()
Local aSX6      := {}

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_TRUNITI'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Habilita a tela de retorno de unitizadores'						, ; //X6_DESCRIC
	''																		, ; //X6_DSCSPA
	''																		, ; //X6_DSCENG
	'0=Chegada,1=Encerramento,2=Manual'								, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'2'																		, ; //X6_CONTEUD
	'2'																		, ; //X6_CONTSPA
	'2'																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'N'																		} ) //X6_PYME

Return aSX6

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS178SX7º Autor ³ Katia			    º Data ³  26/11/2014 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX7 - Gatilhos      ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMS178SX7                                                  ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS178SX7()
Local aSX7      := {}

//GATILHOS DIZ
aAdd( aSX7, { ;
	'DIZ_CODUNI'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'DC1->DC1_DESUNI'														, ; //X7_REGRA
	'DIZ_DESUNI'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'DC1'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("DC1")+M->DIZ_CODUNI'											, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	'!Empty(M->DIZ_CODUNI)'													} ) //X7_CONDIC
	
aAdd( aSX7, { ;
	'DIZ_CODCLI'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SA1->A1_NOME'														, ; //X7_REGRA
	'DIZ_NOMCLI'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SA1'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("SA1")+M->DIZ_CODCLI+M->DIZ_LOJCLI'						, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'DIZ_CODCLI'															, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'SA1->A1_LOJA'														, ; //X7_REGRA
	'DIZ_LOJCLI'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'DIZ_LOJCLI'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SA1->A1_NOME'														, ; //X7_REGRA
	'DIZ_NOMCLI'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SA1'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("SA1")+M->DIZ_CODCLI+M->DIZ_LOJCLI'						, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC
	
aAdd( aSX7, { ;
	'DIZ_CODFOR'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SA2->A2_NOME'														, ; //X7_REGRA
	'DIZ_NOMFOR'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SA2'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("SA2")+M->DIZ_CODFOR+M->DIZ_LOJFOR'						, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'DIZ_CODFOR'															, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'SA2->A2_LOJA'														, ; //X7_REGRA
	'DIZ_LOJFOR'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'DIZ_LOJFOR'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SA2->A2_NOME'														, ; //X7_REGRA
	'DIZ_NOMFOR'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SA2'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("SA2")+M->DIZ_CODFOR+M->DIZ_LOJFOR'						, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//GATILHOS DCO
aAdd( aSX7, { ;
	'DCO_CODCLI'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SA1->A1_NOME'														, ; //X7_REGRA
	'DCO_NOMCLI'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SA1'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("SA1")+M->DCO_CODCLI+M->DCO_LOJCLI'						, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'DCO_CODCLI'															, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'SA1->A1_LOJA'														, ; //X7_REGRA
	'DCO_LOJCLI'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'DCO_LOJCLI'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SA1->A1_NOME'														, ; //X7_REGRA
	'DCO_NOMCLI'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SA1'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("SA1")+M->DCO_CODCLI+M->DCO_LOJCLI'						, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC
	
aAdd( aSX7, { ;
	'DCO_CODFOR'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SA2->A2_NOME'														, ; //X7_REGRA
	'DCO_NOMFOR'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SA2'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("SA2")+M->DCO_CODFOR+M->DCO_LOJFOR'						, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'DCO_CODFOR'															, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'SA2->A2_LOJA'														, ; //X7_REGRA
	'DCO_LOJFOR'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'DCO_LOJFOR'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SA2->A2_NOME'														, ; //X7_REGRA
	'DCO_NOMFOR'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SA2'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("SA2")+M->DCO_CODFOR+M->DCO_LOJFOR'						, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC	

Return aSX7

//--------------------------------------------------------------------
/*/{Protheus.doc} TMS178SXB
Função de processamento da gravação do SXB - Consultas

@author TOTVS Protheus
@since  06/02/2015
@obs    Gianni
@version 1.0
/*/
//--------------------------------------------------------------------
Function TMS178SXB()
Local aSXB      := {}

SXB->(dbSetOrder(1))
If !SXB->(MsSeek('DCO1'))
	
	Aadd(aSXB,{'DCO1',;		// Alias
	'1',;						// Tipo
	"01",;						// Sequencia
	"DB",;						// Coluna
	"Selecao Unitizador",;	// Descricao
	"",;						// Descricao - Espanhol
	"",;						// Descricao - Ingles
	"DCO",;					// Conteudo
	"" 	} )			    		// WContem
	
	Aadd(aSXB,{'DCO1',;		// Alias
	'2',;						// Tipo
	"01",;						// Sequencia
	"01",;						// Coluna
	"Unitizador + Cod.ana",; // Descricao
	'',;						// Descricao - Espanhol
	'',;						// Descricao - Ingles
	"DCO1",;					// Conteudo
	"" } )		      			// WContem
	
	Aadd(aSXB,{'DCO1',;	   // Alias
	'4',;						// Tipo
	"01",;						// Sequencia
	"01",;						// Coluna
	"Unitizador",;			// Descricao
	"",;  						// Descricao - Espanhol
	"",;   				 	// Descricao - Ingles
	"DCO_UNITIZ",;			// Conteudo
	"" } )		      			// WContem
	
	Aadd(aSXB,{'DCO1',;		// Alias
	'4',;						// Tipo
	"01",;						// Sequencia
	"02",;						// Coluna
	"Cod.Analitic",;			// Descricao
	"",;						// Descricao - Espanhol
	"",;						// Descricao - Ingles
	"DCO_CODANA",;			// Conteudo
	"" 	} )			    		// WContem
	
	Aadd(aSXB,{'DCO1',;		// Alias
	'5',;						// Tipo
	"01",;						// Sequencia
	"",;						// Coluna
	"",; 						// Descricao
	'',;						// Descricao - Espanhol
	'',;						// Descricao - Ingles
	"DCO->DCO_UNITIZ",;		// Conteudo
	"" } )		      			// WContem
	
	Aadd(aSXB,{'DCO1',;	   // Alias
	'5',;						// Tipo
	"02",;						// Sequencia
	"",;						// Coluna
	"",;						// Descricao
	"",;  						// Descricao - Espanhol
	"",;   				 	// Descricao - Ingles
	"DCO->DCO_CODANA",;		// Conteudo
	"" } )		      			// WContem
					
	Aadd(aSXB,{'DCO1',;	   // Alias
	'6',;						// Tipo
	"01",;						// Sequencia
	"",;						// Coluna
	"",;						// Descricao
	"",;  						// Descricao - Espanhol
	"",;   				 	// Descricao - Ingles
	"Tmsa148Pesq()",;			// Conteudo
	"" } )		      			// WContem
									
					
EndIf                      

Return aClone( aSXB )

//--------------------------------------------------------------------
/*/{Protheus.doc} TMS11R178DES
Retorna a Descrição do Update

@author TOTVS Protheus
@since  06/08/2014
@obs    Gerado por EXPORDIC - V.4.21.9.5 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Function TMS11R178DES()

Local aRet := {}

//------------------------------------------------------------------------
//  ESTRUTURA DO ARRAY aRET
//------------------------------------------------------------------------
//³ aRet[01] - (C) Nome da Function                                      ³
//³ aRet[02] - (C) Descritivo do Update                                  ³
//³ aRet[03] - (L) Situacao para determinar se o Update ja foi executado ³
//³ aRet[04] - (C) Numero do Chamado / Numero do BOPS                    ³
//³ aRet[05] - (C) Boletim tecnico publicado no FTP (Nome do Arquivo)    ³
//------------------------------------------------------------------------
aAdd( aRet, "TMS11R178")
aAdd( aRet, "Controle de Unitizadores")
aAdd( aRet, AliasInDic("DCO") .And. DCO->(FieldPos("DCO_CODCLI")) > 0 )
aAdd( aRet, "TQGRTT" )
aAdd( aRet, "" )

Return( aRet )

//--------------------------------------------------------------------
/*/{Protheus.doc} TMSAtuHlp
Retorna a Descrição do Update

@author TOTVS Protheus
@since  06/08/2014
@obs    Gerado por EXPORDIC - V.4.21.9.5 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function TMSAtuHlp()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajustando os Helps de Campos                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {}

//
// Helps Tabela DIZ
//
aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDIZ_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Filial de Origem da viagem.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDIZ_FILORI", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Número da viagem.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDIZ_VIAGEM", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Código de identificação do Unitizador.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDIZ_CODUNI", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Cadastro Analítico')
aAdd( aHlpPor, 'do Unitizador.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDIZ_CODANA", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do Unitizador.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDIZ_DESUNI", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Cliente Cadastrado de onde o')
aAdd( aHlpPor, 'Unitizador ficou alocado. Caso o ')
aAdd( aHlpPor, 'Parceiro esteja preenchido, não será')
aAdd( aHlpPor, 'possivel informar o Cliente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDIZ_CODCLI", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Loja do Cliente de onde o Unitizador')
aAdd( aHlpPor, 'ficou alocado.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDIZ_LOJCLI", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Cliente de onde o Unitizador')
aAdd( aHlpPor, 'ficou alocado.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDIZ_NOMCLI", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Parceiro de onde o Unitizador')
aAdd( aHlpPor, 'ficou alocado. Parceiro é um outro trans')
aAdd( aHlpPor, 'portador, neste caso, esta cadastrado em')
aAdd( aHlpPor, 'Fornecedores (SA2). Caso o Cliente este')
aAdd( aHlpPor, 'ja preenchido, não será possivel infor')
aAdd( aHlpPor, 'mar o Parceiro.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDIZ_CODFOR", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Loja do Parceiro de onde o Unitizador')
aAdd( aHlpPor, 'ficou alocado. Parceiro é um outro')
aAdd( aHlpPor, 'transportador, neste caso, esta ca')
aAdd( aHlpPor, 'dastrado em Fornecedores (SA2).' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDIZ_LOJFOR", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Parceiro de onde o Unitizador')
aAdd( aHlpPor, 'ficou alocado. Parceiro é um outro')
aAdd( aHlpPor, 'transportador, neste caso, esta ca')
aAdd( aHlpPor, 'dastrado em Fornecedores (SA2).' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDIZ_NOMFOR", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Status do Unitizador na Viagem. Atualiza')
aAdd( aHlpPor, 'do na inclusão do Unitizador na viagem')
aAdd( aHlpPor, 'e no retorno do Unitizador.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDIZ_STATUS", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Data das movimentações do Unitizador na viagem.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDIZ_DATA", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Horário em que os Unitizadores foram mo')
aAdd( aHlpPor, 'vimentados na viagem.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDIZ_HORA", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Filial Atual do Unitizador.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDIZ_FILATU", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Indica o status do Unitizador no Ca')
aAdd( aHlpPor, 'dastro padrão (tabela DCO).' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDIZ_STADCO", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
// Helps Tabela DCO
//

aHlpPor := {}
aAdd( aHlpPor, 'Código do Cliente de onde o Unitizador')
aAdd( aHlpPor, 'ficou alocado.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDCO_CODCLI", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Loja do Cliente de onde o Unitizador')
aAdd( aHlpPor, 'ficou alocado.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDCO_LOJCLI", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Cliente de onde o Unitizador')
aAdd( aHlpPor, 'ficou alocado.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDCO_NOMCLI", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Código do Parceiro de onde o Unitizador')
aAdd( aHlpPor, 'ficou alocado. Parceiro é um outro trans')
aAdd( aHlpPor, 'portador, neste caso, esta cadastrado')
aAdd( aHlpPor, 'em Fornecedores (SA2).' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDCO_CODFOR", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Loja do Parceiro de onde o Unitizador')
aAdd( aHlpPor, 'ficou alocado.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDCO_LOJFOR", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Parceiro (Transportador) de onde')
aAdd( aHlpPor, 'o Unitizador ficou alocado.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDCO_NOMFOR", aHlpPor, aHlpEng, aHlpSpa, .T. )

//helps dos fontes

aHelpPor := {}
aHelpEng := {}
aHelpSpa := {}
aHelpPor := {"Para retornar Unitizadores, viagem","deve estar encerrada ou chegada","em filial!."}
PutHelp('PTMSA14112',aHelpPor, aHelpEng, aHelpSpa, .F.)  

aHelpPor := {}
aHelpEng := {}
aHelpSpa := {}
aHelpPor := {"Não existem Unitizadores para esta","viagem."}
PutHelp('PTMSA14113',aHelpPor, aHelpEng, aHelpSpa, .F.)


aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aHlpPor := {"Os unitizadores utilizados nesta viagem,"," já estão sendo utilizados em outras","viagens. ","Favor realizar as exclusões subsequentes."}
PutHelp('PTMSA14901',aHlpPor, aHlpEng, aHlpSpa, .T.)

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aHlpPor := {"Este Unitizador selecionado para retorno","de viagem, pertence à viagem de","número: "}
PutHelp('PTMSA14902',aHlpPor, aHlpEng, aHlpSpa, .T.)

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aHlpPor := {"O Unitizador não possui uma Viagem,","por este motivo não pode ser incluido","na Seleção."}
PutHelp('PTMSA14903',aHlpPor, aHlpEng, aHlpSpa, .T.)

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aHlpPor := {"Unitizador em uso em outra Viagem"}
PutHelp('PTMSA14904',aHlpPor, aHlpEng, aHlpSpa, .T.)

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aHlpPor := {"O Unitizador de código "}
PutHelp('PTMSA14905',aHlpPor, aHlpEng, aHlpSpa, .T.)

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aHlpPor := {"Este Unitizador está "}
PutHelp('PTMSA14801',aHlpPor, aHlpEng, aHlpSpa, .T.)

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aHlpPor := {"Unitizador não esta cadastrado."}
PutHelp('PTMSA14802',aHlpPor, aHlpEng, aHlpSpa, .T.)

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aHlpPor := {"Exclusão não permitida!","Este Unitizador esta sendo utilizado","em uma viagem."}
PutHelp('PWMSA010H02',aHlpPor, aHlpEng, aHlpSpa, .T.)

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aHlpPor := {"Exclusão não permitida!"}
PutHelp('PWMSA010H03',aHlpPor, aHlpEng, aHlpSpa, .T.)

Return .T.
//--------------------------------------------------------------------
/*/{Protheus.doc} TMS178SX1
Função de processamento da gravação do SX1 - Perguntas

@author TOTVS Protheus
@since  06/03/2015
@obs    Gianni
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function TMS178SX1()

Local aArea    := GetArea()
Local aAreaDic := SX1->( GetArea() )
Local aHelpPor := {}
Local aHelpEng := {}
Local aHelpSpa := {}


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Perguntas -> TMB144        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//MV_PAR03
PutSx1( "TMB144", "03", "Exibir restricoes informativ ?","","",;
"MV_CH3","N" ,1,0,1,"C","","","","","mv_par03","Sim","Si","Yes","","Nao","No","No",,,,,,,,,,;
aHelpPor,aHelpEng,aHelpSpa)

//MV_PAR04
Aadd( aHelpPor, "Retorno de Unitizadores para")
Aadd( aHelpPor, "viagens que não possuem")
Aadd( aHelpPor, " Unitizadores em sua geração.")
Aadd( aHelpSpa, "")
Aadd( aHelpEng, "")
PutSx1( "TMB144", "04", "Retorno de Unitizadores ?","","",;
"MV_CH4","C" ,1,0,1,"C","","","","","mv_par04","Sim","Si","Yes","","Nao","No","No",,,,,,,,,,;
aHelpPor,aHelpEng,aHelpSpa)

RestArea( aAreaDic )
RestArea( aArea )
Return NIL