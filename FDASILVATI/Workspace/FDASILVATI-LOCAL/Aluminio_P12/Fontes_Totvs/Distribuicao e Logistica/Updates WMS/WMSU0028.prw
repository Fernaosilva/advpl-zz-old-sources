#INCLUDE 'PROTHEUS.CH' 

#DEFINE X3_USADO_NAOUSADO '€€€€€€€€€€€€€€€'
#DEFINE X3_USADO_USADO '€€€€€€€€€€€€€€ '

//--------------------------------------------------------------------
// Função de update de dicionários para compatibilização
//--------------------------------------------------------------------
Function WMSU0028()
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
AAdd( aRet, 'WMSU0028')
AAdd( aRet, 'Criação dos campos DCD_ULTATV e DCD_HRULAL.')
AAdd( aRet, 'TRXL80')
AAdd( aRet, '')
AAdd( aRet, {;
             {'Criação do campo DCD_HRULAL',;
              'Criação do campo DCD_ULTATV'};
            })
Return (aRet)

//--------------------------------------------------------------------
// Função de processamento da gravação do SX3 - Campos
//--------------------------------------------------------------------
Static Function UpdAtuSX3()
Local aSX3   := {}

SX3->(DbSetOrder(2)) //X3_CAMPO

//
// Campos Tabela DCD
//
If !SX3->(DbSeek('DCD_HRULAL'))
   aAdd( aSX3, { ;
        'DCD'                                         ,; //Arquivo
        '05'                                          ,; //Ordem
        'DCD_HRULAL'                                  ,; //Campo
        'C'                                           ,; //Tipo
        8                                             ,; //Tamanho
        0                                             ,; //Decimal
        'Hor Ult Aloc'                                ,; //Titulo
        'Hr.Ult.Asign'                                ,; //Titulo SPA
        'Last.Al.Time'                                ,; //Titulo ENG
        'Hora da Ultima Alocacao'                     ,; //Descricao
        'Hora de ultima Asignac'                      ,; //Descricao SPA
        'Last Allocation Time'                        ,; //Descricao ENG
        '99:99:99'                                    ,; //Picture
        ''                                            ,; //VALID
        '€€€€€€€€€€€€€€ '                             ,; //USADO
        ''                                            ,; //RELACAO
        ''                                            ,; //F3
        1                                             ,; //NIVEL
        '–€'                                          ,; //RESERV
        ''                                            ,; //CHECK
        ''                                            ,; //TRIGGER
        ''                                            ,; //PROPRI
        'S'                                           ,; //BROWSE
        'V'                                           ,; //VISUAL
        'R'                                           ,; //CONTEXT
        ''                                            ,; //OBRIGAT
        ''                                            ,; //VLDUSER
        ''                                            ,; //CBOX
        ''                                            ,; //CBOX SPA
        ''                                            ,; //CBOX ENG
        ''                                            ,; //PICTVAR
        ''                                            ,; //WHEN
        ''                                            ,; //INIBRW
        ''                                            ,; //SXG
        ''                                            ,; //FOLDER
        'N'                                           }) //PYME
EndIf

If !SX3->(DbSeek('DCD_ULTATV'))
   aAdd( aSX3, { ;
        'DCD'                                         ,; //Arquivo
        '09'                                          ,; //Ordem
        'DCD_ULTATV'                                  ,; //Campo
        'N'                                           ,; //Tipo
        10                                            ,; //Tamanho
        0                                             ,; //Decimal
        'Ult Ativ Con'                                ,; //Titulo
        'Ult Ativ Con'                                ,; //Titulo SPA
        'Ult Ativ Con'                                ,; //Titulo ENG
        'Ultima Atividade Conv.'                      ,; //Descricao
        'Ultima Atividade Conv.'                      ,; //Descricao SPA
        'Ultima Atividade Conv.'                      ,; //Descricao ENG
        '@E 9,999,999,999'                            ,; //Picture
        ''                                            ,; //VALID
        '€€€€€€€€€€€€€€€'                             ,; //USADO
        ''                                            ,; //RELACAO
        ''                                            ,; //F3
        1                                             ,; //NIVEL
        '–€'                                          ,; //RESERV
        ''                                            ,; //CHECK
        ''                                            ,; //TRIGGER
        ''                                            ,; //PROPRI
        'N'                                           ,; //BROWSE
        'V'                                           ,; //VISUAL
        'R'                                           ,; //CONTEXT
        ''                                            ,; //OBRIGAT
        ''                                            ,; //VLDUSER
        ''                                            ,; //CBOX
        ''                                            ,; //CBOX SPA
        ''                                            ,; //CBOX ENG
        ''                                            ,; //PICTVAR
        ''                                            ,; //WHEN
        ''                                            ,; //INIBRW
        ''                                            ,; //SXG
        ''                                            ,; //FOLDER
        'N'                                           }) //PYME
EndIf

If SX3->(MsSeek("DCD_DTULAL"))
   aAdd( aSX3, {'DCD'                                 ,; //Arquivo
         '04'                                         ,; //Ordem
         'DCD_DTULAL'                                 ,; //Campo
         SX3->X3_TIPO                                 ,; //Tipo
         SX3->X3_TAMANHO                              ,; //Tamanho
         SX3->X3_DECIMAL                              ,; //Decimal
         SX3->X3_TITULO                               ,; //Titulo
         SX3->X3_TITSPA                               ,; //Titulo SPA
         SX3->X3_TITENG                               ,; //Titulo ENG
         SX3->X3_DESCRIC                              ,; //Descricao
         SX3->X3_DESCSPA                              ,; //Descricao SPA
         SX3->X3_DESCENG                              ,; //Descricao ENG
         SX3->X3_PICTURE                              ,; //Picture
         SX3->X3_VALID                                ,; //VALID
         SX3->X3_USADO                                ,; //USADO
         SX3->X3_RELACAO                              ,; //RELACAO
         SX3->X3_F3                                   ,; //F3
         SX3->X3_NIVEL                                ,; //NIVEL
         '–€'                                         ,; //RESERV
         SX3->X3_CHECK                                ,; //CHECK
         SX3->X3_TRIGGER                              ,; //TRIGGER
         SX3->X3_PROPRI                               ,; //PROPRI
         'S'                                          ,; //BROWSE
         'V'                                          ,; //VISUAL
         'R'                                          ,; //CONTEXT
         SX3->X3_OBRIGAT                              ,; //OBRIGAT
         SX3->X3_VLDUSER                              ,; //VLDUSER
         SX3->X3_CBOX                                 ,; //CBOX
         SX3->X3_CBOXSPA                              ,; //CBOX SPA
         SX3->X3_CBOXENG                              ,; //CBOX ENG
         SX3->X3_PICTVAR                              ,; //PICTVAR
         SX3->X3_WHEN                                 ,; //WHEN
         SX3->X3_INIBRW                               ,; //INIBRW
         SX3->X3_GRPSXG                               ,; //SXG
         SX3->X3_FOLDER                               ,; //FOLDER
         'N'                                          }) //PYME
EndIf  
  
Return (aSX3)

//--------------------------------------------------------------------
// Função de processamento de rotinas customizadas de atualização
//--------------------------------------------------------------------
Static Function UpdAtuRot()
Local aRot := {}

   AAdd( aRot, {|| UpdHlp()   })

Return (aRot)

//--------------------------------------------------------------------
// Função para efetuar a atualização dos HELPS da tabela DC3
//--------------------------------------------------------------------
Static Function UpdHlp()
Local cTexto   := ''
Local aHelpPor := {}
Local aHelpEng := {}
Local aHelpSpa := {}

   conout('Atualizando Help do campo DCD_HRULAL')   
   aHelpPor := {'Horário da última alocação do recurso ','humano pela convocação de atividades.'}
   aHelpSpa := {'Hora de la ultima asignacion del recurso','humano para las actividades de llamada.'}
   aHelpEng := {'Last allocation time of the human ','resources for the activities of call.'}
   PutHelp( 'PDCD_HRULAL', aHelpPor, aHelpEng, aHelpSpa, .T. )

   conout('Atualizando Help do campo DCD_ULTATV')
   aHelpPor := {'Última atividade convocada para o ','recurso humano.'}
   aHelpSpa := {'Última actividad llamada para el ','recurso humano.'}
   aHelpEng := {'Last activity called for the human ','resources.'}
   PutHelp( 'PDCD_ULTATV', aHelpPor, aHelpEng, aHelpSpa, .T. )

   cTexto += 'Atualizado Help dos campos DCD_ULTATV e DCD_HRULAL'

Return cTexto