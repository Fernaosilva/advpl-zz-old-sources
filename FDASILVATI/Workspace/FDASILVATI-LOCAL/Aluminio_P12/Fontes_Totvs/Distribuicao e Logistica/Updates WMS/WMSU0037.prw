#INCLUDE 'PROTHEUS.CH' 

//--------------------------------------------------------------------
// Função de update de dicionários para compatibilização
//--------------------------------------------------------------------
Function WMSU0037()
Local aRet := { {}, {}, {}, {}, {}, {}, {}, {}, {}, {} }

//-- ESTRUTURA DO ARRAY aRET:
//-- aRet[01] - Array com os dados SX2
//-- aRet[02] - Array com os dados SIX
//-- aRet[03] - Array com os dados SX3
//-- aRet[04] - Array com os dados SX5
//-- aRet[05] - Array com os dados SX7
//-- aRet[06] - Array com os dados SX9
//-- aRet[07] - Array com os dados SXA
//-- aRet[08] - Array com os dados SXB
//-- aRet[09] - Array com os dados SX6
//-- aRet[10] - Array com as rotina pós Update

aRet[01] := UpdAtuSX2()
aRet[02] := UpdAtuSIX()
aRet[03] := UpdAtuSX3()
//aRet[04] := UpdAtuSX5()
//aRet[05] := UpdAtuSX7()
//aRet[06] := UpdAtuSX9()
//aRet[07] := UpdAtuSXA()
//aRet[08] := UpdAtuSXB()
//aRet[09] := UpdAtuSX6()
aRet[10] := UpdAtuRot()

Return( aRet )

//--------------------------------------------------------------------
// Função de validação do update de dicionários para compatibilização
//--------------------------------------------------------------------
Static Function UpdGetInfo()
Local aRet := {}

//-- ESTRUTURA DO ARRAY aRET:
//-- aRet[01] - (C) Nome da Function
//-- aRet[02] - (C) Descritivo do Update
//-- aRet[03] - (C) Numero do Chamado
//-- aRet[04] - (C) Update pré-requisito
//-- aRet[05] - (A) Array contendo o Help
AAdd( aRet, 'WMSU0037')
AAdd( aRet, 'Criação de nova tabela para o processo de Conferência de Recebimento.')
AAdd( aRet, 'MLOG-1334')
AAdd( aRet, '')
AAdd( aRet, {;
				 {'Criação da tabela D0K - Itens das NFs de Entrada.';
				  };
				})

Return (aRet)

//--------------------------------------------------------------------
// Função de processamento da gravação do SX2 - Tabelas
//--------------------------------------------------------------------
Static Function UpdAtuSX2()
Local aSX2  := {}
Local cPath := ''

SX2->(DbSetOrder(1)) //X2_CHAVE
SX2->(DbGoTop())
cPath := SX2->X2_PATH
cPath := Iif(Right(AllTrim(cPath), 1) <> "\", PadR(AllTrim(cPath) + "\", Len(cPath)), cPath)
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

//
// Tabela D0K
//
If !SX2->(DbSeek('D0K'))
	aAdd( aSX2, { ;
		'D0K'                                                    , ; //X2_CHAVE
		cPath                                                    , ; //X2_PATH
		'D0K'+cEmpr                                              , ; //X2_ARQUIVO
		'Itens das NFs de Entrada'                               , ; //X2_NOME
		'Ítems de las Fact. de Entrada'                          , ; //X2_NOMESPA
		'Inflow Invoice Items'                                   , ; //X2_NOMEENG
		0                                                        , ; //X2_DELET
		'E'                                                      , ; //X2_MODO
		''                                                       , ; //X2_TTS
		''                                                       , ; //X2_ROTINA
		'S'                                                      , ; //X2_PYME
		'D0K_FILIAL+D0K_EMBARQ+D0K_DOC+D0K_SERIE+D0K_FORNEC+D0K_LOJA+D0K_PROD+D0K_ITEM'  , ; //X2_UNICO
		'E'                                                      , ; //X2_MODOEMP
		'E'                                                      , ; //X2_MODOUN
		2                                                        , ;//X2_MODULO
		''                                                       , ; //X2_SYSOBJ
	''                                                       } ) //X2_USROBJ
EndIf

Return aSX2

//--------------------------------------------------------------------
// Função de processamento da gravação do SIX - Índices
//--------------------------------------------------------------------
Static Function UpdAtuSIX()
Local aSIX := {}

//
// Tabela D0K
//
aAdd( aSIX, { ;
	'D0K'                                                                            , ; //INDICE
	'1'                                                                              , ; //ORDEM
	'D0K_FILIAL+D0K_EMBARQ+D0K_DOC+D0K_SERIE+D0K_FORNEC+D0K_LOJA+D0K_PROD+D0K_ITEM'  , ; //CHAVE
	'Recebimento + Documento + Serie + Forn/Cliente + Loja + Produto + Item NF'      , ; //DESCRICAO
	'Recepcion + Documento + Serie + Prov/Cliente + Tienda + Producto + Item Factura', ; //DESCSPA
	'Receiving + Document + Series + Sup/Cust + Store + Product + NF Item'           , ; //DESCENG
	'S'                                                                              , ; //PROPRI
	''                                                                               , ; //F3
	''                                                                               , ; //NICKNAME
	'S'                                                                              } ) //SHOWPESQ

aAdd( aSIX, { ;
	'D0K'                                                                            , ; //INDICE
	'2'                                                                              , ; //ORDEM
	'D0K_FILIAL+D0K_DOC+D0K_EMBARQ+D0K_SERIE+D0K_FORNEC+D0K_LOJA+D0K_PROD'           , ; //CHAVE
	'Documento + Recebimento + Serie + Forn/Cliente + Loja + Produto'                , ; //DESCRICAO
	'Documento + Recepcion + Serie + Prov/Cliente + Tienda + Producto '              , ; //DESCSPA
	'Document + Receiving + Series + Sup/Cust + Store + Product '                    , ; //DESCENG
	'S'                                                                              , ; //PROPRI
	''                                                                               , ; //F3
	''                                                                               , ; //NICKNAME
	'S'                                                                              } ) //SHOWPESQ

Return aSIX

//--------------------------------------------------------------------
// Função de processamento da gravação do SX3 - Campos
//--------------------------------------------------------------------
Static Function UpdAtuSX3()
Local aSX3 := {}

SX3->(DbSetOrder(2)) // X3_CAMPO

//
// Campos Tabela D0K
//
aAdd( aSX3, { ;
	'D0K'                                                , ; //X3_ARQUIVO
	'01'                                                 , ; //X3_ORDEM
	'D0K_FILIAL'                                         , ; //X3_CAMPO
	'C'                                                  , ; //X3_TIPO
	2                                                    , ; //X3_TAMANHO
	0                                                    , ; //X3_DECIMAL
	'Filial'                                             , ; //X3_TITULO
	'Sucursal'                                           , ; //X3_TITSPA
	'Branch'                                             , ; //X3_TITENG
	'Filial do Sistema'                                  , ; //X3_DESCRIC
	'Sucursal do Sistema'                                , ; //X3_DESCSPA
	'System Branch'                                      , ; //X3_DESCENG
	''                                                   , ; //X3_PICTURE
	''                                                   , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) , ; //X3_USADO
	''                                                   , ; //X3_RELACAO
	''                                                   , ; //X3_F3
	1                                                    , ; //X3_NIVEL
	Chr(128) + Chr(128)                                  , ; //X3_RESERV
	''                                                   , ; //X3_CHECK
	''                                                   , ; //X3_TRIGGER
	''                                                   , ; //X3_PROPRI
	''                                                   , ; //X3_BROWSE
	''                                                   , ; //X3_VISUAL
	''                                                   , ; //X3_CONTEXT
	''                                                   , ; //X3_OBRIGAT
	''                                                   , ; //X3_VLDUSER
	''                                                   , ; //X3_CBOX
	''                                                   , ; //X3_CBOXSPA
	''                                                   , ; //X3_CBOXENG
	''                                                   , ; //X3_PICTVAR
	''                                                   , ; //X3_WHEN
	''                                                   , ; //X3_INIBRW
	'033'                                                , ; //X3_GRPSXG
	''                                                   , ; //X3_FOLDER
	'S'                                                  , ; //X3_PYME
	''                                                   , ; //X3_ORTOGRA
	'N'                                                  } ) //X3_IDXFLD

aAdd( aSX3, {  ;
	'D0K'                                                , ; //X3_ARQUIVO
	'02'                                                 , ; //X3_ORDEM
	'D0K_EMBARQ'                                         , ; //X3_CAMPO
	'C'                                                  , ; //X3_TIPO
	6                                                    , ; //X3_TAMANHO
	0                                                    , ; //X3_DECIMAL
	'Recebimento'                                        , ; //X3_TITULO
	'Recibo'                                             , ; //X3_TITSPA
	'Receipt'                                            , ; //X3_TITENG
	'Número do Recebimento'                              , ; //X3_DESCRIC
	'Numero de Recibo'                                   , ; //X3_DESCSPA
	'Receipt Number'                                     , ; //X3_DESCENG
	'999999'                                             , ; //X3_PICTURE
	''                                                   , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176) , ; //X3_USADO
	''                                                   , ; //X3_RELACAO
	''                                                   , ; //X3_F3
	1                                                    , ; //X3_NIVEL
	Chr(133) + Chr(128)                                  , ; //X3_RESERV
	''                                                   , ; //X3_CHECK
	''                                                   , ; //X3_TRIGGER
	''                                                   , ; //X3_PROPRI
	'S'                                                  , ; //X3_BROWSE
	'A'                                                  , ; //X3_VISUAL
	'R'                                                  , ; //X3_CONTEXT
	''                                                   , ; //X3_OBRIGAT
	''                                                   , ; //X3_VLDUSER
	''                                                   , ; //X3_CBOX
	''                                                   , ; //X3_CBOXSPA
	''                                                   , ; //X3_CBOXENG
	''                                                   , ; //X3_PICTVAR
	''                                                   , ; //X3_WHEN
	''                                                   , ; //X3_INIBRW
	''                                                   , ; //X3_GRPSXG
	''                                                   , ; //X3_FOLDER
	'S'                                                  , ; //X3_PYME
	''                                                   , ; //X3_ORTOGRA
	'N'                                                  } ) //X3_IDXFLD

aAdd( aSX3, {  ;
	'D0K'                                                , ; //X3_ARQUIVO
	'03'                                                 , ; //X3_ORDEM
	'D0K_DOC'                                            , ; //X3_CAMPO
	'C'                                                  , ; //X3_TIPO
	9                                                    , ; //X3_TAMANHO
	0                                                    , ; //X3_DECIMAL
	'Documento'                                          , ; //X3_TITULO
	'Documento'                                          , ; //X3_TITSPA
	'Document'                                           , ; //X3_TITENG
	'Número do Documento'                                , ; //X3_DESCRIC
	'Numero de Documento'                                , ; //X3_DESCSPA
	'Document Number'                                    , ; //X3_DESCENG
	'@!'                                                 , ; //X3_PICTURE
	''                                                   , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176) , ; //X3_USADO
	''                                                   , ; //X3_RELACAO
	''                                                   , ; //X3_F3
	1                                                    , ; //X3_NIVEL
	Chr(133) + Chr(128)                                  , ; //X3_RESERV
	''                                                   , ; //X3_CHECK
	''                                                   , ; //X3_TRIGGER
	''                                                   , ; //X3_PROPRI
	'S'                                                  , ; //X3_BROWSE
	'A'                                                  , ; //X3_VISUAL
	'R'                                                  , ; //X3_CONTEXT
	''                                                   , ; //X3_OBRIGAT
	''                                                   , ; //X3_VLDUSER
	''                                                   , ; //X3_CBOX
	''                                                   , ; //X3_CBOXSPA
	''                                                   , ; //X3_CBOXENG
	''                                                   , ; //X3_PICTVAR
	''                                                   , ; //X3_WHEN
	''                                                   , ; //X3_INIBRW
	'018'                                                , ; //X3_GRPSXG
	''                                                   , ; //X3_FOLDER
	'S'                                                  , ; //X3_PYME
	''                                                   , ; //X3_ORTOGRA
	'N'                                                  } ) //X3_IDXFLD

aAdd( aSX3, {  ;
	'D0K'                                                , ; //X3_ARQUIVO
	'04'                                                 , ; //X3_ORDEM
	'D0K_SERIE'                                          , ; //X3_CAMPO
	'C'                                                  , ; //X3_TIPO
	3                                                    , ; //X3_TAMANHO
	0                                                    , ; //X3_DECIMAL
	'Série'                                              , ; //X3_TITULO
	'Serie'                                              , ; //X3_TITSPA
	'Series'                                             , ; //X3_TITENG
	'Série do Documento'                                 , ; //X3_DESCRIC
	'Serie del Documento'                                , ; //X3_DESCSPA
	'Document Series'                                    , ; //X3_DESCENG
	'@!'                                                 , ; //X3_PICTURE
	''                                                   , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176) , ; //X3_USADO
	''                                                   , ; //X3_RELACAO
	''                                                   , ; //X3_F3
	1                                                    , ; //X3_NIVEL
	Chr(133) + Chr(128)                                  , ; //X3_RESERV
	''                                                   , ; //X3_CHECK
	''                                                   , ; //X3_TRIGGER
	''                                                   , ; //X3_PROPRI
	'S'                                                  , ; //X3_BROWSE
	'A'                                                  , ; //X3_VISUAL
	'R'                                                  , ; //X3_CONTEXT
	''                                                   , ; //X3_OBRIGAT
	''                                                   , ; //X3_VLDUSER
	''                                                   , ; //X3_CBOX
	''                                                   , ; //X3_CBOXSPA
	''                                                   , ; //X3_CBOXENG
	''                                                   , ; //X3_PICTVAR
	''                                                   , ; //X3_WHEN
	''                                                   , ; //X3_INIBRW
	''                                                   , ; //X3_GRPSXG
	''                                                   , ; //X3_FOLDER
	'S'                                                  , ; //X3_PYME
	''                                                   , ; //X3_ORTOGRA
	'N'                                                  } ) //X3_IDXFLD

aAdd( aSX3, {  ;
	'D0K'                                                , ; //X3_ARQUIVO
	'05'                                                 , ; //X3_ORDEM
	'D0K_FORNEC'                                         , ; //X3_CAMPO
	'C'                                                  , ; //X3_TIPO
	6                                                    , ; //X3_TAMANHO
	0                                                    , ; //X3_DECIMAL
	'Fornecedor'                                         , ; //X3_TITULO
	'Proveedor'                                          , ; //X3_TITSPA
	'Supplier'                                           , ; //X3_TITENG
	'Código do Fornecedor'                               , ; //X3_DESCRIC
	'Codigo del Proveedor'                               , ; //X3_DESCSPA
	'Supplier Code'                                      , ; //X3_DESCENG
	'@!'                                                 , ; //X3_PICTURE
	''                                                   , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176) , ; //X3_USADO
	''                                                   , ; //X3_RELACAO
	''                                                   , ; //X3_F3
	1                                                    , ; //X3_NIVEL
	Chr(133) + Chr(128)                                  , ; //X3_RESERV
	''                                                   , ; //X3_CHECK
	''                                                   , ; //X3_TRIGGER
	''                                                   , ; //X3_PROPRI
	'S'                                                  , ; //X3_BROWSE
	'A'                                                  , ; //X3_VISUAL
	'R'                                                  , ; //X3_CONTEXT
	''                                                   , ; //X3_OBRIGAT
	''                                                   , ; //X3_VLDUSER
	''                                                   , ; //X3_CBOX
	''                                                   , ; //X3_CBOXSPA
	''                                                   , ; //X3_CBOXENG
	''                                                   , ; //X3_PICTVAR
	''                                                   , ; //X3_WHEN
	''                                                   , ; //X3_INIBRW
	'001'                                                , ; //X3_GRPSXG
	''                                                   , ; //X3_FOLDER
	'S'                                                  , ; //X3_PYME
	''                                                   , ; //X3_ORTOGRA
	'N'                                                  } ) //X3_IDXFLD

aAdd( aSX3, {  ;
	'D0K'                                                , ; //X3_ARQUIVO
	'06'                                                 , ; //X3_ORDEM
	'D0K_LOJA'                                           , ; //X3_CAMPO
	'C'                                                  , ; //X3_TIPO
	2                                                    , ; //X3_TAMANHO
	0                                                    , ; //X3_DECIMAL
	'Loja'                                               , ; //X3_TITULO
	'Tienda'                                             , ; //X3_TITSPA
	'Store'                                              , ; //X3_TITENG
	'Loja do Fornecedor'                                 , ; //X3_DESCRIC
	'Tienda del Proveedor'                               , ; //X3_DESCSPA
	'Supplier Store'                                     , ; //X3_DESCENG
	'@!'                                                 , ; //X3_PICTURE
	''                                                   , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176) , ; //X3_USADO
	''                                                   , ; //X3_RELACAO
	''                                                   , ; //X3_F3
	1                                                    , ; //X3_NIVEL
	Chr(133) + Chr(128)                                  , ; //X3_RESERV
	''                                                   , ; //X3_CHECK
	''                                                   , ; //X3_TRIGGER
	''                                                   , ; //X3_PROPRI
	'S'                                                  , ; //X3_BROWSE
	'A'                                                  , ; //X3_VISUAL
	'R'                                                  , ; //X3_CONTEXT
	''                                                   , ; //X3_OBRIGAT
	''                                                   , ; //X3_VLDUSER
	''                                                   , ; //X3_CBOX
	''                                                   , ; //X3_CBOXSPA
	''                                                   , ; //X3_CBOXENG
	''                                                   , ; //X3_PICTVAR
	''                                                   , ; //X3_WHEN
	''                                                   , ; //X3_INIBRW
	'002'                                                , ; //X3_GRPSXG
	''                                                   , ; //X3_FOLDER
	'S'                                                  , ; //X3_PYME
	''                                                   , ; //X3_ORTOGRA
	'N'                                                  } ) //X3_IDXFLD

aAdd( aSX3, {  ;
	'D0K'                                                , ; //X3_ARQUIVO
	'07'                                                 , ; //X3_ORDEM
	'D0K_ITEM'                                           , ; //X3_CAMPO
	'C'                                                  , ; //X3_TIPO
	4                                                    , ; //X3_TAMANHO
	0                                                    , ; //X3_DECIMAL
	'Item NF'                                            , ; //X3_TITULO
	'Item Factura'                                       , ; //X3_TITSPA
	'NF Item'                                            , ; //X3_TITENG
	'Item da Nota Fiscal'                                , ; //X3_DESCRIC
	'Item de la Factura'                                 , ; //X3_DESCSPA
	'Item of Invoice'                                    , ; //X3_DESCENG
	'@!'                                                 , ; //X3_PICTURE
	'.F.'                                                , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , ; //X3_USADO
	''                                                   , ; //X3_RELACAO
	''                                                   , ; //X3_F3
	1                                                    , ; //X3_NIVEL
	Chr(134) + Chr(128)                                  , ; //X3_RESERV
	''                                                   , ; //X3_CHECK
	''                                                   , ; //X3_TRIGGER
	''                                                   , ; //X3_PROPRI
	'N'                                                  , ; //X3_BROWSE
	'V'                                                  , ; //X3_VISUAL
	''                                                   , ; //X3_CONTEXT
	''                                                   , ; //X3_OBRIGAT
	''                                                   , ; //X3_VLDUSER
	''                                                   , ; //X3_CBOX
	''                                                   , ; //X3_CBOXSPA
	''                                                   , ; //X3_CBOXENG
	''                                                   , ; //X3_PICTVAR
	''                                                   , ; //X3_WHEN
	''                                                   , ; //X3_INIBRW
	''                                                   , ; //X3_GRPSXG
	''                                                   , ; //X3_FOLDER
	'S'                                                  , ; //X3_PYME
	'N'                                                  , ; //X3_ORTOGRA
	'N'                                                  } ) //X3_IDXFLD

aAdd( aSX3, {  ;
	'D0K'                                                , ; //X3_ARQUIVO
	'08'                                                 , ; //X3_ORDEM
	'D0K_LOCAL'                                          , ; //X3_CAMPO
	'C'                                                  , ; //X3_TIPO
	2                                                    , ; //X3_TAMANHO
	0                                                    , ; //X3_DECIMAL
	'Armazem'                                            , ; //X3_TITULO
	'Deposito'                                           , ; //X3_TITSPA
	'Warehouse'                                          , ; //X3_TITENG
	'Codigo do Armazem'                                  , ; //X3_DESCRIC
	'Codigo del Deposito'                                , ; //X3_DESCSPA
	'Warehouse'                                          , ; //X3_DESCENG
	'@!'                                                 , ; //X3_PICTURE
	'ExistCpo("NNR") .And. A100Local()'                  , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , ; //X3_USADO
	''                                                   , ; //X3_RELACAO
	'NNR'                                                , ; //X3_F3
	1                                                    , ; //X3_NIVEL
	Chr(131) + Chr(128)                                  , ; //X3_RESERV
	''                                                   , ; //X3_CHECK
	''                                                   , ; //X3_TRIGGER
	''                                                   , ; //X3_PROPRI
	'N'                                                  , ; //X3_BROWSE
	''                                                   , ; //X3_VISUAL
	''                                                   , ; //X3_CONTEXT
	''                                                   , ; //X3_OBRIGAT
	''                                                   , ; //X3_VLDUSER
	''                                                   , ; //X3_CBOX
	''                                                   , ; //X3_CBOXSPA
	''                                                   , ; //X3_CBOXENG
	''                                                   , ; //X3_PICTVAR
	''                                                   , ; //X3_WHEN
	''                                                   , ; //X3_INIBRW
	'024'                                                , ; //X3_GRPSXG
	''                                                   , ; //X3_FOLDER
	'S'                                                  , ; //X3_PYME
	'N'                                                  , ; //X3_ORTOGRA
	'N'                                                  } ) //X3_IDXFLD

aAdd( aSX3, {  ;
	'D0K'                                                , ; //X3_ARQUIVO
	'09'                                                 , ; //X3_ORDEM
	'D0K_PROD'                                           , ; //X3_CAMPO
	'C'                                                  , ; //X3_TIPO
	15                                                   , ; //X3_TAMANHO
	0                                                    , ; //X3_DECIMAL
	'Produto'                                            , ; //X3_TITULO
	'Producto'                                           , ; //X3_TITSPA
	'Product'                                            , ; //X3_TITENG
	'Código do Produto'                                  , ; //X3_DESCRIC
	'Codigo del Producto'                                , ; //X3_DESCSPA
	'Product Code'                                       , ; //X3_DESCENG
	'@!'                                                 , ; //X3_PICTURE
	''                                                   , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176) , ; //X3_USADO
	''                                                   , ; //X3_RELACAO
	''                                                   , ; //X3_F3
	1                                                    , ; //X3_NIVEL
	Chr(133) + Chr(128)                                  , ; //X3_RESERV
	''                                                   , ; //X3_CHECK
	''                                                   , ; //X3_TRIGGER
	''                                                   , ; //X3_PROPRI
	'S'                                                  , ; //X3_BROWSE
	'A'                                                  , ; //X3_VISUAL
	'R'                                                  , ; //X3_CONTEXT
	''                                                   , ; //X3_OBRIGAT
	''                                                   , ; //X3_VLDUSER
	''                                                   , ; //X3_CBOX
	''                                                   , ; //X3_CBOXSPA
	''                                                   , ; //X3_CBOXENG
	''                                                   , ; //X3_PICTVAR
	''                                                   , ; //X3_WHEN
	''                                                   , ; //X3_INIBRW
	'030'                                                , ; //X3_GRPSXG
	''                                                   , ; //X3_FOLDER
	'S'                                                  , ; //X3_PYME
	''                                                   , ; //X3_ORTOGRA
	'N'                                                  } ) //X3_IDXFLD

aAdd( aSX3, {  ;
	'D0K'                                                , ; //X3_ARQUIVO
	'10'                                                 , ; //X3_ORDEM
	'D0K_LOTE'                                           , ; //X3_CAMPO
	'C'                                                  , ; //X3_TIPO
	10                                                   , ; //X3_TAMANHO
	0                                                    , ; //X3_DECIMAL
	'Lote'                                               , ; //X3_TITULO
	'Lote'                                               , ; //X3_TITSPA
	'Lot'                                                , ; //X3_TITENG
	'Número do Lote'                                     , ; //X3_DESCRIC
	'Numero de Lote'                                     , ; //X3_DESCSPA
	'Lot Number'                                         , ; //X3_DESCENG
	''                                                   , ; //X3_PICTURE
	''                                                   , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176) , ; //X3_USADO
	''                                                   , ; //X3_RELACAO
	''                                                   , ; //X3_F3
	1                                                    , ; //X3_NIVEL
	Chr(132) + Chr(128)                                  , ; //X3_RESERV
	''                                                   , ; //X3_CHECK
	''                                                   , ; //X3_TRIGGER
	''                                                   , ; //X3_PROPRI
	'S'                                                  , ; //X3_BROWSE
	'A'                                                  , ; //X3_VISUAL
	'R'                                                  , ; //X3_CONTEXT
	''                                                   , ; //X3_OBRIGAT
	''                                                   , ; //X3_VLDUSER
	''                                                   , ; //X3_CBOX
	''                                                   , ; //X3_CBOXSPA
	''                                                   , ; //X3_CBOXENG
	''                                                   , ; //X3_PICTVAR
	''                                                   , ; //X3_WHEN
	''                                                   , ; //X3_INIBRW
	'068'                                                , ; //X3_GRPSXG
	''                                                   , ; //X3_FOLDER
	'S'                                                  , ; //X3_PYME
	''                                                   , ; //X3_ORTOGRA
	'N'                                                  } ) //X3_IDXFLD

aAdd( aSX3, {  ;
	'D0K'                                                , ; //X3_ARQUIVO
	'11'                                                 , ; //X3_ORDEM
	'D0K_SUBLOT'                                         , ; //X3_CAMPO
	'C'                                                  , ; //X3_TIPO
	6                                                    , ; //X3_TAMANHO
	0                                                    , ; //X3_DECIMAL
	'Sub-Lote'                                           , ; //X3_TITULO
	'Sublote'                                            , ; //X3_TITSPA
	'Sub-Lot'                                            , ; //X3_TITENG
	'Número do sub-lote'                                 , ; //X3_DESCRIC
	'Numero de sublote'                                  , ; //X3_DESCSPA
	'Sub-lot number'                                     , ; //X3_DESCENG
	'@!'                                                 , ; //X3_PICTURE
	''                                                   , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176) , ; //X3_USADO
	''                                                   , ; //X3_RELACAO
	''                                                   , ; //X3_F3
	1                                                    , ; //X3_NIVEL
	Chr(132) + Chr(128)                                  , ; //X3_RESERV
	''                                                   , ; //X3_CHECK
	''                                                   , ; //X3_TRIGGER
	''                                                   , ; //X3_PROPRI
	'S'                                                  , ; //X3_BROWSE
	'A'                                                  , ; //X3_VISUAL
	'R'                                                  , ; //X3_CONTEXT
	''                                                   , ; //X3_OBRIGAT
	''                                                   , ; //X3_VLDUSER
	''                                                   , ; //X3_CBOX
	''                                                   , ; //X3_CBOXSPA
	''                                                   , ; //X3_CBOXENG
	''                                                   , ; //X3_PICTVAR
	''                                                   , ; //X3_WHEN
	''                                                   , ; //X3_INIBRW
	''                                                   , ; //X3_GRPSXG
	''                                                   , ; //X3_FOLDER
	'S'                                                  , ; //X3_PYME
	''                                                   , ; //X3_ORTOGRA
	'N'                                                  } ) //X3_IDXFLD

aAdd( aSX3, {  ;
	'D0K'                                                , ; //X3_ARQUIVO
	'12'                                                 , ; //X3_ORDEM
	'D0K_QUANT'                                          , ; //X3_CAMPO
	'N'                                                  , ; //X3_TIPO
	11                                                   , ; //X3_TAMANHO
	2                                                    , ; //X3_DECIMAL
	'Quantidade  '                                       , ; //X3_TITULO
	'Cantidad    '                                       , ; //X3_TITSPA
	'Quantity    '                                       , ; //X3_TITENG
	'Quantidade do Produto    '                          , ; //X3_DESCRIC
	'Cantidad del Producto    '                          , ; //X3_DESCSPA
	'Product Quantity         '                          , ; //X3_DESCENG
	'@E 99,999,999.99'                                   , ; //X3_PICTURE
	''                                                   , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) , ; //X3_USADO
	''                                                   , ; //X3_RELACAO
	''                                                   , ; //X3_F3
	1                                                    , ; //X3_NIVEL
	Chr(133) + Chr(128)                                  , ; //X3_RESERV
	''                                                   , ; //X3_CHECK
	''                                                   , ; //X3_TRIGGER
	''                                                   , ; //X3_PROPRI
	'S'                                                  , ; //X3_BROWSE
	'A'                                                  , ; //X3_VISUAL
	'R'                                                  , ; //X3_CONTEXT
	''                                                   , ; //X3_OBRIGAT
	''                                                   , ; //X3_VLDUSER
	''                                                   , ; //X3_CBOX
	''                                                   , ; //X3_CBOXSPA
	''                                                   , ; //X3_CBOXENG
	''                                                   , ; //X3_PICTVAR
	''                                                   , ; //X3_WHEN
	''                                                   , ; //X3_INIBRW
	''                                                   , ; //X3_GRPSXG
	''                                                   , ; //X3_FOLDER
	'S'                                                  , ; //X3_PYME
	''                                                   , ; //X3_ORTOGRA
	'N'                                                  } ) //X3_IDXFLD

Return aSX3

//--------------------------------------------------------------------
// Função de processamento de rotinas customizadas de atualização
//--------------------------------------------------------------------
Static Function UpdAtuRot()
Local aRot := {}

aAdd( aRot, {|| UpdAtuCof()})

Return aRot

//----------------------------------------------------------------------------------
/*/{Protheus.doc} UpdAtuCof

@author  Guilherme A. Metzger
@since   05/01/2017
@version 1.0
/*/
//----------------------------------------------------------------------------------
Static Function UpdAtuCof()
Local aAreaSM0   := SM0->(GetArea())
Local lRet       := .T.
Local cEmpresa   := ""
Local lFirstFil  := .T.
Local cFilDCX    := ""
Local cAliasMax  := ""
Local cAliasQry  := ""
Local nMaxDCX    := 0
Local nIniTran   := 0
Local nMaxTran   := 5000
Local cTexto     := ''

	// Recuperando a empresa atual posicionada na SM0
	cEmpresa := SM0->M0_CODIGO

	// Deve percorrer todas as filiais da empresa
	SM0->(DbSetOrder(1))
	SM0->(DbSeek(cEmpresa))

	While lRet .And. SM0->(!Eof()) .And. SM0->M0_CODIGO == cEmpresa

		// Preparando o ambiente para processar esta filial
		RpcSetEnv(SM0->M0_CODIGO, FWGETCODFILIAL,/*cEnvUser*/,/*cEnvPass*/,'WMS',FunName(),{'DCX','D0K','SD1'})
		conout("Processando: Empresa: "+SM0->M0_CODIGO+" - Filial: "+SM0->M0_FILIAL+" - Codigo: "+FWGETCODFILIAL)

		ChkFile('D0K') // Força a criação da tabela no banco de dados

		cFilDCX := xFilial('DCX')

		If lFirstFil .Or. !Empty(cFilDCX)

			cQuery := "SELECT MAX(R_E_C_N_O_) RECNODCX FROM "+RetSqlName('DCX')+" WHERE DCX_FILIAL ='"+cFilDCX+"'"
			cQuery := ChangeQuery(cQuery)
			cAliasMax := GetNextAlias()
			DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasMax,.F.,.T.)
			nMaxDCX := (cAliasMax)->RECNODCX
			nMaxDCX := Iif(nMaxDCX == Nil,0,nMaxDCX)
			(cAliasMax)->(DbCloseArea())

			nIniTran := 0

			While nIniTran <= nMaxDCX

				conout("Processando DCX > "+AllTrim(Str(nIniTran))+" < "+AllTrim(Str(nIniTran+nMaxTran+1))+" - Hora: "+Time()+" - Segundos: "+AllTrim(Str(Seconds())))

				//Início da transação
				BeginTran()

				conout("Criando a tabela auxiliar DCX")
				conout("Inicio: "+Time()+" - Segundos: "+AllTrim(Str(Seconds())))

				// Busca todos os itens de todos os documentos de entrada que passaram pela
				// Conferência de Recebimento e ainda não tenham sido repassados para a nova
				// tabela (para os casos em que um cliente executar o update mais de uma vez)
				cQuery := "SELECT DCX_EMBARQ, D1_DOC, D1_SERIE, D1_FORNECE, D1_LOJA, D1_ITEM,"
				cQuery +=       " D1_LOCAL, D1_COD, D1_LOTECTL, D1_NUMLOTE, D1_QUANT"
				cQuery +=  " FROM "+RetSqlName('DCX')+" DCX"
				cQuery += " INNER JOIN "+RetSqlName('SD1')+" SD1"
				cQuery +=    " ON SD1.D1_FILIAL  = '"+xFilial('SD1')+"'"
				cQuery +=   " AND SD1.D1_DOC     = DCX.DCX_DOC"
				cQuery +=   " AND SD1.D1_SERIE   = DCX.DCX_SERIE"
				cQuery +=   " AND SD1.D1_FORNECE = DCX.DCX_FORNEC"
				cQuery +=   " AND SD1.D1_LOJA    = DCX.DCX_LOJA"
				cQuery +=   " AND SD1.D_E_L_E_T_ = ' '"
				cQuery += " WHERE DCX.DCX_FILIAL = '"+xFilial('DCX')+"'"
				cQuery +=   " AND DCX.R_E_C_N_O_ > " + AllTrim(Str(nIniTran))
				cQuery +=   " AND DCX.R_E_C_N_O_ < " + AllTrim(Str(nIniTran+nMaxTran+1))
				cQuery +=   " AND DCX.D_E_L_E_T_ = ' '"
				cQuery +=   " AND NOT EXISTS (SELECT 1 "
				cQuery +=                     " FROM "+RetSqlName('D0K')+" D0K"
				cQuery +=                    " WHERE D0K.D0K_FILIAL = '"+xFilial('D0K')+"'"
				cQuery +=                      " AND D0K.D0K_EMBARQ = DCX.DCX_EMBARQ"
				cQuery +=                      " AND D0K.D0K_DOC    = SD1.D1_DOC"
				cQuery +=                      " AND D0K.D0K_SERIE  = SD1.D1_SERIE"
				cQuery +=                      " AND D0K.D0K_FORNEC = SD1.D1_FORNECE"
				cQuery +=                      " AND D0K.D0K_LOJA   = SD1.D1_LOJA"
				cQuery +=                      " AND D0K.D0K_ITEM   = SD1.D1_ITEM"
				cQuery +=                      " AND D0K.D0K_LOCAL  = SD1.D1_LOCAL"
				cQuery +=                      " AND D0K.D0K_PROD   = SD1.D1_COD"
				cQuery +=                      " AND D0K.D0K_LOTE   = SD1.D1_LOTECTL"
				cQuery +=                      " AND D0K.D0K_SUBLOT = SD1.D1_NUMLOTE"
				cQuery +=                      " AND D0K.D_E_L_E_T_ = ' ')"
				cQuery += " ORDER BY DCX_EMBARQ, D1_DOC, D1_SERIE, D1_FORNECE, D1_LOJA, D1_ITEM"
				cQuery := ChangeQuery(cQuery)
				cAliasQry := GetNextAlias()
				DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)

				conout("Abertura cursor: "+Time()+" - Segundos: "+AllTrim(Str(Seconds())))

				While lRet .And. !(cAliasQry)->(Eof())
					RecLock('D0K',.T.)
					D0K->D0K_FILIAL := xFilial('D0K')
					D0K->D0K_EMBARQ := (cAliasQry)->DCX_EMBARQ
					D0K->D0K_DOC    := (cAliasQry)->D1_DOC
					D0K->D0K_SERIE  := (cAliasQry)->D1_SERIE
					D0K->D0K_FORNEC := (cAliasQry)->D1_FORNECE
					D0K->D0K_LOJA   := (cAliasQry)->D1_LOJA
					D0K->D0K_ITEM   := (cAliasQry)->D1_ITEM
					D0K->D0K_LOCAL  := (cAliasQry)->D1_LOCAL
					D0K->D0K_PROD   := (cAliasQry)->D1_COD
					D0K->D0K_LOTE   := (cAliasQry)->D1_LOTECTL
					D0K->D0K_SUBLOT := (cAliasQry)->D1_NUMLOTE
					D0K->D0K_QUANT  := (cAliasQry)->D1_QUANT
					D0K->(MsUnlock())
					(cAliasQry)->(DbSkip())
				EndDo
				(cAliasQry)->(DbCloseArea())

				conout("Final: "+Time()+" - Segundos: "+AllTrim(Str(Seconds())))

				// Incrementa variável de controle
				nIniTran += nMaxTran

				// Se ocorreu algum erro desfaz a transação
				If !lRet
					DisarmTransaction()
					Exit
				EndIf

				//Fim da transação
				EndTran()
			EndDo
		EndIf

		lFirstFil := .F.
		SM0->(DbSkip())
	EndDo

	cTexto := 'Tabela D0K alimentada com sucesso.'

	RestArea(aAreaSM0)
Return cTexto
