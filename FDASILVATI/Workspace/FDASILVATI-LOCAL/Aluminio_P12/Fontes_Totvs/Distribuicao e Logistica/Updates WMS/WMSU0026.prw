#INCLUDE 'PROTHEUS.CH' 

#DEFINE X3_USADO_NAOUSADO '€€€€€€€€€€€€€€€'
#DEFINE X3_USADO_USADO '€€€€€€€€€€€€€€ '

//--------------------------------------------------------------------
// Função de update de dicionários para compatibilização
//--------------------------------------------------------------------
Function WMSU0026()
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
AAdd( aRet, 'WMSU0026')
AAdd( aRet, 'Melhoria das regras de liberação de pedidos no SIGAWMS.')
AAdd( aRet, 'TRXWFX')
AAdd( aRet, '')
AAdd( aRet, {;
             {'Criação dos campos DC5_COFEXP, DC5_LIBPED e D01_LIBPED',;
              'Exclusão do parâmetros MV_WMSCEXP e MV_WMSLPVC'};
            })
Return (aRet)

//--------------------------------------------------------------------
// Função de processamento da gravação do SX3 - Campos
//--------------------------------------------------------------------
Static Function UpdAtuSX3()
Local aSX3   := {}

SX3->(DbSetOrder(2)) //X3_CAMPO

//
// Campos Tabela DC5
//
If !SX3->(DbSeek('DC5_COFEXP'))
   aAdd( aSX3, { ;
        'DC5'                                         ,; //Arquivo
        '31'                                          ,; //Ordem
        'DC5_COFEXP'                                  ,; //Campo
        'C'                                           ,; //Tipo
        1                                             ,; //Tamanho
        0                                             ,; //Decimal
        'Conf. Exped.'                                ,; //Titulo
        'Conf. Exped.'                                ,; //Titulo SPA
        'Disp. Conf.'                                 ,; //Titulo ENG
        'Utiliza Conf. Expedicao?'                    ,; //Descricao
        'Utiliza Conf. Expedicion?'                   ,; //Descricao SPA
        'Uses Dispatch Conference?'                   ,; //Descricao ENG
        '@!'                                          ,; //Picture
        'Pertence("12")'                              ,; //VALID
        X3_USADO_USADO                                ,; //USADO
        ''                                            ,; //RELACAO
        ''                                            ,; //F3
        1                                             ,; //NIVEL
        '†€'                                          ,; //RESERV
        ''                                            ,; //CHECK
        ''                                            ,; //TRIGGER
        ''                                            ,; //PROPRI
        'N'                                           ,; //BROWSE
        'A'                                           ,; //VISUAL
        'R'                                           ,; //CONTEXT
        ''                                            ,; //OBRIGAT
        ''                                            ,; //VLDUSER
        '1=Sim;2=Não'                                 ,; //CBOX
        '1=Si;2=No'                                   ,; //CBOX SPA
        '1=Yes;2=No'                                  ,; //CBOX ENG
        ''                                            ,; //PICTVAR
        'StaticCall(WMSA070,WhenField,A,B)'           ,; //WHEN
        ''                                            ,; //INIBRW
        ''                                            ,; //SXG
        ''                                            ,; //FOLDER
        'N'                                           }) //PYME
EndIf

If !SX3->(DbSeek('DC5_LIBPED'))
   aAdd( aSX3, { ;
        'DC5'                                         ,; //Arquivo
        '32'                                          ,; //Ordem
        'DC5_LIBPED'                                  ,; //Campo
        'C'                                           ,; //Tipo
        1                                             ,; //Tamanho
        0                                             ,; //Decimal
        'Lib. Pedido'                                 ,; //Titulo
        'Lib. Pedido'                                 ,; //Titulo SPA
        'Ord. Release'                                ,; //Titulo ENG
        'Liberação de Pedido'                         ,; //Descricao
        'Liberación de Pedido'                        ,; //Descricao SPA
        'Order Release'                               ,; //Descricao ENG
        '@!'                                          ,; //Picture
        'Pertence("1234")'                            ,; //VALID
        X3_USADO_USADO                                ,; //USADO
        ''                                            ,; //RELACAO
        ''                                            ,; //F3
        1                                             ,; //NIVEL
        '†€'                                          ,; //RESERV
        ''                                            ,; //CHECK
        ''                                            ,; //TRIGGER
        ''                                            ,; //PROPRI
        'N'                                           ,; //BROWSE
        'A'                                           ,; //VISUAL
        'R'                                           ,; //CONTEXT
        ''                                            ,; //OBRIGAT
        ''                                            ,; //VLDUSER
        '1=Tarefa Separação;'                         +;
        '2=Tarefa Conferência;'                       +;
        '3=Conferência Expedição;'                    +;
        '4=Liberação Manual'                          ,; //CBOX
        '1=Tarea Separación;'                         +;
        '2=Tarea Conferencia;'                        +;
        '3=Conferencia Expedición;'                   +;
        '4=Desbloqueo Manual'                         ,; //CBOX SPA
        '1=Separation Task;'                          +;
        '2=Conference Task;'                          +;
        '3=Dipatch Conference;'                       +;
        '4=Manual Release'                            ,; //CBOX ENG
        ''                                            ,; //PICTVAR
        'StaticCall(WMSA070,WhenField,A,B)'           ,; //WHEN
        ''                                            ,; //INIBRW
        ''                                            ,; //SXG
        ''                                            ,; //FOLDER
        'N'                                           }) //PYME
EndIf

If !SX3->(DbSeek('D01_LIBPED'))
   aAdd( aSX3, { ;
        'D01'                                         ,; //Arquivo
        '07'                                          ,; //Ordem
        'D01_LIBPED'                                  ,; //Campo
        'C'                                           ,; //Tipo
        1                                             ,; //Tamanho
        0                                             ,; //Decimal
        'Lib. Pedido'                                 ,; //Titulo
        'Lib. Pedido'                                 ,; //Titulo SPA
        'Ord. Release'                                ,; //Titulo ENG
        'Liberação de Pedido'                         ,; //Descricao
        'Liberación de Pedido'                        ,; //Descricao SPA
        'Order Release'                               ,; //Descricao ENG
        '@!'                                          ,; //Picture
        'Pertence("1234")'                            ,; //VALID
        X3_USADO_USADO                                ,; //USADO
        '1'                                           ,; //RELACAO
        ''                                            ,; //F3
        1                                             ,; //NIVEL
        '†€'                                          ,; //RESERV
        ''                                            ,; //CHECK
        ''                                            ,; //TRIGGER
        ''                                            ,; //PROPRI
        'N'                                           ,; //BROWSE
        'A'                                           ,; //VISUAL
        'R'                                           ,; //CONTEXT
        ''                                            ,; //OBRIGAT
        ''                                            ,; //VLDUSER
        '1=Tarefa Separação;'                         +;
        '2=Tarefa Conferência;'                       +;
        '3=Conferência Expedição;'                    +;
        '4=Liberação Manual'                          ,; //CBOX
        '1=Tarea Separación;'                         +;
        '2=Tarea Conferencia;'                        +;
        '3=Conferencia Expedición;'                   +;
        '4=Desbloqueo Manual'                         ,; //CBOX SPA
        '1=Separation Task;'                          +;
        '2=Conference Task;'                          +;
        '3=Dipatch Conference;'                       +;
        '4=Manual Release'                            ,; //CBOX ENG
        ''                                            ,; //PICTVAR
        ''                                            ,; //WHEN
        ''                                            ,; //INIBRW
        ''                                            ,; //SXG
        ''                                            ,; //FOLDER
        'N'                                           }) //PYME
EndIf

Return (aSX3)

//--------------------------------------------------------------------
// Função de processamento de rotinas customizadas de atualização
//--------------------------------------------------------------------
Static Function UpdAtuRot()
Local aRot := {}

AAdd( aRot, {|| UpdHlp()   })
AAdd( aRot, {|| UpdAtuCmp()})

Return (aRot)

//--------------------------------------------------------------------
// Função para efetuar a atualização dos HELPS da tabela DC5
//--------------------------------------------------------------------
Static Function UpdHlp()
   Local cTexto   := ''
   Local aHelpPor :={}
   Local aHelpEng :={}
   Local aHelpSpa :={}

   conout('Atualizando Help do campo DC5_COFEXP')

   aHelpPor := {'Indica a utilização da conferência de ','expedição sem convocação, que deve ser ','executada posteriormente a separação.'}
   aHelpSpa := {'Indica el uso de la conferencia de ','expedición sin llamada, a realizar ','después de la separación.'}
   aHelpEng := {'Indicates the use of dispatch conference ','without call, which must be performed ','later separation.'}
   PutHelp( 'PDC5_COFEXP', aHelpPor, aHelpEng, aHelpSpa, .T. )

   conout('Atualizando Help do campo DC5_LIBPED')

   aHelpPor := {'Indica em que momento deve liberar o ','pedido de venda.'}
   aHelpSpa := {'Indica cuando debe liberar la orden de ','venta.'}
   aHelpEng := {'Indicates when it should release the ','sales order.'}
   PutHelp( 'PDC5_LIBPED', aHelpPor, aHelpEng, aHelpSpa, .T. )

   conout('Atualizando Help do campo D01_LIBPED')

   aHelpPor := {'Indica em que momento deve liberar o ','pedido de venda.'}
   aHelpSpa := {'Indica cuando debe liberar la orden de ','venta.'}
   aHelpEng := {'Indicates when it should release the ','sales order.'}
   PutHelp( 'PD01_LIBPED', aHelpPor, aHelpEng, aHelpSpa, .T. )

   cTexto += 'Atualizado Help dos campos DC5_COFEXP, DC5_LIBPED e D01_LIBPED'

Return cTexto

//--------------------------------------------------------------------
// Função para efetuar a atualização da tabela DC5
//--------------------------------------------------------------------
Static Function UpdAtuCmp()
Local aAreaAnt   := GetArea()
Local aAreaSM0   := SM0->(GetArea())
Local cQuery     := ''
Local cTexto     := ''
Local cEmpresa   := ''
Local cFilDC5    := ''
Local cFilD01    := ''
Local lFistFil   := .T. //Define se é a primeira filial
Local lWmsExpFil := .T. //Define se o parâmetro MV_WMSCEXP é por filial
Local lWmsLPCFil := .T. //Define se o parâmetro MV_WMSLPVC é por filial
Local cWMSCEXP   := ''
Local cWMSLPVC   := ''
Local cLibPed    := ''

   //REGRA PARA PREENCHIMENTO DO CAMPO DC5_LIBPED

   //MV_WMSCEXP - Conferência de Expedição
   //1 - Utiliza conferência de expedição e bloqueia o pedido até a conclusão;
   //2 - Utiliza conferência de expedição e libera o pedido após tarefa de separação;
   //3 - Não utiliza conferência de expedição;
   //4 - Utiliza conferência de expedição e efetua a liberação manual do pedido.

   //MV_WMSLPVC - Liberação do pedido de venda
   //1 - Libera o pedido no final da separação;
   //2 - Libera o pedido no final da conferência.

   //A combinação dos dois parâmetros definirão o preenchimento
   //do campo, conforme abaixo:

   //DC5_LIBPED - Liberação do pedido de venda
   //3 e 1 = 1 - Na tarefa de separação
   //3 e 2 = 2 - Na tarefa de conferência
   //2 e 1 = 1 - Na tarefa de separação
   //2 e 2 = 2 - Na tarefa de conferência
   //1 e 1 ou 2 = 3 - Na conferência de expedição
   //4 e 1 ou 2 = 4 - Liberação manual

   oProcess:IncRegua2( "Atualizando tabela DC5 ..." )

   //-- Recuperando a empresa atual posicionada na SM0
   cEmpresa := SM0->M0_CODIGO
   //-- Deve percorrer todas as filiais da empresa
   SM0->(DbSetOrder(1))
   SM0->(DbSeek(cEmpresa))

   While SM0->(!Eof()) .And. SM0->M0_CODIGO == cEmpresa

      //-- Preparando o ambiente para processar esta filial
      RpcSetEnv(SM0->M0_CODIGO, FWGETCODFILIAL,/*cEnvUser*/,/*cEnvPass*/,/*cEnvMod*/'WMS',/*cFunName*/,{'DC5','D01'})
      conout("Processando: Empresa: "+SM0->M0_CODIGO+" - Filial: "+SM0->M0_FILIAL+" - Codigo: "+FWGETCODFILIAL)
      cFilAnt := FWGETCODFILIAL

      cFilDC5 := xFilial('DC5')
      cFilD01 := xFilial('D01')

      If lFistFil .Or. !Empty(cFilDC5)

         conout("Inicio: "+Time()+" - Segundos: "+AllTrim(Str(Seconds())))

         BeginTran()

         //Só efetua releitura dos parâmetros quando estes forem por filial
         If lWmsExpFil
            cWMSCEXP := AllTrim(Iif(SuperGetMV('MV_WMSCEXP',.F.,'3') $ '124','1','2'))
         EndIf

         If lWmsLPCFil
            cWMSLPVC := AllTrim(SuperGetMV('MV_WMSLPVC',.F.,'1'))
         EndIf

         //Regra para preenchimento do campo
         If cWMSCEXP == '1'
            cLibPed := '3'
         ElseIf cWMSCEXP $ '23'
            cLibPed := Iif(cWMSLPVC=='1','1','2')
         ElseIf cWMSCEXP == '4'
            cLibPed := '4'
         EndIf

         conout("Atualizando campo DC5_COFEXP")

         cQuery := "UPDATE "+RetSqlName("DC5")+" SET DC5_COFEXP = '"+cWMSCEXP+"'"
         cQuery += " WHERE  DC5_FILIAL = '"+cFilDC5+"'"
         cQuery += "    AND DC5_TIPO   = '2'"
         cQuery += "    AND DC5_COFEXP = ' '"
         If ( TcSqlExec(cQuery) <> 0 )
            DisarmTransaction()
            UserException( TCSQLError() )
         EndIf

         conout("Atualizando campo DC5_LIBPED")

         cQuery := "UPDATE "+RetSqlName("DC5")+" SET DC5_LIBPED = '"+cLibPed+"'"
         cQuery += " WHERE  DC5_FILIAL = '"+cFilDC5+"'"
         cQuery += "    AND DC5_TIPO   = '2'"
         cQuery += "    AND DC5_LIBPED = ' '"
         If ( TcSqlExec(cQuery) <> 0 )
            DisarmTransaction()
            UserException( TCSQLError() )
         EndIf

         conout("Atualizando campo D01_LIBPED")

         cQuery := "UPDATE "+RetSqlName("D01")+" SET D01_LIBPED = '"+cLibPed+"'"
         cQuery += " WHERE  D01_FILIAL = '"+cFilD01+"'"
         cQuery += "    AND D01_LIBPED = ' '"
         If ( TcSqlExec(cQuery) <> 0 )
            DisarmTransaction()
            UserException( TCSQLError() )
         EndIf

         //Verifica se os parâmetros são por filial e efetua a exclusão
         SX6->(DbSetOrder(1))
         If SX6->(DbSeek(cFilAnt+'MV_WMSCEXP'))
            RecLock("SX6")
            SX6->(DbDelete())
            SX6->(MsUnlock())
            lWmsExpFil := .T.
         Else
            If SX6->(DbSeek(Space(Len(cFilAnt))+'MV_WMSCEXP'))
               RecLock("SX6")
               SX6->(DbDelete())
               SX6->(MsUnlock())
            EndIf
            lWmsExpFil := .F.
         EndIf

         SX6->(DbSetOrder(1))
         If SX6->(DbSeek(cFilAnt+'MV_WMSLPVC'))
            RecLock("SX6")
            SX6->(DbDelete())
            SX6->(MsUnlock())
            lWmsLPCFil := .T.
         Else
            If SX6->(DbSeek(Space(Len(cFilAnt))+'MV_WMSLPVC'))
               RecLock("SX6")
               SX6->(DbDelete())
               SX6->(MsUnlock())
            EndIf
            lWmsLPCFil := .F.
         EndIf

         EndTran()

         conout("Final: "+Time()+" - Segundos: "+AllTrim(Str(Seconds())))

      EndIf

      lFistFil := .F.
      SM0->(DbSkip())
   EndDo

   RestArea(aAreaSM0)
   RestArea(aAreaAnt)

   cTexto += "Atualizado o valor dos campos DC5_COFEXP, DC5_LIBPED e D01_LIBPED"

Return cTexto