#INCLUDE 'PROTHEUS.CH' 

#DEFINE X3_USADO_NAOUSADO '€€€€€€€€€€€€€€€'
#DEFINE X3_USADO_USADO '€€€€€€€€€€€€€€ '

//--------------------------------------------------------------------
// Função de update de dicionários para compatibilização
//--------------------------------------------------------------------
Function WMSU0029()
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
AAdd( aRet, 'WMSU0029')
AAdd( aRet, 'Ajustes da conferência de recebimento.')
AAdd( aRet, 'TSAGYC')
AAdd( aRet, '')
AAdd( aRet, {;
             {'Criação dos campos DCY_PRDORI e DCZ_PRDORI.',;
              'Alteração de índice e chave única das tabelas DCY e DCZ.',;
              'Alteração da descrição das tabelas DCW, DCX e DCY, e de deus respectivos índices.',;
              'Alteração da descrição dos campos DCW_EMBARQ, DCX_EMBARQ, DCY_EMBARQ e DCZ_EMBARQ.',;
              'Alteração do Valid e Combo Box do campo DCW_SITEMB.'};
            })
Return (aRet)

//--------------------------------------------------------------------
// Função de processamento da gravação do SX2 - Tabelas
//--------------------------------------------------------------------
Static Function UpdAtuSX2()
Local aSX2  := {}
Local cPath := ''

DbSelectArea('SX2')
SX2->(DbSetOrder(1)) //X2_CHAVE
SX2->(DbGoTop())
cPath := SX2->X2_PATH
cPath := Iif(Right(AllTrim(cPath), 1) <> "\", PadR(AllTrim(cPath) + "\", Len(cPath)), cPath)
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

//
// Tabela DCW
//
If SX2->(DbSeek('DCW'))
   AAdd( aSX2, { ;
         SX2->X2_CHAVE                                                           ,; //X2_CHAVE
         SX2->X2_PATH                                                            ,; //X2_PATH
         SX2->X2_ARQUIVO                                                         ,; //X2_ARQUIVO
         'Conferência do Recebimento'                                            ,; //X2_NOME
         'Conferencia del Recibo'                                                ,; //X2_NOMESPA
         'Conference of Receipt'                                                 ,; //X2_NOMEENG
         SX2->X2_DELET                                                           ,; //X2_DELET
         SX2->X2_MODO                                                            ,; //X2_MODO
         SX2->X2_TTS                                                             ,; //X2_TTS
         SX2->X2_ROTINA                                                          ,; //X2_ROTINA
         SX2->X2_PYME                                                            ,; //X2_PYME
         SX2->X2_UNICO                                                           ,; //X2_UNICO
         SX2->X2_MODOEMP                                                         ,; //X2_MODOEMP
         SX2->X2_MODOUN                                                          ,; //X2_MODOUN
         SX2->X2_MODULO                                                          ,; //X2_MODULO
         SX2->X2_SYSOBJ                                                          ,; //X2_SYSOBJ
         SX2->X2_USROBJ                                                          }) //X2_USROBJ
EndIf

//
// Tabela DCX
//
If SX2->(DbSeek('DCX'))
   AAdd( aSX2, { ;
         SX2->X2_CHAVE                                                           ,; //X2_CHAVE
         SX2->X2_PATH                                                            ,; //X2_PATH
         SX2->X2_ARQUIVO                                                         ,; //X2_ARQUIVO
         'Documentos do Recebimento'                                             ,; //X2_NOME
         'Documentos del Recibo'                                                 ,; //X2_NOMESPA
         'Documents of Receipt'                                                  ,; //X2_NOMEENG
         SX2->X2_DELET                                                           ,; //X2_DELET
         SX2->X2_MODO                                                            ,; //X2_MODO
         SX2->X2_TTS                                                             ,; //X2_TTS
         SX2->X2_ROTINA                                                          ,; //X2_ROTINA
         SX2->X2_PYME                                                            ,; //X2_PYME
         SX2->X2_UNICO                                                           ,; //X2_UNICO
         SX2->X2_MODOEMP                                                         ,; //X2_MODOEMP
         SX2->X2_MODOUN                                                          ,; //X2_MODOUN
         SX2->X2_MODULO                                                          ,; //X2_MODULO
         SX2->X2_SYSOBJ                                                          ,; //X2_SYSOBJ
         SX2->X2_USROBJ                                                          }) //X2_USROBJ
EndIf

//
// Tabela DCY
//
If SX2->(DbSeek('DCY'))
   AAdd( aSX2, { ;
         SX2->X2_CHAVE                                                           ,; //X2_CHAVE
         SX2->X2_PATH                                                            ,; //X2_PATH
         SX2->X2_ARQUIVO                                                         ,; //X2_ARQUIVO
         'Itens do Recebimento'                                                  ,; //X2_NOME
         'Items del Recibo'                                                      ,; //X2_NOMESPA
         'Items of Receipt'                                                      ,; //X2_NOMEENG
         SX2->X2_DELET                                                           ,; //X2_DELET
         SX2->X2_MODO                                                            ,; //X2_MODO
         SX2->X2_TTS                                                             ,; //X2_TTS
         SX2->X2_ROTINA                                                          ,; //X2_ROTINA
         SX2->X2_PYME                                                            ,; //X2_PYME
         'DCY_FILIAL+DCY_EMBARQ+DCY_PRDORI+DCY_PROD+DCY_LOTE+DCY_SUBLOT'         ,; //X2_UNICO
         SX2->X2_MODOEMP                                                         ,; //X2_MODOEMP
         SX2->X2_MODOUN                                                          ,; //X2_MODOUN
         SX2->X2_MODULO                                                          ,; //X2_MODULO
         SX2->X2_SYSOBJ                                                          ,; //X2_SYSOBJ
         SX2->X2_USROBJ                                                          }) //X2_USROBJ
EndIf

//
// Tabela DCZ
//
If SX2->(DbSeek('DCZ'))
   AAdd( aSX2, { ;
         SX2->X2_CHAVE                                                           ,; //X2_CHAVE
         SX2->X2_PATH                                                            ,; //X2_PATH
         SX2->X2_ARQUIVO                                                         ,; //X2_ARQUIVO
         SX2->X2_NOME                                                            ,; //X2_NOME
         SX2->X2_NOMESPA                                                         ,; //X2_NOMESPA
         SX2->X2_NOMEENG                                                         ,; //X2_NOMEENG
         SX2->X2_DELET                                                           ,; //X2_DELET
         SX2->X2_MODO                                                            ,; //X2_MODO
         SX2->X2_TTS                                                             ,; //X2_TTS
         SX2->X2_ROTINA                                                          ,; //X2_ROTINA
         SX2->X2_PYME                                                            ,; //X2_PYME
         'DCZ_FILIAL+DCZ_EMBARQ+DCZ_OPER+DCZ_PRDORI+DCZ_PROD+DCZ_LOTE+DCZ_SUBLOT',; //X2_UNICO
         SX2->X2_MODOEMP                                                         ,; //X2_MODOEMP
         SX2->X2_MODOUN                                                          ,; //X2_MODOUN
         SX2->X2_MODULO                                                          ,; //X2_MODULO
         SX2->X2_SYSOBJ                                                          ,; //X2_SYSOBJ
         SX2->X2_USROBJ                                                          }) //X2_USROBJ
EndIf

Return aSX2

//--------------------------------------------------------------------
// Função de processamento da gravação do SIX - Índices
//--------------------------------------------------------------------
Static Function UpdAtuSIX()
Local aSIX := {}

SIX->(DbSetOrder(1)) //INDICE+ORDEM

//
// Tabela DCY
//
AAdd( aSIX, { ;
      'DCY'                                                                      ,; //INDICE
      '1'                                                                        ,; //ORDEM
      'DCY_FILIAL+DCY_EMBARQ+DCY_PRDORI+DCY_PROD+DCY_LOTE+DCY_SUBLOT'            ,; //CHAVE
      'Recebimento + Prd. Origem + Produto + Lote + Sub-Lote'                    ,; //DESCRICAO
      'Recibo + Prd. Origen + Producto + Lote + Sublote'                         ,; //DESCSPA
      'Receipt + Prd. Origin + Product + Lot + Sub-Lot'                          ,; //DESCENG
      'S'                                                                        ,; //PROPRI
      ''                                                                         ,; //F3
      '1'                                                                        ,; //NICKNAME
      'S'                                                                        }) //SHOWPESQ

AAdd( aSIX, { ;
      'DCY'                                                                      ,; //INDICE
      '2'                                                                        ,; //ORDEM
      'DCY_FILIAL+DCY_EMBARQ+DCY_PRDORI+DCY_LOTE+DCY_SUBLOT+DCY_PROD'            ,; //CHAVE
      'Recebimento + Prd. Origem + Lote + Sub-Lote + Produto'                    ,; //DESCRICAO
      'Recibo + Prd. Origen + Lote + Sublote + Producto'                         ,; //DESCSPA
      'Receipt + Prd. Origin + Lot + Sub-Lot + Product'                          ,; //DESCENG
      'S'                                                                        ,; //PROPRI
      ''                                                                         ,; //F3
      '2'                                                                        ,; //NICKNAME
      'S'                                                                        }) //SHOWPESQ

//
// Tabela DCZ
//
AAdd( aSIX, { ;
      'DCZ'                                                                      ,; //INDICE
      '1'                                                                        ,; //ORDEM
      'DCZ_FILIAL+DCZ_EMBARQ+DCZ_OPER+DCZ_PRDORI+DCZ_PROD+DCZ_LOTE+DCZ_SUBLOT'   ,; //CHAVE
      'Recebimento + Operador + Prd. Origem + Produto + Lote + Sub-Lote'         ,; //DESCRICAO
      'Recibo + Operador + Prd. Origen + Producto + Lote + Sublote'              ,; //DESCSPA
      'Receipt + Operator + Prd. Origin + Product + Lot + Sub-Lot'               ,; //DESCENG
      'S'                                                                        ,; //PROPRI
      ''                                                                         ,; //F3
      '1'                                                                        ,; //NICKNAME
      'S'                                                                        }) //SHOWPESQ

AAdd( aSIX, { ;
      'DCZ'                                                                      ,; //INDICE
      '2'                                                                        ,; //ORDEM
      'DCZ_FILIAL+DCZ_EMBARQ+DCZ_PRDORI+DCZ_LOTE+DCZ_SUBLOT+DCZ_PROD'            ,; //CHAVE
      'Recebimento + Prd. Origem + Lote + Sub-Lote + Produto'                    ,; //DESCRICAO
      'Recibo + Prd. Origen + Lote + Sublote + Producto'                         ,; //DESCSPA
      'Receipt + Prd. Origin + Lot + Sub-Lot + Product'                          ,; //DESCENG
      'S'                                                                        ,; //PROPRI
      ''                                                                         ,; //F3
      '2'                                                                        ,; //NICKNAME
      'S'                                                                        }) //SHOWPESQ

//O gerenciador de updates WMSUMAIN não está preparado para atualizar
//índices que não tiveram sua chave alterada.
//Por isso os índices a seguir serão alterados de forma diferente porque
//apenas a descrição mudou.
If SIX->(DbSeek('DCW1'))
   RecLock('SIX')
   SIX->DESCRICAO := 'Recebimento'
   SIX->DESCSPA   := 'Recibo'
   SIX->DESCENG   := 'Receipt'
   SIX->(MsUnlock())
EndIf

If SIX->(DbSeek('DCX1'))
   RecLock('SIX')
   SIX->DESCRICAO := 'Recebimento + Documento + Serie + Fornecedor + Loja'
   SIX->DESCSPA   := 'Recibo + Documento + Serie + Proveedor + Tienda'
   SIX->DESCENG   := 'Receipt + Document + Series + Supplier + Store'
   SIX->(MsUnlock())
EndIf

If SIX->(DbSeek('DCZ3'))
   RecLock('SIX')
   SIX->DESCRICAO := 'Recebimento + Produto + Lote + Sub-Lote + Operador'
   SIX->DESCSPA   := 'Recibo + Producto + Lote + Sublote + Operador'
   SIX->DESCENG   := 'Receipt + Product + Lot + Sub-Lot + Operator'
   SIX->(MsUnlock())
EndIf

If SIX->(DbSeek('DCZ4'))
   RecLock('SIX')
   SIX->DESCRICAO := 'Operador + Recebimento + Produto + Lote + Sub-Lote'
   SIX->DESCSPA   := 'Operador + Recibo + Producto + Lote + Sublote'
   SIX->DESCENG   := 'Operator + Receipt + Product + Lot + Sub-Lot'
   SIX->(MsUnlock())
EndIf

Return aSIX

//--------------------------------------------------------------------
// Função de processamento da gravação do SX3 - Campos
//--------------------------------------------------------------------
Static Function UpdAtuSX3()
Local aSX3 := {}

SX3->(DbSetOrder(2)) //X3_CAMPO

//
// Campos Tabela DCW
//
If SX3->(DbSeek('DCW_EMBARQ'))
   AAdd( aSX3, { ;
         SX3->X3_ARQUIVO                                                         ,; //X3_ARQUIVO
         SX3->X3_ORDEM                                                           ,; //X3_ORDEM
         SX3->X3_CAMPO                                                           ,; //X3_CAMPO
         SX3->X3_TIPO                                                            ,; //X3_TIPO
         SX3->X3_TAMANHO                                                         ,; //X3_TAMANHO
         SX3->X3_DECIMAL                                                         ,; //X3_DECIMAL
         'Recebimento'                                                           ,; //X3_TITULO
         'Recibo'                                                                ,; //X3_TITSPA
         'Receipt'                                                               ,; //X3_TITENG
         'Número do Recebimento'                                                 ,; //X3_DESCRIC
         'Numero de Recibo'                                                      ,; //X3_DESCSPA
         'Receipt Number'                                                        ,; //X3_DESCENG
         SX3->X3_PICTURE                                                         ,; //X3_PICTURE
         SX3->X3_VALID                                                           ,; //X3_VALID
         SX3->X3_USADO                                                           ,; //X3_USADO
         SX3->X3_RELACAO                                                         ,; //X3_RELACAO
         SX3->X3_F3                                                              ,; //X3_F3
         SX3->X3_NIVEL                                                           ,; //X3_NIVEL
         SX3->X3_RESERV                                                          ,; //X3_RESERV
         SX3->X3_CHECK                                                           ,; //X3_CHECK
         SX3->X3_TRIGGER                                                         ,; //X3_TRIGGER
         SX3->X3_PROPRI                                                          ,; //X3_PROPRI
         SX3->X3_BROWSE                                                          ,; //X3_BROWSE
         SX3->X3_VISUAL                                                          ,; //X3_VISUAL
         SX3->X3_CONTEXT                                                         ,; //X3_CONTEXT
         SX3->X3_OBRIGAT                                                         ,; //X3_OBRIGAT
         SX3->X3_VLDUSER                                                         ,; //X3_VLDUSER
         SX3->X3_CBOX                                                            ,; //X3_CBOX
         SX3->X3_CBOXSPA                                                         ,; //X3_CBOXSPA
         SX3->X3_CBOXENG                                                         ,; //X3_CBOXENG
         SX3->X3_PICTVAR                                                         ,; //X3_PICTVAR
         SX3->X3_WHEN                                                            ,; //X3_WHEN
         SX3->X3_INIBRW                                                          ,; //X3_INIBRW
         SX3->X3_GRPSXG                                                          ,; //X3_GRPSXG
         SX3->X3_FOLDER                                                          ,; //X3_FOLDER
         SX3->X3_PYME                                                            ,; //X3_PYME
         SX3->X3_ORTOGRA                                                         ,; //X3_ORTOGRA
         SX3->X3_IDXFLD                                                          }) //X3_IDXFLD
EndIf

If SX3->(DbSeek('DCW_SITEMB'))
   AAdd( aSX3, { ;
         SX3->X3_ARQUIVO                                                         ,; //X3_ARQUIVO
         SX3->X3_ORDEM                                                           ,; //X3_ORDEM
         SX3->X3_CAMPO                                                           ,; //X3_CAMPO
         SX3->X3_TIPO                                                            ,; //X3_TIPO
         SX3->X3_TAMANHO                                                         ,; //X3_TAMANHO
         SX3->X3_DECIMAL                                                         ,; //X3_DECIMAL
         SX3->X3_TITULO                                                          ,; //X3_TITULO
         SX3->X3_TITSPA                                                          ,; //X3_TITSPA
         SX3->X3_TITENG                                                          ,; //X3_TITENG
         SX3->X3_DESCRIC                                                         ,; //X3_DESCRIC
         SX3->X3_DESCSPA                                                         ,; //X3_DESCSPA
         SX3->X3_DESCENG                                                         ,; //X3_DESCENG
         SX3->X3_PICTURE                                                         ,; //X3_PICTURE
         'Pertence("1234")'                                                      ,; //X3_VALID
         SX3->X3_USADO                                                           ,; //X3_USADO
         SX3->X3_RELACAO                                                         ,; //X3_RELACAO
         SX3->X3_F3                                                              ,; //X3_F3
         SX3->X3_NIVEL                                                           ,; //X3_NIVEL
         SX3->X3_RESERV                                                          ,; //X3_RESERV
         SX3->X3_CHECK                                                           ,; //X3_CHECK
         SX3->X3_TRIGGER                                                         ,; //X3_TRIGGER
         SX3->X3_PROPRI                                                          ,; //X3_PROPRI
         SX3->X3_BROWSE                                                          ,; //X3_BROWSE
         SX3->X3_VISUAL                                                          ,; //X3_VISUAL
         SX3->X3_CONTEXT                                                         ,; //X3_CONTEXT
         SX3->X3_OBRIGAT                                                         ,; //X3_OBRIGAT
         SX3->X3_VLDUSER                                                         ,; //X3_VLDUSER
         '1=Nao iniciado;2=Em andamento;3=Conferido;4=Conferido com divergencia' ,; //X3_CBOX
         '1=No iniciado;2=En proceso;3=Verificado;4=Verificado con la divergencia',; //X3_CBOXSPA
         '1=Not started;2=In progress;3=Checked;4=Checked with divergence'       ,; //X3_CBOXENG
         SX3->X3_PICTVAR                                                         ,; //X3_PICTVAR
         SX3->X3_WHEN                                                            ,; //X3_WHEN
         SX3->X3_INIBRW                                                          ,; //X3_INIBRW
         SX3->X3_GRPSXG                                                          ,; //X3_GRPSXG
         SX3->X3_FOLDER                                                          ,; //X3_FOLDER
         SX3->X3_PYME                                                            ,; //X3_PYME
         SX3->X3_ORTOGRA                                                         ,; //X3_ORTOGRA
         SX3->X3_IDXFLD                                                          }) //X3_IDXFLD
EndIf

//
// Campos Tabela DCX
//
If SX3->(DbSeek('DCX_EMBARQ'))
   AAdd( aSX3, { ;
         SX3->X3_ARQUIVO                                                         ,; //X3_ARQUIVO
         SX3->X3_ORDEM                                                           ,; //X3_ORDEM
         SX3->X3_CAMPO                                                           ,; //X3_CAMPO
         SX3->X3_TIPO                                                            ,; //X3_TIPO
         SX3->X3_TAMANHO                                                         ,; //X3_TAMANHO
         SX3->X3_DECIMAL                                                         ,; //X3_DECIMAL
         'Recebimento'                                                           ,; //X3_TITULO
         'Recibo'                                                                ,; //X3_TITSPA
         'Receipt'                                                               ,; //X3_TITENG
         'Número do Recebimento'                                                 ,; //X3_DESCRIC
         'Numero de Recibo'                                                      ,; //X3_DESCSPA
         'Receipt Number'                                                        ,; //X3_DESCENG
         SX3->X3_PICTURE                                                         ,; //X3_PICTURE
         SX3->X3_VALID                                                           ,; //X3_VALID
         SX3->X3_USADO                                                           ,; //X3_USADO
         SX3->X3_RELACAO                                                         ,; //X3_RELACAO
         SX3->X3_F3                                                              ,; //X3_F3
         SX3->X3_NIVEL                                                           ,; //X3_NIVEL
         SX3->X3_RESERV                                                          ,; //X3_RESERV
         SX3->X3_CHECK                                                           ,; //X3_CHECK
         SX3->X3_TRIGGER                                                         ,; //X3_TRIGGER
         SX3->X3_PROPRI                                                          ,; //X3_PROPRI
         SX3->X3_BROWSE                                                          ,; //X3_BROWSE
         SX3->X3_VISUAL                                                          ,; //X3_VISUAL
         SX3->X3_CONTEXT                                                         ,; //X3_CONTEXT
         SX3->X3_OBRIGAT                                                         ,; //X3_OBRIGAT
         SX3->X3_VLDUSER                                                         ,; //X3_VLDUSER
         SX3->X3_CBOX                                                            ,; //X3_CBOX
         SX3->X3_CBOXSPA                                                         ,; //X3_CBOXSPA
         SX3->X3_CBOXENG                                                         ,; //X3_CBOXENG
         SX3->X3_PICTVAR                                                         ,; //X3_PICTVAR
         SX3->X3_WHEN                                                            ,; //X3_WHEN
         SX3->X3_INIBRW                                                          ,; //X3_INIBRW
         SX3->X3_GRPSXG                                                          ,; //X3_GRPSXG
         SX3->X3_FOLDER                                                          ,; //X3_FOLDER
         SX3->X3_PYME                                                            ,; //X3_PYME
         SX3->X3_ORTOGRA                                                         ,; //X3_ORTOGRA
         SX3->X3_IDXFLD                                                          }) //X3_IDXFLD
EndIf

//
// Campos Tabela DCY
//
If !SX3->(DbSeek('DCY_PRDORI'))
   AAdd( aSX3, { ;
         'DCY'                                                                   ,; //X3_ARQUIVO
         '09'                                                                    ,; //X3_ORDEM
         'DCY_PRDORI'                                                            ,; //X3_CAMPO
         'C'                                                                     ,; //X3_TIPO
         15                                                                      ,; //X3_TAMANHO
         0                                                                       ,; //X3_DECIMAL
         'Prd. Origem'                                                           ,; //X3_TITULO
         'Prd. Origem'                                                           ,; //X3_TITSPA
         'Prd. Origem'                                                           ,; //X3_TITENG
         'Produto Origem'                                                        ,; //X3_DESCRIC
         'Produto Origem'                                                        ,; //X3_DESCSPA
         'Produto Origem'                                                        ,; //X3_DESCENG
         '@!'                                                                    ,; //X3_PICTURE
         ''                                                                      ,; //X3_VALID
         Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
         Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
         Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)                    ,; //X3_USADO
         ''                                                                      ,; //X3_RELACAO
         ''                                                                      ,; //X3_F3
         1                                                                       ,; //X3_NIVEL
         Chr(254) + Chr(192)                                                     ,; //X3_RESERV
         ''                                                                      ,; //X3_CHECK
         ''                                                                      ,; //X3_TRIGGER
         ''                                                                      ,; //X3_PROPRI
         'S'                                                                     ,; //X3_BROWSE
         'A'                                                                     ,; //X3_VISUAL
         'R'                                                                     ,; //X3_CONTEXT
         ''                                                                      ,; //X3_OBRIGAT
         ''                                                                      ,; //X3_VLDUSER
         ''                                                                      ,; //X3_CBOX
         ''                                                                      ,; //X3_CBOXSPA
         ''                                                                      ,; //X3_CBOXENG
         ''                                                                      ,; //X3_PICTVAR
         ''                                                                      ,; //X3_WHEN
         ''                                                                      ,; //X3_INIBRW
         '30'                                                                    ,; //X3_GRPSXG
         ''                                                                      ,; //X3_FOLDER
         ''                                                                      ,; //X3_PYME
         'N'                                                                     ,; //X3_ORTOGRA
         'N'                                                                     }) //X3_IDXFLD
EndIf

If SX3->(DbSeek('DCY_EMBARQ'))
   AAdd( aSX3, { ;
         SX3->X3_ARQUIVO                                                         ,; //X3_ARQUIVO
         SX3->X3_ORDEM                                                           ,; //X3_ORDEM
         SX3->X3_CAMPO                                                           ,; //X3_CAMPO
         SX3->X3_TIPO                                                            ,; //X3_TIPO
         SX3->X3_TAMANHO                                                         ,; //X3_TAMANHO
         SX3->X3_DECIMAL                                                         ,; //X3_DECIMAL
         'Recebimento'                                                           ,; //X3_TITULO
         'Recibo'                                                                ,; //X3_TITSPA
         'Receipt'                                                               ,; //X3_TITENG
         'Número do Recebimento'                                                 ,; //X3_DESCRIC
         'Numero de Recibo'                                                      ,; //X3_DESCSPA
         'Receipt Number'                                                        ,; //X3_DESCENG
         SX3->X3_PICTURE                                                         ,; //X3_PICTURE
         SX3->X3_VALID                                                           ,; //X3_VALID
         SX3->X3_USADO                                                           ,; //X3_USADO
         SX3->X3_RELACAO                                                         ,; //X3_RELACAO
         SX3->X3_F3                                                              ,; //X3_F3
         SX3->X3_NIVEL                                                           ,; //X3_NIVEL
         SX3->X3_RESERV                                                          ,; //X3_RESERV
         SX3->X3_CHECK                                                           ,; //X3_CHECK
         SX3->X3_TRIGGER                                                         ,; //X3_TRIGGER
         SX3->X3_PROPRI                                                          ,; //X3_PROPRI
         SX3->X3_BROWSE                                                          ,; //X3_BROWSE
         SX3->X3_VISUAL                                                          ,; //X3_VISUAL
         SX3->X3_CONTEXT                                                         ,; //X3_CONTEXT
         SX3->X3_OBRIGAT                                                         ,; //X3_OBRIGAT
         SX3->X3_VLDUSER                                                         ,; //X3_VLDUSER
         SX3->X3_CBOX                                                            ,; //X3_CBOX
         SX3->X3_CBOXSPA                                                         ,; //X3_CBOXSPA
         SX3->X3_CBOXENG                                                         ,; //X3_CBOXENG
         SX3->X3_PICTVAR                                                         ,; //X3_PICTVAR
         SX3->X3_WHEN                                                            ,; //X3_WHEN
         SX3->X3_INIBRW                                                          ,; //X3_INIBRW
         SX3->X3_GRPSXG                                                          ,; //X3_GRPSXG
         SX3->X3_FOLDER                                                          ,; //X3_FOLDER
         SX3->X3_PYME                                                            ,; //X3_PYME
         SX3->X3_ORTOGRA                                                         ,; //X3_ORTOGRA
         SX3->X3_IDXFLD                                                          }) //X3_IDXFLD
EndIf

//
// Campos Tabela DCZ
//
If !SX3->(DbSeek('DCZ_PRDORI'))
   AAdd( aSX3, { ;
         'DCZ'                                                                   ,; //X3_ARQUIVO
         '10'                                                                    ,; //X3_ORDEM
         'DCZ_PRDORI'                                                            ,; //X3_CAMPO
         'C'                                                                     ,; //X3_TIPO
         15                                                                      ,; //X3_TAMANHO
         0                                                                       ,; //X3_DECIMAL
         'Prd. Origem'                                                           ,; //X3_TITULO
         'Prd. Origem'                                                           ,; //X3_TITSPA
         'Prd. Origem'                                                           ,; //X3_TITENG
         'Produto Origem'                                                        ,; //X3_DESCRIC
         'Produto Origem'                                                        ,; //X3_DESCSPA
         'Produto Origem'                                                        ,; //X3_DESCENG
         '@!'                                                                    ,; //X3_PICTURE
         ''                                                                      ,; //X3_VALID
         Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
         Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
         Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)                    ,; //X3_USADO
         ''                                                                      ,; //X3_RELACAO
         ''                                                                      ,; //X3_F3
         1                                                                       ,; //X3_NIVEL
         Chr(254) + Chr(192)                                                     ,; //X3_RESERV
         ''                                                                      ,; //X3_CHECK
         ''                                                                      ,; //X3_TRIGGER
         ''                                                                      ,; //X3_PROPRI
         'S'                                                                     ,; //X3_BROWSE
         'A'                                                                     ,; //X3_VISUAL
         'R'                                                                     ,; //X3_CONTEXT
         ''                                                                      ,; //X3_OBRIGAT
         ''                                                                      ,; //X3_VLDUSER
         ''                                                                      ,; //X3_CBOX
         ''                                                                      ,; //X3_CBOXSPA
         ''                                                                      ,; //X3_CBOXENG
         ''                                                                      ,; //X3_PICTVAR
         ''                                                                      ,; //X3_WHEN
         ''                                                                      ,; //X3_INIBRW
         '30'                                                                    ,; //X3_GRPSXG
         ''                                                                      ,; //X3_FOLDER
         ''                                                                      ,; //X3_PYME
         'N'                                                                     ,; //X3_ORTOGRA
         'N'                                                                     }) //X3_IDXFLD
EndIf

If SX3->(DbSeek('DCZ_EMBARQ'))
   AAdd( aSX3, { ;
         SX3->X3_ARQUIVO                                                         ,; //X3_ARQUIVO
         SX3->X3_ORDEM                                                           ,; //X3_ORDEM
         SX3->X3_CAMPO                                                           ,; //X3_CAMPO
         SX3->X3_TIPO                                                            ,; //X3_TIPO
         SX3->X3_TAMANHO                                                         ,; //X3_TAMANHO
         SX3->X3_DECIMAL                                                         ,; //X3_DECIMAL
         'Recebimento'                                                           ,; //X3_TITULO
         'Recibo'                                                                ,; //X3_TITSPA
         'Receipt'                                                               ,; //X3_TITENG
         'Número do Recebimento'                                                 ,; //X3_DESCRIC
         'Numero de Recibo'                                                      ,; //X3_DESCSPA
         'Receipt Number'                                                        ,; //X3_DESCENG
         SX3->X3_PICTURE                                                         ,; //X3_PICTURE
         SX3->X3_VALID                                                           ,; //X3_VALID
         SX3->X3_USADO                                                           ,; //X3_USADO
         SX3->X3_RELACAO                                                         ,; //X3_RELACAO
         SX3->X3_F3                                                              ,; //X3_F3
         SX3->X3_NIVEL                                                           ,; //X3_NIVEL
         SX3->X3_RESERV                                                          ,; //X3_RESERV
         SX3->X3_CHECK                                                           ,; //X3_CHECK
         SX3->X3_TRIGGER                                                         ,; //X3_TRIGGER
         SX3->X3_PROPRI                                                          ,; //X3_PROPRI
         SX3->X3_BROWSE                                                          ,; //X3_BROWSE
         SX3->X3_VISUAL                                                          ,; //X3_VISUAL
         SX3->X3_CONTEXT                                                         ,; //X3_CONTEXT
         SX3->X3_OBRIGAT                                                         ,; //X3_OBRIGAT
         SX3->X3_VLDUSER                                                         ,; //X3_VLDUSER
         SX3->X3_CBOX                                                            ,; //X3_CBOX
         SX3->X3_CBOXSPA                                                         ,; //X3_CBOXSPA
         SX3->X3_CBOXENG                                                         ,; //X3_CBOXENG
         SX3->X3_PICTVAR                                                         ,; //X3_PICTVAR
         SX3->X3_WHEN                                                            ,; //X3_WHEN
         SX3->X3_INIBRW                                                          ,; //X3_INIBRW
         SX3->X3_GRPSXG                                                          ,; //X3_GRPSXG
         SX3->X3_FOLDER                                                          ,; //X3_FOLDER
         SX3->X3_PYME                                                            ,; //X3_PYME
         SX3->X3_ORTOGRA                                                         ,; //X3_ORTOGRA
         SX3->X3_IDXFLD                                                          }) //X3_IDXFLD
EndIf

Return aSX3

//--------------------------------------------------------------------
// Função de processamento de rotinas customizadas de atualização
//--------------------------------------------------------------------
Static Function UpdAtuRot()
Local aRot := {}

AAdd( aRot, {|| UpdHlp()   })
AAdd( aRot, {|| UpdAtuCmp()})

Return (aRot)

//--------------------------------------------------------------------
// Função para efetuar a atualização dos HELPS da tabela DC3
//--------------------------------------------------------------------
Static Function UpdHlp()
   Local cTexto   := ''
   Local aHelpPor :={}
   Local aHelpEng :={}
   Local aHelpSpa :={}

   conout('Atualizando Help do campo DCY_PRDORI')

   aHelpPor := {'Código do produto origem.'}
   aHelpSpa := {'Codigo del producto origin.'}
   aHelpEng := {'Product origin code.'}
   PutHelp( 'PDCY_PRDORI', aHelpPor, aHelpEng, aHelpSpa, .T. )

   conout('Atualizando Help do campo DCZ_PRDORI')

   aHelpPor := {'Código do produto origem.'}
   aHelpSpa := {'Codigo del producto origin.'}
   aHelpEng := {'Product origin code.'}
   PutHelp( 'PDCZ_PRDORI', aHelpPor, aHelpEng, aHelpSpa, .T. )

   cTexto += 'Atualizado Help dos campos DCY_PRDORI e DCZ_PRDORI'

Return cTexto

//--------------------------------------------------------------------
// Função para efetuar a atualização da tabela DC3
//--------------------------------------------------------------------
Static Function UpdAtuCmp()
Local aAreaAnt   := GetArea()
Local aAreaSM0   := SM0->(GetArea())
Local cQuery     := ''
Local cTexto     := ''
Local cEmpresa   := ''
Local cFilDCY    := ''
Local cFilDCZ    := ''
Local lFistFil   := .T. //Define se é a primeira filial

   oProcess:IncRegua2( "Atualizando tabelas DCY e DCZ ..." )

   //-- Recuperando a empresa atual posicionada na SM0
   cEmpresa := SM0->M0_CODIGO
   //-- Deve percorrer todas as filiais da empresa
   SM0->(DbSetOrder(1))
   SM0->(DbSeek(cEmpresa))

   While SM0->(!Eof()) .And. SM0->M0_CODIGO == cEmpresa

      //-- Preparando o ambiente para processar esta filial
      RpcSetEnv(SM0->M0_CODIGO, FWGETCODFILIAL,/*cEnvUser*/,/*cEnvPass*/,/*cEnvMod*/'WMS',/*cFunName*/,{'DCY','DCZ'})
      conout("Processando: Empresa: "+SM0->M0_CODIGO+" - Filial: "+SM0->M0_FILIAL+" - Codigo: "+FWGETCODFILIAL)
      cFilAnt := FWGETCODFILIAL

      DbSelectArea('DCY')
      cFilDCY := xFilial('DCY')
      DbSelectArea('DCZ')
      cFilDCZ := xFilial('DCZ')

      If lFistFil .Or. !Empty(cFilDCY)

         conout("Inicio: "+Time()+" - Segundos: "+AllTrim(Str(Seconds())))

         BeginTran()

         conout("Atualizando campo DCY_PRDORI")

         cQuery := "UPDATE " + RetSqlName('DCY')
         cQuery += " SET DCY_PRDORI     = DCY_PROD"
         cQuery +=   " WHERE DCY_FILIAL = '"+cFilDCY+"'"
         cQuery +=   " AND DCY_PRDORI   = '"+Space(Len(DCY->DCY_PROD))+"'"
         If ( TcSqlExec(cQuery) <> 0 )
            DisarmTransaction()
            UserException( TCSQLError() )
         EndIf

         EndTran()

         conout("Final: "+Time()+" - Segundos: "+AllTrim(Str(Seconds())))

      EndIf

      If lFistFil .Or. !Empty(cFilDCZ)

         conout("Inicio: "+Time()+" - Segundos: "+AllTrim(Str(Seconds())))

         BeginTran()

         conout("Atualizando campo DCZ_PRDORI")

         cQuery := "UPDATE " + RetSqlName('DCZ')
         cQuery += " SET DCZ_PRDORI     = DCZ_PROD"
         cQuery +=   " WHERE DCZ_FILIAL = '"+cFilDCZ+"'"
         cQuery +=   " AND DCZ_PRDORI   = '"+Space(Len(DCZ->DCZ_PROD))+"'"
         If ( TcSqlExec(cQuery) <> 0 )
            DisarmTransaction()
            UserException( TCSQLError() )
         EndIf

         EndTran()

         conout("Final: "+Time()+" - Segundos: "+AllTrim(Str(Seconds())))

      EndIf

      lFistFil := .F.
      SM0->(DbSkip())
   EndDo

   RestArea(aAreaSM0)
   RestArea(aAreaAnt)

   cTexto += "Atualizado o valor do campo DCY_PRDORI e DCZ_PRDORI"

Return cTexto