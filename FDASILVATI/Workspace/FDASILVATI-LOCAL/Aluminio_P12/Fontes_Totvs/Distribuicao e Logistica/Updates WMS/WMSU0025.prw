#INCLUDE 'PROTHEUS.CH' 

#DEFINE X3_USADO_NAOUSADO '€€€€€€€€€€€€€€€'
#DEFINE X3_USADO_USADO '€€€€€€€€€€€€€€ '

//--------------------------------------------------------------------
// Função de update de dicionários para compatibilização
//--------------------------------------------------------------------
Function WMSU0025()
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
AAdd( aRet, 'WMSU0025')
AAdd( aRet, 'Criação do campo DC3_TIPEND')
AAdd( aRet, 'TRWNT1')
AAdd( aRet, '')
AAdd( aRet, {;
             {'Criação do campo Tipo de Endereçamento (DC3)',;
              'Alteração do campo Compartilha Endereço (B5_COMPEND) para NÃO USADO',;
              'Alteração do campo Armazém Padrão (DC8_LOCPAD) para NÃO USADO'};
            })
Return (aRet)

//--------------------------------------------------------------------
// Função de processamento da gravação do SX3 - Campos
//--------------------------------------------------------------------
Static Function UpdAtuSX3()
Local aSX3   := {}

SX3->(DbSetOrder(2)) //X3_CAMPO

//
// Campos Tabela DC3
//
If !SX3->(DbSeek('DC3_TIPEND'))
   aAdd( aSX3, { ;
        'DC3'                                         ,; //Arquivo
        '19'                                          ,; //Ordem
        'DC3_TIPEND'                                  ,; //Campo
        'C'                                           ,; //Tipo
        1                                             ,; //Tamanho
        0                                             ,; //Decimal
        'Tp.Endereçam'                                ,; //Titulo
        'Tp.Direccion'                                ,; //Titulo SPA
        'Address Type'                                ,; //Titulo ENG
        'Tipo de Endereçamento'                       ,; //Descricao
        'Tipo de Direccionamiento'                    ,; //Descricao SPA
        'Addressing Type'                             ,; //Descricao ENG
        '@!'                                           ,; //Picture
        'Pertence("1234")'                            ,; //VALID
        X3_USADO_USADO                                ,; //USADO
        ''                                            ,; //RELACAO
        ''                                            ,; //F3
        1                                             ,; //NIVEL
        '“€'                                          ,; //RESERV
        ''                                            ,; //CHECK
        ''                                            ,; //TRIGGER
        ''                                            ,; //PROPRI
        'N'                                           ,; //BROWSE
        'A'                                           ,; //VISUAL
        'R'                                           ,; //CONTEXT
        ''                                            ,; //OBRIGAT
        ''                                            ,; //VLDUSER
        '1=Endereços Vazios;'                         +;
        '2=Endereços Parc. Cheios;'                   +;
        '3=Endereços Parc. Cheios Sem Misturar Lotes;'+;
        '4=Compartilha End. Produtos Diferentes'      ,; //CBOX
        '1=Direc. Totalmente Vacias;'                 +;
        '2=Direc. Parc. Llenas;'                      +;
        '3=Direc. Parc. Llenas Sin Mezclar Lotes;'    +;
        '4=Direc. Acciones Diferentes Productos'      ,; //CBOX SPA
        '1=Address Fully Empty;'                      +;
        '2=Part. Filled Addresses;'                   +;
        '3=Part. Filled Addr. Without Mixing Lots;'   +;
        '4=Share Addr. With Different Products'       ,; //CBOX ENG
        ''                                            ,; //PICTVAR
        ''                                            ,; //WHEN
        ''                                            ,; //INIBRW
        ''                                            ,; //SXG
        ''                                            ,; //FOLDER
        'N'                                           }) //PYME
EndIf

//
// Campos Tabela DC8
//
If SX3->(DbSeek('DC8_LOCPAD'))
   aAdd( aSX3, { ;
         SX3->X3_ARQUIVO                              ,; //Arquivo
         SX3->X3_ORDEM                                ,; //Ordem
         SX3->X3_CAMPO                                ,; //Campo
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
         X3_USADO_NAOUSADO                            ,; //USADO
         SX3->X3_RELACAO                              ,; //RELACAO
         SX3->X3_F3                                   ,; //F3
         SX3->X3_NIVEL                                ,; //NIVEL
         '’€'                                         ,; //RESERV
         SX3->X3_CHECK                                ,; //CHECK
         SX3->X3_TRIGGER                              ,; //TRIGGER
         SX3->X3_PROPRI                               ,; //PROPRI
         'N'                                          ,; //BROWSE
         SX3->X3_VISUAL                               ,; //VISUAL
         SX3->X3_CONTEXT                              ,; //CONTEXT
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
         SX3->X3_PYME                                 }) //X3_PYME
Else
   aAdd( aSX3, { ;
         'DC8'                                        ,; //Arquivo
         '08'                                         ,; //Ordem
         'DC8_LOCPAD'                                 ,; //Campo
         'C'                                          ,; //Tipo
         2                                            ,; //Tamanho
         0                                            ,; //Decimal
         'Arm. Padrão'                                ,; //Titulo
         'Deposit.Esta'                               ,; //Titulo SPA
         'Std. Warehs.'                               ,; //Titulo ENG
         'Armazem Padrão'                             ,; //Descricao
         'Deposito Estandar'                          ,; //Descricao SPA
         'Standard Warehouse'                         ,; //Descricao ENG
         '@!'                                         ,; //Picture
         'ExistCpo("NNR")'                            ,; //VALID
         X3_USADO_NAOUSADO                            ,; //USADO
         ''                                           ,; //RELACAO
         'NNR'                                        ,; //F3
         1                                            ,; //NIVEL
         '’€'                                         ,; //RESERV
         ''                                           ,; //CHECK
         ''                                           ,; //TRIGGER
         ''                                           ,; //PROPRI
         'N'                                          ,; //BROWSE
         'A'                                          ,; //VISUAL
         'R'                                          ,; //CONTEXT
         ''                                           ,; //OBRIGAT
         ''                                           ,; //VLDUSER
         ''                                           ,; //CBOX
         ''                                           ,; //CBOX SPA
         ''                                           ,; //CBOX ENG
         ''                                           ,; //PICTVAR
         ''                                           ,; //WHEN
         ''                                           ,; //INIBRW
         '024'                                        ,; //SXG
         ''                                           ,; //FOLDER
         'S'                                          }) //X3_PYME
EndIf

//
// Campos Tabela SB5
//
If SX3->(DbSeek('B5_COMPEND'))
   aAdd( aSX3, { ;
         SX3->X3_ARQUIVO                              ,; //Arquivo
         SX3->X3_ORDEM                                ,; //Ordem
         SX3->X3_CAMPO                                ,; //Campo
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
         X3_USADO_NAOUSADO                            ,; //USADO
         SX3->X3_RELACAO                              ,; //RELACAO
         SX3->X3_F3                                   ,; //F3
         SX3->X3_NIVEL                                ,; //NIVEL
         SX3->X3_RESERV                               ,; //RESERV
         SX3->X3_CHECK                                ,; //CHECK
         SX3->X3_TRIGGER                              ,; //TRIGGER
         SX3->X3_PROPRI                               ,; //PROPRI
         SX3->X3_BROWSE                               ,; //BROWSE
         SX3->X3_VISUAL                               ,; //VISUAL
         SX3->X3_CONTEXT                              ,; //CONTEXT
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
         SX3->X3_PYME                                 }) //X3_PYME
EndIf 

Return (aSX3)

//--------------------------------------------------------------------
// Função de processamento de rotinas customizadas de atualização
//--------------------------------------------------------------------
Static Function UpdAtuRot()
Local aRot := {}

aAdd( aRot, {|| UpdHlpDC3()})
aAdd( aRot, {|| UpdAtuDC3()})

Return (aRot)

//--------------------------------------------------------------------
// Função para efetuar a atualização dos HELPS da tabela DC3
//--------------------------------------------------------------------
Static Function UpdHlpDC3()
   Local cTexto   := ''
   Local aHelpPor :={}
   Local aHelpEng :={}
   Local aHelpSpa :={}

   conout('Atualizando Help do campo DC3_TIPEND')

   aHelpPor := {'Indique o tipo de endereçamento que ','será utilizado por esta sequência de ','abastecimento.'}
   aHelpSpa := {'Indique el tipo de dirección que es ','utilizado por esta secuencia de ','abastecimento.'}
   aHelpEng := {'It Indicates the type of address that is ','used by this supply sequence.'}
   PutHelp( 'PDC3_TIPEND', aHelpPor, aHelpEng, aHelpSpa, .T. )

   cTexto += 'Atualizado Help do campo DC3_TIPEND'

Return cTexto

//--------------------------------------------------------------------
// Função para efetuar a atualização da tabela DC3
//--------------------------------------------------------------------
Static Function UpdAtuDC3()
Local aAreaAnt := GetArea()
Local aAreaSM0 := SM0->(GetArea())
Local cQuery   := ''
Local cTexto   := ''
Local cEmpresa := ''
Local cFilDC3  := ''
Local lFistFil := .T.
Local cWmsTpEn := ''

   oProcess:IncRegua2( "Atualizando tabela DC3 ..." )

   //-- Recuperando a empresa atual posicionada na SM0
   cEmpresa := SM0->M0_CODIGO
   //-- Deve percorrer todas as filiais da empresa
   SM0->(DbSetOrder(1))
   SM0->(DbSeek(cEmpresa))

   conout("Atualizando campo DC3_TIPEND")

   While SM0->(!Eof()) .And. SM0->M0_CODIGO == cEmpresa

      //-- Preparando o ambiente para processar esta filial
      RpcSetEnv(SM0->M0_CODIGO, FWGETCODFILIAL,/*cEnvUser*/,/*cEnvPass*/,/*cEnvMod*/'WMS',/*cFunName*/,{'DC3'})
      conout("Processando: Empresa: "+SM0->M0_CODIGO+" - Filial: "+SM0->M0_FILIAL+" - Codigo: "+FWGETCODFILIAL)
      cFilAnt := FWGETCODFILIAL

      DbSelectArea('DC3')
      cFilDC3 := xFilial('DC3')

      If lFistFil .Or. !Empty(cFilDC3)

         conout("Inicio: "+Time()+" - Segundos: "+AllTrim(Str(Seconds())))

         BeginTran()

         cWmsTpEn := AllTrim(Str(SuperGetMV('MV_WMSTPEN',.F.,1)))

         cQuery := "UPDATE "+RetSqlName("DC3")+" SET DC3_TIPEND = '"+cWmsTpEn+"'"
         cQuery += " WHERE  DC3_FILIAL = '"+cFilDC3+"'"
         cQuery += "    AND DC3_TIPEND = ' '"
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

   cTexto += "Atualizado o valor do campo DC3_TIPEND"

Return cTexto