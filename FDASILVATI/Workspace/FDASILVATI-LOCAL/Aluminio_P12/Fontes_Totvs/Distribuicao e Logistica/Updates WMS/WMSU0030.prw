#INCLUDE 'PROTHEUS.CH' 

//--------------------------------------------------------------------
// Função de update de dicionários para compatibilização
//--------------------------------------------------------------------
Function WMSU0030()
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
//aRet[03] := UpdAtuSX3()
//aRet[04] := UpdAtuSX5()
//aRet[05] := UpdAtuSX7()
//aRet[06] := UpdAtuSX9()
//aRet[07] := UpdAtuSXA()
aRet[08] := UpdAtuSXB()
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
AAdd( aRet, 'WMSU0030')
AAdd( aRet, 'Criação da consulta padrão SBELOC.')
AAdd( aRet, 'TTAKVF')
AAdd( aRet, '')
AAdd( aRet, {;
             {'Criação da consulta padrão SBELOC.'};
            })

Return (aRet)

//--------------------------------------------------------------------
// Função de processamento da gravação do SXB - Consulta Padrão
//--------------------------------------------------------------------
Static Function UpdAtuSXB()
Local aSXB := {}

//
// Consulta SBELOC
//
AAdd( aSXB, { ;
      'SBELOC'                                                                         , ; //XB_ALIAS
      '1'                                                                              , ; //XB_TIPO
      '01'                                                                             , ; //XB_SEQ
      'DB'                                                                             , ; //XB_COLUNA
      'Enderecos do armazem'                                                           , ; //XB_DESCRI
      'Enderecos do armazem'                                                           , ; //XB_DESCSPA
      'Enderecos do armazem'                                                           , ; //XB_DESCENG
      'SBE'                                                                            , ; //XB_CONTEM
      'SBE'                                                                            } ) //XB_WCONTEM

AAdd( aSXB, { ;
      'SBELOC'                                                                         , ; //XB_ALIAS
      '2'                                                                              , ; //XB_TIPO
      '01'                                                                             , ; //XB_SEQ
      '01'                                                                             , ; //XB_COLUNA
      'Armazem + Endereco'                                                             , ; //XB_DESCRI
      'Deposito + Ubicacion'                                                           , ; //XB_DESCSPA
      'Warehouse + Address'                                                            , ; //XB_DESCENG
      ''                                                                               , ; //XB_CONTEM
      ''                                                                               } ) //XB_WCONTEM

AAdd( aSXB, { ;
      'SBELOC'                                                                         , ; //XB_ALIAS
      '4'                                                                              , ; //XB_TIPO
      '01'                                                                             , ; //XB_SEQ
      '01'                                                                             , ; //XB_COLUNA
      'Armazem'                                                                        , ; //XB_DESCRI
      'Deposito'                                                                       , ; //XB_DESCSPA
      'Warehouse'                                                                      , ; //XB_DESCENG
      'BE_LOCAL'                                                                       , ; //XB_CONTEM
      'BE_LOCAL'                                                                       } ) //XB_WCONTEM

AAdd( aSXB, { ;
      'SBELOC'                                                                         , ; //XB_ALIAS
      '4'                                                                              , ; //XB_TIPO
      '01'                                                                             , ; //XB_SEQ
      '02'                                                                             , ; //XB_COLUNA
      'Endereco'                                                                       , ; //XB_DESCRI
      'Ubicacion'                                                                      , ; //XB_DESCSPA
      'Address'                                                                        , ; //XB_DESCENG
      'BE_LOCALIZ'                                                                     , ; //XB_CONTEM
      'BE_LOCALIZ'                                                                     } ) //XB_WCONTEM

AAdd( aSXB, { ;
      'SBELOC'                                                                         , ; //XB_ALIAS
      '5'                                                                              , ; //XB_TIPO
      '01'                                                                             , ; //XB_SEQ
      ''                                                                               , ; //XB_COLUNA
      ''                                                                               , ; //XB_DESCRI
      ''                                                                               , ; //XB_DESCSPA
      ''                                                                               , ; //XB_DESCENG
      'SBE->BE_LOCALIZ'                                                                , ; //XB_CONTEM
      'SBE->BE_LOCALIZ'                                                                } ) //XB_WCONTEM

AAdd( aSXB, { ;
      'SBELOC'                                                                         , ; //XB_ALIAS
      '6'                                                                              , ; //XB_TIPO
      '01'                                                                             , ; //XB_SEQ
      ''                                                                               , ; //XB_COLUNA
      ''                                                                               , ; //XB_DESCRI
      ''                                                                               , ; //XB_DESCSPA
      ''                                                                               , ; //XB_DESCENG
      'SBE->BE_LOCAL == NNR->NNR_CODIGO .And. '                                        + ;
      '(Posicione("DC8",1,xFilial("DC8")+SBE->BE_ESTFIS,"DC8->DC8_TPESTR") == "5")'    , ; //XB_CONTEM
      ''                                                                               } ) //XB_WCONTEM

Return aSXB