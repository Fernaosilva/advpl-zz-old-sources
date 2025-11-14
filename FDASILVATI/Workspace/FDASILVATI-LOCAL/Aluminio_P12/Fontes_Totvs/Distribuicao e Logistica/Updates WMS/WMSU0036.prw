#INCLUDE 'PROTHEUS.CH' 

//--------------------------------------------------------------------
// Função de update de dicionários para compatibilização
//--------------------------------------------------------------------
Function WMSU0036()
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

Return aRet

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
   AAdd( aRet, 'WMSU0036')
   AAdd( aRet, 'Criação do campo End. Mínimo (DC3_ENDMIN).')
   AAdd( aRet, 'TVVQZ0')
   AAdd( aRet, '')
   AAdd( aRet, {;
                {'Criação do campo End. Mínimo (DC3_ENDMIN).'};
               })

Return aRet

//--------------------------------------------------------------------
// Função de processamento da gravação do SX3 - Campos
//--------------------------------------------------------------------
Static Function UpdAtuSX3()
Local aSX3   := {}

    AAdd(aSX3,{;
         'DC3'                                                 ,; //X3_ARQUIVO
         '21'                                                  ,; //X3_ORDEM
         'DC3_ENDMIN'                                          ,; //X3_CAMPO
         'N'                                                   ,; //X3_TIPO
         9                                                     ,; //X3_TAMANHO
         2                                                     ,; //X3_DECIMAL
         'End. Minimo'                                         ,; //X3_TITULO
         'End. Minimo'                                         ,; //X3_TITSPA
         'End. Minimo'                                         ,; //X3_TITENG
         'Qtd. Minima Enderecamento'                           ,; //X3_DESCRIC
         'Qtd. Minima Enderecamento'                           ,; //X3_DESCSPA
         'Qtd. Minima Enderecamento'                           ,; //X3_DESCENG
         '@E 999999.99'                                        ,; //X3_PICTURE
         'Positivo()'                                          ,; //X3_VALID
         Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
         Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
         Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)  ,; //X3_USADO
         ''                                                    ,; //X3_RELACAO
         ''                                                    ,; //X3_F3
         1                                                     ,; //X3_NIVEL
         'ž€'                                                  ,; //X3_RESERV
         ''                                                    ,; //X3_CHECK
         ''                                                    ,; //X3_TRIGGER
         ''                                                    ,; //X3_PROPRI
         'N'                                                   ,; //X3_BROWSE
         'A'                                                   ,; //X3_VISUAL
         'R'                                                   ,; //X3_CONTEXT
         ''                                                    ,; //X3_OBRIGAT
         ''                                                    ,; //X3_VLDUSER
         ''                                                    ,; //X3_CBOX
         ''                                                    ,; //X3_CBOXSPA
         ''                                                    ,; //X3_CBOXENG
         ''                                                    ,; //X3_PICTVAR
         ''                                                    ,; //X3_WHEN
         ''                                                    ,; //X3_INIBRW
         ''                                                    ,; //X3_GRPSXG
         ''                                                    ,; //X3_FOLDER
         'N'                                                   ,; //X3_PYME
         'N'                                                   ,; //X3_ORTOGRA
         'N'                                                   }) //X3_IDXFLD

Return aSX3

//--------------------------------------------------------------------
// Função de processamento de rotinas customizadas de atualização
//--------------------------------------------------------------------
Static Function UpdAtuRot()
Local aRot := {}

   aAdd( aRot, {|| UpdHlpDC3()})

Return aRot

//--------------------------------------------------------------------
// Função para efetuar a atualização dos HELPS da tabela DC3
//--------------------------------------------------------------------
Static Function UpdHlpDC3()
Local cTexto := "Atualizado o help do campo DC3_ENDMIN."
Local aHelpPor :={}
Local aHelpEng :={}
Local aHelpSpa :={}

    aHelpPor := {"Indica a quantidade mínima para ","endereçamento na estrutura."}
    aHelpSpa := {"Indica a quantidade mínima para ","endereçamento na estrutura."}
    aHelpEng := {"Indica a quantidade mínima para ","endereçamento na estrutura."}
    PutHelp( "PDC3_ENDMIN", aHelpPor, aHelpEng, aHelpSpa, .T. )

Return cTexto
