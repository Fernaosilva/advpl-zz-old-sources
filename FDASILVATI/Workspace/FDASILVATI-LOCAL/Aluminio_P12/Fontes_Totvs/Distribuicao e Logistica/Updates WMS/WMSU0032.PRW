#INCLUDE 'PROTHEUS.CH' 

//--------------------------------------------------------------------
// Função de update de dicionários para compatibilização
//--------------------------------------------------------------------
Function WMSU0032()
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

//aRet[01] := UpdAtuSX2()
//aRet[02] := UpdAtuSIX()
  aRet[03] := UpdAtuSX3()
//aRet[04] := UpdAtuSX5()
  aRet[05] := UpdAtuSX7()
//aRet[06] := UpdAtuSX9()
//aRet[07] := UpdAtuSXA()
//aRet[08] := UpdAtuSXB()
//aRet[09] := UpdAtuSX6()
//aRet[10] := UpdAtuRot()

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
AAdd( aRet, 'WMSU0032')
AAdd( aRet, 'Criação de campos para sugestão de serviços WMS.')
AAdd( aRet, 'TTKZKM')
AAdd( aRet, '')
AAdd( aRet, {;
             {'Criação de campos no cadastro de complemento de produtos para sugestão de serviço e endereço WMS nos processos de entrada, saída e movimentação interna.'};
            })

Return (aRet)


//--------------------------------------------------------------------
// Função de processamento da gravação do SX3 - Campos
//--------------------------------------------------------------------
Static Function UpdAtuSX3()
Local aSX3 := {}

//
// Campos Tabela SB5
//
aAdd( aSX3, { ;
   'SB5'                                                  ,; //X3_ARQUIVO
   'G8'                                                   ,; //X3_ORDEM
   'B5_SERVENT'                                           ,; //X3_CAMPO
   'C'                                                    ,; //X3_TIPO
   3                                                      ,; //X3_TAMANHO
   0                                                      ,; //X3_DECIMAL
   'Serv.Entrada'                                         ,; //X3_TITULO
   'Serv.Entrada'                                         ,; //X3_TITSPA
   'Serv. f/Infl'                                         ,; //X3_TITENG
   'Servico Padrao p/Entradas'                            ,; //X3_DESCRIC
   'Servicio Estand p/Entrada'                            ,; //X3_DESCSPA
   'Stand. Service f/Inflows'                             ,; //X3_DESCENG
   '@!'                                                   ,; //X3_PICTURE
   "StaticCall(MATA180,VldSvcWMS,'1')"                    ,; //X3_VALID
   Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
   Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
   Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)   ,; //X3_USADO
   ''                                                     ,; //X3_RELACAO
   'DC5'                                                  ,; //X3_F3
   1                                                      ,; //X3_NIVEL
   Chr(150) + Chr(128)                                    ,; //X3_RESERV
   ''                                                     ,; //X3_CHECK
   ''                                                     ,; //X3_TRIGGER
   ''                                                     ,; //X3_PROPRI
   'N'                                                    ,; //X3_BROWSE
   'A'                                                    ,; //X3_VISUAL
   'R'                                                    ,; //X3_CONTEXT
   ''                                                     ,; //X3_OBRIGAT
   ''                                                     ,; //X3_VLDUSER
   ''                                                     ,; //X3_CBOX
   ''                                                     ,; //X3_CBOXSPA
   ''                                                     ,; //X3_CBOXENG
   ''                                                     ,; //X3_PICTVAR
   ''                                                     ,; //X3_WHEN
   ''                                                     ,; //X3_INIBRW
   '012'                                                  ,; //X3_GRPSXG
   '4'                                                    ,; //X3_FOLDER
   'S'                                                    ,; //X3_PYME
   'N'                                                    ,; //X3_ORTOGRA
   'N'                                                    }) //X3_IDXFLD

aAdd( aSX3, { ;
   'SB5'                                                  ,; //X3_ARQUIVO
   'G9'                                                   ,; //X3_ORDEM
   'B5_ENDENT'                                            ,; //X3_CAMPO
   'C'                                                    ,; //X3_TIPO
   15                                                     ,; //X3_TAMANHO
   0                                                      ,; //X3_DECIMAL
   'End.Entrada'                                          ,; //X3_TITULO
   'Direc.Entrad'                                         ,; //X3_TITSPA
   'Entry Addres'                                         ,; //X3_TITENG
   'Endereco Entrada'                                     ,; //X3_DESCRIC
   'Direccion Entrada'                                    ,; //X3_DESCSPA
   'Entry Address'                                        ,; //X3_DESCENG
   '@!'                                                   ,; //X3_PICTURE
   "Vazio() .Or. ExistCpo('SBE', M->B5_ENDENT, 9)"        ,; //X3_VALID
   Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
   Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
   Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)   ,; //X3_USADO
   ''                                                     ,; //X3_RELACAO
   'SBE'                                                  ,; //X3_F3
   1                                                      ,; //X3_NIVEL
   Chr(132) + Chr(128)                                    ,; //X3_RESERV
   ''                                                     ,; //X3_CHECK
   ''                                                     ,; //X3_TRIGGER
   ''                                                     ,; //X3_PROPRI
   ''                                                     ,; //X3_BROWSE
   ''                                                     ,; //X3_VISUAL
   ''                                                     ,; //X3_CONTEXT
   ''                                                     ,; //X3_OBRIGAT
   ''                                                     ,; //X3_VLDUSER
   ''                                                     ,; //X3_CBOX
   ''                                                     ,; //X3_CBOXSPA
   ''                                                     ,; //X3_CBOXENG
   ''                                                     ,; //X3_PICTVAR
   ''                                                     ,; //X3_WHEN
   ''                                                     ,; //X3_INIBRW
   ''                                                     ,; //X3_GRPSXG
   '4'                                                    ,; //X3_FOLDER
   'S'                                                    ,; //X3_PYME
   ''                                                     ,; //X3_ORTOGRA
   'N'                                                    }) //X3_IDXFLD

aAdd( aSX3, { ;
   'SB5'                                                  ,; //X3_ARQUIVO
   'H0'                                                   ,; //X3_ORDEM
   'B5_SERVINT'                                           ,; //X3_CAMPO
   'C'                                                    ,; //X3_TIPO
   3                                                      ,; //X3_TAMANHO
   0                                                      ,; //X3_DECIMAL
   'Serv.Transf.'                                         ,; //X3_TITULO
   'Serv.Transf.'                                         ,; //X3_TITSPA
   'Transf.Serv.'                                         ,; //X3_TITENG
   'Servico p/ Transf. Intern'                            ,; //X3_DESCRIC
   'Servicio p/ Transf. Inter'                            ,; //X3_DESCSPA
   'Service for Inter Transf.'                            ,; //X3_DESCENG
   '@!'                                                   ,; //X3_PICTURE
   "StaticCall(MATA180,VldSvcWMS,'3')"                    ,; //X3_VALID
   Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
   Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
   Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)   ,; //X3_USADO
   ''                                                     ,; //X3_RELACAO
   'DC5'                                                  ,; //X3_F3
   1                                                      ,; //X3_NIVEL
   Chr(134) + Chr(192)                                    ,; //X3_RESERV
   ''                                                     ,; //X3_CHECK
   ''                                                     ,; //X3_TRIGGER
   ''                                                     ,; //X3_PROPRI
   'N'                                                    ,; //X3_BROWSE
   ''                                                     ,; //X3_VISUAL
   ''                                                     ,; //X3_CONTEXT
   ''                                                     ,; //X3_OBRIGAT
   ''                                                     ,; //X3_VLDUSER
   ''                                                     ,; //X3_CBOX
   ''                                                     ,; //X3_CBOXSPA
   ''                                                     ,; //X3_CBOXENG
   ''                                                     ,; //X3_PICTVAR
   ''                                                     ,; //X3_WHEN
   ''                                                     ,; //X3_INIBRW
   '012'                                                  ,; //X3_GRPSXG
   '4'                                                    ,; //X3_FOLDER
   'S'                                                    ,; //X3_PYME
   'N'                                                    ,; //X3_ORTOGRA
   'N'                                                    }) //X3_IDXFLD

aAdd( aSX3, { ;
   'SB5'                                                  ,; //X3_ARQUIVO
   'H1'                                                   ,; //X3_ORDEM
   'B5_SERVSAI'                                           ,; //X3_CAMPO
   'C'                                                    ,; //X3_TIPO
   3                                                      ,; //X3_TAMANHO
   0                                                      ,; //X3_DECIMAL
   'Serv.Saida'                                           ,; //X3_TITULO
   'Serv.Salida'                                          ,; //X3_TITSPA
   'Outflow Serv'                                         ,; //X3_TITENG
   'Servico Padrao p/Saidas'                              ,; //X3_DESCRIC
   'Servicio Estandar p/Salid'                            ,; //X3_DESCSPA
   'Standard Service f/Outf.'                             ,; //X3_DESCENG
   '@!'                                                   ,; //X3_PICTURE
   "StaticCall(MATA180,VldSvcWMS,'2')"                    ,; //X3_VALID
   Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
   Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
   Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)   ,; //X3_USADO
   ''                                                     ,; //X3_RELACAO
   'DC5'                                                  ,; //X3_F3
   1                                                      ,; //X3_NIVEL
   Chr(150) + Chr(128)                                    ,; //X3_RESERV
   ''                                                     ,; //X3_CHECK
   ''                                                     ,; //X3_TRIGGER
   ''                                                     ,; //X3_PROPRI
   'N'                                                    ,; //X3_BROWSE
   ''                                                     ,; //X3_VISUAL
   ''                                                     ,; //X3_CONTEXT
   ''                                                     ,; //X3_OBRIGAT
   ''                                                     ,; //X3_VLDUSER
   ''                                                     ,; //X3_CBOX
   ''                                                     ,; //X3_CBOXSPA
   ''                                                     ,; //X3_CBOXENG
   ''                                                     ,; //X3_PICTVAR
   ''                                                     ,; //X3_WHEN
   ''                                                     ,; //X3_INIBRW
   '012'                                                  ,; //X3_GRPSXG
   '4'                                                    ,; //X3_FOLDER
   'S'                                                    ,; //X3_PYME
   'N'                                                    ,; //X3_ORTOGRA
   'N'                                                    }) //X3_IDXFLD

aAdd( aSX3, { ;
   'SB5'                                                  ,; //X3_ARQUIVO
   'H2'                                                   ,; //X3_ORDEM
   'B5_ENDSAI'                                            ,; //X3_CAMPO
   'C'                                                    ,; //X3_TIPO
   15                                                     ,; //X3_TAMANHO
   0                                                      ,; //X3_DECIMAL
   'End.Saida'                                            ,; //X3_TITULO
   'Direc.Salida'                                         ,; //X3_TITSPA
   'Exit Address'                                         ,; //X3_TITENG
   'Endereco Saida'                                       ,; //X3_DESCRIC
   'Direccion Salida'                                     ,; //X3_DESCSPA
   'Exit Address'                                         ,; //X3_DESCENG
   '@!'                                                   ,; //X3_PICTURE
   "Vazio() .Or. ExistCpo('SBE', M->B5_ENDSAI,9)"         ,; //X3_VALID
   Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
   Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
   Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)   ,; //X3_USADO
   ''                                                     ,; //X3_RELACAO
   'SBE'                                                  ,; //X3_F3
   1                                                      ,; //X3_NIVEL
   Chr(132) + Chr(128)                                    ,; //X3_RESERV
   ''                                                     ,; //X3_CHECK
   ''                                                     ,; //X3_TRIGGER
   ''                                                     ,; //X3_PROPRI
   ''                                                     ,; //X3_BROWSE
   ''                                                     ,; //X3_VISUAL
   ''                                                     ,; //X3_CONTEXT
   ''                                                     ,; //X3_OBRIGAT
   ''                                                     ,; //X3_VLDUSER
   ''                                                     ,; //X3_CBOX
   ''                                                     ,; //X3_CBOXSPA
   ''                                                     ,; //X3_CBOXENG
   ''                                                     ,; //X3_PICTVAR
   ''                                                     ,; //X3_WHEN
   ''                                                     ,; //X3_INIBRW
   ''                                                     ,; //X3_GRPSXG
   '4'                                                    ,; //X3_FOLDER
   'S'                                                    ,; //X3_PYME
   ''                                                     ,; //X3_ORTOGRA
   'N'                                                    }) //X3_IDXFLD

aAdd( aSX3, { ;
   'SB5'                                                  ,; //X3_ARQUIVO
   'H3'                                                   ,; //X3_ORDEM
   'B5_SERVREQ'                                           ,; //X3_CAMPO
   'C'                                                    ,; //X3_TIPO
   3                                                      ,; //X3_TAMANHO
   0                                                      ,; //X3_DECIMAL
   'Serv.Requis'                                          ,; //X3_TITULO
   'Serv.Requis'                                          ,; //X3_TITSPA
   'Requis Serv'                                          ,; //X3_TITENG
   'Serviço de Requisição'                                ,; //X3_DESCRIC
   'Servicio de Requisicion'                              ,; //X3_DESCSPA
   'Requisition Service'                                  ,; //X3_DESCENG
   '@!'                                                   ,; //X3_PICTURE
   "Vazio() .Or. ExistCpo('DC5', M->B5_SERVREQ,1)"        ,; //X3_VALID
   Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
   Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
   Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)   ,; //X3_USADO
   ''                                                     ,; //X3_RELACAO
   'DC5'                                                  ,; //X3_F3
   1                                                      ,; //X3_NIVEL
   Chr(132) + Chr(128)                                    ,; //X3_RESERV
   ''                                                     ,; //X3_CHECK
   ''                                                     ,; //X3_TRIGGER
   ''                                                     ,; //X3_PROPRI
   ''                                                     ,; //X3_BROWSE
   ''                                                     ,; //X3_VISUAL
   ''                                                     ,; //X3_CONTEXT
   ''                                                     ,; //X3_OBRIGAT
   ''                                                     ,; //X3_VLDUSER
   ''                                                     ,; //X3_CBOX
   ''                                                     ,; //X3_CBOXSPA
   ''                                                     ,; //X3_CBOXENG
   ''                                                     ,; //X3_PICTVAR
   ''                                                     ,; //X3_WHEN
   ''                                                     ,; //X3_INIBRW
   '012'                                                  ,; //X3_GRPSXG
   '4'                                                    ,; //X3_FOLDER
   'S'                                                    ,; //X3_PYME
   ''                                                     ,; //X3_ORTOGRA
   'N'                                                    }) //X3_IDXFLD

aAdd( aSX3, { ;
   'SB5'                                                  ,; //X3_ARQUIVO
   'H4'                                                   ,; //X3_ORDEM
   'B5_ENDREQ'                                            ,; //X3_CAMPO
   'C'                                                    ,; //X3_TIPO
   15                                                     ,; //X3_TAMANHO
   0                                                      ,; //X3_DECIMAL
   'End.Requis.'                                          ,; //X3_TITULO
   'Dir.Requis.'                                          ,; //X3_TITSPA
   'Requis Add'                                           ,; //X3_TITENG
   'Endereco Destino Requis.'                             ,; //X3_DESCRIC
   'Direccion Destino Requis.'                            ,; //X3_DESCSPA
   'Origin Address Requisit'                              ,; //X3_DESCENG
   '@!'                                                   ,; //X3_PICTURE
   "Vazio() .Or. ExistCpo('SBE', M->B5_ENDREQ, 9)"        , ; //X3_VALID
   Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
   Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
   Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)   ,; //X3_USADO
   ''                                                     ,; //X3_RELACAO
   'SBE'                                                  ,; //X3_F3
   1                                                      ,; //X3_NIVEL
   Chr(132) + Chr(128)                                    ,; //X3_RESERV
   ''                                                     ,; //X3_CHECK
   ''                                                     ,; //X3_TRIGGER
   ''                                                     ,; //X3_PROPRI
   ''                                                     ,; //X3_BROWSE
   ''                                                     ,; //X3_VISUAL
   ''                                                     ,; //X3_CONTEXT
   ''                                                     ,; //X3_OBRIGAT
   ''                                                     ,; //X3_VLDUSER
   ''                                                     ,; //X3_CBOX
   ''                                                     ,; //X3_CBOXSPA
   ''                                                     ,; //X3_CBOXENG
   ''                                                     ,; //X3_PICTVAR
   ''                                                     ,; //X3_WHEN
   ''                                                     ,; //X3_INIBRW
   ''                                                     ,; //X3_GRPSXG
   '4'                                                    ,; //X3_FOLDER
   'S'                                                    ,; //X3_PYME
   ''                                                     ,; //X3_ORTOGRA
   'N'                                                    }) //X3_IDXFLD

aAdd( aSX3, { ;
   'SB5'                                                  ,; //X3_ARQUIVO
   'H5'                                                   ,; //X3_ORDEM
   'B5_SERVDEV'                                           ,; //X3_CAMPO
   'C'                                                    ,; //X3_TIPO
   3                                                      ,; //X3_TAMANHO
   0                                                      ,; //X3_DECIMAL
   'Serv.Devoluc'                                         ,; //X3_TITULO
   'Serv.Devoluc'                                         ,; //X3_TITSPA
   'Return Serv'                                          ,; //X3_TITENG
   'Serviço de Devolução'                                 ,; //X3_DESCRIC
   'Servicio de Devolucion'                               ,; //X3_DESCSPA
   'Return Service'                                       ,; //X3_DESCENG
   '@!'                                                   ,; //X3_PICTURE
   "Vazio() .Or. ExistCpo('DC5', M->B5_SERVDEV,1)"        ,; //X3_VALID
   Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
   Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
   Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)   ,; //X3_USADO
   ''                                                     ,; //X3_RELACAO
   'DC5'                                                  ,; //X3_F3
   1                                                      ,; //X3_NIVEL
   Chr(132) + Chr(128)                                    ,; //X3_RESERV
   ''                                                     ,; //X3_CHECK
   ''                                                     ,; //X3_TRIGGER
   ''                                                     ,; //X3_PROPRI
   ''                                                     ,; //X3_BROWSE
   ''                                                     ,; //X3_VISUAL
   ''                                                     ,; //X3_CONTEXT
   ''                                                     ,; //X3_OBRIGAT
   ''                                                     ,; //X3_VLDUSER
   ''                                                     ,; //X3_CBOX
   ''                                                     ,; //X3_CBOXSPA
   ''                                                     ,; //X3_CBOXENG
   ''                                                     ,; //X3_PICTVAR
   ''                                                     ,; //X3_WHEN
   ''                                                     ,; //X3_INIBRW
   '012'                                                  ,; //X3_GRPSXG
   '4'                                                    ,; //X3_FOLDER
   'S'                                                    ,; //X3_PYME
   ''                                                     ,; //X3_ORTOGRA
   'N'                                                    }) //X3_IDXFLD

aAdd( aSX3, { ;
   'SB5'                                                  ,; //X3_ARQUIVO
   'H6'                                                   ,; //X3_ORDEM
   'B5_ENDDEV'                                            ,; //X3_CAMPO
   'C'                                                    ,; //X3_TIPO
   15                                                     ,; //X3_TAMANHO
   0                                                      ,; //X3_DECIMAL
   'End.Devoluc.'                                         ,; //X3_TITULO
   'Direc.Devol.'                                         ,; //X3_TITSPA
   'Return Add'                                           ,; //X3_TITENG
   'Endereco Origem Devolução'                            ,; //X3_DESCRIC
   'Direccion Origen Devoluc'                             ,; //X3_DESCSPA
   'Origin Address Return'                                ,; //X3_DESCENG
   '@!'                                                   ,; //X3_PICTURE
   "Vazio() .Or. ExistCpo('SBE', M->B5_ENDDEV, 9)"        ,; //X3_VALID
   Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
   Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
   Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)   ,; //X3_USADO
   ''                                                     ,; //X3_RELACAO
   'SBE'                                                  ,; //X3_F3
   1                                                      ,; //X3_NIVEL
   Chr(132) + Chr(128)                                    ,; //X3_RESERV
   ''                                                     ,; //X3_CHECK
   ''                                                     ,; //X3_TRIGGER
   ''                                                     ,; //X3_PROPRI
   ''                                                     ,; //X3_BROWSE
   ''                                                     ,; //X3_VISUAL
   ''                                                     ,; //X3_CONTEXT
   ''                                                     ,; //X3_OBRIGAT
   ''                                                     ,; //X3_VLDUSER
   ''                                                     ,; //X3_CBOX
   ''                                                     ,; //X3_CBOXSPA
   ''                                                     ,; //X3_CBOXENG
   ''                                                     ,; //X3_PICTVAR
   ''                                                     ,; //X3_WHEN
   ''                                                     ,; //X3_INIBRW
   ''                                                     ,; //X3_GRPSXG
   '4'                                                    ,; //X3_FOLDER
   'S'                                                    ,; //X3_PYME
   'N'                                                    ,; //X3_ORTOGRA
   'N'                                                    }) //X3_IDXFLD

Return aSX3

//--------------------------------------------------------------------
// Função de processamento da gravação do SX7 - Gatilhos
//--------------------------------------------------------------------
Static Function UpdAtuSX7()
Local aSX7 := {}

//
// Campo D1_COD
//
aAdd( aSX7, { ;
   'D1_COD'                                              ,; //X7_CAMPO
   '005'                                                 ,; //X7_SEQUENC
   'WmsGatEnt("B5_SERVENT")'                             ,; //X7_REGRA
   'D1_SERVIC'                                           ,; //X7_CDOMIN
   'P'                                                   ,; //X7_TIPO
   'N'                                                   ,; //X7_SEEK
   ''                                                    ,; //X7_ALIAS
   0                                                     ,; //X7_ORDEM
   ''                                                    ,; //X7_CHAVE
   'S'                                                   ,; //X7_PROPRI
   ''                                                    }) //X7_CONDIC

aAdd( aSX7, { ;
   'D1_COD'                                              ,; //X7_CAMPO
   '006'                                                 ,; //X7_SEQUENC
   'WmsGatEnt("B5_ENDENT")'                              ,; //X7_REGRA
   'D1_ENDER'                                            ,; //X7_CDOMIN
   'P'                                                   ,; //X7_TIPO
   'N'                                                   ,; //X7_SEEK
   ''                                                    ,; //X7_ALIAS
   0                                                     ,; //X7_ORDEM
   ''                                                    ,; //X7_CHAVE
   'S'                                                   ,; //X7_PROPRI
   ''                                                    }) //X7_CONDIC

//
// Campo D3_COD
//
aAdd( aSX7, { ;
   'D3_COD'                                              ,; //X7_CAMPO
   '003'                                                 ,; //X7_SEQUENC
   'SB5->B5_SERVINT'                                     ,; //X7_REGRA
   'D3_SERVIC'                                           ,; //X7_CDOMIN
   'P'                                                   ,; //X7_TIPO
   'S'                                                   ,; //X7_SEEK
   'SB5'                                                 ,; //X7_ALIAS
   1                                                     ,; //X7_ORDEM
   'xFilial("SB5")+M->D3_COD'                            ,; //X7_CHAVE
   'S'                                                   ,; //X7_PROPRI
   "IsInCallStack('MATA261')"                            }) //X7_CONDIC

//
// Campo C6_PRODUTO
//
aAdd( aSX7, { ;
   'C6_PRODUTO'                                          ,; //X7_CAMPO
   '004'                                                 ,; //X7_SEQUENC
   'SB5->B5_SERVSAI'                                     ,; //X7_REGRA
   'C6_SERVIC'                                           ,; //X7_CDOMIN
   'P'                                                   ,; //X7_TIPO
   'S'                                                   ,; //X7_SEEK
   'SB5'                                                 ,; //X7_ALIAS
   1                                                     ,; //X7_ORDEM
   'xFilial("SB5")+M->C6_PRODUTO'                        ,; //X7_CHAVE
   'S'                                                   ,; //X7_PROPRI
   'IntDL(M->C6_PRODUTO)'                                }) //X7_CONDIC

aAdd( aSX7, { ;
   'C6_PRODUTO'                                          ,; //X7_CAMPO
   '005'                                                 ,; //X7_SEQUENC
   'SB5->B5_ENDSAI'                                      ,; //X7_REGRA
   'C6_ENDPAD'                                           ,; //X7_CDOMIN
   'P'                                                   ,; //X7_TIPO
   'S'                                                   ,; //X7_SEEK
   'SB5'                                                 ,; //X7_ALIAS
   1                                                     ,; //X7_ORDEM
   'xFilial("SB5")+M->C6_PRODUTO'                        ,; //X7_CHAVE
   'S'                                                   ,; //X7_PROPRI
   'IntDL(M->C6_PRODUTO)'                                }) //X7_CONDIC

Return aSX7