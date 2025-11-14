#INCLUDE "PROTHEUS.CH"
#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

//--------------------------------------------------------------------
/*/{Protheus.doc} OMS11R103
Atualizações referente a inclusão de parametros de configuração para integração com o Cockpit Logístico

@author TOTVS Protheus
@since  03/11/2016
@obs    Gerado por EXPORDIC - V.4.25.11.9 EFS / Upd. V.4.20.13 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Function OMS11R103()
Local aRet      := { {}, {}, {}, {}, {}, {}, {}, {}, {} }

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

aRet[1] := FSAtuSX2()
aRet[2] := FSAtuSIX()
aRet[3] := FSAtuSX3()
//aRet[4] := FSAtuSX5()
//aRet[5] := FSAtuSX7() 
//aRet[6] := FSAtuSXA()
aRet[7] := FSAtuSXB()

FSAtuSX1()
//aRet[9] := FSAtuSX6()

FSAtuHlp()

Return( aRet )

//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSIX
Função de processamento da gravação do SIX - Indices

@author TOTVS Protheus
@since  02/03/2016
@obs    Gerado por EXPORDIC - V.4.25.11.9 EFS / Upd. V.4.20.15 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSIX()
Local aSIX := {}

//
// Tabela DK0
//
aAdd( aSIX, { ;
	'DK0'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'DK0_FILIAL+DK0_REGID+DK0_VIAGID'									    , ; //CHAVE
	'Regional + Viagem'													    , ; //DESCRICAO
	'Regional + Viajes'													    , ; //DESCSPA
	'Regional + Travel'													    , ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ
	
aAdd( aSIX, { ;
	'DK0'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'DK0_FILIAL+DK0_CARGA'									                , ; //CHAVE
	'Filial + Carga'													    , ; //DESCRICAO
	'Filial + Carga'													    , ; //DESCSPA
	'Branch + Freight'													    , ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ
	
//
// Tabela DJW
//
aAdd( aSIX, { ;
	'DJW'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'DJW_FILIAL+DJW_CDREG'													, ; //CHAVE
	'Código'																, ; //DESCRICAO
	'Código'																, ; //DESCSPA
	'Code'																	, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'DJW'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'DJW_TABELA+DJW_CHAVE'													, ; //CHAVE
	'Tabela + Chave Tab'													, ; //DESCRICAO
	'Tabla + Clave Tab'														, ; //DESCSPA
	'Table + Table Key'														, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'DJW'																	, ; //INDICE
	'3'																		, ; //ORDEM
	'DJW_TABELA+STR(DJW_RECTAB)'											, ; //CHAVE
	'Tabela + Recno Tabela'													, ; //DESCRICAO
	'Tabla + Recno Tabla'													, ; //DESCSPA
	'Table + Table Recno'													, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'DJW'																	, ; //INDICE
	'4'																		, ; //ORDEM
	'DJW_FILIAL+DTOS(DJW_DATA)'												, ; //CHAVE
	'Data Reg'																, ; //DESCRICAO
	'Fecha Reg'																, ; //DESCSPA
	'Rec Date'																, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'DJW'																	, ; //INDICE
	'5'																		, ; //ORDEM
	'DJW_FILIAL+DJW_SITENV'													, ; //CHAVE
	'Sit Env Mail'															, ; //DESCRICAO
	'Sit Env Mail'															, ; //DESCSPA
	'St send Mail'															, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'DJW'																	, ; //INDICE
	'6'																		, ; //ORDEM
	'DJW_FILIAL+DJW_TPREG'													, ; //CHAVE
	'Tipo Registr'															, ; //DESCRICAO
	'Tipo Registr'															, ; //DESCSPA
	'Rec Type'																, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ
	
aAdd( aSIX, { ;
	'DK1'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'DK1_FILIAL+DK1_REGID+DK1_VIAGID+DK1_UNIDID+DK1_ITEMPE'  				, ; //CHAVE
	'Filial + Regional + Viagem + Identificador Unic + N Item'				, ; //DESCRICAO
	'Filial + Regional + Viagem + Identificador Unic + N Item'				, ; //DESCSPA
	'Regional + Viagem + Identificador Unic + N Item'						, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;	
	'DK1'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'DK1_FILIAL+DK1_FILPED+DK1_PEDIDO+DK1_ITEMPE'							, ; //CHAVE
	'Filial + Filial Pedido + Id Pedido'									, ; //DESCRICAO
	'Filial + Filial Pedido + Id Pedido'									, ; //DESCSPA
	'Filial Pedido + Id Pedido'  											, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ
	
Return aSix

//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX3
Função de processamento da gravação do SX3 - Campos

@author TOTVS Protheus
@since  02/03/2016
@obs    Gerado por EXPORDIC - V.4.25.11.9 EFS / Upd. V.4.20.15 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX3()
Local aSX3      := {}
//
// Campos Tabela DAK
//
aAdd( aSX3, { ;
	'DAK'																	, ; //X3_ARQUIVO
	'29'																	, ; //X3_ORDEM
	'DAK_VIAROT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Via. Rot.'															, ; //X3_TITULO
	'Via. Rot.'															, ; //X3_TITSPA
	'Via. Rot.'															, ; //X3_TITENG
	'Viagem Roteirizador'												, ; //X3_DESCRIC
	'Viagem Roteirizador'												, ; //X3_DESCSPA
	'Viagem Roteirizador'												, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)													    , ; //X3_RESERV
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
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	'N'																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
	
//
// Campos Tabela DK0
//
aAdd( aSX3, { ;
	'DK0'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DK0_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSx3("DAK_FILIAL")[1]												    , ; //X3_TAMANHO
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
	''																		, ; //X3_PYME
	'N'																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

aAdd( aSX3, { ;
	'DK0'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DK0_REGID'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Regional'																, ; //X3_TITULO
	'Regional'																, ; //X3_TITSPA
	'RegionSource'															, ; //X3_TITENG
	'RegionSourceId'														, ; //X3_DESCRIC
	'RegionSourceId'														, ; //X3_DESCSPA
	'RegionSourceId'														, ; //X3_DESCENG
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
	''																		, ; //X3_PYME
	'N'																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

aAdd( aSX3, { ;
	'DK0'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DK0_VIAGID'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Viagem CPL'															, ; //X3_TITULO
	'Viagem CPL'															, ; //X3_TITSPA
	'Viagem CPL'															, ; //X3_TITENG
	'Identifier'															, ; //X3_DESCRIC
	'Identifier'															, ; //X3_DESCSPA
	'Identifier'															, ; //X3_DESCENG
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
	''																		, ; //X3_PYME
	'N'																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

aAdd( aSX3, { ;
	'DK0'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'DK0_TRANSP'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Transp CPL'															, ; //X3_TITULO
	'Transp CPL'															, ; //X3_TITSPA
	'Transp CPL'															, ; //X3_TITENG
	'carrierId'																, ; //X3_DESCRIC
	'carrierId'																, ; //X3_DESCSPA
	'carrierId'																, ; //X3_DESCENG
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
	''																		, ; //X3_PYME
	'N'																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

aAdd( aSX3, { ;
	'DK0'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'DK0_IDCEST'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cesta'																	, ; //X3_TITULO
	'Cesta'																	, ; //X3_TITSPA
	'Cesta'																	, ; //X3_TITENG
	'basketSourceId'														, ; //X3_DESCRIC
	'basketSourceId'														, ; //X3_DESCSPA
	'basketSourceId'														, ; //X3_DESCENG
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
	''																		, ; //X3_PYME
	'N'																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

aAdd( aSX3, { ;
	'DK0'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'DK0_TIPVEI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo Veiculo'															, ; //X3_TITULO
	'Tipo Veiculo'															, ; //X3_TITSPA
	'Tipo Veiculo'															, ; //X3_TITENG
	'vehicleId'																, ; //X3_DESCRIC
	'vehicleId'																, ; //X3_DESCSPA
	'vehicleId'																, ; //X3_DESCENG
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
	''																		, ; //X3_PYME
	'N'																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

aAdd( aSX3, { ;
	'DK0'																	       , ; //X3_ARQUIVO
	'07'																	       , ; //X3_ORDEM
	'DK0_DESTIP'															       , ; //X3_CAMPO
	'C'																		       , ; //X3_TIPO
	30																	           , ; //X3_TAMANHO
	0																		       , ; //X3_DECIMAL
	'Desc Tp Veic'															       , ; //X3_TITULO
	'Desc Tp Veic'															       , ; //X3_TITSPA
	'Desc Tp Veic'															       , ; //X3_TITENG
	'vehicleDescription'													       , ; //X3_DESCRIC
	'vehicleDescription'													       , ; //X3_DESCSPA
	'vehicleDescription'													       , ; //X3_DESCENG
	'@!'																		   , ; //X3_PICTURE
	''																		       , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					       , ; //X3_USADO
	'If(Inclui,"",Posicione("DUT",1,xFilial("DUT")+DK0->DK0_TIPVEI,"DUT_DESCRI "))', ; //X3_RELACAO
	''																	           , ; //X3_F3
	0																			   , ; //X3_NIVEL
	Chr(254) + Chr(192)															   , ; //X3_RESERV
	''																		       , ; //X3_CHECK
	''																		       , ; //X3_TRIGGER
	'S'																		       , ; //X3_PROPRI
	'N'																		       , ; //X3_BROWSE
	'V'																		       , ; //X3_VISUAL
	'V'																		       , ; //X3_CONTEXT
	''																		       , ; //X3_OBRIGAT
	''																		       , ; //X3_VLDUSER
	''																		       , ; //X3_CBOX
	''																		       , ; //X3_CBOXSPA
	''																		       , ; //X3_CBOXENG
	''																		       , ; //X3_PICTVAR
	''																		       , ; //X3_WHEN
	''																		       , ; //X3_INIBRW
	''																		       , ; //X3_GRPSXG
	''																		       , ; //X3_FOLDER
	''																		       , ; //X3_PYME
	'N'																		       , ; //X3_ORTOGRA
	'N'																		       } ) //X3_IDXFLD

aAdd( aSX3, { ;
	'DK0'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'DK0_PLACA'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Placa Veic'															, ; //X3_TITULO
	'Placa Veic'															, ; //X3_TITSPA
	'Placa Veic'															, ; //X3_TITENG
	'truckLicensePlate'														, ; //X3_DESCRIC
	'truckLicensePlate'														, ; //X3_DESCSPA
	'truckLicensePlate'														, ; //X3_DESCENG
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
	''																		, ; //X3_PYME
	'N'																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

aAdd( aSX3, { ;
	'DK0'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'DK0_ESTPLA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'UF Placa'																, ; //X3_TITULO
	'UF Placa'																, ; //X3_TITSPA
	'UF Placa'																, ; //X3_TITENG
	'truckLicensePlateState'												, ; //X3_DESCRIC
	'truckLicensePlateState'												, ; //X3_DESCSPA
	'truckLicensePlateState'												, ; //X3_DESCENG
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
	''																		, ; //X3_PYME
	'N'																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

aAdd( aSX3, { ;
	'DK0'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'DK0_DATINT'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Data Integr'															, ; //X3_TITULO
	'Data Integr'															, ; //X3_TITSPA
	'Data Integr'															, ; //X3_TITENG
	'Data Integracao'														, ; //X3_DESCRIC
	'Data Integracao'														, ; //X3_DESCSPA
	'Data Integracao'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'DATE()'																, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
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
	''																		, ; //X3_PYME
	'N'																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

aAdd( aSX3, { ;
	'DK0'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'DK0_HORINT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Hora Integr'															, ; //X3_TITULO
	'Hora Integr'															, ; //X3_TITSPA
	'Hora Integr'															, ; //X3_TITENG
	'Hora Integracao'														, ; //X3_DESCRIC
	'Hora Integracao'														, ; //X3_DESCSPA
	'Hora Integracao'														, ; //X3_DESCENG
	'@R 99:99'																, ; //X3_PICTURE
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
	''																		, ; //X3_PYME
	'N'																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

aAdd( aSX3, { ;
	'DK0'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'DK0_CPLMSG'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Id Mensagem'															, ; //X3_TITULO
	'Id Mensagem'															, ; //X3_TITSPA
	'Id Mensagem'															, ; //X3_TITENG
	'messageId'																, ; //X3_DESCRIC
	'messageId'																, ; //X3_DESCSPA
	'messageId'																, ; //X3_DESCENG
	'@E 9,999,999,999'														, ; //X3_PICTURE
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
	''																		, ; //X3_PYME
	'N'																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

aAdd( aSX3, { ;
	'DK0'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'DK0_CARGA'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod. Carga'															, ; //X3_TITULO
	'Cod. Carga'															, ; //X3_TITSPA
	'Cod. Carga'															, ; //X3_TITENG
	'Codigo da Carga'														, ; //X3_DESCRIC
	'Codigo da Carga'														, ; //X3_DESCSPA
	'Codigo da Carga'														, ; //X3_DESCENG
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
	''																		, ; //X3_PYME
	'N'																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

aAdd( aSX3, { ;
	'DK0'																	, ; //X3_ARQUIVO
	'15'																	, ; //X3_ORDEM
	'DK0_QTDEIX'														    , ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nr. Eixos'															    , ; //X3_TITULO
	'Nr. Eixos'															    , ; //X3_TITSPA
	'Nr. Eixos'															    , ; //X3_TITENG
	'Numero de eixos'														, ; //X3_DESCRIC
	'Numero de eixos'														, ; //X3_DESCSPA
	'Numero de eixos'														, ; //X3_DESCENG
	'@E 9,999,999,999'														, ; //X3_PICTURE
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
	''																		, ; //X3_PYME
	'N'																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

aAdd( aSX3, { ;
	'DK0'																	, ; //X3_ARQUIVO
	'16'																	, ; //X3_ORDEM
	'DK0_MARK'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Marca'																	, ; //X3_TITULO
	'Marca'																	, ; //X3_TITSPA
	'Marca'																	, ; //X3_TITENG
	'Marca'																	, ; //X3_DESCRIC
	'Marca'																	, ; //X3_DESCSPA
	'Marca'														            , ; //X3_DESCENG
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
	''																		, ; //X3_PYME
	'N'																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
	
aAdd( aSX3, { ;
	'DK0'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'DK0_SITINT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Sit. Integr'															, ; //X3_TITULO
	'Sit. Integr'															, ; //X3_TITSPA
	'Sit. Integr'															, ; //X3_TITENG
	'Situacao Cockpit'														, ; //X3_DESCRIC
	'Situacao Cockpit'														, ; //X3_DESCSPA
	'Situacao Cockpit'											            , ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("0123456")'													, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'0'													  					, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'0=Recebida;1=Aguardando liberacao;2=Liberada;3=Falha liberacao;4=Reprogramada;5=Cancelada;6=Rejeitada'	, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	'N'																		, ; //X3_ORTOGRA
	'N'	                													} ) //X3_IDXFLD
//
// Campos Tabela DK1
//
aAdd( aSX3, { ;
	'DK1'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DK1_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSx3("DAK_FILIAL")[1]												, ; //X3_TAMANHO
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
	''																		, ; //X3_PYME
	'N'																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

aAdd( aSX3, { ;
	'DK1'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DK1_REGID'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Regional'																, ; //X3_TITULO
	'Regional'																, ; //X3_TITSPA
	'Regional'																, ; //X3_TITENG
	'Regional'																, ; //X3_DESCRIC
	'Regional'																, ; //X3_DESCSPA
	'Regional'																, ; //X3_DESCENG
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
	''																		, ; //X3_PYME
	'N'																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

aAdd( aSX3, { ;
	'DK1'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DK1_VIAGID'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Viag. Rot'																, ; //X3_TITULO
	'Viag. Rot'																, ; //X3_TITSPA
	'Viag. Rot'																, ; //X3_TITENG
	'Viagem Roteirizador'													, ; //X3_DESCRIC
	'Viagem Roteirizador'													, ; //X3_DESCSPA
	'Viagem Roteirizador'													, ; //X3_DESCENG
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
	''																		, ; //X3_PYME
	'N'																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

aAdd( aSX3, { ;
	'DK1'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'DK1_UNIDID'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'ID Uni Trans'															, ; //X3_TITULO
	'ID Uni Trans'															, ; //X3_TITSPA
	'ID Uni Trans'															, ; //X3_TITENG
	'Identifier(delivery unit)'												, ; //X3_DESCRIC
	'Identifier(delivery unit)'												, ; //X3_DESCSPA
	'Identifier(delivery unit)'												, ; //X3_DESCENG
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
	''																		, ; //X3_PYME
	'N'																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

aAdd( aSX3, { ;
	'DK1'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'DK1_ORITID'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Rec. Item'																, ; //X3_TITULO
	'Rec. Item'																, ; //X3_TITSPA
	'Rec. Item'																, ; //X3_TITENG
	'orderItemSourceId'														, ; //X3_DESCRIC
	'orderItemSourceId'														, ; //X3_DESCSPA
	'orderItemSourceId'														, ; //X3_DESCENG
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
	''																		, ; //X3_PYME
	'N'																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

aAdd( aSX3, { ;
	'DK1'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'DK1_FILPED'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSx3("C9_FILIAL")[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fil. Pedido'															, ; //X3_TITULO
	'Fil. Pedido'															, ; //X3_TITSPA
	'Fil. Pedido'															, ; //X3_TITENG
	'Filial Pedido'															, ; //X3_DESCRIC
	'Filial Pedido'															, ; //X3_DESCSPA
	'Filial Pedido'															, ; //X3_DESCENG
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
	''																		, ; //X3_PYME
	'N'																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

aAdd( aSX3, { ;
	'DK1'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'DK1_PEDIDO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Pedido'																, ; //X3_TITULO
	'Pedido'																, ; //X3_TITSPA
	'Pedido'																, ; //X3_TITENG
	'Pedido Venda'															, ; //X3_DESCRIC
	'Pedido Venda'															, ; //X3_DESCSPA
	'Pedido Venda'															, ; //X3_DESCENG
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
	''																		, ; //X3_PYME
	'N'																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

aAdd( aSX3, { ;
	'DK1'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'DK1_ITEMPE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Item Ped.'																, ; //X3_TITULO
	'Item Ped.'																, ; //X3_TITSPA
	'Item Ped.'																, ; //X3_TITENG
	'Item Ped. Venda'														, ; //X3_DESCRIC
	'Item Ped. Venda'														, ; //X3_DESCSPA
	'Item Ped. Venda'														, ; //X3_DESCENG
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
	''																		, ; //X3_PYME
	'N'																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

aAdd( aSX3, { ;
	'DK1'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'DK1_PRODUT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Produto'																, ; //X3_TITULO
	'Produto'																, ; //X3_TITSPA
	'Produto'																, ; //X3_TITENG
	'Produto'																, ; //X3_DESCRIC
	'Produto'																, ; //X3_DESCSPA
	'Produto'																, ; //X3_DESCENG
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
	'030'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	'N'																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

aAdd( aSX3, { ;
	'DK1'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'DK1_QTD'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	16																		, ; //X3_TAMANHO
	4																		, ; //X3_DECIMAL
	'Quantidade'															, ; //X3_TITULO
	'Quantidade'															, ; //X3_TITSPA
	'Quantidade'															, ; //X3_TITENG
	'Quantidade'															, ; //X3_DESCRIC
	'Quantidade'															, ; //X3_DESCSPA
	'Quantidade'															, ; //X3_DESCENG
	'@E 99,999,999,999.9999'												, ; //X3_PICTURE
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
	''																		, ; //X3_PYME
	'N'																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

aAdd( aSX3, { ;
	'DK1'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'DK1_PRECO'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	16																		, ; //X3_TAMANHO
	4																		, ; //X3_DECIMAL
	'Preco'																	, ; //X3_TITULO
	'Preco'																	, ; //X3_TITSPA
	'Preco'																	, ; //X3_TITENG
	'Preco'																	, ; //X3_DESCRIC
	'Preco'																	, ; //X3_DESCSPA
	'Preco'																	, ; //X3_DESCENG
	'@E 99,999,999,999.9999'												, ; //X3_PICTURE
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
	''																		, ; //X3_PYME
	'N'																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

aAdd( aSX3, { ;
	'DK1'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'DK1_DATENT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	29																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Dt/Hr Entrg'															, ; //X3_TITULO
	'Dt/Hr Entrg'															, ; //X3_TITSPA
	'Dt/Hr Entrg'															, ; //X3_TITENG
	'Data / Hora Entrega'													, ; //X3_DESCRIC
	'Data / Hora Entrega'													, ; //X3_DESCSPA
	'Data / Hora Entrega'													, ; //X3_DESCENG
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
	''																		, ; //X3_PYME
	'N'																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

aAdd( aSX3, { ;
	'DK1'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'DK1_PEDROT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Ped. Rot.'																, ; //X3_TITULO
	'Ped. Rot.'																, ; //X3_TITSPA
	'Ped. Rot.'																, ; //X3_TITENG
	'Pedido Roteirizador'													, ; //X3_DESCRIC
	'Pedido Roteirizador'													, ; //X3_DESCSPA
	'Pedido Roteirizador'													, ; //X3_DESCENG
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
	''																		, ; //X3_PYME
	'N'																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

aAdd( aSX3, { ;
	'DK1'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'DK1_ORIGEM'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Origem Int.'															, ; //X3_TITULO
	'Origem Int.'															, ; //X3_TITSPA
	'Origem Int.'															, ; //X3_TITENG
	'Origem Int.'															, ; //X3_DESCRIC
	'Origem Int.'															, ; //X3_DESCSPA
	'Origem Int.'															, ; //X3_DESCENG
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
	''																		, ; //X3_PYME
	'N'																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

Do Case
      Case cPaisLoc == 'ANG' .OR.;
           cPaisLoc == 'BRA' .OR.;
           cPaisLoc == 'EQU' .OR.;
           cPaisLoc == 'HAI' .OR.;
           cPaisLoc == 'MEX' .OR.;
           cPaisLoc == 'PTG' .OR.;
           cPaisLoc == 'TRI'
            nTam := 6         
      Case cPaisLoc == 'ARG' .OR.;
           cPaisLoc == 'AUS' .OR.;
           cPaisLoc == 'BOL' .OR.;
           cPaisLoc == 'COS' .OR.;
           cPaisLoc == 'DOM' .OR.;
           cPaisLoc == 'EUA' .OR.;
           cPaisLoc == 'PAD' .OR.;
           cPaisLoc == 'PAN' .OR.;
           cPaisLoc == 'POR' .OR.;
           cPaisLoc == 'RUS' .OR.;
           cPaisLoc == 'SAL' .OR.;
           cPaisLoc == 'URU'
            nTam := 12        
      Case cPaisLoc == 'CHI'
            nTam := 8
      Case cPaisLoc == 'COL' .OR.;
           cPaisLoc == 'PER'
            nTam := 13
      Case cPaisLoc == 'PAR'
            nTam := 9         
      Case cPaisLoc == 'VEN'
            nTam := 10              
EndCase

aAdd( aSX3, { ;
     'DK1'                                                                                               , ; //X3_ARQUIVO
     '15'                                                                                                , ; //X3_ORDEM
     'DK1_NFISCA'                                                                                        , ; //X3_CAMPO
     'C'                                                                                                       , ; //X3_TIPO
     nTam                                                                                                , ; //X3_TAMANHO
     0                                                                                                         , ; //X3_DECIMAL
     'Nota Fiscal'                                                                                       , ; //X3_TITULO
     'Factura'                                                                                           , ; //X3_TITSPA
     'Invoice'                                                                                           , ; //X3_TITENG
     'Nota Fiscal'                                                                                       , ; //X3_DESCRIC
     'Factura'                                                                                           , ; //X3_DESCSPA
     'Invoice'                                                                                           , ; //X3_DESCENG
     '@!'                                                                                                      , ; //X3_PICTURE
     ''                                                                                                        , ; //X3_VALID
     Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
     Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
     Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)                        , ; //X3_USADO
     ''                                                                                                        , ; //X3_RELACAO
     ''                                                                                                        , ; //X3_F3
     0                                                                                                         , ; //X3_NIVEL
     Chr(254) + Chr(192)                                                                                 , ; //X3_RESERV
     ''                                                                                                        , ; //X3_CHECK
     ''                                                                                                        , ; //X3_TRIGGER
     'S'                                                                                                       , ; //X3_PROPRI
     'S'                                                                                                       , ; //X3_BROWSE
     'V'                                                                                                       , ; //X3_VISUAL
     'R'                                                                                                       , ; //X3_CONTEXT
     ''                                                                                                        , ; //X3_OBRIGAT
     ''                                                                                                        , ; //X3_VLDUSER
     ''                                                                                                        , ; //X3_CBOX
     ''                                                                                                        , ; //X3_CBOXSPA
     ''                                                                                                        , ; //X3_CBOXENG
     ''                                                                                                        , ; //X3_PICTVAR
     ''                                                                                                        , ; //X3_WHEN
     ''                                                                                                        , ; //X3_INIBRW
     '018'                                                                                               , ; //X3_GRPSXG
     ''                                                                                                        , ; //X3_FOLDER
     ''                                                                                                        , ; //X3_PYME
     'N'                                                                                                       , ; //X3_ORTOGRA
     'N'                                                                                                       } ) //X3_IDXFLD

aAdd( aSX3, { ;
     'DK1'                                                                                               , ; //X3_ARQUIVO
     '16'                                                                                                , ; //X3_ORDEM
     'DK1_SERIE'                                                                                   , ; //X3_CAMPO
     'C'                                                                                                       , ; //X3_TIPO
     3                                                                                                         , ; //X3_TAMANHO
     0                                                                                                         , ; //X3_DECIMAL
     'Série'                                                                                             , ; //X3_TITULO
     'Serie'                                                                                             , ; //X3_TITSPA
     'Series'                                                                                            , ; //X3_TITENG
     'Série da Nota Fiscal'                                                                  , ; //X3_DESCRIC
     'Serie de Factura'                                                                            , ; //X3_DESCSPA
     'Invoice Series'                                                                              , ; //X3_DESCENG
     '!!!'                                                                                               , ; //X3_PICTURE
     ''                                                                                                        , ; //X3_VALID
     Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
     Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
     Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)                        , ; //X3_USADO
     ''                                                                                                        , ; //X3_RELACAO
     ''                                                                                                        , ; //X3_F3
     0                                                                                                         , ; //X3_NIVEL
     Chr(254) + Chr(192)                                                                                 , ; //X3_RESERV
     ''                                                                                                        , ; //X3_CHECK
     ''                                                                                                        , ; //X3_TRIGGER
     'S'                                                                                                       , ; //X3_PROPRI
     'S'                                                                                                       , ; //X3_BROWSE
     'V'                                                                                                       , ; //X3_VISUAL
     'R'                                                                                                       , ; //X3_CONTEXT
     ''                                                                                                        , ; //X3_OBRIGAT
     ''                                                                                                        , ; //X3_VLDUSER
     ''                                                                                                        , ; //X3_CBOX
     ''                                                                                                        , ; //X3_CBOXSPA
     ''                                                                                                        , ; //X3_CBOXENG
     ''                                                                                                        , ; //X3_PICTVAR
     ''                                                                                                        , ; //X3_WHEN
     ''                                                                                                        , ; //X3_INIBRW
     '094'                                                                                               , ; //X3_GRPSXG
     ''                                                                                                        , ; //X3_FOLDER
     ''                                                                                                        , ; //X3_PYME
     'N'                                                                                                       , ; //X3_ORTOGRA
     'N'                                                                                                       } ) //X3_IDXFLD       
                                                                                                               
//
// Campos Tabela SC6
//
aAdd( aSX3, { ;
	'SC6'																	, ; //X3_ARQUIVO
	'E2'																	, ; //X3_ORDEM
	'C6_INTROT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Int. Rot.'															, ; //X3_TITULO
	'Int. Rot.'															, ; //X3_TITSPA
	'Int. Rot.'															, ; //X3_TITENG
	'Integracao Roteirizador'											, ; //X3_DESCRIC
	'Integracao Roteirizador'											, ; //X3_DESCSPA
	'Integracao Roteirizador'											, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'Pertence("123")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Não Integrado;2=Integrado;3=Falha de Integração'				, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	'N'																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

aAdd( aSX3, { ;
	'SC6'																	, ; //X3_ARQUIVO
	'E3'																	, ; //X3_ORDEM
	'C6_DATCPL'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Dt. Integ'															, ; //X3_TITULO
	'Dt. Integ'															, ; //X3_TITSPA
	'Dt. Integ'															, ; //X3_TITENG
	'Data da integracao'													, ; //X3_DESCRIC
	'Data da integracao'													, ; //X3_DESCSPA
	'Data da integracao'													, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	'N'																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

aAdd( aSX3, { ;
	'SC6'																	, ; //X3_ARQUIVO
	'E4'																	, ; //X3_ORDEM
	'C6_HORCPL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Hr. Int'																, ; //X3_TITULO
	'Hr. Int'																, ; //X3_TITSPA
	'Hr. Int'																, ; //X3_TITENG
	'Hora Integracao'														, ; //X3_DESCRIC
	'Hora Integracao'														, ; //X3_DESCSPA
	'Hora Integracao'														, ; //X3_DESCENG
	'99:99:99'																, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	'N'																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

//
// Campos Tabela DJW
//
aAdd( aSX3, { ;
	'DJW'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DJW_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	FwSizeFilial()														, ; //X3_TAMANHO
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
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(128) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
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
	'N'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

aAdd( aSX3, { ;
	'DJW'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DJW_CDREG'															    , ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Código'																, ; //X3_TITULO
	'Código'																, ; //X3_TITSPA
	'Code'																	, ; //X3_TITENG
	'Código Reg Falha'													    , ; //X3_DESCRIC
	'Código Reg Falla'												    	, ; //X3_DESCSPA
	'Failure Rec Code'													    , ; //X3_DESCENG
	'9999999999'															, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)				, ; //X3_USADO
	'GetSxeNum("DJW","DJW_CDREG")'										, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(215) + Chr(128)													, ; //X3_RESERV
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
	'N'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD


aAdd( aSX3, { ;
	'DJW'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DJW_TABELA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tabela'																, ; //X3_TITULO
	'Tabla'																, ; //X3_TITSPA
	'Table'																, ; //X3_TITENG
	'Tabela Originadora'													, ; //X3_DESCRIC
	'Tabla Originadora'													, ; //X3_DESCSPA
	'Origin Table'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(198) + Chr(128)													, ; //X3_RESERV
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
	'N'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD


aAdd( aSX3, { ;
	'DJW'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'DJW_CHAVE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	250																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Chave Tab'															, ; //X3_TITULO
	'Clave Tab'															, ; //X3_TITSPA
	'Table Key'															, ; //X3_TITENG
	'Chave Identificadora'												, ; //X3_DESCRIC
	'Clave Identificadora'												, ; //X3_DESCSPA
	'Identification Key'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(198) + Chr(128)													, ; //X3_RESERV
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
	'N'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
	

aAdd( aSX3, { ;
	'DJW'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'DJW_RECTAB'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Recno Tabela'														, ; //X3_TITULO
	'Recno Tabla'															, ; //X3_TITSPA
	'Table Recno'															, ; //X3_TITENG
	'Recno Tabela Originadora'											, ; //X3_DESCRIC
	'Recno Tabla Originadora'											, ; //X3_DESCSPA
	'Origin Table Recno'													, ; //X3_DESCENG
	'9999999999'															, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(214) + Chr(160)													, ; //X3_RESERV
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
	'N'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD


aAdd( aSX3, { ;
	'DJW'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'DJW_ACAO'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Ação'																	, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Ação'																	, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	"Pertence('12')"														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	"'1'"																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(198) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Inclusão;2=Exclusão'												, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'  																	, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD


aAdd( aSX3, { ;
	'DJW'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'DJW_USRREG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	50																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Usuário Reg'															, ; //X3_TITULO
	'Usuario Reg'															, ; //X3_TITSPA
	'Rec User'																, ; //X3_TITENG
	'Usuário registro falha'												, ; //X3_DESCRIC
	'Usuario registro falla'												, ; //X3_DESCSPA
	'Failure Record User'												, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	'cUserName'															, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(214) + Chr(160)													, ; //X3_RESERV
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
	'N'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD


aAdd( aSX3, { ;
	'DJW'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'DJW_DATA'																, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Data Reg'																, ; //X3_TITULO
	'Fecha Reg'															, ; //X3_TITSPA
	'Rec Date'																, ; //X3_TITENG
	'Data registro falha'												, ; //X3_DESCRIC
	'Fecha registro falla'												, ; //X3_DESCSPA
	'Failure Record Date'												, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	'DATE()'																, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(198) + Chr(128)													, ; //X3_RESERV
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
	'N'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
	

aAdd( aSX3, { ;
	'DJW'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'DJW_HORA'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Hora reg'																, ; //X3_TITULO
	'Hora reg'																, ; //X3_TITSPA
	'Rec Time'																, ; //X3_TITENG
	'Hora registro da falha'												, ; //X3_DESCRIC
	'Hora registro de falla'												, ; //X3_DESCSPA
	'Failure Record Time'												, ; //X3_DESCENG
	'@R 99:99:99'															, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	'Time()'																, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(198) + Chr(128)													, ; //X3_RESERV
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
	'N'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD


aAdd( aSX3, { ;
	'DJW'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'DJW_TPREG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo Registr'														, ; //X3_TITULO
	'Tipo Registr'														, ; //X3_TITSPA
	'Rec Type'																, ; //X3_TITENG
	'Tipo Registro Falha'												, ; //X3_DESCRIC
	'Tipo Registro Falla'												, ; //X3_DESCSPA
	'Failture Record Type'												, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'Pertence("012")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	'"0"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(198) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'0=Não Classificado;1=Erro conexão;2=Erro Transmissão'			, ; //X3_CBOX
	'0=No Clasificado;1=Error conexión;2=Error Transmisión'			, ; //X3_CBOXSPA
	'0=Not Classified;1=Error connection;2=Error Transmission'		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
	

aAdd( aSX3, { ;
	'DJW'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'DJW_MSGREG'															, ; //X3_CAMPO
	'M'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Msg Reg'																, ; //X3_TITULO
	'Msj Reg'																, ; //X3_TITSPA
	'Rec Msg'																, ; //X3_TITENG
	'Mensagem Registro Falha'											, ; //X3_DESCRIC
	'Mensaje Registro Falla'												, ; //X3_DESCSPA
	'Failure Record Message'												, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(198) + Chr(128)													, ; //X3_RESERV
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
	'N'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD


aAdd( aSX3, { ;
	'DJW'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'DJW_SITENV'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Sit Env Mail'														, ; //X3_TITULO
	'Sit Env Mail'														, ; //X3_TITSPA
	'St send Mail'														, ; //X3_TITENG
	'Situação envio email'												, ; //X3_DESCRIC
	'Situación envío email'												, ; //X3_DESCSPA
	'Status sending email'												, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'Pertence("012")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	'"0"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(198) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'0=Não se aplica;1=Sucesso no envio;2=Falha no envio'			, ; //X3_CBOX
	'0=No se aplica;1=Éxito en envío;2=Falla en envío'				, ; //X3_CBOXSPA
	'0=Nto applicable;1=Sucess sending;2=Failure sending'			, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD


aAdd( aSX3, { ;
	'DJW'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'DJW_MSGENV'															, ; //X3_CAMPO
	'M'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Msg Env Mail'														, ; //X3_TITULO
	'Msj Env Mail'														, ; //X3_TITSPA
	'Msg send Mai'														, ; //X3_TITENG
	'Mensagem envio email'												, ; //X3_DESCRIC
	'Mensaje envío email'												, ; //X3_DESCSPA
	'Message sending email'												, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(198) + Chr(128)													, ; //X3_RESERV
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
	'N'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD


//
// Campos Tabela CC0
//
aAdd( aSX3, { ;
	'CC0'																	, ; //X3_ARQUIVO
	'21'																	, ; //X3_ORDEM
	'CC0_CARGA'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Carga'																	, ; //X3_TITULO
	'Carga'																	, ; //X3_TITSPA
	'Carga'																	, ; //X3_TITENG
	'Numero da Carga'														, ; //X3_DESCRIC
	'Numero da Carga'														, ; //X3_DESCSPA
	'Numero da Carga'														, ; //X3_DESCENG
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
	''																		, ; //X3_PYME
	'N'																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

aAdd( aSX3, { ;
	'DK0'																	, ; //X3_ARQUIVO
	'17'																	, ; //X3_ORDEM
	'DK0_CARGER'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Carga gerada'															, ; //X3_TITULO
	'Carga gerada'															, ; //X3_TITSPA
	'Carga gerada'															, ; //X3_TITENG
	'Carga gerada'															, ; //X3_DESCRIC
	'Carga gerada'															, ; //X3_DESCSPA
	'Carga gerada'												            , ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'1'																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Carga Gerada;2=Carga não gerada'										, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	'N'																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
Return aSX3

//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX1
Função de processamento da gravação do SX1 - Perguntas

@author TOTVS Protheus
@since  03/11/2016
@obs    Gerado por EXPORDIC - V.4.25.11.9 EFS / Upd. V.4.20.13 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX1()
Local aArea    := GetArea()
Local aAreaDic := SX1->( GetArea() )
Local aEstrut  := {}
Local aStruDic := SX1->( dbStruct() )
Local aSx1     := {}
Local nI       := 0
Local nJ       := 0
Local nTam1    := Len( SX1->X1_GRUPO )
Local nTam2    := Len( SX1->X1_ORDEM )
Private cSerTms

aEstrut := { "X1_GRUPO"  , "X1_ORDEM"  , "X1_PERGUNT", "X1_PERSPA" , "X1_PERENG" , "X1_VARIAVL", "X1_TIPO"   , ;
             "X1_TAMANHO", "X1_DECIMAL", "X1_PRESEL" , "X1_GSC"    , "X1_VALID"  , "X1_VAR01"  , "X1_DEF01"  , ;
             "X1_DEFSPA1", "X1_DEFENG1", "X1_CNT01"  , "X1_VAR02"  , "X1_DEF02"  , "X1_DEFSPA2", "X1_DEFENG2", ;
             "X1_CNT02"  , "X1_VAR03"  , "X1_DEF03"  , "X1_DEFSPA3", "X1_DEFENG3", "X1_CNT03"  , "X1_VAR04"  , ;
             "X1_DEF04"  , "X1_DEFSPA4", "X1_DEFENG4", "X1_CNT04"  , "X1_VAR05"  , "X1_DEF05"  , "X1_DEFSPA5", ;
             "X1_DEFENG5", "X1_CNT05"  , "X1_F3"     , "X1_PYME"   , "X1_GRPSXG" , "X1_HELP"   , "X1_PICTURE", ;
             "X1_IDFIL"  }

//
// Perguntas OMSXCPL6
//

aAdd( aSX1, { ;
	'OMSXCPL6'																, ; //X1_GRUPO
	'01'																	, ; //X1_ORDEM
	'Filial De?'															, ; //X1_PERGUNT
	''																		, ; //X1_PERSPA
	''																		, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	TamSx3("DAK_FILIAL")[1]												, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR01'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SM0'																	, ; //X1_F3
	''																		, ; //X1_PYME
	'033'																	, ; //X1_GRPSXG
	'.OMSXCPL601.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'OMSXCPL6'																, ; //X1_GRUPO
	'02'																	, ; //X1_ORDEM
	'Filial Ate?'															, ; //X1_PERGUNT
	''																		, ; //X1_PERSPA
	''																		, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	TamSx3("DAK_FILIAL")[1]												, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR02'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SM0'																	, ; //X1_F3
	''																		, ; //X1_PYME
	'033'																	, ; //X1_GRPSXG
	'.OMSXCPL602.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'OMSXCPL6'																, ; //X1_GRUPO
	'03'																	, ; //X1_ORDEM
	'Pedido De?'															, ; //X1_PERGUNT
	''																		, ; //X1_PERSPA
	''																		, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	6																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR03'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.OMSXCPL603.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'OMSXCPL6'																, ; //X1_GRUPO
	'04'																	, ; //X1_ORDEM
	'Pedido Ate?'															, ; //X1_PERGUNT
	''																		, ; //X1_PERSPA
	''																		, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	6																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR04'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.OMSXCPL604.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'OMSXCPL6'																, ; //X1_GRUPO
	'05'																	, ; //X1_ORDEM
	'Emissao De?'															, ; //X1_PERGUNT
	''																		, ; //X1_PERSPA
	''																		, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'D'																		, ; //X1_TIPO
	8																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR05'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.OMSXCPL605.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'OMSXCPL6'																, ; //X1_GRUPO
	'06'																	, ; //X1_ORDEM
	'Emissao Ate?'															, ; //X1_PERGUNT
	''																		, ; //X1_PERSPA
	''																		, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'D'																		, ; //X1_TIPO
	8																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR06'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.OMSXCPL606.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'OMSXCPL6'																, ; //X1_GRUPO
	'07'																	, ; //X1_ORDEM
	'Data Liberacao De?'													, ; //X1_PERGUNT
	''																		, ; //X1_PERSPA
	''																		, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'D'																		, ; //X1_TIPO
	8																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR07'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.OMSXCPL607.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'OMSXCPL6'																, ; //X1_GRUPO
	'08'																	, ; //X1_ORDEM
	'Data Liberacao Ate?'													, ; //X1_PERGUNT
	''																		, ; //X1_PERSPA
	''																		, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'D'																		, ; //X1_TIPO
	8																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR08'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.OMSXCPL608.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'OMSXCPL6'																, ; //X1_GRUPO
	'09'																	, ; //X1_ORDEM
	'Cliente De?'															, ; //X1_PERGUNT
	''																		, ; //X1_PERSPA
	''																		, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	6																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR09'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SA1'																	, ; //X1_F3
	''																		, ; //X1_PYME
	'001'																	, ; //X1_GRPSXG
	'.OMSXCPL609.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'OMSXCPL6'																, ; //X1_GRUPO
	'10'																	, ; //X1_ORDEM
	'Loja De?'																, ; //X1_PERGUNT
	''																		, ; //X1_PERSPA
	''																		, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	2																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR10'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.OMSXCPL610.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'OMSXCPL6'																, ; //X1_GRUPO
	'11'																	, ; //X1_ORDEM
	'Cliente Ate?'															, ; //X1_PERGUNT
	''																		, ; //X1_PERSPA
	''																		, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	6																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR11'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SA1'																	, ; //X1_F3
	''																		, ; //X1_PYME
	'001'																	, ; //X1_GRPSXG
	'.OMSXCPL611.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'OMSXCPL6'																, ; //X1_GRUPO
	'12'																	, ; //X1_ORDEM
	'Loja Ate?'																, ; //X1_PERGUNT
	''																		, ; //X1_PERSPA
	''																		, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	2																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR12'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.OMSXCPL612.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'OMSXCPL6'																, ; //X1_GRUPO
	'13'																	, ; //X1_ORDEM
	'Data de Entrega De?'													, ; //X1_PERGUNT
	''																		, ; //X1_PERSPA
	''																		, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'D'																		, ; //X1_TIPO
	8																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR13'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.OMSXCPL613.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'OMSXCPL6'																, ; //X1_GRUPO
	'14'																	, ; //X1_ORDEM
	'Data de Entrega Ate?'													, ; //X1_PERGUNT
	''																		, ; //X1_PERSPA
	''																		, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'D'																		, ; //X1_TIPO
	8																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR14'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.OMSXCPL614.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'OMSXCPL6'																, ; //X1_GRUPO
	'15'																	, ; //X1_ORDEM
	'Tipo do Pedido de Venda?'												, ; //X1_PERGUNT
	''																		, ; //X1_PERSPA
	''																		, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'R'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR15'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.OMSXCPL615.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'OMSXCPL6'																, ; //X1_GRUPO
	'16'																	, ; //X1_ORDEM
	'Estado de Entrega De?'												, ; //X1_PERGUNT
	''																		, ; //X1_PERSPA
	''																		, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	2																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR16'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'12'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.OMSXCPL616.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'OMSXCPL6'																, ; //X1_GRUPO
	'17'																	, ; //X1_ORDEM
	'Estado de Entrega Até?'												, ; //X1_PERGUNT
	''																		, ; //X1_PERSPA
	''																		, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	2																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR17'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'12'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.OMSXCPL616.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'OMSXCPL6'																, ; //X1_GRUPO
	'18'																	, ; //X1_ORDEM
	'Municipio de Entrega De?'											, ; //X1_PERGUNT
	''																		, ; //X1_PERSPA
	''																		, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	5																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR18'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'CC2'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.OMSXCPL617.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL
	
	aAdd( aSX1, { ;
	'OMSXCPL6'																, ; //X1_GRUPO
	'19'																	, ; //X1_ORDEM
	'Municipio de Entrega Até?'											, ; //X1_PERGUNT
	''																		, ; //X1_PERSPA
	''																		, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	5																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR19'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'CC2'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.OMSXCPL617.'														, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL
//
// Atualizando dicionário
//
dbSelectArea( "SX1" )
SX1->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSx1 )
	If !SX1->( dbSeek( PadR( aSx1[nI][1], nTam1 ) + PadR( aSx1[nI][2], nTam2 ) ) )
		RecLock( "SX1", .T. )
	Else
		RecLock( "SX1", .F. )
	EndIf
	For nJ := 1 To Len( aSx1[nI] )
		If aScan( aStruDic, { |aX| PadR( aX[1], 10 ) == PadR( aEstrut[nJ], 10 ) } ) > 0
			SX1->( FieldPut( FieldPos( aEstrut[nJ] ), aSx1[nI][nJ] ) )
		EndIf
	Next nJ
	MsUnLock()
	
Next nI
              

RestArea( aAreaDic )
RestArea( aArea )

Return aSX1


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSXB
Função de processamento da gravação do SXB - Consultas Padrao

@author TOTVS Protheus
@since  17/11/2016
@obs    Gerado por EXPORDIC - V.5.2.1.0 EFS / Upd. V.4.20.15 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSXB()
Local aSXB      := {}

//
// Consulta DAK1
//
aAdd( aSXB, { ;
	'DAK1'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Cargas MDFe'															, ; //XB_DESCRI
	'Cargas MDFe'															, ; //XB_DESCSPA
	'Cargas MDFe'															, ; //XB_DESCENG
	'DAK'																	, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM

aAdd( aSXB, { ;
	'DAK1'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cod. Carga + Seq. Ca'													, ; //XB_DESCRI
	'Cod. Carga + Sec. Ca'													, ; //XB_DESCSPA
	'Load Code + Load Seq'													, ; //XB_DESCENG
	''																		, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM

aAdd( aSXB, { ;
	'DAK1'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cod. Carga'															, ; //XB_DESCRI
	'Cod. Carga'															, ; //XB_DESCSPA
	'Cod. Carga'															, ; //XB_DESCENG
	'DAK_COD'																, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM

aAdd( aSXB, { ;
	'DAK1'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Veiculo'																, ; //XB_DESCRI
	'Vehiculo'																, ; //XB_DESCSPA
	'Vehicle'																, ; //XB_DESCENG
	'DAK_CAMINH'															, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM

aAdd( aSXB, { ;
	'DAK1'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Motorista'															, ; //XB_DESCRI
	'Conductor'															, ; //XB_DESCSPA
	'Driver'																, ; //XB_DESCENG
	'DAK_MOTORI'															, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM

aAdd( aSXB, { ;
	'DAK1'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'DAK->DAK_COD'														, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM

aAdd( aSXB, { ;
	'DAK1'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'DAK->DAK_CAMINH <> " "'												, ; //XB_CONTEM
	''																		} ) //XB_WCONTEM

Return (aSXB)

//--------------------------------------------------------------------
/*/{Protheus.doc} OMS11R103
Retorna a Descrição do Update

@author TOTVS Protheus
@since  03/11/2016
@obs    Gerado por EXPORDIC - V.4.25.11.9 EFS / Upd. V.4.20.13 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Function OMS11R103Des
Local aRet := {}

//------------------------------------------------------------------------
//  ESTRUTURA DO ARRAY aRET
//------------------------------------------------------------------------
// aRet[01] - (C) Nome da Function
// aRet[02] - (C) Descritivo do Update
// aRet[03] - (L) Situação para determinar se o Update ja foi executado
// aRet[04] - (C) Projeto Lógico
//------------------------------------------------------------------------

dbSelectArea("SX6")
SX6->(dbSetOrder(1))
dbSelectArea("SX2")
SX2->(dbSetOrder(1))


aAdd( aRet, "OMS11R103")
aAdd( aRet, "Integração OMS x Cockpit Logístico")
aAdd( aRet, AliasIndic("DK0"))
aAdd( aRet, "LOGTMS01-506" )
aAdd( aRet, "" )

Return( aRet )

/*/{Protheus.doc} OMS11R103
Função para a atualizazção dos helps

@author TOTVS Protheus
@since  03/11/2016
@obs    Gerado por EXPORDIC - V.4.25.11.9 EFS / Upd. V.4.20.13 EFS
@version 1.0
/*/
Static Function FSAtuHlp()
Local aHlpPor := {}
Local aHlpEsp := {}
Local aHlpIng := {}
	
aHlpPor := {}      
	AAdd(aHlpPor, "Carga gerada pela integração com o Cockp")
	AAdd(aHlpPor, "it Logístico, agrupamento não permitido.")
	
	aHlpEsp := {}
	aHlpIng := {}
	
	PutHelp("POMS200AGRPCPL",aHlpPor,aHlpIng,aHlpEsp,.T.)
	
aHlpPor := {}      
	AAdd(aHlpPor, "Selecione uma carga válida.")
	
	aHlpEsp := {}
	aHlpIng := {}
	
	PutHelp("SOMS200AGRPCPL",aHlpPor,aHlpIng,aHlpEsp,.T.)	
//----------------------------------------------------------------------------------------------------------------------------//

aHlpPor := {}      
	AAdd(aHlpPor, "O veículo deve ser do mesmo tipo informa")
	AAdd(aHlpPor, "do pelo Cockpit Logístico.")
	
	aHlpEsp := {}
	aHlpIng := {}
	
	PutHelp("POMS200ASSVEI",aHlpPor,aHlpIng,aHlpEsp,.T.)
	
aHlpPor := {}      
	AAdd(aHlpPor, "Selecione um veículo válido.")
	
	aHlpEsp := {}
	aHlpIng := {}
	
	PutHelp("SOMS200ASSVEI",aHlpPor,aHlpIng,aHlpEsp,.T.)
//----------------------------------------------------------------------------------------------------------------------------//

aHlpPor := {}      
	AAdd(aHlpPor, "Carga gerada pela integração com o Cockp")
	AAdd(aHlpPor, "it Logístico, estorno não permitido.")
	
	aHlpEsp := {}
	aHlpIng := {}
	
	PutHelp("POMS200ESTCPL",aHlpPor,aHlpIng,aHlpEsp,.T.)

aHlpPor := {}      
	AAdd(aHlpPor, "Selecione uma carga válida.")
	
	aHlpEsp := {}
	aHlpIng := {}
	
	PutHelp("SOMS200ESTCPL",aHlpPor,aHlpIng,aHlpEsp,.T.)
//----------------------------------------------------------------------------------------------------------------------------//

aHlpPor := {}      
	AAdd(aHlpPor, "Carga gerada pela integração com o Cockp")
	AAdd(aHlpPor, "it Logístico, manutenção não permitida.")
	
	aHlpEsp := {}
	aHlpIng := {}
	
	PutHelp("POMS200MNTCPL",aHlpPor,aHlpIng,aHlpEsp,.T.)
	
aHlpPor := {}      
	AAdd(aHlpPor, "Selecione uma carga válida.")
	
	aHlpEsp := {}
	aHlpIng := {}
	
	PutHelp("SOMS200MNTCPL",aHlpPor,aHlpIng,aHlpEsp,.T.)
//----------------------------------------------------------------------------------------------------------------------------//

aHlpPor := {}      
	AAdd(aHlpPor, "Código da Filial de Emissão do Pedido de")
	AAdd(aHlpPor, " venda.")
	
	aHlpEsp := {}
	aHlpIng := {}
	
	PutHelp("P.OMSXCPL601.",aHlpPor,aHlpIng,aHlpEsp,.T.)
	
//----------------------------------------------------------------------------------------------------------------------------//

aHlpPor := {}      
	AAdd(aHlpPor, "Código da Filial de Emissão do Pedido de")
	AAdd(aHlpPor, " venda.")
	
	aHlpEsp := {}
	aHlpIng := {}
	
	PutHelp("P.OMSXCPL602.",aHlpPor,aHlpIng,aHlpEsp,.T.)
	
//----------------------------------------------------------------------------------------------------------------------------//

aHlpPor := {}      
	AAdd(aHlpPor, "Número do Pedido de venda")
	
	aHlpEsp := {}
	aHlpIng := {}
	
	PutHelp("P.OMSXCPL603.",aHlpPor,aHlpIng,aHlpEsp,.T.)
	
//----------------------------------------------------------------------------------------------------------------------------//

aHlpPor := {}      
	AAdd(aHlpPor, "Número do Pedido de venda")
	
	aHlpEsp := {}
	aHlpIng := {}
	
	PutHelp("P.OMSXCPL604.",aHlpPor,aHlpIng,aHlpEsp,.T.)
	
//----------------------------------------------------------------------------------------------------------------------------//

aHlpPor := {}      
	AAdd(aHlpPor, "Data de emissão do pedido de venda")
	
	aHlpEsp := {}
	aHlpIng := {}
	
	PutHelp("P.OMSXCPL605.",aHlpPor,aHlpIng,aHlpEsp,.T.)
	
//----------------------------------------------------------------------------------------------------------------------------//

aHlpPor := {}      
	AAdd(aHlpPor, "Data de emissão do pedido de venda")
	
	aHlpEsp := {}
	aHlpIng := {}
	
	PutHelp("P.OMSXCPL606.",aHlpPor,aHlpIng,aHlpEsp,.T.)
	
//----------------------------------------------------------------------------------------------------------------------------//

aHlpPor := {}      
	AAdd(aHlpPor, "Data de liberação do pedido de venda")
	
	aHlpEsp := {}
	aHlpIng := {}
	
	PutHelp("P.OMSXCPL607.",aHlpPor,aHlpIng,aHlpEsp,.T.)
	
//----------------------------------------------------------------------------------------------------------------------------//

aHlpPor := {}      
	AAdd(aHlpPor, "Data de liberação do pedido de venda")
	
	aHlpEsp := {}
	aHlpIng := {}
	
	PutHelp("P.OMSXCPL608.",aHlpPor,aHlpIng,aHlpEsp,.T.)
	
//----------------------------------------------------------------------------------------------------------------------------//

aHlpPor := {}      
	AAdd(aHlpPor, "Código do cliente do pedido de venda")
	
	aHlpEsp := {}
	aHlpIng := {}
	
	PutHelp("P.OMSXCPL609.",aHlpPor,aHlpIng,aHlpEsp,.T.)
	
//----------------------------------------------------------------------------------------------------------------------------//

aHlpPor := {}      
	AAdd(aHlpPor, "Código do cliente do pedido de venda")
	
	aHlpEsp := {}
	aHlpIng := {}
	
	PutHelp("P.OMSXCPL611.",aHlpPor,aHlpIng,aHlpEsp,.T.)
	
//----------------------------------------------------------------------------------------------------------------------------//

aHlpPor := {}      
	AAdd(aHlpPor, "Código da loja do cliente do pedido de")
	AAdd(aHlpPor, " venda.")
	
	aHlpEsp := {}
	aHlpIng := {}
	
	PutHelp("P.OMSXCPL610.",aHlpPor,aHlpIng,aHlpEsp,.T.)
	
//----------------------------------------------------------------------------------------------------------------------------//

aHlpPor := {}      
	AAdd(aHlpPor, "Código da loja do cliente do pedido de")
	AAdd(aHlpPor, " venda.")
	
	aHlpEsp := {}
	aHlpIng := {}
	
	PutHelp("P.OMSXCPL612.",aHlpPor,aHlpIng,aHlpEsp,.T.)
	
//----------------------------------------------------------------------------------------------------------------------------//

aHlpPor := {}      
	AAdd(aHlpPor, "Data de entrega do pedido de venda")
	
	aHlpEsp := {}
	aHlpIng := {}
	
	PutHelp("P.OMSXCPL613.",aHlpPor,aHlpIng,aHlpEsp,.T.)
	
//----------------------------------------------------------------------------------------------------------------------------//

aHlpPor := {}      
	AAdd(aHlpPor, "Data de entrega do pedido de venda")
	
	aHlpEsp := {}
	aHlpIng := {}
	
	PutHelp("P.OMSXCPL614.",aHlpPor,aHlpIng,aHlpEsp,.T.)
	
//----------------------------------------------------------------------------------------------------------------------------//

aHlpPor := {}      
	AAdd(aHlpPor, "Tipo do pedido de venda. Opções: ")
	AAdd(aHlpPor, "N=Normal " )
	AAdd(aHlpPor, "C=Compl.Precos ")
	AAdd(aHlpPor, "I=Compl.ICMS " )
	AAdd(aHlpPor, "D=Dev.Compras " )
	AAdd(aHlpPor, "B=Utiliza Fornecedor ")
	
	aHlpEsp := {}
	aHlpIng := {}
	
	PutHelp("P.OMSXCPL615.",aHlpPor,aHlpIng,aHlpEsp,.T.)
	
//----------------------------------------------------------------------------------------------------------------------------//

aHlpPor := {}      
	AAdd(aHlpPor, "Estados (UF) dos pedidos de venda.")
	
	aHlpEsp := {}
	aHlpIng := {}
	
	PutHelp("P.OMSXCPL616.",aHlpPor,aHlpIng,aHlpEsp,.T.)
	
//----------------------------------------------------------------------------------------------------------------------------//

aHlpPor := {}      
	AAdd(aHlpPor, "Código do Município de entrega dos ")
	AAdd(aHlpPor, "pedidos de venda.")
	
	aHlpEsp := {}
	aHlpIng := {}
	
	PutHelp("P.OMSXCPL617.",aHlpPor,aHlpIng,aHlpEsp,.T.)
	
//----------------------------------------------------------------------------------------------------------------------------//

aHlpPor := {}      
	AAdd(aHlpPor, "Filial do sistema")
	
	aHlpEsp := {}
	aHlpIng := {}
	
	PutHelp("PDK0_FILIAL",aHlpPor,aHlpIng,aHlpEsp,.T.)
	
//----------------------------------------------------------------------------------------------------------------------------//

aHlpPor := {}      
	AAdd(aHlpPor, "Representa a tag regionsourceid do xml ")
	AAdd(aHlpPor, "de documentos")
	
	aHlpEsp := {}
	aHlpIng := {}
	
	PutHelp("PDK0_REGID",aHlpPor,aHlpIng,aHlpEsp,.T.)
	
//----------------------------------------------------------------------------------------------------------------------------//

aHlpPor := {}      
	AAdd(aHlpPor, "Número da Viagem gerada no Cockpit ")
	AAdd(aHlpPor, "Logístico")
	
	aHlpEsp := {}
	aHlpIng := {}
	
	PutHelp("PDK0_VIAGID",aHlpPor,aHlpIng,aHlpEsp,.T.)
	
//----------------------------------------------------------------------------------------------------------------------------//

aHlpPor := {}      
	AAdd(aHlpPor, "Código da transportadora (terceiro) info")
	AAdd(aHlpPor, "rmada no CPL para realização da entrega ")
	AAdd(aHlpPor, "da carga.")
	
	aHlpEsp := {}
	aHlpIng := {}
	
	PutHelp("PDK0_TRANSP",aHlpPor,aHlpIng,aHlpEsp,.T.)
	
//----------------------------------------------------------------------------------------------------------------------------//

aHlpPor := {}      
	AAdd(aHlpPor, "Código do tipo de veículo cadastrado no ")
	AAdd(aHlpPor, "CPL")
	
	aHlpEsp := {}
	aHlpIng := {}
	
	PutHelp("PDK0_TIPVEI",aHlpPor,aHlpIng,aHlpEsp,.T.)
	
//----------------------------------------------------------------------------------------------------------------------------//

aHlpPor := {}      
	AAdd(aHlpPor, "Descrição do tipo de veículo cadastrado ")
	AAdd(aHlpPor, "no CPL")
	
	aHlpEsp := {}
	aHlpIng := {}
	
	PutHelp("PDK0_DESTIP",aHlpPor,aHlpIng,aHlpEsp,.T.)
	
//----------------------------------------------------------------------------------------------------------------------------//

aHlpPor := {}      
	AAdd(aHlpPor, "Código da placa do veículo cadastrado no")
	AAdd(aHlpPor, " CPL")
	
	aHlpEsp := {}
	aHlpIng := {}
	
	PutHelp("PDK0_PLACA",aHlpPor,aHlpIng,aHlpEsp,.T.)
	
//----------------------------------------------------------------------------------------------------------------------------//

aHlpPor := {}      
	AAdd(aHlpPor, "UF da placa do veículo cadastrado no CPL")
	
	aHlpEsp := {}
	aHlpIng := {}
	
	PutHelp("PDK0_ESTPLA",aHlpPor,aHlpIng,aHlpEsp,.T.)
	
//----------------------------------------------------------------------------------------------------------------------------//

aHlpPor := {}      
	AAdd(aHlpPor, "Data da integração da viagem gerada no C")
	AAdd(aHlpPor, "PL")
	
	aHlpEsp := {}
	aHlpIng := {}
	
	PutHelp("PDK0_DATINT",aHlpPor,aHlpIng,aHlpEsp,.T.)
	
//----------------------------------------------------------------------------------------------------------------------------//

aHlpPor := {}      
	AAdd(aHlpPor, "Hora da integração da viagem gerada no C")
	AAdd(aHlpPor, "PL")
	
	aHlpEsp := {}
	aHlpIng := {}
	
	PutHelp("PDK0_HORINT",aHlpPor,aHlpIng,aHlpEsp,.T.)
	
//----------------------------------------------------------------------------------------------------------------------------//

aHlpPor := {}      
	AAdd(aHlpPor, "Código da Carga gerada no OMS após a efe")
	AAdd(aHlpPor, "tivação da integração")
	
	aHlpEsp := {}
	aHlpIng := {}
	
	PutHelp("PDK0_CARGA",aHlpPor,aHlpIng,aHlpEsp,.T.)
	
//----------------------------------------------------------------------------------------------------------------------------//

aHlpPor := {}      
	AAdd(aHlpPor, "Código da Regional do Cockpit Logístico")
	
	aHlpEsp := {}
	aHlpIng := {}
	
	PutHelp("PDK1_REGID",aHlpPor,aHlpIng,aHlpEsp,.T.)
	
//----------------------------------------------------------------------------------------------------------------------------//

aHlpPor := {}      
	AAdd(aHlpPor, "Número da viagem gerada no roteirizador")
	
	aHlpEsp := {}
	aHlpIng := {}
	
	PutHelp("PDK1_VIAGID",aHlpPor,aHlpIng,aHlpEsp,.T.)
	
//----------------------------------------------------------------------------------------------------------------------------//

aHlpPor := {}      
	AAdd(aHlpPor, "Código da filial do pedido de venda do P")
	AAdd(aHlpPor, "rotheus")
	
	aHlpEsp := {}
	aHlpIng := {}
	
	PutHelp("PDK1_FILPED",aHlpPor,aHlpIng,aHlpEsp,.T.)
	
//----------------------------------------------------------------------------------------------------------------------------//

aHlpPor := {}      
	AAdd(aHlpPor, "Código do pedido de venda do Protheus")
	
	aHlpEsp := {}
	aHlpIng := {}
	
	PutHelp("PDK1_PEDIDO",aHlpPor,aHlpIng,aHlpEsp,.T.)
	
//----------------------------------------------------------------------------------------------------------------------------//

aHlpPor := {}      
	AAdd(aHlpPor, "Item do pedido de venda do Protheus")
	
	aHlpEsp := {}
	aHlpIng := {}
	
	PutHelp("PDK1_ITEMPE",aHlpPor,aHlpIng,aHlpEsp,.T.)
	
//----------------------------------------------------------------------------------------------------------------------------//

aHlpPor := {}      
	AAdd(aHlpPor, "Produto")
	
	aHlpEsp := {}
	aHlpIng := {}
	
	PutHelp("PDK1_PRODUT",aHlpPor,aHlpIng,aHlpEsp,.T.)
	
//----------------------------------------------------------------------------------------------------------------------------//

aHlpPor := {}      
	AAdd(aHlpPor, "Quantidade de produto do pedido")
	
	aHlpEsp := {}
	aHlpIng := {}
	
	PutHelp("PDK1_QTD",aHlpPor,aHlpIng,aHlpEsp,.T.)
	
//----------------------------------------------------------------------------------------------------------------------------//

aHlpPor := {}      
	AAdd(aHlpPor, "Preço")
	
	aHlpEsp := {}
	aHlpIng := {}
	
	PutHelp("PDK1_PRECO",aHlpPor,aHlpIng,aHlpEsp,.T.)
	
//----------------------------------------------------------------------------------------------------------------------------//

aHlpPor := {}      
    AAdd(aHlpPor, "Não é possível estornar o pedido.")
    AAdd(aHlpPor, "Contate o administrador.")
	
	aHlpEsp := {}
	aHlpIng := {}
	
	PutHelp("P.410CANPED.",aHlpPor,aHlpIng,aHlpEsp,.T.)
	
//----------------------------------------------------------------------------------------------------------------------------//

aHlpPor := {}      
    AAdd(aHlpPor, "Não é possível estornar o pedido.")
    AAdd(aHlpPor, "Verifica se não esta em uma viagem")
    AAdd(aHlpPor, "no Cockpit Logistico.")
	
	aHlpEsp := {}
	aHlpIng := {}
	
	PutHelp("P.410CPLCAN.",aHlpPor,aHlpIng,aHlpEsp,.T.)
	
//----------------------------------------------------------------------------------------------------------------------------//
	
Return

//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX2
Função de processamento da gravação do SX2 - Tabelas

@author TOTVS Protheus
@since  04/11/2016
@obs    Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Function FSAtuSX2()
Local aSX2  := {}
Local cEmpr := ""
Local cPath := ""

dbSelectArea( "SX2" )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cPath := IIf( Right( AllTrim( cPath ), 1 ) <> "\", PadR( AllTrim( cPath ) + "\", Len( cPath ) ), cPath )
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

//
// Tabela DK0
//		
aAdd( aSX2, { ;
	'DK0'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'DK0'+cEmpr														  	    , ; //X2_ARQUIVO
	'VIAGEM CPL'										 			        , ; //X2_NOME
	'VIAJES CPL'										 			        , ; //X2_NOMESPA
	'CPL TRAVEL'											                , ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	'DK0_FILIAL+DK0_REGID+DK0_VIAGID'									    , ; //X2_UNICO
	'C'																		, ; //X2_MODOEMP
	'C'																		, ; //X2_MODOUN
	39																		} ) //X2_MODULO

//
// Tabela DK1
//		
aAdd( aSX2, { ;
	'DK1'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'DK1'+cEmpr															    , ; //X2_ARQUIVO
	'VIAGEM CPL ITENS'										 			    , ; //X2_NOME
	'VIAJE CPL ARTICULOS'										 		    , ; //X2_NOMESPA
	'ITEMS CPL TRAVEL'											            , ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	'DK1_FILIAL+DK1_REGID+DK1_VIAGID+DK1_UNIDID+DK1_ITEMPE'				    , ; //X2_UNICO
	'C'																		, ; //X2_MODOEMP
	'C'																		, ; //X2_MODOUN
	39																		} ) //X2_MODULO
	
//
// Tabela DJW
//
aAdd( aSX2, { ;
	'DJW'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'DJW'+cEmpr															    , ; //X2_ARQUIVO
	'Registros de Falhas CPL'											    , ; //X2_NOME
	'Registros de Fallas CPL'											    , ; //X2_NOMESPA
	'CPL Failures Records'												    , ; //X2_NOMEENG
	0                                                                       , ; //X2_DELET
	'E'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'DJW_FILIAL+DJW_CDREG'										     		, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	39																		} ) //X2_MODULO

Return aSX2 