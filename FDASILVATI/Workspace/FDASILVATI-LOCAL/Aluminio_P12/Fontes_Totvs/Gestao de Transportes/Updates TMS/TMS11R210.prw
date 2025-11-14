#INCLUDE "PROTHEUS.CH"
#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

//--------------------------------------------------------------------
/*/{Protheus.doc} TMS11R210
Atualizações referente XXXXXXXXXXXXXXXXXXXXXX PL XX

@author TOTVS Protheus
@since  03/10/2016
@obs    Gerado por EXPORDIC - V.5.2.1.0 EFS / Upd. V.4.20.15 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Function TMS11R210()
Local aRet      := { {}, {}, {}, {}, {}, {}, {}, {} }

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
// aRet[08] - Array com os dados SX6
//------------------------------------------------------------------------

aRet[1] := TmsAtuSX2()
aRet[2] := TmsAtuSIX()
aRet[3] := TmsAtuSX3()
aRet[5] := TmsAtuSX7()

Return( aClone(aRet) )



//--------------------------------------------------------------------
/*/{Protheus.doc} TMSAtuSX2
Função de processamento da gravação do SX2 - Arquivos

@author TOTVS Protheus
@since  03/10/2016
@obs    Gerado por EXPORDIC - V.5.2.1.0 EFS / Upd. V.4.20.15 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function TMSAtuSX2()
Local aSX2      := {}

dbSelectArea( "SX2" )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cPath := IIf( Right( AllTrim( cPath ), 1 ) <> "\", PadR( AllTrim( cPath ) + "\", Len( cPath ) ), cPath )
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

//
// Tabela DJL
//
aAdd( aSX2, { ;
	'DJL'																	, ; //X2_CHAVE           
	cPath																	, ; //X2_PATH            
	'DJL'+cEmpr																, ; //X2_ARQUIVO         
	'CIOT X VEICULOS'														, ; //X2_NOME            
	'CIOT X VEICULOS'														, ; //X2_NOMESPA         
	'CIOT X VEICULOS'														, ; //X2_NOMEENG         
	0																		, ; //X2_DELET           
	'C'																		, ; //X2_MODO            
	''																		, ; //X2_TTS             
	''																		, ; //X2_ROTINA          
	''																		, ; //X2_PYME            
	'DJL_FILIAL+DJL_CIOT+DJL_CODVEI'										, ; //X2_UNICO           
	'E'																		, ; //X2_MODOEMP         
	'E'																		, ; //X2_MODOUN          
	43																		, ; //X2_MODULO          
	''																		, ; //X2_SYSOBJ          
	''																		} ) //X2_USROBJ          


Return aCLone(aSX2)

//--------------------------------------------------------------------
/*/{Protheus.doc} TmsAtuSX3
Função de processamento da gravação do SX3 - Campos

@author TOTVS Protheus
@since  03/10/2016
@obs    Gerado por EXPORDIC - V.5.2.1.0 EFS / Upd. V.4.20.15 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function TmsAtuSX3()
Local aSX3      := {}

//
// --- ATENÇÃO ---
// Coloque .F. na 2a. posição de cada elemento do array, para os dados do SX3
// que não serão atualizados quando o campo já existir.
//

//
// Tabela DJL
//
aAdd( aSX3, { ;
	'DJL'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DJL_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial do Sistema'														, ; //X3_DESCRIC
	'Sucursal'																, ; //X3_DESCSPA
	'Branch of the System'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJL'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DJL_CIOT'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	17																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'CIOT'																	, ; //X3_TITULO
	'CIOT'																	, ; //X3_TITSPA
	'CIOT'																	, ; //X3_TITENG
	'Cod. Ident.Operac.Transp.'												, ; //X3_DESCRIC
	'Cod. Ident.Operac.Transp.'												, ; //X3_DESCSPA
	'Cod. Ident.Operac.Transp.'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJL'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DJL_CODVEI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod.Veiculo'															, ; //X3_TITULO
	'Cod.Veiculo'															, ; //X3_TITSPA
	'Cod.Veiculo'															, ; //X3_TITENG
	'Codigo do Veiculo'														, ; //X3_DESCRIC
	'Codigo do Veiculo'														, ; //X3_DESCSPA
	'Codigo do Veiculo'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJL'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'DJL_DATINI'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Dt. Ger CIOT'															, ; //X3_TITULO
	'Dt. Ger CIOT'															, ; //X3_TITSPA
	'Dt. Ger CIOT'															, ; //X3_TITENG
	'Data geracao do CIOT'													, ; //X3_DESCRIC
	'Data geracao do CIOT'													, ; //X3_DESCSPA
	'Data geracao do CIOT'													, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJL'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'DJL_DATFIM'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Dt.Prz. CIOT'															, ; //X3_TITULO
	'Dt.Prz. CIOT'															, ; //X3_TITSPA
	'Dt.Prz. CIOT'															, ; //X3_TITENG
	'Data de validade do CIOT'												, ; //X3_DESCRIC
	'Data de validade do CIOT'												, ; //X3_DESCSPA
	'Data de validade do CIOT'												, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJL'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'DJL_DATFEC'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Dt.Fech CIOT'															, ; //X3_TITULO
	'Dt.Fech CIOT'															, ; //X3_TITSPA
	'Dt.Fech CIOT'															, ; //X3_TITENG
	'Data Fechamento do CIOT'												, ; //X3_DESCRIC
	'Data Fechamento do CIOT'												, ; //X3_DESCSPA
	'Data Fechamento do CIOT'												, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DJL'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'DJL_STATUS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Status CIOT'															, ; //X3_TITULO
	'Status CIOT'															, ; //X3_TITSPA
	'Status CIOT'															, ; //X3_TITENG
	'Status CIOT'															, ; //X3_DESCRIC
	'Status CIOT'															, ; //X3_DESCSPA
	'Status CIOT'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Aberto;2=Fechado;3=Encerrado;9=Cancelado'							, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

//
// Tabela DTQ
//
aAdd( aSX3, { ;
	'DTQ'																	, ; //X3_ARQUIVO
	'42'																	, ; //X3_ORDEM
	'DTQ_IDPDG'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	20																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'ID.Vge.Pdg'															, ; //X3_TITULO
	'ID.Vge.Pdg'															, ; //X3_TITSPA
	'ID.Vge.Pdg'															, ; //X3_TITENG
	'ID.Viagem Pedagio'														, ; //X3_DESCRIC
	'ID.Viagem Pedagio'														, ; //X3_DESCSPA
	'ID.Viagem Pedagio'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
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
	''																		} ) //X3_PYME

//
// Tabela DTR
//
aAdd( aSX3, { ;
	'DTR'																	, ; //X3_ARQUIVO
	'48'																	, ; //X3_ORDEM
	'DTR_TPCIOT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo CIOT'																, ; //X3_TITULO
	'Tipo CIOT'																, ; //X3_TITSPA
	'Tipo CIOT'																, ; //X3_TITENG
	'Tipo do CIOT'															, ; //X3_DESCRIC
	'Tipo do CIOT'															, ; //X3_DESCSPA
	'Tipo do CIOT'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	"'1'"																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Por viagem;2=Por periodo'											, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DTR'																	, ; //X3_ARQUIVO
	'49'																	, ; //X3_ORDEM
	'DTR_DTFMCI'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Dt.Enc. CIOT'															, ; //X3_TITULO
	'Dt.Enc. CIOT'															, ; //X3_TITSPA
	'Dt.Enc. CIOT'															, ; //X3_TITENG
	'Data de encerramento CIOT'												, ; //X3_DESCRIC
	'Data de encerramento CIOT'												, ; //X3_DESCSPA
	'Data de encerramento CIOT'												, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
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
	''																		} ) //X3_PYME

//
// Tabela DUJ
//
aAdd( aSX3, { ;
	'DUJ'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'DUJ_TPCIOT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo CIOT'																, ; //X3_TITULO
	'Tipo CIOT'																, ; //X3_TITSPA
	'Tipo CIOT'																, ; //X3_TITENG
	'Tipo de CIOT'															, ; //X3_DESCRIC
	'Tipo de CIOT'															, ; //X3_DESCSPA
	'Tipo de CIOT'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	"'1'"																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	"pertence('12')"														, ; //X3_VLDUSER
	'1=Por viagem;2=Por periodo'											, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DUJ'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'DUJ_PRCIOT'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Prazo CIOT'															, ; //X3_TITULO
	'Prazo CIOT'															, ; //X3_TITSPA
	'Prazo CIOT'															, ; //X3_TITENG
	'Prazo do CIOT'															, ; //X3_DESCRIC
	'Prazo do CIOT'															, ; //X3_DESCSPA
	'Prazo do CIOT'															, ; //X3_DESCENG
	'@E 9999'																, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	'Positivo()'															, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME


Return aClone(aSX3)


//--------------------------------------------------------------------
/*/{Protheus.doc} TmsAtuSIX
Função de processamento da gravação do SIX - Indices

@author TOTVS Protheus
@since  03/10/2016
@obs    Gerado por EXPORDIC - V.5.2.1.0 EFS / Upd. V.4.20.15 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function TmsAtuSIX()
Local aSIX      := {}

//
// Tabela DJL
//
aAdd( aSIX, { ;                                                                                                  
	'DJL'																	, ; //INDICE                      
	'1'																		, ; //ORDEM                       
	'DJL_FILIAL+DJL_CIOT+DJL_CODVEI'										, ; //CHAVE                       
	'CIOT+Cod.Veiculo'														, ; //DESCRICAO                   
	'CIOT+Cod.Veiculo'														, ; //DESCSPA                     
	'CIOT+Cod.Veiculo'														, ; //DESCENG                     
	'U'																		, ; //PROPRI                      
	''																		, ; //F3                          
	''																		, ; //NICKNAME                    
	'S'																		} ) //SHOWPESQ                    
                                                                                                                 
aAdd( aSIX, { ;
	'DJL'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'DJL_FILIAL+DJL_CODVEI+DJL_CIOT'										, ; //CHAVE
	'Cod.Veiculo+CIOT'														, ; //DESCRICAO
	'Cod.Veiculo+CIOT'														, ; //DESCSPA
	'Cod.Veiculo+CIOT'														, ; //DESCENG
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'DJL'																	, ; //INDICE
	'3'																		, ; //ORDEM
	'DJL_FILIAL+DJL_CODVEI+DJL_DATINI'										, ; //CHAVE
	'Cod.Veiculo+Dt. Ger CIOT'												, ; //DESCRICAO
	'Cod.Veiculo+Dt. Ger CIOT'												, ; //DESCSPA
	'Cod.Veiculo+Dt. Ger CIOT'												, ; //DESCENG
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

Return aClone(aSIX)


//--------------------------------------------------------------------
/*/{Protheus.doc} TmsAtuSX7
Função de processamento da gravação do SX7 - Gatilhos

@author TOTVS Protheus
@since  03/10/2016
@obs    Gerado por EXPORDIC - V.5.2.1.0 EFS / Upd. V.4.20.15 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function TmsAtuSX7()
Local aSX7      := {}

//
// Campo DTR_CODVEI
//
aAdd( aSX7, { ;
	'DTR_CODVEI'															, ; //X7_CAMPO                     
	'006'																	, ; //X7_SEQUENC                   
	'a240TpCiot()'															, ; //X7_REGRA                     
	'DTR_TPCIOT'															, ; //X7_CDOMIN                    
	'P'																		, ; //X7_TIPO                      
	'N'																		, ; //X7_SEEK                      
	''																		, ; //X7_ALIAS                     
	0																		, ; //X7_ORDEM                     
	''																		, ; //X7_CHAVE                     
	'S'																		, ; //X7_PROPRI                    
	''																		} ) //X7_CONDIC                    

aAdd( aSX7, { ;
	'DTR_CODVEI'															, ; //X7_CAMPO
	'007'																	, ; //X7_SEQUENC
	'a240DtCiot()'															, ; //X7_REGRA
	'DTR_DTFMCI'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC


Return aClone(aSX7)


//--------------------------------------------------------------------
/*/{Protheus.doc} TMS11R210DES
Retorna a Descrição do Update

@author TOTVS Protheus
@since  03/10/2016
@obs    Gerado por EXPORDIC - V.5.2.1.0 EFS / Upd. V.4.20.15 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Function TMS11R210DES()
Local aRet := {}

//------------------------------------------------------------------------
//  ESTRUTURA DO ARRAY aRET
//------------------------------------------------------------------------
// aRet[01] - (C) Nome da Function
// aRet[02] - (C) Descritivo do Update
// aRet[03] - (L) Situação para determinar se o Update ja foi executado
// aRet[04] - (C) Projeto Lógico
//------------------------------------------------------------------------
aAdd( aRet, "TMS11R210")
aAdd( aRet, "CIOT por período")
aAdd( aRet, AliasInDic("DJL") )
aAdd( aRet, ""               )
aAdd( aRet, "CIOT por período")

Return( aRet )
