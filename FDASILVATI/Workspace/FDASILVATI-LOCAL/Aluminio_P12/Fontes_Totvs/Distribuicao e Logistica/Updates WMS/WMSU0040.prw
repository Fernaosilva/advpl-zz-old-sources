#INCLUDE 'PROTHEUS.CH' 

//--------------------------------------------------------------------
// Função de update de dicionários para compatibilização
//--------------------------------------------------------------------
Function WMSU0040()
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
AAdd( aRet, 'WMSU0040')
AAdd( aRet, 'Alteração da função de Inclusão da Consulta Padrão "DC6".')
AAdd( aRet, 'DLOGWMSMSP-308')
AAdd( aRet, '')
AAdd( aRet, {;
             {'Alteração da função de Inclusão da Consulta Padrão "DC6" para WMSA080XBI.'};
            })

Return (aRet)

//--------------------------------------------------------------------
// Função de processamento da gravação do SXB - Consulta Padrão
//--------------------------------------------------------------------
Static Function UpdAtuSXB()
Local aSXB      := {}

   //
   // Consulta DC6
   //
   aAdd( aSXB, { ;
      'DC6'                                  , ; //XB_ALIAS
      '1'                                    , ; //XB_TIPO
      '01'                                   , ; //XB_SEQ
      'DB'                                   , ; //XB_COLUNA
      'Tarefa X Atividade'                   , ; //XB_DESCRI
      'Tarea vs. Actividad'                  , ; //XB_DESCSPA
      'Task x Activity'                      , ; //XB_DESCENG
      'DC6'                                  , ; //XB_CONTEM
      ''                                     } ) //XB_WCONTEM
   
   aAdd( aSXB, { ;
      'DC6'                                  , ; //XB_ALIAS
      '2'                                    , ; //XB_TIPO
      '01'                                   , ; //XB_SEQ
      '01'                                   , ; //XB_COLUNA
      'Cod. Tarefa'                          , ; //XB_DESCRI
      'Cod. Tarea'                           , ; //XB_DESCSPA
      'Task Code'                            , ; //XB_DESCENG
      ''                                     , ; //XB_CONTEM
      ''                                     } ) //XB_WCONTEM
   
   aAdd( aSXB, { ;
      'DC6'                                  , ; //XB_ALIAS
      '3'                                    , ; //XB_TIPO
      '01'                                   , ; //XB_SEQ
      '01'                                   , ; //XB_COLUNA
      'Cadastra Novo'                        , ; //XB_DESCRI
      'Registra Nuevo'                       , ; //XB_DESCSPA
      'Add New'                              , ; //XB_DESCENG
      '01#WMSA080XBI#WMSA080XBV'             , ; //XB_CONTEM
      ''                                     } ) //XB_WCONTEM
   
   aAdd( aSXB, { ;
      'DC6'                                  , ; //XB_ALIAS
      '4'                                    , ; //XB_TIPO
      '01'                                   , ; //XB_SEQ
      '01'                                   , ; //XB_COLUNA
      'Cod. Tarefa'                          , ; //XB_DESCRI
      'Cod. Tarea'                           , ; //XB_DESCSPA
      'Task Code'                            , ; //XB_DESCENG
      'DC6_TAREFA'                           , ; //XB_CONTEM
      ''                                     } ) //XB_WCONTEM
   
   aAdd( aSXB, { ;
      'DC6'                                  , ; //XB_ALIAS
      '4'                                    , ; //XB_TIPO
      '01'                                   , ; //XB_SEQ
      '02'                                   , ; //XB_COLUNA
      'Des. Tarefa'                          , ; //XB_DESCRI
      'Des. Tarea'                           , ; //XB_DESCSPA
      'Task Desc.'                           , ; //XB_DESCENG
      "Tabela('L2', DC6->DC6_TAREFA, .F.)"   , ; //XB_CONTEM
      ''                                     } ) //XB_WCONTEM
   
   aAdd( aSXB, { ;
      'DC6'                                  , ; //XB_ALIAS
      '5'                                    , ; //XB_TIPO
      '01'                                   , ; //XB_SEQ
      ''                                     , ; //XB_COLUNA
      ''                                     , ; //XB_DESCRI
      ''                                     , ; //XB_DESCSPA
      ''                                     , ; //XB_DESCENG
      'DC6->DC6_TAREFA'                      , ; //XB_CONTEM
      ''                                     } ) //XB_WCONTEM
   
   aAdd( aSXB, { ;
      'DC6'                                  , ; //XB_ALIAS
      '6'                                    , ; //XB_TIPO
      '01'                                   , ; //XB_SEQ
      ''                                     , ; //XB_COLUNA
      ''                                     , ; //XB_DESCRI
      ''                                     , ; //XB_DESCSPA
      ''                                     , ; //XB_DESCENG
      'Val(DC6->DC6_ORDEM)==1'               , ; //XB_CONTEM
      ''                                     } ) //XB_WCONTEM

Return aSXB