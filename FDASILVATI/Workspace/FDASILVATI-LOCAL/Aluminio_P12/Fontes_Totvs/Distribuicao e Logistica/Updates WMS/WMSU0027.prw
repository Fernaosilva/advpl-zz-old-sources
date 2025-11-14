#INCLUDE 'PROTHEUS.CH' 

#DEFINE X3_USADO_NAOUSADO '€€€€€€€€€€€€€€€'
#DEFINE X3_USADO_USADO '€€€€€€€€€€€€€€ '

//--------------------------------------------------------------------
// Função de update de dicionários para compatibilização
//--------------------------------------------------------------------
Function WMSU0027()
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
AAdd( aRet, 'WMSU0027')
AAdd( aRet, 'Criação do campo Prioridade de Endereçamento.')
AAdd( aRet, 'TRZRY1')
AAdd( aRet, '')
AAdd( aRet, {;
             {'Criação do campo DC3_PRIEND'};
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
If !SX3->(DbSeek('DC3_PRIEND'))
   aAdd( aSX3, { ;
        'DC3'                                         ,; //Arquivo
        '20'                                          ,; //Ordem
        'DC3_PRIEND'                                  ,; //Campo
        'C'                                           ,; //Tipo
        1                                             ,; //Tamanho
        0                                             ,; //Decimal
        'Prior. End.'                                 ,; //Titulo
        'Prior. Dir.'                                 ,; //Titulo SPA
        'Prior. Addr.'                                ,; //Titulo ENG
        'Prioridade Endereçamento'                    ,; //Descricao
        'Prioridad en Dirigiéndose'                   ,; //Descricao SPA
        'Priority in Addressing'                      ,; //Descricao ENG
        '@!'                                          ,; //Picture
        'Pertence("12")'                              ,; //VALID
        X3_USADO_USADO                                ,; //USADO
        '1'                                           ,; //RELACAO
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
        '1=Picking;2=Pulmão'                          ,; //CBOX
        '1=Picking;2=Pulmon'                          ,; //CBOX SPA
        '1=Picking;2=Refil'                           ,; //CBOX ENG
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
// Função para efetuar a atualização dos HELPS da tabela DC3
//--------------------------------------------------------------------
Static Function UpdHlp()
   Local cTexto   := ''
   Local aHelpPor :={}
   Local aHelpEng :={}
   Local aHelpSpa :={}

   conout('Atualizando Help do campo DC3_PRIEND')

   aHelpPor := {'Define a prioridade do endereçamento ','entre o Pulmão e o Picking, indicando ','qual será a primeira estrutura a ser ','utilizada.'}
   aHelpSpa := {'Establece la prioridad en el tratamiento ','de entre el Pulmón y lo Picking, lo que ','indica que será la primera estructura ','para ser utilizado.'}
   aHelpEng := {'Sets the priority in addressing between ','the Refil and the Picking, indicating ','which will be the first structure to be ','used.'}
   PutHelp( 'PDC3_PRIEND', aHelpPor, aHelpEng, aHelpSpa, .T. )

   cTexto += 'Atualizado Help dos campos DC3_PRIEND'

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
Local cFilDC3    := ''
Local lFistFil   := .T. //Define se é a primeira filial

   oProcess:IncRegua2( "Atualizando tabela DC3 ..." )

   //-- Recuperando a empresa atual posicionada na SM0
   cEmpresa := SM0->M0_CODIGO
   //-- Deve percorrer todas as filiais da empresa
   SM0->(DbSetOrder(1))
   SM0->(DbSeek(cEmpresa))

   While SM0->(!Eof()) .And. SM0->M0_CODIGO == cEmpresa

      //-- Preparando o ambiente para processar esta filial
      RpcSetEnv(SM0->M0_CODIGO, FWGETCODFILIAL,/*cEnvUser*/,/*cEnvPass*/,/*cEnvMod*/'WMS',/*cFunName*/,{'DC3'})
      conout("Processando: Empresa: "+SM0->M0_CODIGO+" - Filial: "+SM0->M0_FILIAL+" - Codigo: "+FWGETCODFILIAL)
      cFilAnt := FWGETCODFILIAL

      cFilDC3 := xFilial('DC3')

      If lFistFil .Or. !Empty(cFilDC3)

         conout("Inicio: "+Time()+" - Segundos: "+AllTrim(Str(Seconds())))

         BeginTran()

         conout("Atualizando campo DC3_PRIEND")

         cQuery := "UPDATE "+RetSqlName("DC3")+" SET DC3_PRIEND = '1'"
         cQuery += " WHERE  DC3_FILIAL = '"+cFilDC3+"'"
         cQuery += "    AND DC3_PRIEND = ' '"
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

   cTexto += "Atualizado o valor do campo DC3_PRIEND"

Return cTexto