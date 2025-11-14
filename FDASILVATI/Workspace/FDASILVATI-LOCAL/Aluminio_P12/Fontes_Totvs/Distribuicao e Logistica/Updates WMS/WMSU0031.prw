#INCLUDE 'PROTHEUS.CH' 

//--------------------------------------------------------------------
// Função de update de dicionários para compatibilização
//--------------------------------------------------------------------
Function WMSU0031()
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
AAdd( aRet, 'WMSU0031')
AAdd( aRet, 'Criação de novos campos nas tabelas D01, D02, D03 e D04.')
AAdd( aRet, 'TTEJSH')
AAdd( aRet, 'WMSU0019 e WMSU0026')
AAdd( aRet, {;
				 {'Criação da tabela D0H.',;
				  'Criação dos campos:'   ,;
				  'D01_CODEXP'            ,;
				  'D02_CODEXP'            ,;
				  'D02_PRDORI'            ,;
				  'D03_CODEXP'            ,;
				  'D03_DTINI'             ,;
				  'D03_HRINI'             ,;
				  'D03_DTFIM'             ,;
				  'D03_HRFIM'             ,;
				  'D04_CODEXP'            ,;
				  'D04_PRDORI'            ,;
				  'D04_DTINI'             ,;
				  'D04_HRINI'             ,;
				  'D04_DTFIM'             ,;
				  'D04_HRFIM'             ,;
				  'D04_TPCONF'            };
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
// Tabela D01
//
If !SX2->(DbSeek('D01'))
	aAdd( aSX2, { ;
		'D01'                                                    ,; //X2_CHAVE
		cPath                                                    ,; //X2_PATH
		'D01'+cEmpr                                              ,; //X2_ARQUIVO
		'Conferencia de Carga/Pedido'                            ,; //X2_NOME
		'Verificacion de Carga/Pedido'                           ,; //X2_NOMESPA
		'Load/Order Check'                                       ,; //X2_NOMEENG
		0                                                        ,; //X2_DELET
		'E'                                                      ,; //X2_MODO
		''                                                       ,; //X2_TTS
		''                                                       ,; //X2_ROTINA
		'N'                                                      ,; //X2_PYME
		''                                                       ,; //X2_UNICO
		'E'                                                      ,; //X2_MODOEMP
		'E'                                                      ,; //X2_MODOUNP
		42                                                       ,; //X2_MODULO
		''                                                       ,; //X2_SYSOBJ
		''                                                       }) //X2_USROBJ
EndIf

//
// Tabela D02
//
If !SX2->(DbSeek('D02'))
	aAdd( aSX2, { ;
		'D02'                                                    ,; //X2_CHAVE
		cPath                                                    ,; //X2_PATH
		'D02'+cEmpr                                              ,; //X2_ARQUIVO
		'Produtos Conf. De Carga/Pedido'                         ,; //X2_NOME
		'Produtos Verif. De Carga/Pedid'                         ,; //X2_NOMESPA
		'Load/Order Check Products'                              ,; //X2_NOMEENG
		0                                                        ,; //X2_DELET
		'E'                                                      ,; //X2_MODO
		''                                                       ,; //X2_TTS
		''                                                       ,; //X2_ROTINA
		'N'                                                      ,; //X2_PYME
		''                                                       , ; //X2_UNICO
		'E'                                                      ,; //X2_MODOEMP
		'E'                                                      ,; //X2_MODOUNP
		42                                                       ,; //X2_MODULO
		''                                                       ,; //X2_SYSOBJ
		''                                                       }) //X2_USROBJ
EndIf

//
// Tabela D03
//
If !SX2->(DbSeek('D03'))
	aAdd( aSX2, { ;
		'D03'                                                    ,; //X2_CHAVE
		cPath                                                    ,; //X2_PATH
		'D03'+cEmpr                                              ,; //X2_ARQUIVO
		'Operadores Conf. Carga/Pedido'                          ,; //X2_NOME
		'Operadores Verif. Carga/Pedido'                         ,; //X2_NOMESPA
		'Load/Order Check Operators'                             ,; //X2_NOMEENG
		0                                                        ,; //X2_DELET
		'E'                                                      ,; //X2_MODO
		''                                                       ,; //X2_TTS
		''                                                       ,; //X2_ROTINA
		'N'                                                      ,; //X2_PYME
		''                                                       ,; //X2_UNICO
		'E'                                                      ,; //X2_MODOEMP
		'E'                                                      ,; //X2_MODOUNP
		42                                                       ,; //X2_MODULO
		''                                                       ,; //X2_SYSOBJ
		''                                                       }) //
EndIf

//
// Tabela D04
//
If !SX2->(DbSeek('D04'))
	aAdd( aSX2, { ;
		'D04'                                                    ,; //X2_CHAVE
		cPath                                                    ,; //X2_PATH
		'D04'+cEmpr                                              ,; //X2_ARQUIVO
		'Produtos Por Operador da Conf.'                         ,; //X2_NOME
		'Productos por Operador de Ver.'                         ,; //X2_NOMESPA
		'Products per Check Operator'                            ,; //X2_NOMEENG
		0                                                        ,; //X2_DELET
		'E'                                                      ,; //X2_MODO
		''                                                       ,; //X2_TTS
		''                                                       ,; //X2_ROTINA
		'N'                                                      ,; //X2_PYME
		''                                                       , ; //X2_UNICO
		'E'                                                      ,; //X2_MODOEMP
		'E'                                                      ,; //X2_MODOUNP
		42                                                       ,; //X2_MODULO
		''                                                       ,; //X2_SYSOBJ
		''                                                       }) //X2_USROBJ
EndIf

//
// Tabela D0H
//
If !SX2->(DbSeek('D0H'))
	aAdd( aSX2, { ;
		'D0H'                                                    ,; //X2_CHAVE
		cPath                                                    ,; //X2_PATH
		'D0H'+cEmpr                                              ,; //X2_ARQUIVO
		'Conf Expedição x Ordem Serviço'                         ,; //X2_NOME
		'Conf Expedição x Ordem Serviço'                         ,; //X2_NOMESPA
		'Conf Expedição x Ordem Serviço'                         ,; //X2_NOMEENG
		0                                                        ,; //X2_DELET
		'E'                                                      ,; //X2_MODO
		''                                                       ,; //X2_TTS
		''                                                       ,; //X2_ROTINA
		'S'                                                      ,; //X2_PYME
		'D0H_FILIAL+D0H_CODEXP+D0H_IDDCF'                        ,; //X2_UNICO
		'E'                                                      ,; //X2_MODOEMP
		'E'                                                      ,; //X2_MODOUNP
		42                                                       ,; //X2_MODULO
		''                                                       ,; //X2_SYSOBJ
		''                                                       }) //X2_USROBJ
EndIf

Return aSX2

//--------------------------------------------------------------------
// Função de processamento da gravação do SIX - Índices
//--------------------------------------------------------------------
Static Function UpdAtuSIX()
Local aSIX := {}

//
// Tabela D01
//
aAdd( aSIX, { ;
	'D01'                                                    ,; //INDICE
	'1'                                                      ,; //ORDEM
	'D01_FILIAL+D01_CODEXP+D01_CARGA+D01_PEDIDO'             ,; //CHAVE
	'Cod Expedicao + Carga + Pedido'                         ,; //DESCRICAO
	'Cod Expedicao + Carga + Pedido'                         ,; //DESCSPA
	'Cod Expedicao + Carga + Pedido'                         ,; //DESCENG
	'S'                                                      ,; //PROPRI
	''                                                       ,; //F3
	''                                                       ,; //NICKNAME
	'S'                                                      }) //SHOWPESQ

aAdd( aSIX, { ;
	'D01'                                                    ,; //INDICE
	'2'                                                      ,; //ORDEM
	'D01_FILIAL+D01_CARGA+D01_PEDIDO+D01_CODEXP'             ,; //CHAVE
	'Carga + Pedido + Cod Expedicao'                         ,; //DESCRICAO
	'Carga + Pedido + Cod Expedicao'                         ,; //DESCSPA
	'Carga + Pedido + Cod Expedicao'                         ,; //DESCENG
	'S'                                                      ,; //PROPRI
	''                                                       ,; //F3
	''                                                       ,; //NICKNAME
	'S'                                                      }) //SHOWPESQ

//
// Tabela D02
//
aAdd( aSIX, { ;
	'D02'                                                    ,; //INDICE
	'1'                                                      ,; //ORDEM
	'D02_FILIAL+D02_CODEXP+D02_CARGA+D02_PEDIDO+D02_PRDORI+D02_CODPRO+D02_LOTE+D02_SUBLOT' ,; //CHAVE
	'Cod Expedicao+Carga+Pedido+Prd.Origem+Produto+Lote+Sub-Lote'                          ,; //DESCRICAO
	'Cod Expedicao+Carga+Pedido+Prd.Origem+Produto+Lote+Sub-Lote'                          ,; //DESCSPA
	'Cod Expedicao+Carga+Pedido+Prd.Origem+Produto+Lote+Sub-Lote'                          ,; //DESCENG
	'S'                                                      ,; //PROPRI
	''                                                       ,; //F3
	''                                                       ,; //NICKNAME
	'S'                                                      }) //SHOWPESQ

aAdd( aSIX, { ;
	'D02'                                                    ,; //INDICE
	'2'                                                      ,; //ORDEM
	'D02_FILIAL+D02_CARGA+D02_PEDIDO+D02_PRDORI+D02_CODPRO+D02_LOTE+D02_SUBLOT+D02_CODEXP' ,; //CHAVE
	'Carga+Pedido+Prd.Origem+Produto+Lote+Sub-Lote+Cod Expedicao'                          ,; //DESCRICAO
	'Carga+Pedido+Prd.Origem+Produto+Lote+Sub-Lote+Cod Expedicao'                          ,; //DESCSPA
	'Carga+Pedido+Prd.Origem+Produto+Lote+Sub-Lote+Cod Expedicao'                          ,; //DESCENG
	'S'                                                      ,; //PROPRI
	''                                                       ,; //F3
	''                                                       ,; //NICKNAME
	'S'                                                      }) //SHOWPESQ

//
// Tabela D03
//
aAdd( aSIX, { ;
	'D03'                                                    ,; //INDICE
	'1'                                                      ,; //ORDEM
	'D03_FILIAL+D03_CODEXP+D03_CARGA+D03_PEDIDO+D03_CODOPE'  ,; //CHAVE
	'Cod Expedicao + Carga + Pedido + Op. Embarque'          ,; //DESCRICAO
	'Cod Expedicao + Carga + Pedido + Op. Embarque'          ,; //DESCSPA
	'Cod Expedicao + Carga + Pedido + Op. Embarque'          ,; //DESCENG
	'S'                                                      ,; //PROPRI
	''                                                       ,; //F3
	''                                                       ,; //NICKNAME
	'S'                                                      }) //SHOWPESQ

//
// Tabela D04
//
aAdd( aSIX, { ;
	'D04'                                                    ,; //INDICE
	'1'                                                      ,; //ORDEM
	'D04_FILIAL+D04_CODEXP+D04_CARGA+D04_PEDIDO+D04_CODOPE+D04_PRDORI+D04_CODPRO+D04_LOTE+D04_SUBLOT',; //CHAVE
	'Cod Expedicao+Carga+Prd.Origem+Pedido+Operador+Produto+Lote+Sub-Lote'  ,; //DESCRICAO
	'Cod Expedicao+Carga+Prd.Origem+Pedido+Operador+Produto+Lote+Sub-Lote'  ,; //DESCSPA
	'Cod Expedicao+Carga+Prd.Origem+Pedido+Operador+Produto+Lote+Sub-Lote'  ,; //DESCENG
	'S'                                                      ,; //PROPRI
	''                                                       ,; //F3
	''                                                       ,; //NICKNAME
	'S'                                                      }) //SHOWPESQ

aAdd( aSIX, { ;
	'D04'                                                    ,; //INDICE
	'2'                                                      ,; //ORDEM
	'D04_FILIAL+D04_CODOPE+D04_CARGA+D04_PEDIDO+D04_PRDORI+D04_CODPRO+D04_LOTE+D04_SUBLOT+D04_CODEXP',; //CHAVE
	'Operador+Carga+Pedido+Prd.Origem+Produto+Lote+Sub-Lote+Cod Expedicao'  ,; //DESCRICAO
	'Operador+Carga+Pedido+Prd.Origem+Produto+Lote+Sub-Lote+Cod Expedicao'  ,; //DESCSPA
	'Operador+Carga+Pedido+Prd.Origem+Produto+Lote+Sub-Lote+Cod Expedicao'  ,; //DESCENG
	'S'                                                      ,; //PROPRI
	''                                                       ,; //F3
	''                                                       ,; //NICKNAME
	'S'                                                      }) //SHOWPESQ

//
// Tabela D0H
//
aAdd( aSIX, { ;
	'D0H'                                                    ,; //INDICE
	'1'                                                      ,; //ORDEM
	'D0H_FILIAL+D0H_CODEXP+D0H_IDDCF'                        ,; //CHAVE
	'Cod. Expedic.+Seq. Ident.'                              ,; //DESCRICAO
	'Cod. Expedic.+Seq. Ident.'                              ,; //DESCSPA
	'Cod. Expedic.+Seq. Ident.'                              ,; //DESCENG
	'S'                                                      ,; //PROPRI
	''                                                       ,; //F3
	''                                                       ,; //NICKNAME
	'S'                                                      }) //SHOWPESQ

Return aSIX

//--------------------------------------------------------------------
// Função de processamento da gravação do SX3 - Campos
//--------------------------------------------------------------------
Static Function UpdAtuSX3()
Local aSX3 := {}

SX3->(DbSetOrder(2)) // X3_CAMPO

//
// Campos Tabela D01
//
aAdd( aSX3, { ;
	'D01'                                                    ,; //X3_ARQUIVO
	'02'                                                     ,; //X3_ORDEM
	'D01_CODEXP'                                             ,; //X3_CAMPO
	'C'                                                      ,; //X3_TIPO
	6                                                        ,; //X3_TAMANHO
	0                                                        ,; //X3_DECIMAL
	'Cod. Expedic'                                           ,; //X3_TITULO
	'Cod. Expedic'                                           ,; //X3_TITSPA
	'Cod. Expedic'                                           ,; //X3_TITENG
	'Código Expedição'                                       ,; //X3_DESCRIC
	'Código Expedição'                                       ,; //X3_DESCSPA
	'Código Expedição'                                       ,; //X3_DESCENG
	'@!'                                                     ,; //X3_PICTURE
	''                                                       ,; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +    ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +    ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)     ,; //X3_USADO
	''                                                       ,; //X3_RELACAO
	''                                                       ,; //X3_F3
	0                                                        ,; //X3_NIVEL
	Chr(254) + Chr(192)                                      ,; //X3_RESERV
	''                                                       ,; //X3_CHECK
	''                                                       ,; //X3_TRIGGER
	''                                                       ,; //X3_PROPRI
	'S'                                                      ,; //X3_BROWSE
	'A'                                                      ,; //X3_VISUAL
	'R'                                                      ,; //X3_CONTEXT
	''                                                       ,; //X3_OBRIGAT
	''                                                       ,; //X3_VLDUSER
	''                                                       ,; //X3_CBOX
	''                                                       ,; //X3_CBOXSPA
	''                                                       ,; //X3_CBOXENG
	''                                                       ,; //X3_PICTVAR
	''                                                       ,; //X3_WHEN
	''                                                       ,; //X3_INIBRW
	''                                                       ,; //X3_GRPSXG
	''                                                       ,; //X3_FOLDER
	''                                                       ,; //X3_PYME
	'N'                                                      ,; //X3_ORTOGRA
	'N'                                                      }) //X3_IDXFLD

If SX3->(DbSeek('D01_CARGA'))
	aAdd( aSX3, { ;
		SX3->X3_ARQUIVO                                          ,; //X3_ARQUIVO
		'03'                                                     ,; //X3_ORDEM
		SX3->X3_CAMPO                                            ,; //X3_CAMPO
		SX3->X3_TIPO                                             ,; //X3_TIPO
		SX3->X3_TAMANHO                                          ,; //X3_TAMANHO
		SX3->X3_DECIMAL                                          ,; //X3_DECIMAL
		SX3->X3_TITULO                                           ,; //X3_TITULO
		SX3->X3_TITSPA                                           ,; //X3_TITSPA
		SX3->X3_TITENG                                           ,; //X3_TITENG
		SX3->X3_DESCRIC                                          ,; //X3_DESCRIC
		SX3->X3_DESCSPA                                          ,; //X3_DESCSPA
		SX3->X3_DESCENG                                          ,; //X3_DESCENG
		SX3->X3_PICTURE                                          ,; //X3_PICTURE
		SX3->X3_VALID                                            ,; //X3_VALID
		SX3->X3_USADO                                            ,; //X3_USADO
		SX3->X3_RELACAO                                          ,; //X3_RELACAO
		SX3->X3_F3                                               ,; //X3_F3
		SX3->X3_NIVEL                                            ,; //X3_NIVEL
		SX3->X3_RESERV                                           ,; //X3_RESERV
		SX3->X3_CHECK                                            ,; //X3_CHECK
		SX3->X3_TRIGGER                                          ,; //X3_TRIGGER
		SX3->X3_PROPRI                                           ,; //X3_PROPRI
		SX3->X3_BROWSE                                           ,; //X3_BROWSE
		SX3->X3_VISUAL                                           ,; //X3_VISUAL
		SX3->X3_CONTEXT                                          ,; //X3_CONTEXT
		SX3->X3_OBRIGAT                                          ,; //X3_OBRIGAT
		SX3->X3_VLDUSER                                          ,; //X3_VLDUSER
		SX3->X3_CBOX                                             ,; //X3_CBOX
		SX3->X3_CBOXSPA                                          ,; //X3_CBOXSPA
		SX3->X3_CBOXENG                                          ,; //X3_CBOXENG
		SX3->X3_PICTVAR                                          ,; //X3_PICTVAR
		SX3->X3_WHEN                                             ,; //X3_WHEN
		SX3->X3_INIBRW                                           ,; //X3_INIBRW
		SX3->X3_GRPSXG                                           ,; //X3_GRPSXG
		SX3->X3_FOLDER                                           ,; //X3_FOLDER
		SX3->X3_PYME                                             ,; //X3_PYME
		SX3->X3_ORTOGRA                                          ,; //X3_ORTOGRA
		SX3->X3_IDXFLD                                           }) //X3_IDXFLD
EndIf

If SX3->(DbSeek('D01_PEDIDO'))
	aAdd( aSX3, { ;
		SX3->X3_ARQUIVO                                          ,; //X3_ARQUIVO
		'04'                                                     ,; //X3_ORDEM
		SX3->X3_CAMPO                                            ,; //X3_CAMPO
		SX3->X3_TIPO                                             ,; //X3_TIPO
		SX3->X3_TAMANHO                                          ,; //X3_TAMANHO
		SX3->X3_DECIMAL                                          ,; //X3_DECIMAL
		SX3->X3_TITULO                                           ,; //X3_TITULO
		SX3->X3_TITSPA                                           ,; //X3_TITSPA
		SX3->X3_TITENG                                           ,; //X3_TITENG
		SX3->X3_DESCRIC                                          ,; //X3_DESCRIC
		SX3->X3_DESCSPA                                          ,; //X3_DESCSPA
		SX3->X3_DESCENG                                          ,; //X3_DESCENG
		SX3->X3_PICTURE                                          ,; //X3_PICTURE
		SX3->X3_VALID                                            ,; //X3_VALID
		SX3->X3_USADO                                            ,; //X3_USADO
		SX3->X3_RELACAO                                          ,; //X3_RELACAO
		SX3->X3_F3                                               ,; //X3_F3
		SX3->X3_NIVEL                                            ,; //X3_NIVEL
		SX3->X3_RESERV                                           ,; //X3_RESERV
		SX3->X3_CHECK                                            ,; //X3_CHECK
		SX3->X3_TRIGGER                                          ,; //X3_TRIGGER
		SX3->X3_PROPRI                                           ,; //X3_PROPRI
		SX3->X3_BROWSE                                           ,; //X3_BROWSE
		SX3->X3_VISUAL                                           ,; //X3_VISUAL
		SX3->X3_CONTEXT                                          ,; //X3_CONTEXT
		SX3->X3_OBRIGAT                                          ,; //X3_OBRIGAT
		SX3->X3_VLDUSER                                          ,; //X3_VLDUSER
		SX3->X3_CBOX                                             ,; //X3_CBOX
		SX3->X3_CBOXSPA                                          ,; //X3_CBOXSPA
		SX3->X3_CBOXENG                                          ,; //X3_CBOXENG
		SX3->X3_PICTVAR                                          ,; //X3_PICTVAR
		SX3->X3_WHEN                                             ,; //X3_WHEN
		SX3->X3_INIBRW                                           ,; //X3_INIBRW
		SX3->X3_GRPSXG                                           ,; //X3_GRPSXG
		SX3->X3_FOLDER                                           ,; //X3_FOLDER
		SX3->X3_PYME                                             ,; //X3_PYME
		SX3->X3_ORTOGRA                                          ,; //X3_ORTOGRA
		SX3->X3_IDXFLD                                           }) //X3_IDXFLD
EndIf

If SX3->(DbSeek('D01_STATUS'))
	aAdd( aSX3, { ;
		SX3->X3_ARQUIVO                                          ,; //X3_ARQUIVO
		'05'                                                     ,; //X3_ORDEM
		SX3->X3_CAMPO                                            ,; //X3_CAMPO
		SX3->X3_TIPO                                             ,; //X3_TIPO
		SX3->X3_TAMANHO                                          ,; //X3_TAMANHO
		SX3->X3_DECIMAL                                          ,; //X3_DECIMAL
		SX3->X3_TITULO                                           ,; //X3_TITULO
		SX3->X3_TITSPA                                           ,; //X3_TITSPA
		SX3->X3_TITENG                                           ,; //X3_TITENG
		SX3->X3_DESCRIC                                          ,; //X3_DESCRIC
		SX3->X3_DESCSPA                                          ,; //X3_DESCSPA
		SX3->X3_DESCENG                                          ,; //X3_DESCENG
		SX3->X3_PICTURE                                          ,; //X3_PICTURE
		SX3->X3_VALID                                            ,; //X3_VALID
		SX3->X3_USADO                                            ,; //X3_USADO
		SX3->X3_RELACAO                                          ,; //X3_RELACAO
		SX3->X3_F3                                               ,; //X3_F3
		SX3->X3_NIVEL                                            ,; //X3_NIVEL
		SX3->X3_RESERV                                           ,; //X3_RESERV
		SX3->X3_CHECK                                            ,; //X3_CHECK
		SX3->X3_TRIGGER                                          ,; //X3_TRIGGER
		SX3->X3_PROPRI                                           ,; //X3_PROPRI
		SX3->X3_BROWSE                                           ,; //X3_BROWSE
		SX3->X3_VISUAL                                           ,; //X3_VISUAL
		SX3->X3_CONTEXT                                          ,; //X3_CONTEXT
		SX3->X3_OBRIGAT                                          ,; //X3_OBRIGAT
		SX3->X3_VLDUSER                                          ,; //X3_VLDUSER
		SX3->X3_CBOX                                             ,; //X3_CBOX
		SX3->X3_CBOXSPA                                          ,; //X3_CBOXSPA
		SX3->X3_CBOXENG                                          ,; //X3_CBOXENG
		SX3->X3_PICTVAR                                          ,; //X3_PICTVAR
		SX3->X3_WHEN                                             ,; //X3_WHEN
		SX3->X3_INIBRW                                           ,; //X3_INIBRW
		SX3->X3_GRPSXG                                           ,; //X3_GRPSXG
		SX3->X3_FOLDER                                           ,; //X3_FOLDER
		SX3->X3_PYME                                             ,; //X3_PYME
		SX3->X3_ORTOGRA                                          ,; //X3_ORTOGRA
		SX3->X3_IDXFLD                                           }) //X3_IDXFLD
EndIf

If SX3->(DbSeek('D01_DATA'))
	aAdd( aSX3, { ;
		SX3->X3_ARQUIVO                                          ,; //X3_ARQUIVO
		'06'                                                     ,; //X3_ORDEM
		SX3->X3_CAMPO                                            ,; //X3_CAMPO
		SX3->X3_TIPO                                             ,; //X3_TIPO
		SX3->X3_TAMANHO                                          ,; //X3_TAMANHO
		SX3->X3_DECIMAL                                          ,; //X3_DECIMAL
		SX3->X3_TITULO                                           ,; //X3_TITULO
		SX3->X3_TITSPA                                           ,; //X3_TITSPA
		SX3->X3_TITENG                                           ,; //X3_TITENG
		SX3->X3_DESCRIC                                          ,; //X3_DESCRIC
		SX3->X3_DESCSPA                                          ,; //X3_DESCSPA
		SX3->X3_DESCENG                                          ,; //X3_DESCENG
		SX3->X3_PICTURE                                          ,; //X3_PICTURE
		SX3->X3_VALID                                            ,; //X3_VALID
		SX3->X3_USADO                                            ,; //X3_USADO
		SX3->X3_RELACAO                                          ,; //X3_RELACAO
		SX3->X3_F3                                               ,; //X3_F3
		SX3->X3_NIVEL                                            ,; //X3_NIVEL
		SX3->X3_RESERV                                           ,; //X3_RESERV
		SX3->X3_CHECK                                            ,; //X3_CHECK
		SX3->X3_TRIGGER                                          ,; //X3_TRIGGER
		SX3->X3_PROPRI                                           ,; //X3_PROPRI
		SX3->X3_BROWSE                                           ,; //X3_BROWSE
		SX3->X3_VISUAL                                           ,; //X3_VISUAL
		SX3->X3_CONTEXT                                          ,; //X3_CONTEXT
		SX3->X3_OBRIGAT                                          ,; //X3_OBRIGAT
		SX3->X3_VLDUSER                                          ,; //X3_VLDUSER
		SX3->X3_CBOX                                             ,; //X3_CBOX
		SX3->X3_CBOXSPA                                          ,; //X3_CBOXSPA
		SX3->X3_CBOXENG                                          ,; //X3_CBOXENG
		SX3->X3_PICTVAR                                          ,; //X3_PICTVAR
		SX3->X3_WHEN                                             ,; //X3_WHEN
		SX3->X3_INIBRW                                           ,; //X3_INIBRW
		SX3->X3_GRPSXG                                           ,; //X3_GRPSXG
		SX3->X3_FOLDER                                           ,; //X3_FOLDER
		SX3->X3_PYME                                             ,; //X3_PYME
		SX3->X3_ORTOGRA                                          ,; //X3_ORTOGRA
		SX3->X3_IDXFLD                                           }) //X3_IDXFLD
EndIf

If SX3->(DbSeek('D01_HORA'))
	aAdd( aSX3, { ;
		SX3->X3_ARQUIVO                                          ,; //X3_ARQUIVO
		'07'                                                     ,; //X3_ORDEM
		SX3->X3_CAMPO                                            ,; //X3_CAMPO
		SX3->X3_TIPO                                             ,; //X3_TIPO
		SX3->X3_TAMANHO                                          ,; //X3_TAMANHO
		SX3->X3_DECIMAL                                          ,; //X3_DECIMAL
		SX3->X3_TITULO                                           ,; //X3_TITULO
		SX3->X3_TITSPA                                           ,; //X3_TITSPA
		SX3->X3_TITENG                                           ,; //X3_TITENG
		SX3->X3_DESCRIC                                          ,; //X3_DESCRIC
		SX3->X3_DESCSPA                                          ,; //X3_DESCSPA
		SX3->X3_DESCENG                                          ,; //X3_DESCENG
		SX3->X3_PICTURE                                          ,; //X3_PICTURE
		SX3->X3_VALID                                            ,; //X3_VALID
		SX3->X3_USADO                                            ,; //X3_USADO
		SX3->X3_RELACAO                                          ,; //X3_RELACAO
		SX3->X3_F3                                               ,; //X3_F3
		SX3->X3_NIVEL                                            ,; //X3_NIVEL
		SX3->X3_RESERV                                           ,; //X3_RESERV
		SX3->X3_CHECK                                            ,; //X3_CHECK
		SX3->X3_TRIGGER                                          ,; //X3_TRIGGER
		SX3->X3_PROPRI                                           ,; //X3_PROPRI
		SX3->X3_BROWSE                                           ,; //X3_BROWSE
		SX3->X3_VISUAL                                           ,; //X3_VISUAL
		SX3->X3_CONTEXT                                          ,; //X3_CONTEXT
		SX3->X3_OBRIGAT                                          ,; //X3_OBRIGAT
		SX3->X3_VLDUSER                                          ,; //X3_VLDUSER
		SX3->X3_CBOX                                             ,; //X3_CBOX
		SX3->X3_CBOXSPA                                          ,; //X3_CBOXSPA
		SX3->X3_CBOXENG                                          ,; //X3_CBOXENG
		SX3->X3_PICTVAR                                          ,; //X3_PICTVAR
		SX3->X3_WHEN                                             ,; //X3_WHEN
		SX3->X3_INIBRW                                           ,; //X3_INIBRW
		SX3->X3_GRPSXG                                           ,; //X3_GRPSXG
		SX3->X3_FOLDER                                           ,; //X3_FOLDER
		SX3->X3_PYME                                             ,; //X3_PYME
		SX3->X3_ORTOGRA                                          ,; //X3_ORTOGRA
		SX3->X3_IDXFLD                                           }) //X3_IDXFLD
EndIf

If SX3->(DbSeek('D01_LIBPED'))
	aAdd( aSX3, { ;
		SX3->X3_ARQUIVO                                          ,; //X3_ARQUIVO
		'08'                                                     ,; //X3_ORDEM
		SX3->X3_CAMPO                                            ,; //X3_CAMPO
		SX3->X3_TIPO                                             ,; //X3_TIPO
		SX3->X3_TAMANHO                                          ,; //X3_TAMANHO
		SX3->X3_DECIMAL                                          ,; //X3_DECIMAL
		SX3->X3_TITULO                                           ,; //X3_TITULO
		SX3->X3_TITSPA                                           ,; //X3_TITSPA
		SX3->X3_TITENG                                           ,; //X3_TITENG
		SX3->X3_DESCRIC                                          ,; //X3_DESCRIC
		SX3->X3_DESCSPA                                          ,; //X3_DESCSPA
		SX3->X3_DESCENG                                          ,; //X3_DESCENG
		SX3->X3_PICTURE                                          ,; //X3_PICTURE
		SX3->X3_VALID                                            ,; //X3_VALID
		SX3->X3_USADO                                            ,; //X3_USADO
		SX3->X3_RELACAO                                          ,; //X3_RELACAO
		SX3->X3_F3                                               ,; //X3_F3
		SX3->X3_NIVEL                                            ,; //X3_NIVEL
		SX3->X3_RESERV                                           ,; //X3_RESERV
		SX3->X3_CHECK                                            ,; //X3_CHECK
		SX3->X3_TRIGGER                                          ,; //X3_TRIGGER
		SX3->X3_PROPRI                                           ,; //X3_PROPRI
		SX3->X3_BROWSE                                           ,; //X3_BROWSE
		SX3->X3_VISUAL                                           ,; //X3_VISUAL
		SX3->X3_CONTEXT                                          ,; //X3_CONTEXT
		SX3->X3_OBRIGAT                                          ,; //X3_OBRIGAT
		SX3->X3_VLDUSER                                          ,; //X3_VLDUSER
		SX3->X3_CBOX                                             ,; //X3_CBOX
		SX3->X3_CBOXSPA                                          ,; //X3_CBOXSPA
		SX3->X3_CBOXENG                                          ,; //X3_CBOXENG
		SX3->X3_PICTVAR                                          ,; //X3_PICTVAR
		SX3->X3_WHEN                                             ,; //X3_WHEN
		SX3->X3_INIBRW                                           ,; //X3_INIBRW
		SX3->X3_GRPSXG                                           ,; //X3_GRPSXG
		SX3->X3_FOLDER                                           ,; //X3_FOLDER
		SX3->X3_PYME                                             ,; //X3_PYME
		SX3->X3_ORTOGRA                                          ,; //X3_ORTOGRA
		SX3->X3_IDXFLD                                           }) //X3_IDXFLD
EndIf

aAdd( aSX3, { ;
	'D01'                                                    ,; //X3_ARQUIVO
	'09'                                                     ,; //X3_ORDEM
	'D01_QTORIG'                                             ,; //X3_CAMPO
	'N'                                                      ,; //X3_TIPO
	12                                                       ,; //X3_TAMANHO
	2                                                        ,; //X3_DECIMAL
	'Qtd.Orig.'                                              ,; //X3_TITULO
	'Orig. Cant'                                             ,; //X3_TITSPA
	'Origin Qty'                                             ,; //X3_TITENG
	'Quantidade Origem'                                      ,; //X3_DESCRIC
	'Origen Cantidad'                                        ,; //X3_DESCSPA
	'Origin Quantity'                                        ,; //X3_DESCENG
	'@E 999,999,999.99'                                      ,; //X3_PICTURE
	''                                                       ,; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +    ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +    ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)     ,; //X3_USADO
	''                                                       ,; //X3_RELACAO
	''                                                       ,; //X3_F3
	1                                                        ,; //X3_NIVEL
	Chr(132) + Chr(128)                                      ,; //X3_RESERV
	''                                                       ,; //X3_CHECK
	''                                                       ,; //X3_TRIGGER
	''                                                       ,; //X3_PROPRI
	'S'                                                      ,; //X3_BROWSE
	'A'                                                      ,; //X3_VISUAL
	'R'                                                      ,; //X3_CONTEXT
	''                                                       ,; //X3_OBRIGAT
	''                                                       ,; //X3_VLDUSER
	''                                                       ,; //X3_CBOX
	''                                                       ,; //X3_CBOXSPA
	''                                                       ,; //X3_CBOXENG
	''                                                       ,; //X3_PICTVAR
	''                                                       ,; //X3_WHEN
	''                                                       ,; //X3_INIBRW
	''                                                       ,; //X3_GRPSXG
	''                                                       ,; //X3_FOLDER
	'S'                                                      ,; //X3_PYME
	'N'                                                      ,; //X3_ORTOGRA
	'N'                                                      }) //X3_IDXFLD

aAdd( aSX3, { ;
	'D01'                                                    ,; //X3_ARQUIVO
	'10'                                                     ,; //X3_ORDEM
	'D01_QTSEPA'                                             ,; //X3_CAMPO
	'N'                                                      ,; //X3_TIPO
	12                                                       ,; //X3_TAMANHO
	2                                                        ,; //X3_DECIMAL
	'Qtd.Separada'                                           ,; //X3_TITULO
	'Cant.Separad'                                           ,; //X3_TITSPA
	'Separated Qt'                                           ,; //X3_TITENG
	'Quantidade Separada'                                    ,; //X3_DESCRIC
	'Cantidad Separada'                                      ,; //X3_DESCSPA
	'Separated Quantity'                                     ,; //X3_DESCENG
	'@E 999,999,999.99'                                      ,; //X3_PICTURE
	''                                                       ,; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +    ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +    ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)     ,; //X3_USADO
	''                                                       ,; //X3_RELACAO
	''                                                       ,; //X3_F3
	1                                                        ,; //X3_NIVEL
	Chr(132) + Chr(128)                                      ,; //X3_RESERV
	''                                                       ,; //X3_CHECK
	''                                                       ,; //X3_TRIGGER
	''                                                       ,; //X3_PROPRI
	'S'                                                      ,; //X3_BROWSE
	'A'                                                      ,; //X3_VISUAL
	'R'                                                      ,; //X3_CONTEXT
	''                                                       ,; //X3_OBRIGAT
	''                                                       ,; //X3_VLDUSER
	''                                                       ,; //X3_CBOX
	''                                                       ,; //X3_CBOXSPA
	''                                                       ,; //X3_CBOXENG
	''                                                       ,; //X3_PICTVAR
	''                                                       ,; //X3_WHEN
	''                                                       ,; //X3_INIBRW
	''                                                       ,; //X3_GRPSXG
	''                                                       ,; //X3_FOLDER
	'S'                                                      ,; //X3_PYME
	'N'                                                      ,; //X3_ORTOGRA
	'N'                                                      }) //X3_IDXFLD

aAdd( aSX3, { ;
	'D01'                                                    ,; //X3_ARQUIVO
	'11'                                                     ,; //X3_ORDEM
	'D01_QTCONF'                                             ,; //X3_CAMPO
	'N'                                                      ,; //X3_TIPO
	12                                                       ,; //X3_TAMANHO
	2                                                        ,; //X3_DECIMAL
	'Qtd.Confer.'                                            ,; //X3_TITULO
	'Cant. Verif'                                            ,; //X3_TITSPA
	'Checked Qty'                                            ,; //X3_TITENG
	'Quantidade Conferida'                                   ,; //X3_DESCRIC
	'Cantidad Verificada'                                    ,; //X3_DESCSPA
	'Checked Quantity'                                       ,; //X3_DESCENG
	'@E 999,999,999.99'                                      ,; //X3_PICTURE
	''                                                       ,; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +    ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +    ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)     ,; //X3_USADO
	''                                                       ,; //X3_RELACAO
	''                                                       ,; //X3_F3
	1                                                        ,; //X3_NIVEL
	Chr(132) + Chr(128)                                      ,; //X3_RESERV
	''                                                       ,; //X3_CHECK
	''                                                       ,; //X3_TRIGGER
	''                                                       ,; //X3_PROPRI
	'S'                                                      ,; //X3_BROWSE
	'A'                                                      ,; //X3_VISUAL
	'R'                                                      ,; //X3_CONTEXT
	''                                                       ,; //X3_OBRIGAT
	''                                                       ,; //X3_VLDUSER
	''                                                       ,; //X3_CBOX
	''                                                       ,; //X3_CBOXSPA
	''                                                       ,; //X3_CBOXENG
	''                                                       ,; //X3_PICTVAR
	''                                                       ,; //X3_WHEN
	''                                                       ,; //X3_INIBRW
	''                                                       ,; //X3_GRPSXG
	''                                                       ,; //X3_FOLDER
	'S'                                                      ,; //X3_PYME
	'N'                                                      ,; //X3_ORTOGRA
	'N'                                                      }) //X3_IDXFLD

//
// Campos Tabela D02
//
aAdd( aSX3, { ;
	'D02'                                                    ,; //X3_ARQUIVO
	'02'                                                     ,; //X3_ORDEM
	'D02_CODEXP'                                             ,; //X3_CAMPO
	'C'                                                      ,; //X3_TIPO
	6                                                        ,; //X3_TAMANHO
	0                                                        ,; //X3_DECIMAL
	'Cod. Expedic'                                           ,; //X3_TITULO
	'Cod. Expedic'                                           ,; //X3_TITSPA
	'Cod. Expedic'                                           ,; //X3_TITENG
	'Código Expedição'                                       ,; //X3_DESCRIC
	'Código Expedição'                                       ,; //X3_DESCSPA
	'Código Expedição'                                       ,; //X3_DESCENG
	'@!'                                                     ,; //X3_PICTURE
	''                                                       ,; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +    ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +    ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)     ,; //X3_USADO
	''                                                       ,; //X3_RELACAO
	''                                                       ,; //X3_F3
	0                                                        ,; //X3_NIVEL
	Chr(254) + Chr(192)                                      ,; //X3_RESERV
	''                                                       ,; //X3_CHECK
	''                                                       ,; //X3_TRIGGER
	''                                                       ,; //X3_PROPRI
	'S'                                                      ,; //X3_BROWSE
	'A'                                                      ,; //X3_VISUAL
	'R'                                                      ,; //X3_CONTEXT
	''                                                       ,; //X3_OBRIGAT
	''                                                       ,; //X3_VLDUSER
	''                                                       ,; //X3_CBOX
	''                                                       ,; //X3_CBOXSPA
	''                                                       ,; //X3_CBOXENG
	''                                                       ,; //X3_PICTVAR
	''                                                       ,; //X3_WHEN
	''                                                       ,; //X3_INIBRW
	''                                                       ,; //X3_GRPSXG
	''                                                       ,; //X3_FOLDER
	''                                                       ,; //X3_PYME
	'N'                                                      ,; //X3_ORTOGRA
	'N'                                                      }) //X3_IDXFLD

If SX3->(DbSeek('D02_CARGA'))
	aAdd( aSX3, { ;
		SX3->X3_ARQUIVO                                          ,; //X3_ARQUIVO
		'03'                                                     ,; //X3_ORDEM
		SX3->X3_CAMPO                                            ,; //X3_CAMPO
		SX3->X3_TIPO                                             ,; //X3_TIPO
		SX3->X3_TAMANHO                                          ,; //X3_TAMANHO
		SX3->X3_DECIMAL                                          ,; //X3_DECIMAL
		SX3->X3_TITULO                                           ,; //X3_TITULO
		SX3->X3_TITSPA                                           ,; //X3_TITSPA
		SX3->X3_TITENG                                           ,; //X3_TITENG
		SX3->X3_DESCRIC                                          ,; //X3_DESCRIC
		SX3->X3_DESCSPA                                          ,; //X3_DESCSPA
		SX3->X3_DESCENG                                          ,; //X3_DESCENG
		SX3->X3_PICTURE                                          ,; //X3_PICTURE
		SX3->X3_VALID                                            ,; //X3_VALID
		SX3->X3_USADO                                            ,; //X3_USADO
		SX3->X3_RELACAO                                          ,; //X3_RELACAO
		SX3->X3_F3                                               ,; //X3_F3
		SX3->X3_NIVEL                                            ,; //X3_NIVEL
		SX3->X3_RESERV                                           ,; //X3_RESERV
		SX3->X3_CHECK                                            ,; //X3_CHECK
		SX3->X3_TRIGGER                                          ,; //X3_TRIGGER
		SX3->X3_PROPRI                                           ,; //X3_PROPRI
		SX3->X3_BROWSE                                           ,; //X3_BROWSE
		SX3->X3_VISUAL                                           ,; //X3_VISUAL
		SX3->X3_CONTEXT                                          ,; //X3_CONTEXT
		SX3->X3_OBRIGAT                                          ,; //X3_OBRIGAT
		SX3->X3_VLDUSER                                          ,; //X3_VLDUSER
		SX3->X3_CBOX                                             ,; //X3_CBOX
		SX3->X3_CBOXSPA                                          ,; //X3_CBOXSPA
		SX3->X3_CBOXENG                                          ,; //X3_CBOXENG
		SX3->X3_PICTVAR                                          ,; //X3_PICTVAR
		SX3->X3_WHEN                                             ,; //X3_WHEN
		SX3->X3_INIBRW                                           ,; //X3_INIBRW
		SX3->X3_GRPSXG                                           ,; //X3_GRPSXG
		SX3->X3_FOLDER                                           ,; //X3_FOLDER
		SX3->X3_PYME                                             ,; //X3_PYME
		SX3->X3_ORTOGRA                                          ,; //X3_ORTOGRA
		SX3->X3_IDXFLD                                           }) //X3_IDXFLD
EndIf

If SX3->(DbSeek('D02_PEDIDO'))
	aAdd( aSX3, { ;
		SX3->X3_ARQUIVO                                          ,; //X3_ARQUIVO
		'04'                                                     ,; //X3_ORDEM
		SX3->X3_CAMPO                                            ,; //X3_CAMPO
		SX3->X3_TIPO                                             ,; //X3_TIPO
		SX3->X3_TAMANHO                                          ,; //X3_TAMANHO
		SX3->X3_DECIMAL                                          ,; //X3_DECIMAL
		SX3->X3_TITULO                                           ,; //X3_TITULO
		SX3->X3_TITSPA                                           ,; //X3_TITSPA
		SX3->X3_TITENG                                           ,; //X3_TITENG
		SX3->X3_DESCRIC                                          ,; //X3_DESCRIC
		SX3->X3_DESCSPA                                          ,; //X3_DESCSPA
		SX3->X3_DESCENG                                          ,; //X3_DESCENG
		SX3->X3_PICTURE                                          ,; //X3_PICTURE
		SX3->X3_VALID                                            ,; //X3_VALID
		SX3->X3_USADO                                            ,; //X3_USADO
		SX3->X3_RELACAO                                          ,; //X3_RELACAO
		SX3->X3_F3                                               ,; //X3_F3
		SX3->X3_NIVEL                                            ,; //X3_NIVEL
		SX3->X3_RESERV                                           ,; //X3_RESERV
		SX3->X3_CHECK                                            ,; //X3_CHECK
		SX3->X3_TRIGGER                                          ,; //X3_TRIGGER
		SX3->X3_PROPRI                                           ,; //X3_PROPRI
		SX3->X3_BROWSE                                           ,; //X3_BROWSE
		SX3->X3_VISUAL                                           ,; //X3_VISUAL
		SX3->X3_CONTEXT                                          ,; //X3_CONTEXT
		SX3->X3_OBRIGAT                                          ,; //X3_OBRIGAT
		SX3->X3_VLDUSER                                          ,; //X3_VLDUSER
		SX3->X3_CBOX                                             ,; //X3_CBOX
		SX3->X3_CBOXSPA                                          ,; //X3_CBOXSPA
		SX3->X3_CBOXENG                                          ,; //X3_CBOXENG
		SX3->X3_PICTVAR                                          ,; //X3_PICTVAR
		SX3->X3_WHEN                                             ,; //X3_WHEN
		SX3->X3_INIBRW                                           ,; //X3_INIBRW
		SX3->X3_GRPSXG                                           ,; //X3_GRPSXG
		SX3->X3_FOLDER                                           ,; //X3_FOLDER
		SX3->X3_PYME                                             ,; //X3_PYME
		SX3->X3_ORTOGRA                                          ,; //X3_ORTOGRA
		SX3->X3_IDXFLD                                           }) //X3_IDXFLD
EndIf

aAdd( aSX3, { ;
	'D02'                                                    ,; //X3_ARQUIVO
	'05'                                                     ,; //X3_ORDEM
	'D02_PRDORI'                                             ,; //X3_CAMPO
	'C'                                                      ,; //X3_TIPO
	15                                                       ,; //X3_TAMANHO
	0                                                        ,; //X3_DECIMAL
	'Prd. Origem'                                            ,; //X3_TITULO
	'Prd. Origem'                                            ,; //X3_TITSPA
	'Prd. Origem'                                            ,; //X3_TITENG
	'Produto Origem'                                         ,; //X3_DESCRIC
	'Produto Origem'                                         ,; //X3_DESCSPA
	'Produto Origem'                                         ,; //X3_DESCENG
	'@!'                                                     ,; //X3_PICTURE
	'ExistCPO("SB1")'                                        ,; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +    ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +    ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)     ,; //X3_USADO
	''                                                       ,; //X3_RELACAO
	'SB1'                                                    ,; //X3_F3
	0                                                        ,; //X3_NIVEL
	Chr(254) + Chr(192)                                      ,; //X3_RESERV
	''                                                       ,; //X3_CHECK
	''                                                       ,; //X3_TRIGGER
	''                                                       ,; //X3_PROPRI
	'S'                                                      ,; //X3_BROWSE
	'A'                                                      ,; //X3_VISUAL
	'R'                                                      ,; //X3_CONTEXT
	''                                                       ,; //X3_OBRIGAT
	''                                                       ,; //X3_VLDUSER
	''                                                       ,; //X3_CBOX
	''                                                       ,; //X3_CBOXSPA
	''                                                       ,; //X3_CBOXENG
	''                                                       ,; //X3_PICTVAR
	''                                                       ,; //X3_WHEN
	''                                                       ,; //X3_INIBRW
	'030'                                                    ,; //X3_GRPSXG
	''                                                       ,; //X3_FOLDER
	''                                                       ,; //X3_PYME
	'N'                                                      ,; //X3_ORTOGRA
	'N'                                                      }) //X3_IDXFLD

If SX3->(DbSeek('D02_CODPRO'))
	aAdd( aSX3, { ;
		SX3->X3_ARQUIVO                                          ,; //X3_ARQUIVO
		'06'                                                     ,; //X3_ORDEM
		SX3->X3_CAMPO                                            ,; //X3_CAMPO
		SX3->X3_TIPO                                             ,; //X3_TIPO
		SX3->X3_TAMANHO                                          ,; //X3_TAMANHO
		SX3->X3_DECIMAL                                          ,; //X3_DECIMAL
		SX3->X3_TITULO                                           ,; //X3_TITULO
		SX3->X3_TITSPA                                           ,; //X3_TITSPA
		SX3->X3_TITENG                                           ,; //X3_TITENG
		SX3->X3_DESCRIC                                          ,; //X3_DESCRIC
		SX3->X3_DESCSPA                                          ,; //X3_DESCSPA
		SX3->X3_DESCENG                                          ,; //X3_DESCENG
		SX3->X3_PICTURE                                          ,; //X3_PICTURE
		SX3->X3_VALID                                            ,; //X3_VALID
		SX3->X3_USADO                                            ,; //X3_USADO
		SX3->X3_RELACAO                                          ,; //X3_RELACAO
		SX3->X3_F3                                               ,; //X3_F3
		SX3->X3_NIVEL                                            ,; //X3_NIVEL
		SX3->X3_RESERV                                           ,; //X3_RESERV
		SX3->X3_CHECK                                            ,; //X3_CHECK
		SX3->X3_TRIGGER                                          ,; //X3_TRIGGER
		SX3->X3_PROPRI                                           ,; //X3_PROPRI
		SX3->X3_BROWSE                                           ,; //X3_BROWSE
		SX3->X3_VISUAL                                           ,; //X3_VISUAL
		SX3->X3_CONTEXT                                          ,; //X3_CONTEXT
		SX3->X3_OBRIGAT                                          ,; //X3_OBRIGAT
		SX3->X3_VLDUSER                                          ,; //X3_VLDUSER
		SX3->X3_CBOX                                             ,; //X3_CBOX
		SX3->X3_CBOXSPA                                          ,; //X3_CBOXSPA
		SX3->X3_CBOXENG                                          ,; //X3_CBOXENG
		SX3->X3_PICTVAR                                          ,; //X3_PICTVAR
		SX3->X3_WHEN                                             ,; //X3_WHEN
		SX3->X3_INIBRW                                           ,; //X3_INIBRW
		SX3->X3_GRPSXG                                           ,; //X3_GRPSXG
		SX3->X3_FOLDER                                           ,; //X3_FOLDER
		SX3->X3_PYME                                             ,; //X3_PYME
		SX3->X3_ORTOGRA                                          ,; //X3_ORTOGRA
		SX3->X3_IDXFLD                                           }) //X3_IDXFLD
EndIf

If SX3->(DbSeek('D02_DESPRO'))
	aAdd( aSX3, { ;
		SX3->X3_ARQUIVO                                          ,; //X3_ARQUIVO
		'07'                                                     ,; //X3_ORDEM
		SX3->X3_CAMPO                                            ,; //X3_CAMPO
		SX3->X3_TIPO                                             ,; //X3_TIPO
		SX3->X3_TAMANHO                                          ,; //X3_TAMANHO
		SX3->X3_DECIMAL                                          ,; //X3_DECIMAL
		SX3->X3_TITULO                                           ,; //X3_TITULO
		SX3->X3_TITSPA                                           ,; //X3_TITSPA
		SX3->X3_TITENG                                           ,; //X3_TITENG
		SX3->X3_DESCRIC                                          ,; //X3_DESCRIC
		SX3->X3_DESCSPA                                          ,; //X3_DESCSPA
		SX3->X3_DESCENG                                          ,; //X3_DESCENG
		SX3->X3_PICTURE                                          ,; //X3_PICTURE
		SX3->X3_VALID                                            ,; //X3_VALID
		SX3->X3_USADO                                            ,; //X3_USADO
		SX3->X3_RELACAO                                          ,; //X3_RELACAO
		SX3->X3_F3                                               ,; //X3_F3
		SX3->X3_NIVEL                                            ,; //X3_NIVEL
		SX3->X3_RESERV                                           ,; //X3_RESERV
		SX3->X3_CHECK                                            ,; //X3_CHECK
		SX3->X3_TRIGGER                                          ,; //X3_TRIGGER
		SX3->X3_PROPRI                                           ,; //X3_PROPRI
		SX3->X3_BROWSE                                           ,; //X3_BROWSE
		SX3->X3_VISUAL                                           ,; //X3_VISUAL
		SX3->X3_CONTEXT                                          ,; //X3_CONTEXT
		SX3->X3_OBRIGAT                                          ,; //X3_OBRIGAT
		SX3->X3_VLDUSER                                          ,; //X3_VLDUSER
		SX3->X3_CBOX                                             ,; //X3_CBOX
		SX3->X3_CBOXSPA                                          ,; //X3_CBOXSPA
		SX3->X3_CBOXENG                                          ,; //X3_CBOXENG
		SX3->X3_PICTVAR                                          ,; //X3_PICTVAR
		SX3->X3_WHEN                                             ,; //X3_WHEN
		SX3->X3_INIBRW                                           ,; //X3_INIBRW
		SX3->X3_GRPSXG                                           ,; //X3_GRPSXG
		SX3->X3_FOLDER                                           ,; //X3_FOLDER
		SX3->X3_PYME                                             ,; //X3_PYME
		SX3->X3_ORTOGRA                                          ,; //X3_ORTOGRA
		SX3->X3_IDXFLD                                           }) //X3_IDXFLD
EndIf

If SX3->(DbSeek('D02_LOTE'))
	aAdd( aSX3, { ;
		SX3->X3_ARQUIVO                                          ,; //X3_ARQUIVO
		'08'                                                     ,; //X3_ORDEM
		SX3->X3_CAMPO                                            ,; //X3_CAMPO
		SX3->X3_TIPO                                             ,; //X3_TIPO
		SX3->X3_TAMANHO                                          ,; //X3_TAMANHO
		SX3->X3_DECIMAL                                          ,; //X3_DECIMAL
		SX3->X3_TITULO                                           ,; //X3_TITULO
		SX3->X3_TITSPA                                           ,; //X3_TITSPA
		SX3->X3_TITENG                                           ,; //X3_TITENG
		SX3->X3_DESCRIC                                          ,; //X3_DESCRIC
		SX3->X3_DESCSPA                                          ,; //X3_DESCSPA
		SX3->X3_DESCENG                                          ,; //X3_DESCENG
		SX3->X3_PICTURE                                          ,; //X3_PICTURE
		SX3->X3_VALID                                            ,; //X3_VALID
		SX3->X3_USADO                                            ,; //X3_USADO
		SX3->X3_RELACAO                                          ,; //X3_RELACAO
		SX3->X3_F3                                               ,; //X3_F3
		SX3->X3_NIVEL                                            ,; //X3_NIVEL
		SX3->X3_RESERV                                           ,; //X3_RESERV
		SX3->X3_CHECK                                            ,; //X3_CHECK
		SX3->X3_TRIGGER                                          ,; //X3_TRIGGER
		SX3->X3_PROPRI                                           ,; //X3_PROPRI
		SX3->X3_BROWSE                                           ,; //X3_BROWSE
		SX3->X3_VISUAL                                           ,; //X3_VISUAL
		SX3->X3_CONTEXT                                          ,; //X3_CONTEXT
		SX3->X3_OBRIGAT                                          ,; //X3_OBRIGAT
		SX3->X3_VLDUSER                                          ,; //X3_VLDUSER
		SX3->X3_CBOX                                             ,; //X3_CBOX
		SX3->X3_CBOXSPA                                          ,; //X3_CBOXSPA
		SX3->X3_CBOXENG                                          ,; //X3_CBOXENG
		SX3->X3_PICTVAR                                          ,; //X3_PICTVAR
		SX3->X3_WHEN                                             ,; //X3_WHEN
		SX3->X3_INIBRW                                           ,; //X3_INIBRW
		SX3->X3_GRPSXG                                           ,; //X3_GRPSXG
		SX3->X3_FOLDER                                           ,; //X3_FOLDER
		SX3->X3_PYME                                             ,; //X3_PYME
		SX3->X3_ORTOGRA                                          ,; //X3_ORTOGRA
		SX3->X3_IDXFLD                                           }) //X3_IDXFLD
EndIf

If SX3->(DbSeek('D02_SUBLOT'))
	aAdd( aSX3, { ;
		SX3->X3_ARQUIVO                                          ,; //X3_ARQUIVO
		'09'                                                     ,; //X3_ORDEM
		SX3->X3_CAMPO                                            ,; //X3_CAMPO
		SX3->X3_TIPO                                             ,; //X3_TIPO
		SX3->X3_TAMANHO                                          ,; //X3_TAMANHO
		SX3->X3_DECIMAL                                          ,; //X3_DECIMAL
		SX3->X3_TITULO                                           ,; //X3_TITULO
		SX3->X3_TITSPA                                           ,; //X3_TITSPA
		SX3->X3_TITENG                                           ,; //X3_TITENG
		SX3->X3_DESCRIC                                          ,; //X3_DESCRIC
		SX3->X3_DESCSPA                                          ,; //X3_DESCSPA
		SX3->X3_DESCENG                                          ,; //X3_DESCENG
		SX3->X3_PICTURE                                          ,; //X3_PICTURE
		SX3->X3_VALID                                            ,; //X3_VALID
		SX3->X3_USADO                                            ,; //X3_USADO
		SX3->X3_RELACAO                                          ,; //X3_RELACAO
		SX3->X3_F3                                               ,; //X3_F3
		SX3->X3_NIVEL                                            ,; //X3_NIVEL
		SX3->X3_RESERV                                           ,; //X3_RESERV
		SX3->X3_CHECK                                            ,; //X3_CHECK
		SX3->X3_TRIGGER                                          ,; //X3_TRIGGER
		SX3->X3_PROPRI                                           ,; //X3_PROPRI
		SX3->X3_BROWSE                                           ,; //X3_BROWSE
		SX3->X3_VISUAL                                           ,; //X3_VISUAL
		SX3->X3_CONTEXT                                          ,; //X3_CONTEXT
		SX3->X3_OBRIGAT                                          ,; //X3_OBRIGAT
		SX3->X3_VLDUSER                                          ,; //X3_VLDUSER
		SX3->X3_CBOX                                             ,; //X3_CBOX
		SX3->X3_CBOXSPA                                          ,; //X3_CBOXSPA
		SX3->X3_CBOXENG                                          ,; //X3_CBOXENG
		SX3->X3_PICTVAR                                          ,; //X3_PICTVAR
		SX3->X3_WHEN                                             ,; //X3_WHEN
		SX3->X3_INIBRW                                           ,; //X3_INIBRW
		SX3->X3_GRPSXG                                           ,; //X3_GRPSXG
		SX3->X3_FOLDER                                           ,; //X3_FOLDER
		SX3->X3_PYME                                             ,; //X3_PYME
		SX3->X3_ORTOGRA                                          ,; //X3_ORTOGRA
		SX3->X3_IDXFLD                                           }) //X3_IDXFLD
EndIf

If SX3->(DbSeek('D02_STATUS'))
	aAdd( aSX3, { ;
		SX3->X3_ARQUIVO                                          ,; //X3_ARQUIVO
		'10'                                                     ,; //X3_ORDEM
		SX3->X3_CAMPO                                            ,; //X3_CAMPO
		SX3->X3_TIPO                                             ,; //X3_TIPO
		SX3->X3_TAMANHO                                          ,; //X3_TAMANHO
		SX3->X3_DECIMAL                                          ,; //X3_DECIMAL
		SX3->X3_TITULO                                           ,; //X3_TITULO
		SX3->X3_TITSPA                                           ,; //X3_TITSPA
		SX3->X3_TITENG                                           ,; //X3_TITENG
		SX3->X3_DESCRIC                                          ,; //X3_DESCRIC
		SX3->X3_DESCSPA                                          ,; //X3_DESCSPA
		SX3->X3_DESCENG                                          ,; //X3_DESCENG
		SX3->X3_PICTURE                                          ,; //X3_PICTURE
		SX3->X3_VALID                                            ,; //X3_VALID
		SX3->X3_USADO                                            ,; //X3_USADO
		SX3->X3_RELACAO                                          ,; //X3_RELACAO
		SX3->X3_F3                                               ,; //X3_F3
		SX3->X3_NIVEL                                            ,; //X3_NIVEL
		SX3->X3_RESERV                                           ,; //X3_RESERV
		SX3->X3_CHECK                                            ,; //X3_CHECK
		SX3->X3_TRIGGER                                          ,; //X3_TRIGGER
		SX3->X3_PROPRI                                           ,; //X3_PROPRI
		SX3->X3_BROWSE                                           ,; //X3_BROWSE
		SX3->X3_VISUAL                                           ,; //X3_VISUAL
		SX3->X3_CONTEXT                                          ,; //X3_CONTEXT
		SX3->X3_OBRIGAT                                          ,; //X3_OBRIGAT
		SX3->X3_VLDUSER                                          ,; //X3_VLDUSER
		SX3->X3_CBOX                                             ,; //X3_CBOX
		SX3->X3_CBOXSPA                                          ,; //X3_CBOXSPA
		SX3->X3_CBOXENG                                          ,; //X3_CBOXENG
		SX3->X3_PICTVAR                                          ,; //X3_PICTVAR
		SX3->X3_WHEN                                             ,; //X3_WHEN
		SX3->X3_INIBRW                                           ,; //X3_INIBRW
		SX3->X3_GRPSXG                                           ,; //X3_GRPSXG
		SX3->X3_FOLDER                                           ,; //X3_FOLDER
		SX3->X3_PYME                                             ,; //X3_PYME
		SX3->X3_ORTOGRA                                          ,; //X3_ORTOGRA
		SX3->X3_IDXFLD                                           }) //X3_IDXFLD
EndIf

If SX3->(DbSeek('D02_IDDCF'))
	aAdd( aSX3, { ;
		SX3->X3_ARQUIVO                                          ,; //X3_ARQUIVO
		'11'                                                     ,; //X3_ORDEM
		SX3->X3_CAMPO                                            ,; //X3_CAMPO
		SX3->X3_TIPO                                             ,; //X3_TIPO
		SX3->X3_TAMANHO                                          ,; //X3_TAMANHO
		SX3->X3_DECIMAL                                          ,; //X3_DECIMAL
		SX3->X3_TITULO                                           ,; //X3_TITULO
		SX3->X3_TITSPA                                           ,; //X3_TITSPA
		SX3->X3_TITENG                                           ,; //X3_TITENG
		SX3->X3_DESCRIC                                          ,; //X3_DESCRIC
		SX3->X3_DESCSPA                                          ,; //X3_DESCSPA
		SX3->X3_DESCENG                                          ,; //X3_DESCENG
		SX3->X3_PICTURE                                          ,; //X3_PICTURE
		SX3->X3_VALID                                            ,; //X3_VALID
		SX3->X3_USADO                                            ,; //X3_USADO
		SX3->X3_RELACAO                                          ,; //X3_RELACAO
		SX3->X3_F3                                               ,; //X3_F3
		SX3->X3_NIVEL                                            ,; //X3_NIVEL
		SX3->X3_RESERV                                           ,; //X3_RESERV
		SX3->X3_CHECK                                            ,; //X3_CHECK
		SX3->X3_TRIGGER                                          ,; //X3_TRIGGER
		SX3->X3_PROPRI                                           ,; //X3_PROPRI
		SX3->X3_BROWSE                                           ,; //X3_BROWSE
		SX3->X3_VISUAL                                           ,; //X3_VISUAL
		SX3->X3_CONTEXT                                          ,; //X3_CONTEXT
		SX3->X3_OBRIGAT                                          ,; //X3_OBRIGAT
		SX3->X3_VLDUSER                                          ,; //X3_VLDUSER
		SX3->X3_CBOX                                             ,; //X3_CBOX
		SX3->X3_CBOXSPA                                          ,; //X3_CBOXSPA
		SX3->X3_CBOXENG                                          ,; //X3_CBOXENG
		SX3->X3_PICTVAR                                          ,; //X3_PICTVAR
		SX3->X3_WHEN                                             ,; //X3_WHEN
		SX3->X3_INIBRW                                           ,; //X3_INIBRW
		SX3->X3_GRPSXG                                           ,; //X3_GRPSXG
		SX3->X3_FOLDER                                           ,; //X3_FOLDER
		SX3->X3_PYME                                             ,; //X3_PYME
		SX3->X3_ORTOGRA                                          ,; //X3_ORTOGRA
		SX3->X3_IDXFLD                                           }) //X3_IDXFLD
EndIf

aAdd( aSX3, { ;
	'D02'                                                    ,; //X3_ARQUIVO
	'12'                                                     ,; //X3_ORDEM
	'D02_QTORIG'                                             ,; //X3_CAMPO
	'N'                                                      ,; //X3_TIPO
	12                                                       ,; //X3_TAMANHO
	2                                                        ,; //X3_DECIMAL
	'Qtd.Orig.'                                              ,; //X3_TITULO
	'Orig. Cant'                                             ,; //X3_TITSPA
	'Origin Qty'                                             ,; //X3_TITENG
	'Quantidade Origem'                                      ,; //X3_DESCRIC
	'Origen Cantidad'                                        ,; //X3_DESCSPA
	'Origin Quantity'                                        ,; //X3_DESCENG
	'@E 999,999,999.99'                                      ,; //X3_PICTURE
	''                                                       ,; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +    ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +    ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)     ,; //X3_USADO
	''                                                       ,; //X3_RELACAO
	''                                                       ,; //X3_F3
	1                                                        ,; //X3_NIVEL
	Chr(132) + Chr(128)                                      ,; //X3_RESERV
	''                                                       ,; //X3_CHECK
	''                                                       ,; //X3_TRIGGER
	''                                                       ,; //X3_PROPRI
	'S'                                                      ,; //X3_BROWSE
	'A'                                                      ,; //X3_VISUAL
	'R'                                                      ,; //X3_CONTEXT
	''                                                       ,; //X3_OBRIGAT
	''                                                       ,; //X3_VLDUSER
	''                                                       ,; //X3_CBOX
	''                                                       ,; //X3_CBOXSPA
	''                                                       ,; //X3_CBOXENG
	''                                                       ,; //X3_PICTVAR
	''                                                       ,; //X3_WHEN
	''                                                       ,; //X3_INIBRW
	''                                                       ,; //X3_GRPSXG
	''                                                       ,; //X3_FOLDER
	'S'                                                      ,; //X3_PYME
	'N'                                                      ,; //X3_ORTOGRA
	'N'                                                      }) //X3_IDXFLD

If SX3->(DbSeek('D02_QTSEPA'))
	aAdd( aSX3, { ;
		SX3->X3_ARQUIVO                                          ,; //X3_ARQUIVO
		'13'                                                     ,; //X3_ORDEM
		SX3->X3_CAMPO                                            ,; //X3_CAMPO
		SX3->X3_TIPO                                             ,; //X3_TIPO
		SX3->X3_TAMANHO                                          ,; //X3_TAMANHO
		SX3->X3_DECIMAL                                          ,; //X3_DECIMAL
		SX3->X3_TITULO                                           ,; //X3_TITULO
		SX3->X3_TITSPA                                           ,; //X3_TITSPA
		SX3->X3_TITENG                                           ,; //X3_TITENG
		SX3->X3_DESCRIC                                          ,; //X3_DESCRIC
		SX3->X3_DESCSPA                                          ,; //X3_DESCSPA
		SX3->X3_DESCENG                                          ,; //X3_DESCENG
		SX3->X3_PICTURE                                          ,; //X3_PICTURE
		SX3->X3_VALID                                            ,; //X3_VALID
		SX3->X3_USADO                                            ,; //X3_USADO
		SX3->X3_RELACAO                                          ,; //X3_RELACAO
		SX3->X3_F3                                               ,; //X3_F3
		SX3->X3_NIVEL                                            ,; //X3_NIVEL
		SX3->X3_RESERV                                           ,; //X3_RESERV
		SX3->X3_CHECK                                            ,; //X3_CHECK
		SX3->X3_TRIGGER                                          ,; //X3_TRIGGER
		SX3->X3_PROPRI                                           ,; //X3_PROPRI
		SX3->X3_BROWSE                                           ,; //X3_BROWSE
		SX3->X3_VISUAL                                           ,; //X3_VISUAL
		SX3->X3_CONTEXT                                          ,; //X3_CONTEXT
		SX3->X3_OBRIGAT                                          ,; //X3_OBRIGAT
		SX3->X3_VLDUSER                                          ,; //X3_VLDUSER
		SX3->X3_CBOX                                             ,; //X3_CBOX
		SX3->X3_CBOXSPA                                          ,; //X3_CBOXSPA
		SX3->X3_CBOXENG                                          ,; //X3_CBOXENG
		SX3->X3_PICTVAR                                          ,; //X3_PICTVAR
		SX3->X3_WHEN                                             ,; //X3_WHEN
		SX3->X3_INIBRW                                           ,; //X3_INIBRW
		SX3->X3_GRPSXG                                           ,; //X3_GRPSXG
		SX3->X3_FOLDER                                           ,; //X3_FOLDER
		SX3->X3_PYME                                             ,; //X3_PYME
		SX3->X3_ORTOGRA                                          ,; //X3_ORTOGRA
		SX3->X3_IDXFLD                                           }) //X3_IDXFLD
EndIf

If SX3->(DbSeek('D02_QTCONF'))
	aAdd( aSX3, { ;
		SX3->X3_ARQUIVO                                          ,; //X3_ARQUIVO
		'14'                                                     ,; //X3_ORDEM
		SX3->X3_CAMPO                                            ,; //X3_CAMPO
		SX3->X3_TIPO                                             ,; //X3_TIPO
		SX3->X3_TAMANHO                                          ,; //X3_TAMANHO
		SX3->X3_DECIMAL                                          ,; //X3_DECIMAL
		SX3->X3_TITULO                                           ,; //X3_TITULO
		SX3->X3_TITSPA                                           ,; //X3_TITSPA
		SX3->X3_TITENG                                           ,; //X3_TITENG
		SX3->X3_DESCRIC                                          ,; //X3_DESCRIC
		SX3->X3_DESCSPA                                          ,; //X3_DESCSPA
		SX3->X3_DESCENG                                          ,; //X3_DESCENG
		SX3->X3_PICTURE                                          ,; //X3_PICTURE
		SX3->X3_VALID                                            ,; //X3_VALID
		SX3->X3_USADO                                            ,; //X3_USADO
		SX3->X3_RELACAO                                          ,; //X3_RELACAO
		SX3->X3_F3                                               ,; //X3_F3
		SX3->X3_NIVEL                                            ,; //X3_NIVEL
		SX3->X3_RESERV                                           ,; //X3_RESERV
		SX3->X3_CHECK                                            ,; //X3_CHECK
		SX3->X3_TRIGGER                                          ,; //X3_TRIGGER
		SX3->X3_PROPRI                                           ,; //X3_PROPRI
		SX3->X3_BROWSE                                           ,; //X3_BROWSE
		SX3->X3_VISUAL                                           ,; //X3_VISUAL
		SX3->X3_CONTEXT                                          ,; //X3_CONTEXT
		SX3->X3_OBRIGAT                                          ,; //X3_OBRIGAT
		SX3->X3_VLDUSER                                          ,; //X3_VLDUSER
		SX3->X3_CBOX                                             ,; //X3_CBOX
		SX3->X3_CBOXSPA                                          ,; //X3_CBOXSPA
		SX3->X3_CBOXENG                                          ,; //X3_CBOXENG
		SX3->X3_PICTVAR                                          ,; //X3_PICTVAR
		SX3->X3_WHEN                                             ,; //X3_WHEN
		SX3->X3_INIBRW                                           ,; //X3_INIBRW
		SX3->X3_GRPSXG                                           ,; //X3_GRPSXG
		SX3->X3_FOLDER                                           ,; //X3_FOLDER
		SX3->X3_PYME                                             ,; //X3_PYME
		SX3->X3_ORTOGRA                                          ,; //X3_ORTOGRA
		SX3->X3_IDXFLD                                           }) //X3_IDXFLD
EndIf

//
// Campos Tabela D03
//
aAdd( aSX3, { ;
	'D03'                                                    ,; //X3_ARQUIVO
	'02'                                                     ,; //X3_ORDEM
	'D03_CODEXP'                                             ,; //X3_CAMPO
	'C'                                                      ,; //X3_TIPO
	6                                                        ,; //X3_TAMANHO
	0                                                        ,; //X3_DECIMAL
	'Cod. Expedic'                                           ,; //X3_TITULO
	'Cod. Expedic'                                           ,; //X3_TITSPA
	'Cod. Expedic'                                           ,; //X3_TITENG
	'Código Expedição'                                       ,; //X3_DESCRIC
	'Código Expedição'                                       ,; //X3_DESCSPA
	'Código Expedição'                                       ,; //X3_DESCENG
	'@!'                                                     ,; //X3_PICTURE
	''                                                       ,; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +    ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +    ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)     ,; //X3_USADO
	''                                                       ,; //X3_RELACAO
	''                                                       ,; //X3_F3
	0                                                        ,; //X3_NIVEL
	Chr(254) + Chr(192)                                      ,; //X3_RESERV
	''                                                       ,; //X3_CHECK
	''                                                       ,; //X3_TRIGGER
	''                                                       ,; //X3_PROPRI
	'S'                                                      ,; //X3_BROWSE
	'A'                                                      ,; //X3_VISUAL
	'R'                                                      ,; //X3_CONTEXT
	''                                                       ,; //X3_OBRIGAT
	''                                                       ,; //X3_VLDUSER
	''                                                       ,; //X3_CBOX
	''                                                       ,; //X3_CBOXSPA
	''                                                       ,; //X3_CBOXENG
	''                                                       ,; //X3_PICTVAR
	''                                                       ,; //X3_WHEN
	''                                                       ,; //X3_INIBRW
	''                                                       ,; //X3_GRPSXG
	''                                                       ,; //X3_FOLDER
	''                                                       ,; //X3_PYME
	'N'                                                      ,; //X3_ORTOGRA
	'N'                                                      }) //X3_IDXFLD

If SX3->(DbSeek('D03_CARGA'))
	aAdd( aSX3, { ;
		SX3->X3_ARQUIVO                                          ,; //X3_ARQUIVO
		'03'                                                     ,; //X3_ORDEM
		SX3->X3_CAMPO                                            ,; //X3_CAMPO
		SX3->X3_TIPO                                             ,; //X3_TIPO
		SX3->X3_TAMANHO                                          ,; //X3_TAMANHO
		SX3->X3_DECIMAL                                          ,; //X3_DECIMAL
		SX3->X3_TITULO                                           ,; //X3_TITULO
		SX3->X3_TITSPA                                           ,; //X3_TITSPA
		SX3->X3_TITENG                                           ,; //X3_TITENG
		SX3->X3_DESCRIC                                          ,; //X3_DESCRIC
		SX3->X3_DESCSPA                                          ,; //X3_DESCSPA
		SX3->X3_DESCENG                                          ,; //X3_DESCENG
		SX3->X3_PICTURE                                          ,; //X3_PICTURE
		SX3->X3_VALID                                            ,; //X3_VALID
		SX3->X3_USADO                                            ,; //X3_USADO
		SX3->X3_RELACAO                                          ,; //X3_RELACAO
		SX3->X3_F3                                               ,; //X3_F3
		SX3->X3_NIVEL                                            ,; //X3_NIVEL
		SX3->X3_RESERV                                           ,; //X3_RESERV
		SX3->X3_CHECK                                            ,; //X3_CHECK
		SX3->X3_TRIGGER                                          ,; //X3_TRIGGER
		SX3->X3_PROPRI                                           ,; //X3_PROPRI
		SX3->X3_BROWSE                                           ,; //X3_BROWSE
		SX3->X3_VISUAL                                           ,; //X3_VISUAL
		SX3->X3_CONTEXT                                          ,; //X3_CONTEXT
		SX3->X3_OBRIGAT                                          ,; //X3_OBRIGAT
		SX3->X3_VLDUSER                                          ,; //X3_VLDUSER
		SX3->X3_CBOX                                             ,; //X3_CBOX
		SX3->X3_CBOXSPA                                          ,; //X3_CBOXSPA
		SX3->X3_CBOXENG                                          ,; //X3_CBOXENG
		SX3->X3_PICTVAR                                          ,; //X3_PICTVAR
		SX3->X3_WHEN                                             ,; //X3_WHEN
		SX3->X3_INIBRW                                           ,; //X3_INIBRW
		SX3->X3_GRPSXG                                           ,; //X3_GRPSXG
		SX3->X3_FOLDER                                           ,; //X3_FOLDER
		SX3->X3_PYME                                             ,; //X3_PYME
		SX3->X3_ORTOGRA                                          ,; //X3_ORTOGRA
		SX3->X3_IDXFLD                                           }) //X3_IDXFLD
EndIf

If SX3->(DbSeek('D03_PEDIDO'))
	aAdd( aSX3, { ;
		SX3->X3_ARQUIVO                                          ,; //X3_ARQUIVO
		'04'                                                     ,; //X3_ORDEM
		SX3->X3_CAMPO                                            ,; //X3_CAMPO
		SX3->X3_TIPO                                             ,; //X3_TIPO
		SX3->X3_TAMANHO                                          ,; //X3_TAMANHO
		SX3->X3_DECIMAL                                          ,; //X3_DECIMAL
		SX3->X3_TITULO                                           ,; //X3_TITULO
		SX3->X3_TITSPA                                           ,; //X3_TITSPA
		SX3->X3_TITENG                                           ,; //X3_TITENG
		SX3->X3_DESCRIC                                          ,; //X3_DESCRIC
		SX3->X3_DESCSPA                                          ,; //X3_DESCSPA
		SX3->X3_DESCENG                                          ,; //X3_DESCENG
		SX3->X3_PICTURE                                          ,; //X3_PICTURE
		SX3->X3_VALID                                            ,; //X3_VALID
		SX3->X3_USADO                                            ,; //X3_USADO
		SX3->X3_RELACAO                                          ,; //X3_RELACAO
		SX3->X3_F3                                               ,; //X3_F3
		SX3->X3_NIVEL                                            ,; //X3_NIVEL
		SX3->X3_RESERV                                           ,; //X3_RESERV
		SX3->X3_CHECK                                            ,; //X3_CHECK
		SX3->X3_TRIGGER                                          ,; //X3_TRIGGER
		SX3->X3_PROPRI                                           ,; //X3_PROPRI
		SX3->X3_BROWSE                                           ,; //X3_BROWSE
		SX3->X3_VISUAL                                           ,; //X3_VISUAL
		SX3->X3_CONTEXT                                          ,; //X3_CONTEXT
		SX3->X3_OBRIGAT                                          ,; //X3_OBRIGAT
		SX3->X3_VLDUSER                                          ,; //X3_VLDUSER
		SX3->X3_CBOX                                             ,; //X3_CBOX
		SX3->X3_CBOXSPA                                          ,; //X3_CBOXSPA
		SX3->X3_CBOXENG                                          ,; //X3_CBOXENG
		SX3->X3_PICTVAR                                          ,; //X3_PICTVAR
		SX3->X3_WHEN                                             ,; //X3_WHEN
		SX3->X3_INIBRW                                           ,; //X3_INIBRW
		SX3->X3_GRPSXG                                           ,; //X3_GRPSXG
		SX3->X3_FOLDER                                           ,; //X3_FOLDER
		SX3->X3_PYME                                             ,; //X3_PYME
		SX3->X3_ORTOGRA                                          ,; //X3_ORTOGRA
		SX3->X3_IDXFLD                                           }) //X3_IDXFLD
EndIf

If SX3->(DbSeek('D03_CODOPE'))
	aAdd( aSX3, { ;
		SX3->X3_ARQUIVO                                          ,; //X3_ARQUIVO
		'05'                                                     ,; //X3_ORDEM
		SX3->X3_CAMPO                                            ,; //X3_CAMPO
		SX3->X3_TIPO                                             ,; //X3_TIPO
		SX3->X3_TAMANHO                                          ,; //X3_TAMANHO
		SX3->X3_DECIMAL                                          ,; //X3_DECIMAL
		SX3->X3_TITULO                                           ,; //X3_TITULO
		SX3->X3_TITSPA                                           ,; //X3_TITSPA
		SX3->X3_TITENG                                           ,; //X3_TITENG
		SX3->X3_DESCRIC                                          ,; //X3_DESCRIC
		SX3->X3_DESCSPA                                          ,; //X3_DESCSPA
		SX3->X3_DESCENG                                          ,; //X3_DESCENG
		SX3->X3_PICTURE                                          ,; //X3_PICTURE
		SX3->X3_VALID                                            ,; //X3_VALID
		SX3->X3_USADO                                            ,; //X3_USADO
		SX3->X3_RELACAO                                          ,; //X3_RELACAO
		SX3->X3_F3                                               ,; //X3_F3
		SX3->X3_NIVEL                                            ,; //X3_NIVEL
		SX3->X3_RESERV                                           ,; //X3_RESERV
		SX3->X3_CHECK                                            ,; //X3_CHECK
		SX3->X3_TRIGGER                                          ,; //X3_TRIGGER
		SX3->X3_PROPRI                                           ,; //X3_PROPRI
		SX3->X3_BROWSE                                           ,; //X3_BROWSE
		SX3->X3_VISUAL                                           ,; //X3_VISUAL
		SX3->X3_CONTEXT                                          ,; //X3_CONTEXT
		SX3->X3_OBRIGAT                                          ,; //X3_OBRIGAT
		SX3->X3_VLDUSER                                          ,; //X3_VLDUSER
		SX3->X3_CBOX                                             ,; //X3_CBOX
		SX3->X3_CBOXSPA                                          ,; //X3_CBOXSPA
		SX3->X3_CBOXENG                                          ,; //X3_CBOXENG
		SX3->X3_PICTVAR                                          ,; //X3_PICTVAR
		SX3->X3_WHEN                                             ,; //X3_WHEN
		SX3->X3_INIBRW                                           ,; //X3_INIBRW
		SX3->X3_GRPSXG                                           ,; //X3_GRPSXG
		SX3->X3_FOLDER                                           ,; //X3_FOLDER
		SX3->X3_PYME                                             ,; //X3_PYME
		SX3->X3_ORTOGRA                                          ,; //X3_ORTOGRA
		SX3->X3_IDXFLD                                           }) //X3_IDXFLD
EndIf

aAdd( aSX3, { ;
	'D03'                                                    ,; //X3_ARQUIVO
	'06'                                                     ,; //X3_ORDEM
	'D03_DTINI'                                              ,; //X3_CAMPO
	'D'                                                      ,; //X3_TIPO
	8                                                        ,; //X3_TAMANHO
	0                                                        ,; //X3_DECIMAL
	'Dt.Inicio'                                              ,; //X3_TITULO
	'Dt.Inicio'                                              ,; //X3_TITSPA
	'Dt.Inicio'                                              ,; //X3_TITENG
	'Data Inicio Conf.'                                      ,; //X3_DESCRIC
	'Data Inicio Conf.'                                      ,; //X3_DESCSPA
	'Data Inicio Conf.'                                      ,; //X3_DESCENG
	''                                                       ,; //X3_PICTURE
	''                                                       ,; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +    ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +    ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)     ,; //X3_USADO
	''                                                       ,; //X3_RELACAO
	''                                                       ,; //X3_F3
	1                                                        ,; //X3_NIVEL
	Chr(150) + Chr(128)                                      ,; //X3_RESERV
	''                                                       ,; //X3_CHECK
	''                                                       ,; //X3_TRIGGER
	''                                                       ,; //X3_PROPRI
	'S'                                                      ,; //X3_BROWSE
	'V'                                                      ,; //X3_VISUAL
	'R'                                                      ,; //X3_CONTEXT
	''                                                       ,; //X3_OBRIGAT
	''                                                       ,; //X3_VLDUSER
	''                                                       ,; //X3_CBOX
	''                                                       ,; //X3_CBOXSPA
	''                                                       ,; //X3_CBOXENG
	''                                                       ,; //X3_PICTVAR
	''                                                       ,; //X3_WHEN
	''                                                       ,; //X3_INIBRW
	''                                                       ,; //X3_GRPSXG
	''                                                       ,; //X3_FOLDER
	'S'                                                      ,; //X3_PYME
	''                                                       ,; //X3_ORTOGRA
	'N'                                                      }) //X3_IDXFLD

aAdd( aSX3, { ;
	'D03'                                                    ,; //X3_ARQUIVO
	'07'                                                     ,; //X3_ORDEM
	'D03_HRINI'                                              ,; //X3_CAMPO
	'C'                                                      ,; //X3_TIPO
	8                                                        ,; //X3_TAMANHO
	0                                                        ,; //X3_DECIMAL
	'Hora Inicio'                                            ,; //X3_TITULO
	'Hora Inicio'                                            ,; //X3_TITSPA
	'Hora Inicio'                                            ,; //X3_TITENG
	'Hora Inicio Conf.'                                      ,; //X3_DESCRIC
	'Hora Inicio Conf.'                                      ,; //X3_DESCSPA
	'Hora Inicio Conf.'                                      ,; //X3_DESCENG
	'99:99:99'                                               ,; //X3_PICTURE
	''                                                       ,; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +    ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +    ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)     ,; //X3_USADO
	''                                                       ,; //X3_RELACAO
	''                                                       ,; //X3_F3
	1                                                        ,; //X3_NIVEL
	Chr(150) + Chr(128)                                      ,; //X3_RESERV
	''                                                       ,; //X3_CHECK
	''                                                       ,; //X3_TRIGGER
	''                                                       ,; //X3_PROPRI
	'S'                                                      ,; //X3_BROWSE
	'V'                                                      ,; //X3_VISUAL
	'R'                                                      ,; //X3_CONTEXT
	''                                                       ,; //X3_OBRIGAT
	''                                                       ,; //X3_VLDUSER
	''                                                       ,; //X3_CBOX
	''                                                       ,; //X3_CBOXSPA
	''                                                       ,; //X3_CBOXENG
	''                                                       ,; //X3_PICTVAR
	''                                                       ,; //X3_WHEN
	''                                                       ,; //X3_INIBRW
	''                                                       ,; //X3_GRPSXG
	''                                                       ,; //X3_FOLDER
	'S'                                                      ,; //X3_PYME
	' '                                                      ,; //X3_ORTOGRA
	'N'                                                      }) //X3_IDXFLD

aAdd( aSX3, { ;
	'D03'                                                    ,; //X3_ARQUIVO
	'08'                                                     ,; //X3_ORDEM
	'D03_DTFIM'                                              ,; //X3_CAMPO
	'D'                                                      ,; //X3_TIPO
	8                                                        ,; //X3_TAMANHO
	0                                                        ,; //X3_DECIMAL
	'Dt.Fim'                                                 ,; //X3_TITULO
	'Dt.Fim'                                                 ,; //X3_TITSPA
	'Dt.Fim'                                                 ,; //X3_TITENG
	'Data Fim Conf.'                                         ,; //X3_DESCRIC
	'Data Fim Conf.'                                         ,; //X3_DESCSPA
	'Data Fim Conf.'                                         ,; //X3_DESCENG
	''                                                       ,; //X3_PICTURE
	''                                                       ,; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +    ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +    ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)     ,; //X3_USADO
	''                                                       ,; //X3_RELACAO
	''                                                       ,; //X3_F3
	1                                                        ,; //X3_NIVEL
	Chr(150) + Chr(128)                                      ,; //X3_RESERV
	''                                                       ,; //X3_CHECK
	''                                                       ,; //X3_TRIGGER
	''                                                       ,; //X3_PROPRI
	'S'                                                      ,; //X3_BROWSE
	'V'                                                      ,; //X3_VISUAL
	'R'                                                      ,; //X3_CONTEXT
	''                                                       ,; //X3_OBRIGAT
	''                                                       ,; //X3_VLDUSER
	''                                                       ,; //X3_CBOX
	''                                                       ,; //X3_CBOXSPA
	''                                                       ,; //X3_CBOXENG
	''                                                       ,; //X3_PICTVAR
	''                                                       ,; //X3_WHEN
	''                                                       ,; //X3_INIBRW
	''                                                       ,; //X3_GRPSXG
	''                                                       ,; //X3_FOLDER
	'S'                                                      ,; //X3_PYME
	''                                                       ,; //X3_ORTOGRA
	'N'                                                      }) //X3_IDXFLD

aAdd( aSX3, { ;
	'D03'                                                    ,; //X3_ARQUIVO
	'09'                                                     ,; //X3_ORDEM
	'D03_HRFIM'                                              ,; //X3_CAMPO
	'C'                                                      ,; //X3_TIPO
	8                                                        ,; //X3_TAMANHO
	0                                                        ,; //X3_DECIMAL
	'Hora Fim'                                               ,; //X3_TITULO
	'Hora Fim'                                               ,; //X3_TITSPA
	'Hora Fim'                                               ,; //X3_TITENG
	'Hora Fim Conf.'                                         ,; //X3_DESCRIC
	'Hora Fim Conf.'                                         ,; //X3_DESCSPA
	'Hora Fim Conf.'                                         ,; //X3_DESCENG
	'99:99:99'                                               ,; //X3_PICTURE
	''                                                       ,; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +    ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +    ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)     ,; //X3_USADO
	''                                                       ,; //X3_RELACAO
	''                                                       ,; //X3_F3
	1                                                        ,; //X3_NIVEL
	Chr(150) + Chr(128)                                      ,; //X3_RESERV
	''                                                       ,; //X3_CHECK
	''                                                       ,; //X3_TRIGGER
	''                                                       ,; //X3_PROPRI
	'S'                                                      ,; //X3_BROWSE
	'V'                                                      ,; //X3_VISUAL
	'R'                                                      ,; //X3_CONTEXT
	''                                                       ,; //X3_OBRIGAT
	''                                                       ,; //X3_VLDUSER
	''                                                       ,; //X3_CBOX
	''                                                       ,; //X3_CBOXSPA
	''                                                       ,; //X3_CBOXENG
	''                                                       ,; //X3_PICTVAR
	''                                                       ,; //X3_WHEN
	''                                                       ,; //X3_INIBRW
	''                                                       ,; //X3_GRPSXG
	''                                                       ,; //X3_FOLDER
	'S'                                                      ,; //X3_PYME
	''                                                       ,; //X3_ORTOGRA
	'N'                                                      }) //X3_IDXFLD

//
// Campos Tabela D04
//
aAdd( aSX3, { ;
	'D04'                                                    ,; //X3_ARQUIVO
	'02'                                                     ,; //X3_ORDEM
	'D04_CODEXP'                                             ,; //X3_CAMPO
	'C'                                                      ,; //X3_TIPO
	6                                                        ,; //X3_TAMANHO
	0                                                        ,; //X3_DECIMAL
	'Cod. Expedic'                                           ,; //X3_TITULO
	'Cod. Expedic'                                           ,; //X3_TITSPA
	'Cod. Expedic'                                           ,; //X3_TITENG
	'Código Expedição'                                       ,; //X3_DESCRIC
	'Código Expedição'                                       ,; //X3_DESCSPA
	'Código Expedição'                                       ,; //X3_DESCENG
	'@!'                                                     ,; //X3_PICTURE
	''                                                       ,; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +    ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +    ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)     ,; //X3_USADO
	''                                                       ,; //X3_RELACAO
	''                                                       ,; //X3_F3
	0                                                        ,; //X3_NIVEL
	Chr(254) + Chr(192)                                      ,; //X3_RESERV
	''                                                       ,; //X3_CHECK
	''                                                       ,; //X3_TRIGGER
	''                                                       ,; //X3_PROPRI
	'S'                                                      ,; //X3_BROWSE
	'A'                                                      ,; //X3_VISUAL
	'R'                                                      ,; //X3_CONTEXT
	''                                                       ,; //X3_OBRIGAT
	''                                                       ,; //X3_VLDUSER
	''                                                       ,; //X3_CBOX
	''                                                       ,; //X3_CBOXSPA
	''                                                       ,; //X3_CBOXENG
	''                                                       ,; //X3_PICTVAR
	''                                                       ,; //X3_WHEN
	''                                                       ,; //X3_INIBRW
	''                                                       ,; //X3_GRPSXG
	''                                                       ,; //X3_FOLDER
	''                                                       ,; //X3_PYME
	'N'                                                      ,; //X3_ORTOGRA
	'N'                                                      }) //X3_IDXFLD

If SX3->(DbSeek('D04_CARGA'))
	aAdd( aSX3, { ;
		SX3->X3_ARQUIVO                                          ,; //X3_ARQUIVO
		'03'                                                     ,; //X3_ORDEM
		SX3->X3_CAMPO                                            ,; //X3_CAMPO
		SX3->X3_TIPO                                             ,; //X3_TIPO
		SX3->X3_TAMANHO                                          ,; //X3_TAMANHO
		SX3->X3_DECIMAL                                          ,; //X3_DECIMAL
		SX3->X3_TITULO                                           ,; //X3_TITULO
		SX3->X3_TITSPA                                           ,; //X3_TITSPA
		SX3->X3_TITENG                                           ,; //X3_TITENG
		SX3->X3_DESCRIC                                          ,; //X3_DESCRIC
		SX3->X3_DESCSPA                                          ,; //X3_DESCSPA
		SX3->X3_DESCENG                                          ,; //X3_DESCENG
		SX3->X3_PICTURE                                          ,; //X3_PICTURE
		SX3->X3_VALID                                            ,; //X3_VALID
		SX3->X3_USADO                                            ,; //X3_USADO
		SX3->X3_RELACAO                                          ,; //X3_RELACAO
		SX3->X3_F3                                               ,; //X3_F3
		SX3->X3_NIVEL                                            ,; //X3_NIVEL
		SX3->X3_RESERV                                           ,; //X3_RESERV
		SX3->X3_CHECK                                            ,; //X3_CHECK
		SX3->X3_TRIGGER                                          ,; //X3_TRIGGER
		SX3->X3_PROPRI                                           ,; //X3_PROPRI
		SX3->X3_BROWSE                                           ,; //X3_BROWSE
		SX3->X3_VISUAL                                           ,; //X3_VISUAL
		SX3->X3_CONTEXT                                          ,; //X3_CONTEXT
		SX3->X3_OBRIGAT                                          ,; //X3_OBRIGAT
		SX3->X3_VLDUSER                                          ,; //X3_VLDUSER
		SX3->X3_CBOX                                             ,; //X3_CBOX
		SX3->X3_CBOXSPA                                          ,; //X3_CBOXSPA
		SX3->X3_CBOXENG                                          ,; //X3_CBOXENG
		SX3->X3_PICTVAR                                          ,; //X3_PICTVAR
		SX3->X3_WHEN                                             ,; //X3_WHEN
		SX3->X3_INIBRW                                           ,; //X3_INIBRW
		SX3->X3_GRPSXG                                           ,; //X3_GRPSXG
		SX3->X3_FOLDER                                           ,; //X3_FOLDER
		SX3->X3_PYME                                             ,; //X3_PYME
		SX3->X3_ORTOGRA                                          ,; //X3_ORTOGRA
		SX3->X3_IDXFLD                                           }) //X3_IDXFLD
EndIf

If SX3->(DbSeek('D04_PEDIDO'))
	aAdd( aSX3, { ;
		SX3->X3_ARQUIVO                                          ,; //X3_ARQUIVO
		'04'                                                     ,; //X3_ORDEM
		SX3->X3_CAMPO                                            ,; //X3_CAMPO
		SX3->X3_TIPO                                             ,; //X3_TIPO
		SX3->X3_TAMANHO                                          ,; //X3_TAMANHO
		SX3->X3_DECIMAL                                          ,; //X3_DECIMAL
		SX3->X3_TITULO                                           ,; //X3_TITULO
		SX3->X3_TITSPA                                           ,; //X3_TITSPA
		SX3->X3_TITENG                                           ,; //X3_TITENG
		SX3->X3_DESCRIC                                          ,; //X3_DESCRIC
		SX3->X3_DESCSPA                                          ,; //X3_DESCSPA
		SX3->X3_DESCENG                                          ,; //X3_DESCENG
		SX3->X3_PICTURE                                          ,; //X3_PICTURE
		SX3->X3_VALID                                            ,; //X3_VALID
		SX3->X3_USADO                                            ,; //X3_USADO
		SX3->X3_RELACAO                                          ,; //X3_RELACAO
		SX3->X3_F3                                               ,; //X3_F3
		SX3->X3_NIVEL                                            ,; //X3_NIVEL
		SX3->X3_RESERV                                           ,; //X3_RESERV
		SX3->X3_CHECK                                            ,; //X3_CHECK
		SX3->X3_TRIGGER                                          ,; //X3_TRIGGER
		SX3->X3_PROPRI                                           ,; //X3_PROPRI
		SX3->X3_BROWSE                                           ,; //X3_BROWSE
		SX3->X3_VISUAL                                           ,; //X3_VISUAL
		SX3->X3_CONTEXT                                          ,; //X3_CONTEXT
		SX3->X3_OBRIGAT                                          ,; //X3_OBRIGAT
		SX3->X3_VLDUSER                                          ,; //X3_VLDUSER
		SX3->X3_CBOX                                             ,; //X3_CBOX
		SX3->X3_CBOXSPA                                          ,; //X3_CBOXSPA
		SX3->X3_CBOXENG                                          ,; //X3_CBOXENG
		SX3->X3_PICTVAR                                          ,; //X3_PICTVAR
		SX3->X3_WHEN                                             ,; //X3_WHEN
		SX3->X3_INIBRW                                           ,; //X3_INIBRW
		SX3->X3_GRPSXG                                           ,; //X3_GRPSXG
		SX3->X3_FOLDER                                           ,; //X3_FOLDER
		SX3->X3_PYME                                             ,; //X3_PYME
		SX3->X3_ORTOGRA                                          ,; //X3_ORTOGRA
		SX3->X3_IDXFLD                                           }) //X3_IDXFLD
EndIf

If SX3->(DbSeek('D04_CODOPE'))
	aAdd( aSX3, { ;
		SX3->X3_ARQUIVO                                          ,; //X3_ARQUIVO
		'05'                                                     ,; //X3_ORDEM
		SX3->X3_CAMPO                                            ,; //X3_CAMPO
		SX3->X3_TIPO                                             ,; //X3_TIPO
		SX3->X3_TAMANHO                                          ,; //X3_TAMANHO
		SX3->X3_DECIMAL                                          ,; //X3_DECIMAL
		SX3->X3_TITULO                                           ,; //X3_TITULO
		SX3->X3_TITSPA                                           ,; //X3_TITSPA
		SX3->X3_TITENG                                           ,; //X3_TITENG
		SX3->X3_DESCRIC                                          ,; //X3_DESCRIC
		SX3->X3_DESCSPA                                          ,; //X3_DESCSPA
		SX3->X3_DESCENG                                          ,; //X3_DESCENG
		SX3->X3_PICTURE                                          ,; //X3_PICTURE
		SX3->X3_VALID                                            ,; //X3_VALID
		SX3->X3_USADO                                            ,; //X3_USADO
		SX3->X3_RELACAO                                          ,; //X3_RELACAO
		SX3->X3_F3                                               ,; //X3_F3
		SX3->X3_NIVEL                                            ,; //X3_NIVEL
		SX3->X3_RESERV                                           ,; //X3_RESERV
		SX3->X3_CHECK                                            ,; //X3_CHECK
		SX3->X3_TRIGGER                                          ,; //X3_TRIGGER
		SX3->X3_PROPRI                                           ,; //X3_PROPRI
		SX3->X3_BROWSE                                           ,; //X3_BROWSE
		SX3->X3_VISUAL                                           ,; //X3_VISUAL
		SX3->X3_CONTEXT                                          ,; //X3_CONTEXT
		SX3->X3_OBRIGAT                                          ,; //X3_OBRIGAT
		SX3->X3_VLDUSER                                          ,; //X3_VLDUSER
		SX3->X3_CBOX                                             ,; //X3_CBOX
		SX3->X3_CBOXSPA                                          ,; //X3_CBOXSPA
		SX3->X3_CBOXENG                                          ,; //X3_CBOXENG
		SX3->X3_PICTVAR                                          ,; //X3_PICTVAR
		SX3->X3_WHEN                                             ,; //X3_WHEN
		SX3->X3_INIBRW                                           ,; //X3_INIBRW
		SX3->X3_GRPSXG                                           ,; //X3_GRPSXG
		SX3->X3_FOLDER                                           ,; //X3_FOLDER
		SX3->X3_PYME                                             ,; //X3_PYME
		SX3->X3_ORTOGRA                                          ,; //X3_ORTOGRA
		SX3->X3_IDXFLD                                           }) //X3_IDXFLD
EndIf

If SX3->(DbSeek('D04_NOMOPE'))
	aAdd( aSX3, { ;
		SX3->X3_ARQUIVO                                          ,; //X3_ARQUIVO
		'06'                                                     ,; //X3_ORDEM
		SX3->X3_CAMPO                                            ,; //X3_CAMPO
		SX3->X3_TIPO                                             ,; //X3_TIPO
		SX3->X3_TAMANHO                                          ,; //X3_TAMANHO
		SX3->X3_DECIMAL                                          ,; //X3_DECIMAL
		SX3->X3_TITULO                                           ,; //X3_TITULO
		SX3->X3_TITSPA                                           ,; //X3_TITSPA
		SX3->X3_TITENG                                           ,; //X3_TITENG
		SX3->X3_DESCRIC                                          ,; //X3_DESCRIC
		SX3->X3_DESCSPA                                          ,; //X3_DESCSPA
		SX3->X3_DESCENG                                          ,; //X3_DESCENG
		SX3->X3_PICTURE                                          ,; //X3_PICTURE
		SX3->X3_VALID                                            ,; //X3_VALID
		SX3->X3_USADO                                            ,; //X3_USADO
		SX3->X3_RELACAO                                          ,; //X3_RELACAO
		SX3->X3_F3                                               ,; //X3_F3
		SX3->X3_NIVEL                                            ,; //X3_NIVEL
		SX3->X3_RESERV                                           ,; //X3_RESERV
		SX3->X3_CHECK                                            ,; //X3_CHECK
		SX3->X3_TRIGGER                                          ,; //X3_TRIGGER
		SX3->X3_PROPRI                                           ,; //X3_PROPRI
		SX3->X3_BROWSE                                           ,; //X3_BROWSE
		SX3->X3_VISUAL                                           ,; //X3_VISUAL
		SX3->X3_CONTEXT                                          ,; //X3_CONTEXT
		SX3->X3_OBRIGAT                                          ,; //X3_OBRIGAT
		SX3->X3_VLDUSER                                          ,; //X3_VLDUSER
		SX3->X3_CBOX                                             ,; //X3_CBOX
		SX3->X3_CBOXSPA                                          ,; //X3_CBOXSPA
		SX3->X3_CBOXENG                                          ,; //X3_CBOXENG
		SX3->X3_PICTVAR                                          ,; //X3_PICTVAR
		SX3->X3_WHEN                                             ,; //X3_WHEN
		SX3->X3_INIBRW                                           ,; //X3_INIBRW
		SX3->X3_GRPSXG                                           ,; //X3_GRPSXG
		SX3->X3_FOLDER                                           ,; //X3_FOLDER
		SX3->X3_PYME                                             ,; //X3_PYME
		SX3->X3_ORTOGRA                                          ,; //X3_ORTOGRA
		SX3->X3_IDXFLD                                           }) //X3_IDXFLD
EndIf

aAdd( aSX3, { ;
	'D04'                                                    ,; //X3_ARQUIVO
	'07'                                                     ,; //X3_ORDEM
	'D04_PRDORI'                                             ,; //X3_CAMPO
	'C'                                                      ,; //X3_TIPO
	15                                                       ,; //X3_TAMANHO
	0                                                        ,; //X3_DECIMAL
	'Prd. Origem'                                            ,; //X3_TITULO
	'Prd. Origem'                                            ,; //X3_TITSPA
	'Prd. Origem'                                            ,; //X3_TITENG
	'Produto Origem'                                         ,; //X3_DESCRIC
	'Produto Origem'                                         ,; //X3_DESCSPA
	'Produto Origem'                                         ,; //X3_DESCENG
	'@!'                                                     ,; //X3_PICTURE
	'ExistCPO("SB1")'                                        ,; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +    ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +    ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)     ,; //X3_USADO
	''                                                       ,; //X3_RELACAO
	'SB1'                                                    ,; //X3_F3
	0                                                        ,; //X3_NIVEL
	Chr(254) + Chr(192)                                      ,; //X3_RESERV
	''                                                       ,; //X3_CHECK
	''                                                       ,; //X3_TRIGGER
	''                                                       ,; //X3_PROPRI
	'N'                                                      ,; //X3_BROWSE
	'A'                                                      ,; //X3_VISUAL
	'R'                                                      ,; //X3_CONTEXT
	''                                                       ,; //X3_OBRIGAT
	''                                                       ,; //X3_VLDUSER
	''                                                       ,; //X3_CBOX
	''                                                       ,; //X3_CBOXSPA
	''                                                       ,; //X3_CBOXENG
	''                                                       ,; //X3_PICTVAR
	''                                                       ,; //X3_WHEN
	''                                                       ,; //X3_INIBRW
	'030'                                                    ,; //X3_GRPSXG
	''                                                       ,; //X3_FOLDER
	''                                                       ,; //X3_PYME
	'N'                                                      ,; //X3_ORTOGRA
	'N'                                                      }) //X3_IDXFLD

If SX3->(DbSeek('D04_CODPRO'))
	aAdd( aSX3, { ;
		SX3->X3_ARQUIVO                                          ,; //X3_ARQUIVO
		'08'                                                     ,; //X3_ORDEM
		SX3->X3_CAMPO                                            ,; //X3_CAMPO
		SX3->X3_TIPO                                             ,; //X3_TIPO
		SX3->X3_TAMANHO                                          ,; //X3_TAMANHO
		SX3->X3_DECIMAL                                          ,; //X3_DECIMAL
		SX3->X3_TITULO                                           ,; //X3_TITULO
		SX3->X3_TITSPA                                           ,; //X3_TITSPA
		SX3->X3_TITENG                                           ,; //X3_TITENG
		SX3->X3_DESCRIC                                          ,; //X3_DESCRIC
		SX3->X3_DESCSPA                                          ,; //X3_DESCSPA
		SX3->X3_DESCENG                                          ,; //X3_DESCENG
		SX3->X3_PICTURE                                          ,; //X3_PICTURE
		SX3->X3_VALID                                            ,; //X3_VALID
		SX3->X3_USADO                                            ,; //X3_USADO
		SX3->X3_RELACAO                                          ,; //X3_RELACAO
		SX3->X3_F3                                               ,; //X3_F3
		SX3->X3_NIVEL                                            ,; //X3_NIVEL
		SX3->X3_RESERV                                           ,; //X3_RESERV
		SX3->X3_CHECK                                            ,; //X3_CHECK
		SX3->X3_TRIGGER                                          ,; //X3_TRIGGER
		SX3->X3_PROPRI                                           ,; //X3_PROPRI
		SX3->X3_BROWSE                                           ,; //X3_BROWSE
		SX3->X3_VISUAL                                           ,; //X3_VISUAL
		SX3->X3_CONTEXT                                          ,; //X3_CONTEXT
		SX3->X3_OBRIGAT                                          ,; //X3_OBRIGAT
		SX3->X3_VLDUSER                                          ,; //X3_VLDUSER
		SX3->X3_CBOX                                             ,; //X3_CBOX
		SX3->X3_CBOXSPA                                          ,; //X3_CBOXSPA
		SX3->X3_CBOXENG                                          ,; //X3_CBOXENG
		SX3->X3_PICTVAR                                          ,; //X3_PICTVAR
		SX3->X3_WHEN                                             ,; //X3_WHEN
		SX3->X3_INIBRW                                           ,; //X3_INIBRW
		SX3->X3_GRPSXG                                           ,; //X3_GRPSXG
		SX3->X3_FOLDER                                           ,; //X3_FOLDER
		SX3->X3_PYME                                             ,; //X3_PYME
		SX3->X3_ORTOGRA                                          ,; //X3_ORTOGRA
		SX3->X3_IDXFLD                                           }) //X3_IDXFLD
EndIf

If SX3->(DbSeek('D04_DESPRO'))
	aAdd( aSX3, { ;
		SX3->X3_ARQUIVO                                          ,; //X3_ARQUIVO
		'09'                                                     ,; //X3_ORDEM
		SX3->X3_CAMPO                                            ,; //X3_CAMPO
		SX3->X3_TIPO                                             ,; //X3_TIPO
		SX3->X3_TAMANHO                                          ,; //X3_TAMANHO
		SX3->X3_DECIMAL                                          ,; //X3_DECIMAL
		SX3->X3_TITULO                                           ,; //X3_TITULO
		SX3->X3_TITSPA                                           ,; //X3_TITSPA
		SX3->X3_TITENG                                           ,; //X3_TITENG
		SX3->X3_DESCRIC                                          ,; //X3_DESCRIC
		SX3->X3_DESCSPA                                          ,; //X3_DESCSPA
		SX3->X3_DESCENG                                          ,; //X3_DESCENG
		SX3->X3_PICTURE                                          ,; //X3_PICTURE
		SX3->X3_VALID                                            ,; //X3_VALID
		SX3->X3_USADO                                            ,; //X3_USADO
		SX3->X3_RELACAO                                          ,; //X3_RELACAO
		SX3->X3_F3                                               ,; //X3_F3
		SX3->X3_NIVEL                                            ,; //X3_NIVEL
		SX3->X3_RESERV                                           ,; //X3_RESERV
		SX3->X3_CHECK                                            ,; //X3_CHECK
		SX3->X3_TRIGGER                                          ,; //X3_TRIGGER
		SX3->X3_PROPRI                                           ,; //X3_PROPRI
		SX3->X3_BROWSE                                           ,; //X3_BROWSE
		SX3->X3_VISUAL                                           ,; //X3_VISUAL
		SX3->X3_CONTEXT                                          ,; //X3_CONTEXT
		SX3->X3_OBRIGAT                                          ,; //X3_OBRIGAT
		SX3->X3_VLDUSER                                          ,; //X3_VLDUSER
		SX3->X3_CBOX                                             ,; //X3_CBOX
		SX3->X3_CBOXSPA                                          ,; //X3_CBOXSPA
		SX3->X3_CBOXENG                                          ,; //X3_CBOXENG
		SX3->X3_PICTVAR                                          ,; //X3_PICTVAR
		SX3->X3_WHEN                                             ,; //X3_WHEN
		SX3->X3_INIBRW                                           ,; //X3_INIBRW
		SX3->X3_GRPSXG                                           ,; //X3_GRPSXG
		SX3->X3_FOLDER                                           ,; //X3_FOLDER
		SX3->X3_PYME                                             ,; //X3_PYME
		SX3->X3_ORTOGRA                                          ,; //X3_ORTOGRA
		SX3->X3_IDXFLD                                           }) //X3_IDXFLD
EndIf

If SX3->(DbSeek('D04_LOTE'))
	aAdd( aSX3, { ;
		SX3->X3_ARQUIVO                                          ,; //X3_ARQUIVO
		'10'                                                     ,; //X3_ORDEM
		SX3->X3_CAMPO                                            ,; //X3_CAMPO
		SX3->X3_TIPO                                             ,; //X3_TIPO
		SX3->X3_TAMANHO                                          ,; //X3_TAMANHO
		SX3->X3_DECIMAL                                          ,; //X3_DECIMAL
		SX3->X3_TITULO                                           ,; //X3_TITULO
		SX3->X3_TITSPA                                           ,; //X3_TITSPA
		SX3->X3_TITENG                                           ,; //X3_TITENG
		SX3->X3_DESCRIC                                          ,; //X3_DESCRIC
		SX3->X3_DESCSPA                                          ,; //X3_DESCSPA
		SX3->X3_DESCENG                                          ,; //X3_DESCENG
		SX3->X3_PICTURE                                          ,; //X3_PICTURE
		SX3->X3_VALID                                            ,; //X3_VALID
		SX3->X3_USADO                                            ,; //X3_USADO
		SX3->X3_RELACAO                                          ,; //X3_RELACAO
		SX3->X3_F3                                               ,; //X3_F3
		SX3->X3_NIVEL                                            ,; //X3_NIVEL
		SX3->X3_RESERV                                           ,; //X3_RESERV
		SX3->X3_CHECK                                            ,; //X3_CHECK
		SX3->X3_TRIGGER                                          ,; //X3_TRIGGER
		SX3->X3_PROPRI                                           ,; //X3_PROPRI
		SX3->X3_BROWSE                                           ,; //X3_BROWSE
		SX3->X3_VISUAL                                           ,; //X3_VISUAL
		SX3->X3_CONTEXT                                          ,; //X3_CONTEXT
		SX3->X3_OBRIGAT                                          ,; //X3_OBRIGAT
		SX3->X3_VLDUSER                                          ,; //X3_VLDUSER
		SX3->X3_CBOX                                             ,; //X3_CBOX
		SX3->X3_CBOXSPA                                          ,; //X3_CBOXSPA
		SX3->X3_CBOXENG                                          ,; //X3_CBOXENG
		SX3->X3_PICTVAR                                          ,; //X3_PICTVAR
		SX3->X3_WHEN                                             ,; //X3_WHEN
		SX3->X3_INIBRW                                           ,; //X3_INIBRW
		SX3->X3_GRPSXG                                           ,; //X3_GRPSXG
		SX3->X3_FOLDER                                           ,; //X3_FOLDER
		SX3->X3_PYME                                             ,; //X3_PYME
		SX3->X3_ORTOGRA                                          ,; //X3_ORTOGRA
		SX3->X3_IDXFLD                                           }) //X3_IDXFLD
EndIf

If SX3->(DbSeek('D04_SUBLOT'))
	aAdd( aSX3, { ;
		SX3->X3_ARQUIVO                                          ,; //X3_ARQUIVO
		'11'                                                     ,; //X3_ORDEM
		SX3->X3_CAMPO                                            ,; //X3_CAMPO
		SX3->X3_TIPO                                             ,; //X3_TIPO
		SX3->X3_TAMANHO                                          ,; //X3_TAMANHO
		SX3->X3_DECIMAL                                          ,; //X3_DECIMAL
		SX3->X3_TITULO                                           ,; //X3_TITULO
		SX3->X3_TITSPA                                           ,; //X3_TITSPA
		SX3->X3_TITENG                                           ,; //X3_TITENG
		SX3->X3_DESCRIC                                          ,; //X3_DESCRIC
		SX3->X3_DESCSPA                                          ,; //X3_DESCSPA
		SX3->X3_DESCENG                                          ,; //X3_DESCENG
		SX3->X3_PICTURE                                          ,; //X3_PICTURE
		SX3->X3_VALID                                            ,; //X3_VALID
		SX3->X3_USADO                                            ,; //X3_USADO
		SX3->X3_RELACAO                                          ,; //X3_RELACAO
		SX3->X3_F3                                               ,; //X3_F3
		SX3->X3_NIVEL                                            ,; //X3_NIVEL
		SX3->X3_RESERV                                           ,; //X3_RESERV
		SX3->X3_CHECK                                            ,; //X3_CHECK
		SX3->X3_TRIGGER                                          ,; //X3_TRIGGER
		SX3->X3_PROPRI                                           ,; //X3_PROPRI
		SX3->X3_BROWSE                                           ,; //X3_BROWSE
		SX3->X3_VISUAL                                           ,; //X3_VISUAL
		SX3->X3_CONTEXT                                          ,; //X3_CONTEXT
		SX3->X3_OBRIGAT                                          ,; //X3_OBRIGAT
		SX3->X3_VLDUSER                                          ,; //X3_VLDUSER
		SX3->X3_CBOX                                             ,; //X3_CBOX
		SX3->X3_CBOXSPA                                          ,; //X3_CBOXSPA
		SX3->X3_CBOXENG                                          ,; //X3_CBOXENG
		SX3->X3_PICTVAR                                          ,; //X3_PICTVAR
		SX3->X3_WHEN                                             ,; //X3_WHEN
		SX3->X3_INIBRW                                           ,; //X3_INIBRW
		SX3->X3_GRPSXG                                           ,; //X3_GRPSXG
		SX3->X3_FOLDER                                           ,; //X3_FOLDER
		SX3->X3_PYME                                             ,; //X3_PYME
		SX3->X3_ORTOGRA                                          ,; //X3_ORTOGRA
		SX3->X3_IDXFLD                                           }) //X3_IDXFLD
EndIf

If SX3->(DbSeek('D04_QTCONF'))
	aAdd( aSX3, { ;
		SX3->X3_ARQUIVO                                          ,; //X3_ARQUIVO
		'12'                                                     ,; //X3_ORDEM
		SX3->X3_CAMPO                                            ,; //X3_CAMPO
		SX3->X3_TIPO                                             ,; //X3_TIPO
		SX3->X3_TAMANHO                                          ,; //X3_TAMANHO
		SX3->X3_DECIMAL                                          ,; //X3_DECIMAL
		SX3->X3_TITULO                                           ,; //X3_TITULO
		SX3->X3_TITSPA                                           ,; //X3_TITSPA
		SX3->X3_TITENG                                           ,; //X3_TITENG
		SX3->X3_DESCRIC                                          ,; //X3_DESCRIC
		SX3->X3_DESCSPA                                          ,; //X3_DESCSPA
		SX3->X3_DESCENG                                          ,; //X3_DESCENG
		SX3->X3_PICTURE                                          ,; //X3_PICTURE
		SX3->X3_VALID                                            ,; //X3_VALID
		SX3->X3_USADO                                            ,; //X3_USADO
		SX3->X3_RELACAO                                          ,; //X3_RELACAO
		SX3->X3_F3                                               ,; //X3_F3
		SX3->X3_NIVEL                                            ,; //X3_NIVEL
		SX3->X3_RESERV                                           ,; //X3_RESERV
		SX3->X3_CHECK                                            ,; //X3_CHECK
		SX3->X3_TRIGGER                                          ,; //X3_TRIGGER
		SX3->X3_PROPRI                                           ,; //X3_PROPRI
		SX3->X3_BROWSE                                           ,; //X3_BROWSE
		SX3->X3_VISUAL                                           ,; //X3_VISUAL
		SX3->X3_CONTEXT                                          ,; //X3_CONTEXT
		SX3->X3_OBRIGAT                                          ,; //X3_OBRIGAT
		SX3->X3_VLDUSER                                          ,; //X3_VLDUSER
		SX3->X3_CBOX                                             ,; //X3_CBOX
		SX3->X3_CBOXSPA                                          ,; //X3_CBOXSPA
		SX3->X3_CBOXENG                                          ,; //X3_CBOXENG
		SX3->X3_PICTVAR                                          ,; //X3_PICTVAR
		SX3->X3_WHEN                                             ,; //X3_WHEN
		SX3->X3_INIBRW                                           ,; //X3_INIBRW
		SX3->X3_GRPSXG                                           ,; //X3_GRPSXG
		SX3->X3_FOLDER                                           ,; //X3_FOLDER
		SX3->X3_PYME                                             ,; //X3_PYME
		SX3->X3_ORTOGRA                                          ,; //X3_ORTOGRA
		SX3->X3_IDXFLD                                           }) //X3_IDXFLD
EndIf

If SX3->(DbSeek('D04_IDDCF'))
	aAdd( aSX3, { ;
		SX3->X3_ARQUIVO                                          ,; //X3_ARQUIVO
		'13'                                                     ,; //X3_ORDEM
		SX3->X3_CAMPO                                            ,; //X3_CAMPO
		SX3->X3_TIPO                                             ,; //X3_TIPO
		SX3->X3_TAMANHO                                          ,; //X3_TAMANHO
		SX3->X3_DECIMAL                                          ,; //X3_DECIMAL
		SX3->X3_TITULO                                           ,; //X3_TITULO
		SX3->X3_TITSPA                                           ,; //X3_TITSPA
		SX3->X3_TITENG                                           ,; //X3_TITENG
		SX3->X3_DESCRIC                                          ,; //X3_DESCRIC
		SX3->X3_DESCSPA                                          ,; //X3_DESCSPA
		SX3->X3_DESCENG                                          ,; //X3_DESCENG
		SX3->X3_PICTURE                                          ,; //X3_PICTURE
		SX3->X3_VALID                                            ,; //X3_VALID
		SX3->X3_USADO                                            ,; //X3_USADO
		SX3->X3_RELACAO                                          ,; //X3_RELACAO
		SX3->X3_F3                                               ,; //X3_F3
		SX3->X3_NIVEL                                            ,; //X3_NIVEL
		SX3->X3_RESERV                                           ,; //X3_RESERV
		SX3->X3_CHECK                                            ,; //X3_CHECK
		SX3->X3_TRIGGER                                          ,; //X3_TRIGGER
		SX3->X3_PROPRI                                           ,; //X3_PROPRI
		SX3->X3_BROWSE                                           ,; //X3_BROWSE
		SX3->X3_VISUAL                                           ,; //X3_VISUAL
		SX3->X3_CONTEXT                                          ,; //X3_CONTEXT
		SX3->X3_OBRIGAT                                          ,; //X3_OBRIGAT
		SX3->X3_VLDUSER                                          ,; //X3_VLDUSER
		SX3->X3_CBOX                                             ,; //X3_CBOX
		SX3->X3_CBOXSPA                                          ,; //X3_CBOXSPA
		SX3->X3_CBOXENG                                          ,; //X3_CBOXENG
		SX3->X3_PICTVAR                                          ,; //X3_PICTVAR
		SX3->X3_WHEN                                             ,; //X3_WHEN
		SX3->X3_INIBRW                                           ,; //X3_INIBRW
		SX3->X3_GRPSXG                                           ,; //X3_GRPSXG
		SX3->X3_FOLDER                                           ,; //X3_FOLDER
		SX3->X3_PYME                                             ,; //X3_PYME
		SX3->X3_ORTOGRA                                          ,; //X3_ORTOGRA
		SX3->X3_IDXFLD                                           }) //X3_IDXFLD
EndIf

aAdd( aSX3, { ;
	'D04'                                                    ,; //X3_ARQUIVO
	'14'                                                     ,; //X3_ORDEM
	'D04_DTINI'                                              ,; //X3_CAMPO
	'D'                                                      ,; //X3_TIPO
	8                                                        ,; //X3_TAMANHO
	0                                                        ,; //X3_DECIMAL
	'Dt.Inicio'                                              ,; //X3_TITULO
	'Dt.Inicio'                                              ,; //X3_TITSPA
	'Dt.Inicio'                                              ,; //X3_TITENG
	'Data Inicio Conf.'                                      ,; //X3_DESCRIC
	'Data Inicio Conf.'                                      ,; //X3_DESCSPA
	'Data Inicio Conf.'                                      ,; //X3_DESCENG
	''                                                       ,; //X3_PICTURE
	''                                                       ,; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +    ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +    ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)     ,; //X3_USADO
	''                                                       ,; //X3_RELACAO
	''                                                       ,; //X3_F3
	1                                                        ,; //X3_NIVEL
	Chr(150) + Chr(128)                                      ,; //X3_RESERV
	''                                                       ,; //X3_CHECK
	''                                                       ,; //X3_TRIGGER
	''                                                       ,; //X3_PROPRI
	'S'                                                      ,; //X3_BROWSE
	'V'                                                      ,; //X3_VISUAL
	'R'                                                      ,; //X3_CONTEXT
	''                                                       ,; //X3_OBRIGAT
	''                                                       ,; //X3_VLDUSER
	''                                                       ,; //X3_CBOX
	''                                                       ,; //X3_CBOXSPA
	''                                                       ,; //X3_CBOXENG
	''                                                       ,; //X3_PICTVAR
	''                                                       ,; //X3_WHEN
	''                                                       ,; //X3_INIBRW
	''                                                       ,; //X3_GRPSXG
	''                                                       ,; //X3_FOLDER
	'S'                                                      ,; //X3_PYME
	''                                                       ,; //X3_ORTOGRA
	'N'                                                      }) //X3_IDXFLD

aAdd( aSX3, { ;
	'D04'                                                    ,; //X3_ARQUIVO
	'15'                                                     ,; //X3_ORDEM
	'D04_HRINI'                                              ,; //X3_CAMPO
	'C'                                                      ,; //X3_TIPO
	8                                                        ,; //X3_TAMANHO
	0                                                        ,; //X3_DECIMAL
	'Hora Inicio'                                            ,; //X3_TITULO
	'Hora Inicio'                                            ,; //X3_TITSPA
	'Hora Inicio'                                            ,; //X3_TITENG
	'Hora Inicio Conf.'                                      ,; //X3_DESCRIC
	'Hora Inicio Conf.'                                      ,; //X3_DESCSPA
	'Hora Inicio Conf.'                                      ,; //X3_DESCENG
	'99:99:99'                                               ,; //X3_PICTURE
	''                                                       ,; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +    ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +    ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)     ,; //X3_USADO
	''                                                       ,; //X3_RELACAO
	''                                                       ,; //X3_F3
	1                                                        ,; //X3_NIVEL
	Chr(150) + Chr(128)                                      ,; //X3_RESERV
	''                                                       ,; //X3_CHECK
	''                                                       ,; //X3_TRIGGER
	''                                                       ,; //X3_PROPRI
	'S'                                                      ,; //X3_BROWSE
	'V'                                                      ,; //X3_VISUAL
	'R'                                                      ,; //X3_CONTEXT
	''                                                       ,; //X3_OBRIGAT
	''                                                       ,; //X3_VLDUSER
	''                                                       ,; //X3_CBOX
	''                                                       ,; //X3_CBOXSPA
	''                                                       ,; //X3_CBOXENG
	''                                                       ,; //X3_PICTVAR
	''                                                       ,; //X3_WHEN
	''                                                       ,; //X3_INIBRW
	''                                                       ,; //X3_GRPSXG
	''                                                       ,; //X3_FOLDER
	'S'                                                      ,; //X3_PYME
	''                                                       ,; //X3_ORTOGRA
	'N'                                                      }) //X3_IDXFLD

aAdd( aSX3, { ;
	'D04'                                                    ,; //X3_ARQUIVO
	'16'                                                     ,; //X3_ORDEM
	'D04_DTFIM'                                              ,; //X3_CAMPO
	'D'                                                      ,; //X3_TIPO
	8                                                        ,; //X3_TAMANHO
	0                                                        ,; //X3_DECIMAL
	'Dt.Fim'                                                 ,; //X3_TITULO
	'Dt.Fim'                                                 ,; //X3_TITSPA
	'Dt.Fim'                                                 ,; //X3_TITENG
	'Data Fim Conf.'                                         ,; //X3_DESCRIC
	'Data Fim Conf.'                                         ,; //X3_DESCSPA
	'Data Fim Conf.'                                         ,; //X3_DESCENG
	''                                                       ,; //X3_PICTURE
	''                                                       ,; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +    ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +    ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)     ,; //X3_USADO
	''                                                       ,; //X3_RELACAO
	''                                                       ,; //X3_F3
	1                                                        ,; //X3_NIVEL
	Chr(150) + Chr(128)                                      ,; //X3_RESERV
	''                                                       ,; //X3_CHECK
	''                                                       ,; //X3_TRIGGER
	''                                                       ,; //X3_PROPRI
	'S'                                                      ,; //X3_BROWSE
	'V'                                                      ,; //X3_VISUAL
	'R'                                                      ,; //X3_CONTEXT
	''                                                       ,; //X3_OBRIGAT
	''                                                       ,; //X3_VLDUSER
	''                                                       ,; //X3_CBOX
	''                                                       ,; //X3_CBOXSPA
	''                                                       ,; //X3_CBOXENG
	''                                                       ,; //X3_PICTVAR
	''                                                       ,; //X3_WHEN
	''                                                       ,; //X3_INIBRW
	''                                                       ,; //X3_GRPSXG
	''                                                       ,; //X3_FOLDER
	'S'                                                      ,; //X3_PYME
	''                                                       ,; //X3_ORTOGRA
	'N'                                                      }) //X3_IDXFLD

aAdd( aSX3, { ;
	'D04'                                                    ,; //X3_ARQUIVO
	'17'                                                     ,; //X3_ORDEM
	'D04_HRFIM'                                              ,; //X3_CAMPO
	'C'                                                      ,; //X3_TIPO
	8                                                        ,; //X3_TAMANHO
	0                                                        ,; //X3_DECIMAL
	'Hora Fim'                                               ,; //X3_TITULO
	'Hora Fim'                                               ,; //X3_TITSPA
	'Hora Fim'                                               ,; //X3_TITENG
	'Hora Fim Conf.'                                         ,; //X3_DESCRIC
	'Hora Fim Conf.'                                         ,; //X3_DESCSPA
	'Hora Fim Conf.'                                         ,; //X3_DESCENG
	'99:99:99'                                               ,; //X3_PICTURE
	''                                                       ,; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +    ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +    ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)     ,; //X3_USADO
	''                                                       ,; //X3_RELACAO
	''                                                       ,; //X3_F3
	1                                                        ,; //X3_NIVEL
	Chr(150) + Chr(128)                                      ,; //X3_RESERV
	''                                                       ,; //X3_CHECK
	''                                                       ,; //X3_TRIGGER
	''                                                       ,; //X3_PROPRI
	'S'                                                      ,; //X3_BROWSE
	'V'                                                      ,; //X3_VISUAL
	'R'                                                      ,; //X3_CONTEXT
	''                                                       ,; //X3_OBRIGAT
	''                                                       ,; //X3_VLDUSER
	''                                                       ,; //X3_CBOX
	''                                                       ,; //X3_CBOXSPA
	''                                                       ,; //X3_CBOXENG
	''                                                       ,; //X3_PICTVAR
	''                                                       ,; //X3_WHEN
	''                                                       ,; //X3_INIBRW
	''                                                       ,; //X3_GRPSXG
	''                                                       ,; //X3_FOLDER
	'S'                                                      ,; //X3_PYME
	''                                                       ,; //X3_ORTOGRA
	'N'                                                      }) //X3_IDXFLD

aAdd( aSX3, { ;
	'D04'                                                    ,; //X3_ARQUIVO
	'18'                                                     ,; //X3_ORDEM
	'D04_TPCONF'                                             ,; //X3_CAMPO
	'C'                                                      ,; //X3_TIPO
	9                                                        ,; //X3_TAMANHO
	0                                                        ,; //X3_DECIMAL
	'Tempo Confer'                                           ,; //X3_TITULO
	'Tempo Confer'                                           ,; //X3_TITSPA
	'Tempo Confer'                                           ,; //X3_TITENG
	'Tempo Conferencia'                                      ,; //X3_DESCRIC
	'Tempo Conferencia'                                      ,; //X3_DESCSPA
	'Tempo Conferencia'                                      ,; //X3_DESCENG
	'999:99:99'                                              ,; //X3_PICTURE
	''                                                       ,; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +    ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +    ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)     ,; //X3_USADO
	'CalcTmpMov(D04->D04_DTINI, D04->D04_DTFIM, D04->D04_HRINI, D04->D04_HRFIM,3)',; //X3_RELACAO
	''                                                       ,; //X3_F3
	1                                                        ,; //X3_NIVEL
	Chr(254) + Chr(65)                                       ,; //X3_RESERV
	''                                                       ,; //X3_CHECK
	''                                                       ,; //X3_TRIGGER
	''                                                       ,; //X3_PROPRI
	'S'                                                      ,; //X3_BROWSE
	'V'                                                      ,; //X3_VISUAL
	'V'                                                      ,; //X3_CONTEXT
	''                                                       ,; //X3_OBRIGAT
	''                                                       ,; //X3_VLDUSER
	''                                                       ,; //X3_CBOX
	''                                                       ,; //X3_CBOXSPA
	''                                                       ,; //X3_CBOXENG
	''                                                       ,; //X3_PICTVAR
	''                                                       ,; //X3_WHEN
	'CalcTmpMov(D04->D04_DTINI, D04->D04_DTFIM, D04->D04_HRINI, D04->D04_HRFIM,3)',; //X3_INIBRW
	''                                                       ,; //X3_GRPSXG
	''                                                       ,; //X3_FOLDER
	'S'                                                      ,; //X3_PYME
	'N'                                                      ,; //X3_ORTOGRA
	'N'                                                      }) //X3_IDXFLD

//
// Campos Tabela D0H
//
aAdd( aSX3, { ;
	'D0H'                                                    ,; //X3_ARQUIVO
	'01'                                                     ,; //X3_ORDEM
	'D0H_FILIAL'                                             ,; //X3_CAMPO
	'C'                                                      ,; //X3_TIPO
	2                                                        ,; //X3_TAMANHO
	0                                                        ,; //X3_DECIMAL
	'Filial'                                                 ,; //X3_TITULO
	'Filial'                                                 ,; //X3_TITSPA
	'Filial'                                                 ,; //X3_TITENG
	'Filial'                                                 ,; //X3_DESCRIC
	'Filial'                                                 ,; //X3_DESCSPA
	'Filial'                                                 ,; //X3_DESCENG
	'@!'                                                     ,; //X3_PICTURE
	''                                                       ,; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +    ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +    ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)     ,; //X3_USADO
	''                                                       ,; //X3_RELACAO
	''                                                       ,; //X3_F3
	1                                                        ,; //X3_NIVEL
	Chr(254) + Chr(65)                                       ,; //X3_RESERV
	''                                                       ,; //X3_CHECK
	''                                                       ,; //X3_TRIGGER
	''                                                       ,; //X3_PROPRI
	'N'                                                      ,; //X3_BROWSE
	'A'                                                      ,; //X3_VISUAL
	'R'                                                      ,; //X3_CONTEXT
	''                                                       ,; //X3_OBRIGAT
	''                                                       ,; //X3_VLDUSER
	''                                                       ,; //X3_CBOX
	''                                                       ,; //X3_CBOXSPA
	''                                                       ,; //X3_CBOXENG
	''                                                       ,; //X3_PICTVAR
	''                                                       ,; //X3_WHEN
	''                                                       ,; //X3_INIBRW
	'033'                                                    ,; //X3_GRPSXG
	''                                                       ,; //X3_FOLDER
	'S'                                                      ,; //X3_PYME
	'N'                                                      ,; //X3_ORTOGRA
	'N'                                                      }) //X3_IDXFLD

aAdd( aSX3, { ;
	'D0H'                                                    ,; //X3_ARQUIVO
	'02'                                                     ,; //X3_ORDEM
	'D0H_CODEXP'                                             ,; //X3_CAMPO
	'C'                                                      ,; //X3_TIPO
	6                                                        ,; //X3_TAMANHO
	0                                                        ,; //X3_DECIMAL
	'Cod. Expedic'                                           ,; //X3_TITULO
	'Cod. Expedic'                                           ,; //X3_TITSPA
	'Cod. Expedic'                                           ,; //X3_TITENG
	'Código Expedição'                                       ,; //X3_DESCRIC
	'Código Expedição'                                       ,; //X3_DESCSPA
	'Código Expedição'                                       ,; //X3_DESCENG
	'@!'                                                     ,; //X3_PICTURE
	''                                                       ,; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +    ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +    ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)     ,; //X3_USADO
	''                                                       ,; //X3_RELACAO
	''                                                       ,; //X3_F3
	0                                                        ,; //X3_NIVEL
	Chr(254) + Chr(192)                                      ,; //X3_RESERV
	''                                                       ,; //X3_CHECK
	''                                                       ,; //X3_TRIGGER
	''                                                       ,; //X3_PROPRI
	'S'                                                      ,; //X3_BROWSE
	'A'                                                      ,; //X3_VISUAL
	'R'                                                      ,; //X3_CONTEXT
	''                                                       ,; //X3_OBRIGAT
	''                                                       ,; //X3_VLDUSER
	''                                                       ,; //X3_CBOX
	''                                                       ,; //X3_CBOXSPA
	''                                                       ,; //X3_CBOXENG
	''                                                       ,; //X3_PICTVAR
	''                                                       ,; //X3_WHEN
	''                                                       ,; //X3_INIBRW
	''                                                       ,; //X3_GRPSXG
	''                                                       ,; //X3_FOLDER
	'S'                                                      ,; //X3_PYME
	'N'                                                      ,; //X3_ORTOGRA
	'N'                                                      }) //X3_IDXFLD

aAdd( aSX3, { ;
	'D0H'                                                    ,; //X3_ARQUIVO
	'03'                                                     ,; //X3_ORDEM
	'D0H_IDDCF'                                              ,; //X3_CAMPO
	'C'                                                      ,; //X3_TIPO
	6                                                        ,; //X3_TAMANHO
	0                                                        ,; //X3_DECIMAL
	'Seq. Ident.'                                            ,; //X3_TITULO
	'Sec. Ident.'                                            ,; //X3_TITSPA
	'Ident. Seq.'                                            ,; //X3_TITENG
	'Sequência Identificadora'                               ,; //X3_DESCRIC
	'Secuencia Identificacion'                               ,; //X3_DESCSPA
	'Identification Sequence'                                ,; //X3_DESCENG
	''                                                       ,; //X3_PICTURE
	''                                                       ,; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +    ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +    ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)     ,; //X3_USADO
	''                                                       ,; //X3_RELACAO
	''                                                       ,; //X3_F3
	1                                                        ,; //X3_NIVEL
	Chr(254) + Chr(65)                                       ,; //X3_RESERV
	''                                                       ,; //X3_CHECK
	''                                                       ,; //X3_TRIGGER
	''                                                       ,; //X3_PROPRI
	'N'                                                      ,; //X3_BROWSE
	'A'                                                      ,; //X3_VISUAL
	'R'                                                      ,; //X3_CONTEXT
	''                                                       ,; //X3_OBRIGAT
	''                                                       ,; //X3_VLDUSER
	''                                                       ,; //X3_CBOX
	''                                                       ,; //X3_CBOXSPA
	''                                                       ,; //X3_CBOXENG
	''                                                       ,; //X3_PICTVAR
	''                                                       ,; //X3_WHEN
	''                                                       ,; //X3_INIBRW
	''                                                       ,; //X3_GRPSXG
	''                                                       ,; //X3_FOLDER
	'S'                                                      ,; //X3_PYME
	'N'                                                      ,; //X3_ORTOGRA
	'N'                                                      }) //X3_IDXFLD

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
Função que atualiza os registros das tabelas de conferência com um código de
conferência e avalia as tabelas D02 e D04 em busca de registros que possam ser
considerados duplicados devido aos novos índices únicos

@author  Guilherme A. Metzger
@since   04/09/2015
@version 1.0
/*/
//----------------------------------------------------------------------------------
Static Function UpdAtuCof()
Local aAreaSM0   := SM0->(GetArea())
Local lRet       := .T.
Local cEmpresa   := ''
Local lFirstFil  := .T.
Local cFilD01    := ''
Local cAliasMax  := ''
Local cAliasD01  := ''
Local cAliasD02  := ''
Local cAliasD04  := ''
Local cCodExped  := ''
Local cCodExpVz  := Space(TamSX3('D02_CODEXP')[1])
Local cPrdAnt    := ''
Local nRecAnt    := 0
Local nTotSep    := 0
Local nTotConf   := 0
Local nMaxD01    := 0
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
		RpcSetEnv(SM0->M0_CODIGO, FWGETCODFILIAL,/*cEnvUser*/,/*cEnvPass*/,'WMS',FunName(),{'DCF','SC9','SDB'})
		conout("Processando: Empresa: "+SM0->M0_CODIGO+" - Filial: "+SM0->M0_FILIAL+" - Codigo: "+FWGETCODFILIAL)

		cFilD01 := xFilial('D01')
		If lFirstFil .Or. !Empty(cFilD01)

			cQuery := "SELECT MAX(R_E_C_N_O_) RECNOD01 FROM "+RetSqlName('D01')+" WHERE D01_FILIAL ='"+cFilD01+"'"
			cQuery := ChangeQuery(cQuery)
			cAliasMax := GetNextAlias()
			DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasMax,.F.,.T.)
			nMaxD01 := (cAliasMax)->RECNOD01
			nMaxD01 := Iif(nMaxD01 == Nil,0,nMaxD01)
			(cAliasMax)->(DbCloseArea())

			nIniTran := 0

			While nIniTran <= nMaxD01

				conout("Processando D01 > "+AllTrim(Str(nIniTran))+" < "+AllTrim(Str(nIniTran+nMaxTran+1))+" - Hora: "+Time()+" - Segundos: "+AllTrim(Str(Seconds())))

				//Início da transação
				BeginTran()

				conout("Criando a tabela auxiliar D01")
				conout("Inicio: "+Time()+" - Segundos: "+AllTrim(Str(Seconds())))

				//Criação da tabela auxiliar
				cQuery := "SELECT R_E_C_N_O_ RECNOD01"
				cQuery +=  " FROM " + RetSqlName('D01')
				cQuery += " WHERE D01_FILIAL = '"+cFilD01+"'"
				cQuery +=   " AND D01_CODEXP = ' '"
				cQuery +=   " AND D_E_L_E_T_ = ' '"
				cQuery +=   " AND R_E_C_N_O_ > " + AllTrim(Str(nIniTran))
				cQuery +=   " AND R_E_C_N_O_ < " + AllTrim(Str(nIniTran+nMaxTran+1))
				cQuery += " ORDER BY D01_CARGA, D01_PEDIDO"
				cQuery := ChangeQuery(cQuery)
				cAliasD01 := GetNextAlias()
				DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasD01,.F.,.T.)

				conout("Abertura cursor: "+Time()+" - Segundos: "+AllTrim(Str(Seconds())))

				While lRet .And. (cAliasD01)->(!Eof())

					// Busca um novo código de expedição
					cCodExped := GetSX8Num('D01','D01_CODEXP')
					Iif(__lSX8,ConfirmSX8(),.T.)

					// Posiciona na D01 correspondente
					D01->(DbGoTo((cAliasD01)->RECNOD01))

					//----------------------------------------------------------------------------
					// Deverá avaliar a D02 e a D04 por causa do novo índice único destas tabelas,
					// já que da forma como os registros estão distribuídos ocasionará em erro de
					// chave duplicada ao acessar a rotina de conferência
					//----------------------------------------------------------------------------

					// Atualiza produtos por operador na conferência
					cQuery := "SELECT R_E_C_N_O_ RECNOD04, D04_CODOPE, D04_CODPRO, D04_LOTE, D04_SUBLOT, D04_QTCONF"
					cQuery +=  " FROM " + RetSqlName('D04') 
					cQuery += " WHERE D04_FILIAL = '"+xFilial('D04')+"'" 
					cQuery +=   " AND D04_CODEXP = '"+cCodExpVz+"'"
					cQuery +=   " AND D04_CARGA  = '"+D01->D01_CARGA+"'" 
					cQuery +=   " AND D04_PEDIDO = '"+D01->D01_PEDIDO+"'" 
					cQuery +=   " AND D_E_L_E_T_ = ' '"
					cQuery += " ORDER BY D04_CODOPE, D04_CODPRO, D04_LOTE, D04_SUBLOT"
					cQuery := ChangeQuery(cQuery)
					cAliasD04 := GetNextAlias()
					DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasD04,.F.,.T.)
					TcSetField(cAliasD04,'D04_QTCONF','N',TamSX3('D04_QTCONF')[1],TamSX3('D04_QTCONF')[2])
					While lRet .And. (cAliasD04)->(!Eof())
						// Se for o mesmo produto/lote/sublote
						If cPrdAnt == (cAliasD04)->D04_CODOPE+(cAliasD04)->D04_CODPRO+(cAliasD04)->D04_LOTE+(cAliasD04)->D04_SUBLOT
							// Deleta o registro duplicado
							lRet := UpdDelD04((cAliasD04)->RECNOD04)
							// Posiciona no registro anterior
							D04->(DbGoTo(nRecAnt))
							// Incrementa as quantidades
							RecLock('D04',.F.)
							D04->D04_QTCONF += (cAliasD04)->D04_QTCONF
							D04->(MsUnlock())
						Else
							// Na primeira passada ou se for um produto diferente do anterior, 
							// apenas atualiza o campo código conf. expedição e guarda as informações
							cPrdAnt := (cAliasD04)->D04_CODOPE+(cAliasD04)->D04_CODPRO+(cAliasD04)->D04_LOTE+(cAliasD04)->D04_SUBLOT
							nRecAnt := (cAliasD04)->RECNOD04
							// Posiciona no registro
							D04->(DbGoTo((cAliasD04)->RECNOD04))
							// Atualiza com o código conf. expedição
							RecLock('D04',.F.)
							D04->D04_CODEXP := cCodExped
							D04->(MsUnlock())
						EndIf
						(cAliasD04)->(DbSkip())
					EndDo
					(cAliasD04)->(DbCloseArea())
					cPrdAnt := ''
					// Atualiza operadores na conferência de carga/pedido
					cQuery := "UPDATE " + RetSqlName('D03')
					cQuery +=  " SET  D03_CODEXP = '"+cCodExped+"'"
					cQuery += " WHERE D03_FILIAL = '"+xFilial('D03')+"'"
					cQuery +=   " AND D03_CARGA  = '"+D01->D01_CARGA+"'"
					cQuery +=   " AND D03_PEDIDO = '"+D01->D01_PEDIDO+"'"
					cQuery +=   " AND D03_CODEXP = '"+cCodExpVz+"'"
					cQuery +=   " AND D_E_L_E_T_ = ' '"
					If TcSQLExec(cQuery) < 0
						MsgStop("Erro ao tentar atualizar a tabela D03:" + CRLF + TcSQLError())
						lRet := .F.
					EndIf
					// Atualiza produtos na conferência de carga/pedido
					cQuery := "SELECT R_E_C_N_O_ RECNOD02, D02_CODPRO, D02_LOTE, D02_SUBLOT, D02_QTSEPA, D02_QTCONF"
					cQuery +=  " FROM " + RetSqlName('D02') 
					cQuery += " WHERE D02_FILIAL = '"+xFilial('D02')+"'" 
					cQuery +=   " AND D02_CODEXP = '"+cCodExpVz+"'"
					cQuery +=   " AND D02_CARGA  = '"+D01->D01_CARGA+"'" 
					cQuery +=   " AND D02_PEDIDO = '"+D01->D01_PEDIDO+"'" 
					cQuery +=   " AND D_E_L_E_T_ = ' '"
					cQuery += " ORDER BY D02_CODPRO, D02_LOTE, D02_SUBLOT"
					cQuery := ChangeQuery(cQuery)
					cAliasD02 := GetNextAlias()
					DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasD02,.F.,.T.)
					TcSetField(cAliasD02,'D02_QTCONF','N',TamSX3('D02_QTCONF')[1],TamSX3('D02_QTCONF')[2])
					While lRet .And. (cAliasD02)->(!Eof())
						// Se for o mesmo produto/lote/sublote
						If cPrdAnt == (cAliasD02)->D02_CODPRO+(cAliasD02)->D02_LOTE+(cAliasD02)->D02_SUBLOT
							// Deleta o registro duplicado
							lRet := UpdDelD02((cAliasD02)->RECNOD02)
							// Posiciona no registro anterior
							D02->(DbGoTo(nRecAnt))
							// Incrementa as quantidades
							RecLock('D02',.F.)
							D02->D02_QTORIG += (cAliasD02)->D02_QTSEPA
							D02->D02_QTSEPA += (cAliasD02)->D02_QTSEPA
							D02->D02_QTCONF += (cAliasD02)->D02_QTCONF
							D02->(MsUnlock())
							// Campos totalizadores da conferência
							nTotSep  += (cAliasD02)->D02_QTSEPA
							nTotConf += (cAliasD02)->D02_QTCONF
						Else
							// Na primeira passada ou se for um produto diferente do anterior, 
							// apenas atualiza o campo código conf. expedição e guarda as informações
							cPrdAnt := (cAliasD02)->D02_CODPRO+(cAliasD02)->D02_LOTE+(cAliasD02)->D02_SUBLOT
							nRecAnt := (cAliasD02)->RECNOD02
							// Posiciona no registro
							D02->(DbGoTo((cAliasD02)->RECNOD02))
							// Atualiza com o código conf. expedição
							RecLock('D02',.F.)
							D02->D02_CODEXP := cCodExped
							D02->D02_QTORIG := (cAliasD02)->D02_QTSEPA
							D02->(MsUnlock())
							// Campos totalizadores da conferência
							nTotSep  += (cAliasD02)->D02_QTSEPA
							nTotConf += (cAliasD02)->D02_QTCONF
						EndIf
						(cAliasD02)->(DbSkip())
					EndDo
					(cAliasD02)->(DbCloseArea())
					cPrdAnt := ''
					// Atualiza conferência da carga/pedido
					RecLock('D01',.F.)
					D01->D01_CODEXP := cCodExped
					D01->D01_QTORIG := nTotSep
					D01->D01_QTSEPA := nTotSep
					D01->D01_QTCONF := nTotConf
					D01->(MsUnlock())
					// Zera os totalizadores para a próxima conferência
					nTotSep  := 0
					nTotConf := 0
					(cAliasD01)->(DbSkip())
				EndDo
				(cAliasD01)->(DbCloseArea())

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

		// Atualiza o índice único das tabelas de conferência e força a criação deles no banco
		UpdUnqIdx()

		lFirstFil := .F.
		SM0->(DbSkip())
	EndDo

	cTexto := 'Atualização dos registros das tabelas D01, D02, D03 e D04 executada com sucesso.'

	RestArea(aAreaSM0)
Return cTexto

//----------------------------------------------------------------------------------
/*/{Protheus.doc} UpdDelD02
Elimina um determinado registro da tabela D02 conforme o recno passado por parâmetro

@author  Guilherme A. Metzger
@since   04/09/2015
@version 1.0
/*/
//----------------------------------------------------------------------------------
Static Function UpdDelD02(nRecno)
Local aAreaD02 := D02->(GetArea())
Local lRet   := .T.
Local cQuery := ''

	cQuery := "DELETE FROM "+RetSqlName('D02')+" WHERE R_E_C_N_O_ = " + Str(nRecno)

	If TcSQLExec(cQuery) < 0
		MsgStop("Erro encontrado ao tentar excluir um registro duplicado da tabela D02:" + CRLF + TcSQLError())
		lRet := .F.
	EndIf

RestArea(aAreaD02)
Return lRet

//----------------------------------------------------------------------------------
/*/{Protheus.doc} UpdDelD04
Elimina um determinado registro da tabela D04 conforme o recno passado por parâmetro

@author  Guilherme A. Metzger
@since   04/09/2015
@version 1.0
/*/
//----------------------------------------------------------------------------------
Static Function UpdDelD04(nRecno)
Local aAreaD04 := D04->(GetArea())
Local lRet   := .T.
Local cQuery := ''

	cQuery := "DELETE FROM "+RetSqlName('D04')+" WHERE R_E_C_N_O_ = " + Str(nRecno)

	If TcSQLExec(cQuery) < 0
		MsgStop("Erro encontrado ao tentar excluir um registro duplicado da tabela D04:" + CRLF + TcSQLError())
		lRet := .F.
	EndIf

RestArea(aAreaD04)
Return lRet

//----------------------------------------------------------------------------------
/*/{Protheus.doc} UpdUnqIdx
Atualiza o índice único das tabelas de conferência e força a criação deles no banco

@author  Guilherme A. Metzger
@since   04/09/2015
@version 1.0
/*/
//----------------------------------------------------------------------------------
Static Function UpdUnqIdx()
Local aAreaAnt := GetArea()

	// Atualiza o campo X2_UNICO das tabelas de conferência
	SX2->(DbSetOrder(1)) // X2_CHAVE
	If SX2->(DbSeek('D01'))
		RecLock('SX2',.F.)
		SX2->X2_UNICO := 'D01_FILIAL+D01_CODEXP+D01_CARGA+D01_PEDIDO'
		SX2->(MsUnlock())
	EndIf
	If SX2->(DbSeek('D02'))
		RecLock('SX2',.F.)
		SX2->X2_UNICO := 'D02_FILIAL+D02_CODEXP+D02_CARGA+D02_PEDIDO+D02_PRDORI+D02_CODPRO+D02_LOTE+D02_SUBLOT'
		SX2->(MsUnlock())
	EndIf
	If SX2->(DbSeek('D03'))
		RecLock('SX2',.F.)
		SX2->X2_UNICO := 'D03_FILIAL+D03_CODEXP+D03_CARGA+D03_PEDIDO+D03_CODOPE'
		SX2->(MsUnlock())
	EndIf
	If SX2->(DbSeek('D04'))
		RecLock('SX2',.F.)
		SX2->X2_UNICO := 'D04_FILIAL+D04_CODEXP+D04_CARGA+D04_PEDIDO+D04_CODOPE+D04_PRDORI+D04_CODPRO+D04_LOTE+D04_SUBLOT'
		SX2->(MsUnlock())
	EndIf
	
	// Força o fechamento da área de trabalho das tabelas de conferência
	D01->(DbCloseArea())
	D02->(DbCloseArea())
	D03->(DbCloseArea())
	D04->(DbCloseArea())
	
	// Força a abertura da área de trabalho das tabelas de conferência
	// com objetivo de efetivar as alterações e realizar a criação
	// dos índices únicos
	DbSelectArea('D01')
	DbSelectArea('D02')
	DbSelectArea('D03')
	DbSelectArea('D04')

RestArea(aAreaAnt)
Return