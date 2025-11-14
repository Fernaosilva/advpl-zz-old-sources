#INCLUDE "PROTHEUS.CH" 

#define X3_USADO_EMUSO "€€€€€€€€€€€€€€ "
#define X3_RESERV_USADO "þÀ"

//--------------------------------------------------------------------
// Função de update de dicionários para compatibilização
//--------------------------------------------------------------------
Function WMSU0019()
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
AAdd( aRet, 'WMSU0019')
AAdd( aRet, 'Alteração nas tabelas de montagem de volumes e conferência (DCS,DCT,DCU,D02,D04)')
AAdd( aRet, 'THVOUC')
AAdd( aRet, 'WMSU0018')
AAdd( aRet, {;
             {"Recria indice unico DCS",;
              "Recria indice unico DCT",;
              "Recria indice unico DCU",;
              "Altera indice unico D02",;
              "Altera indice unico D04",;
              "Reordena campos DCS,DCT e DCU",;
              "Atualiza tabelas (D00,D01,D02,D03,D04)"};
            })
Return (aRet)

//--------------------------------------------------------------------
// Função de processamento da gravação do SIX - Indices
//--------------------------------------------------------------------
Static Function UpdAtuSIX()
Local aSIX := {}

AAdd( aSIX, {'DCT','1',;
   'DCT_FILIAL+DCT_CARGA+DCT_PEDIDO+DCT_CODPRO+DCT_LOTE+DCT_SUBLOT+DCT_IDDCF',;
   'Carga + Pedido + Produto + Lote + Sublote + Seq.Servico',;
   'Carga + Pedido + Producto + Lote + Sublote + Sec.Servicio',;
   'Load + Order + Product + Lot + Sub-lot + Serv.Sequence',;
   'S','','','S'} )

AAdd( aSIX, {'D00','1',;
   'D00_FILIAL+D00_CARGA+D00_PEDIDO+D00_CODEND',;
   'Carga + Pedido + Endereco','Carga + Pedido + Direccion',;
   'Load + Order + Address',;
   'S','','','S'} )
AAdd( aSIX, {'D00','2',;
   'D00_FILIAL+D00_CARGA+D00_PEDIDO+D00_CODDOC',;
   'Carga + Pedido + Doca','Carga + Pedido + Darsena',;
   'Load + Order + Dock',;
   'S','','','S'} )
AAdd( aSIX, {'D00','3',;
   'D00_FILIAL+D00_PEDIDO+D00_CODEND',;
   'Pedido + Endereco','Pedido + Direccion',;
   'Order + Address',;
   'S','','','S'} )

AAdd( aSIX, {,'D01','1',;
   'D01_FILIAL+D01_CARGA+D01_PEDIDO',;
   'Carga + Pedido','Carga + Pedido',;
   'Load + Order',;
   'S','','','S'} )

AAdd( aSIX, {'D02','1',;
   'D02_FILIAL+D02_CARGA+D02_PEDIDO+D02_CODPRO+D02_LOTE+D02_SUBLOT+D02_IDDCF',;
   'Carga + Pedido + Produto + Lote + Sub-Lote + Seq.Servico',;
   'Carga + Pedido + Producto + Lote + Sublote + Sec.Servicio',;
   'Load + Order + Product + Lot + Sub-lot + Serv.Sequence',;
   'S','','','S'} )
AAdd( aSIX, {'D02','2',;
   'D02_FILIAL+D02_IDDCF',;
   'Seq.Servico',;
   'Sec.Servicio',;
   'Serv.Sequence',;
   'S','','','S'} )

AAdd( aSIX, {'D03','1',;
   'D03_FILIAL+D03_CARGA+D03_PEDIDO+D03_CODOPE',;
   'Carga + Pedido + Op. Embarque',;
   'Carga + Pedido + Op. Embarque',;
   'Load + Order + Shipment Op.',;
   'S','','','S'} )

AAdd( aSIX, {'D04','1',;
   'D04_FILIAL+D04_CARGA+D04_PEDIDO+D04_CODOPE+D04_CODPRO+D04_LOTE+D04_SUBLOT+D04_IDDCF',; //CHAVE
   'Carga + Pedido + Operador + Produto + Lote + Sub-Lote + Seq.Servico',;  //DESCRICAO
   'Carga + Pedido + Operador + Producto + Lote + Sublote + Sec.Servicio',; //DESCSPA
   'Load + Order + Operator + Product + Lot + Sub-lot + Serv.Sequence',;    //DESCENG
   'S','','','S'} )

DbSelectArea('SIX')
SIX->(DbSetOrder(1))
If SIX->(DbSeek('D042'))
   RecLock('SIX', .F.)
   SIX->(DbDelete())
   MsUnlock()
EndIf

Return (aSIX)

//--------------------------------------------------------------------
// Função de processamento da gravação do SX2 - Arquivos
//--------------------------------------------------------------------
Static Function UpdAtuSX2()
Local aSX2   := {}
Local cEmpr  := ""
Local cPath  := ""
Local cModo  := "E"
Local cModoE := "E"
Local cModoU := "E"

DbSelectArea( "SX2" )
SX2->(DbSetOrder(1))
SX2->(DbGoTop())
cPath := SX2->X2_PATH
cPath := Iif( Right( AllTrim( cPath ), 1 ) <> "\", PadR( AllTrim( cPath ) + "\", Len( cPath ) ), cPath )
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

If SX2->(MsSeek("SC9",.F.))
   cModo  := SX2->X2_MODO
   cModoE := SX2->X2_MODOEMP
   cModoU := SX2->X2_MODOUN
EndIf

SX2->(MsSeek("DCS",.F.))
If AllTrim(SX2->X2_UNICO) != 'DCS_FILIAL+DCS_CARGA+DCS_PEDIDO'
   AAdd(aSX2, {'DCS',;           //Chave
               SX2->X2_PATH,;    //Path
               SX2->X2_ARQUIVO,; //Nome do Arquivo
               SX2->X2_NOME,;    //Nome Português
               SX2->X2_NOMESPA,; //Nome Espanhol
               SX2->X2_NOMEENG,; //Nome Inglês
               SX2->X2_DELET,;   //Delete
               cModo,;           //Modo - (C)Compartilhado ou (E)Exclusivo
               SX2->X2_TTS,;     //TTS
               SX2->X2_ROTINA,;  //Rotina
               'N',;             //Pyme
               'DCS_FILIAL+DCS_CARGA+DCS_PEDIDO',;//Unico
               cModoE,;          //Modo Empresa
               cModoU,;          //Modo Unidade
               42})              //Módulo
EndIf

SX2->(MsSeek("DCT",.F.))
If AllTrim(SX2->X2_UNICO) != 'DCT_FILIAL+DCT_CARGA+DCT_PEDIDO+DCT_CODPRO+DCT_LOTE+DCT_SUBLOT+DCT_IDDCF'
   AAdd(aSX2, {'DCT',;           //Chave
               SX2->X2_PATH,;    //Path
               SX2->X2_ARQUIVO,; //Nome do Arquivo
               SX2->X2_NOME,;    //Nome Português
               SX2->X2_NOMESPA,; //Nome Espanhol
               SX2->X2_NOMEENG,; //Nome Inglês
               SX2->X2_DELET,;   //Delete
               cModo,;           //Modo - (C)Compartilhado ou (E)Exclusivo
               SX2->X2_TTS,;     //TTS
               SX2->X2_ROTINA,;  //Rotina
               'N',;             //Pyme
               'DCT_FILIAL+DCT_CARGA+DCT_PEDIDO+DCT_CODPRO+DCT_LOTE+DCT_SUBLOT+DCT_IDDCF',;//Unico
               cModoE,;          //Modo Empresa
               cModoU,;          //Modo Unidade
               42})              //Módulo
EndIf

SX2->(MsSeek("DCU",.F.))
If AllTrim(SX2->X2_UNICO) != 'DCU_FILIAL+DCU_CARGA+DCU_PEDIDO+DCU_CODVOL'
   AAdd(aSX2, {'DCU',;           //Chave
               SX2->X2_PATH,;    //Path
               SX2->X2_ARQUIVO,; //Nome do Arquivo
               SX2->X2_NOME,;    //Nome Português
               SX2->X2_NOMESPA,; //Nome Espanhol
               SX2->X2_NOMEENG,; //Nome Inglês
               SX2->X2_DELET,;   //Delete
               cModo,;           //Modo - (C)Compartilhado ou (E)Exclusivo
               SX2->X2_TTS,;     //TTS
               SX2->X2_ROTINA,;  //Rotina
               'N',;             //Pyme
               'DCU_FILIAL+DCU_CARGA+DCU_PEDIDO+DCU_CODVOL',;//Unico
               cModoE,;          //Modo Empresa
               cModoU,;          //Modo Unidade
               42})              //Módulo
EndIf

If SX2->(MsSeek("D00",.F.))
   If (SX2->X2_MODO <> cModo) .Or. (SX2->X2_MODOUN <> cModoU) .Or. (SX2->X2_MODOEMP <> cModoE)
      AAdd(aSX2, {'D00',;           //Chave
                  SX2->X2_PATH,;    //Path
                  SX2->X2_ARQUIVO,; //Nome do Arquivo
                  SX2->X2_NOME,;    //Nome Português
                  SX2->X2_NOMESPA,; //Nome Espanhol
                  SX2->X2_NOMEENG,; //Nome Inglês
                  SX2->X2_DELET,;   //Delete
                  cModo,;           //Modo - (C)Compartilhado ou (E)Exclusivo
                  SX2->X2_TTS,;     //TTS
                  SX2->X2_ROTINA,;  //Rotina
                  'N',;             //Pyme
                  SX2->X2_UNICO,;   //Unico
                  cModoE,;          //Modo Empresa
                  cModoU,;          //Modo Unidade
                  42})              //Módulo
   EndIf
Else
   aAdd( aSX2, { ;
               'D00', ;          //Chave
               cPath, ;          //Path
               'D00'+cEmpr, ;    //Nome do Arquivo
               'Enderecamento de Carga/Pedido', ; //Nome Português
               'Direccionam de Cargas/Pedido', ;  //Nome Espanhol
               'Load/Order Addressing', ;         //Nome Inglês
               0,;     //Delete
               cModo,; //Modo - (C)Compartilhado ou (E)Exclusivo
               '',;    //TTS
               '',;    //Rotina
               'N',;   //Pyme
               'D00_FILIAL+D00_CARGA+D00_PEDIDO+D00_CODEND',;//Unico
               cModoE,;//Modo Empresa
               cModoU,;//Modo Unidade
               42})    //Módulo
EndIf

If SX2->(MsSeek("D01",.F.))
   If (SX2->X2_MODO <> cModo) .Or. (SX2->X2_MODOUN <> cModoU) .Or. (SX2->X2_MODOEMP <> cModoE)
      AAdd(aSX2, {'D01',;           //Chave
                  SX2->X2_PATH,;    //Path
                  SX2->X2_ARQUIVO,; //Nome do Arquivo
                  SX2->X2_NOME,;    //Nome Português
                  SX2->X2_NOMESPA,; //Nome Espanhol
                  SX2->X2_NOMEENG,; //Nome Inglês
                  SX2->X2_DELET,;   //Delete
                  cModo,;           //Modo - (C)Compartilhado ou (E)Exclusivo
                  SX2->X2_TTS,;     //TTS
                  SX2->X2_ROTINA,;  //Rotina
                  'N',;             //Pyme
                  SX2->X2_UNICO,;   //Unico
                  cModoE,;          //Modo Empresa
                  cModoU,;          //Modo Unidade
                  42})              //Módulo
   EndIf
Else
   AAdd(aSX2, {'D01',;           //Chave
               cPath,;           //Path
               'D01'+cEmpr,;     //Nome do Arquivo
               'Conferencia de Carga/Pedido',;  //Nome Português
               'Verificacion de Carga/Pedido',; //Nome Espanhol
               'Load/Order Check',;             //Nome Inglês
               0,;     //Delete
               cModo,; //Modo - (C)Compartilhado ou (E)Exclusivo
               '',;    //TTS
               '',;    //Rotina
               'N',;   //Pyme
               'D01_FILIAL+D01_CARGA+D01_PEDIDO',;//Unico
               cModoE,;//Modo Empresa
               cModoU,;//Modo Unidade
               42})    //Módulo
EndIf
If SX2->(MsSeek("D02",.F.))
   If (SX2->X2_MODO <> cModo) .Or. (SX2->X2_MODOUN <> cModoU) .Or. (SX2->X2_MODOEMP <> cModoE)
      AAdd(aSX2, {'D02',;           //Chave
                  SX2->X2_PATH,;    //Path
                  SX2->X2_ARQUIVO,; //Nome do Arquivo
                  SX2->X2_NOME,;    //Nome Português
                  SX2->X2_NOMESPA,; //Nome Espanhol
                  SX2->X2_NOMEENG,; //Nome Inglês
                  SX2->X2_DELET,;   //Delete
                  cModo,;           //Modo - (C)Compartilhado ou (E)Exclusivo
                  SX2->X2_TTS,;     //TTS
                  SX2->X2_ROTINA,;  //Rotina
                  'N',;             //Pyme
                  'D02_FILIAL+D02_CARGA+D02_PEDIDO+D02_CODPRO+D02_LOTE+D02_SUBLOT+D02_IDDCF',;//Unico
                  cModoE,;          //Modo Empresa
                  cModoU,;          //Modo Unidade
                  42})              //Módulo
   EndIf
Else
   AAdd(aSX2, {'D02',;           //Chave
               cPath,;           //Path
               'D02'+cEmpr,;     //Nome do Arquivo
               'Produtos Conf. De Carga/Pedido',; //Nome Português
               'Produtos Verif. De Carga/Pedid',; //Nome Espanhol
               'Load/Order Check Products',;      //Nome Inglês
               0,;     //Delete
               cModo,; //Modo - (C)Compartilhado ou (E)Exclusivo
               '',;    //TTS
               '',;    //Rotina
               'N',;   //Pyme
               'D02_FILIAL+D02_CARGA+D02_PEDIDO+D02_CODPRO+D02_LOTE+D02_SUBLOT+D02_IDDCF',;//Unico
               cModoE,;//Modo Empresa
               cModoU,;//Modo Unidade
               42})    //Módulo
EndIf
If SX2->(MsSeek("D04",.F.))
   If (SX2->X2_MODO <> cModo) .Or. (SX2->X2_MODOUN <> cModoU) .Or. (SX2->X2_MODOEMP <> cModoE)
      AAdd(aSX2, {'D04',;           //Chave
                  SX2->X2_PATH,;    //Path
                  SX2->X2_ARQUIVO,; //Nome do Arquivo
                  SX2->X2_NOME,;    //Nome Português
                  SX2->X2_NOMESPA,; //Nome Espanhol
                  SX2->X2_NOMEENG,; //Nome Inglês
                  SX2->X2_DELET,;   //Delete
                  cModo,;           //Modo - (C)Compartilhado ou (E)Exclusivo
                  SX2->X2_TTS,;     //TTS
                  SX2->X2_ROTINA,;  //Rotina
                  'N',;             //Pyme
                  'D04_FILIAL+D04_CARGA+D04_PEDIDO+D04_CODOPE+D04_CODPRO+D04_LOTE+D04_SUBLOT+D04_IDDCF',;//Unico
                  cModoE,;          //Modo Empresa
                  cModoU,;          //Modo Unidade
                  42})              //Módulo
   EndIf
Else
   AAdd(aSX2, {'D04',;           //Chave
               cPath,;           //Path
               'D04'+cEmpr,;     //Nome do Arquivo
               'Produtos Por Operador da Conf.',; //Nome Português
               'Productos por Operador de Ver.',; //Nome Espanhol
               'Products per Check Operator',;    //Nome Inglês
               0,;     //Delete
               cModo,; //Modo - (C)Compartilhado ou (E)Exclusivo
               '',;    //TTS
               '',;    //Rotina
               'N',;   //Pyme
               'D04_FILIAL+D04_CARGA+D04_PEDIDO+D04_CODOPE+D04_CODPRO+D04_LOTE+D04_SUBLOT+D04_IDDCF',;//Unico
               cModoE,;//Modo Empresa
               cModoU,;//Modo Unidade
               42})    //Módulo
EndIf

Return (aSX2)

//--------------------------------------------------------------------
// Função de processamento da gravação do SX3 - Campos
//--------------------------------------------------------------------
Static Function UpdAtuSX3()
Local aSX3   := {}
Local cUsadoFil := ""
Local cUsadoKey := ""
Local cUsadoNor := ""

cUsadoFil := Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
             Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
             Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)

cUsadoKey := Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
             Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
             Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)

cUsadoNor := Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
             Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
             Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)

SX3->(DbSetOrder(2))
If SX3->(!MsSeek("D00_FILIAL",.F.))
   AAdd( aSX3, { ;
      'D00'   ,; //X3_ARQUIVO
      '01'   ,; //X3_ORDEM
      'D00_FILIAL'   ,; //X3_CAMPO
      'C'   ,; //X3_TIPO
      2     ,; //X3_TAMANHO
      0     ,; //X3_DECIMAL
      'Filial'    ,; //X3_TITULO
      'Sucursal'   ,; //X3_TITSPA
      'Branch'    ,; //X3_TITENG
      'Filial'    ,; //X3_DESCRIC
      'Sucursal'   ,; //X3_DESCSPA
      'Branch'    ,; //X3_DESCENG
      ''   ,; //X3_PICTURE
      ''   ,; //X3_VALID
      cUsadoFil,; //X3_USADO
      ''   ,; //X3_RELACAO
      ''   ,; //X3_F3
      1     ,; //X3_NIVEL
      Chr(128) + Chr(128)   ,; //X3_RESERV
      ''   ,; //X3_CHECK
      ''   ,; //X3_TRIGGER
      ''   ,; //X3_PROPRI
      'N'   ,; //X3_BROWSE
      'A'   ,; //X3_VISUAL
      'R'   ,; //X3_CONTEXT
      ''   ,; //X3_OBRIGAT
      ''   ,; //X3_VLDUSER
      ''   ,; //X3_CBOX
      ''   ,; //X3_CBOXSPA
      ''   ,; //X3_CBOXENG
      ''   ,; //X3_PICTVAR
      ''   ,; //X3_WHEN
      ''   ,; //X3_INIBRW
      '033'   ,; //X3_GRPSXG
      ''   ,; //X3_FOLDER
      'S'} ) //X3_PYME

   AAdd( aSX3, { ;
      'D00'   ,; //X3_ARQUIVO
      '02'   ,; //X3_ORDEM
      'D00_CARGA'   ,; //X3_CAMPO
      'C'   ,; //X3_TIPO
      6     ,; //X3_TAMANHO
      0     ,; //X3_DECIMAL
      'Carga'     ,; //X3_TITULO
      'Carga'     ,; //X3_TITSPA
      'Load'      ,; //X3_TITENG
      'Numero da Carga'    ,; //X3_DESCRIC
      'Numero de Carga'    ,; //X3_DESCSPA
      'Load Number'   ,; //X3_DESCENG
      '@!'   ,; //X3_PICTURE
      ''   ,; //X3_VALID
      cUsadoKey,; //X3_USADO
      ''   ,; //X3_RELACAO
      ''   ,; //X3_F3
      1     ,; //X3_NIVEL
      Chr(133) + Chr(128)   ,; //X3_RESERV
      ''   ,; //X3_CHECK
      ''   ,; //X3_TRIGGER
      ''   ,; //X3_PROPRI
      'S'   ,; //X3_BROWSE
      'A'   ,; //X3_VISUAL
      'R'   ,; //X3_CONTEXT
      ''   ,; //X3_OBRIGAT
      ''   ,; //X3_VLDUSER
      ''   ,; //X3_CBOX
      ''   ,; //X3_CBOXSPA
      ''   ,; //X3_CBOXENG
      ''   ,; //X3_PICTVAR
      ''   ,; //X3_WHEN
      ''   ,; //X3_INIBRW
      ''   ,; //X3_GRPSXG
      ''   ,; //X3_FOLDER
      'S'} ) //X3_PYME

   AAdd( aSX3, { ;
      'D00'   ,; //X3_ARQUIVO
      '03'   ,; //X3_ORDEM
      'D00_PEDIDO'   ,; //X3_CAMPO
      'C'   ,; //X3_TIPO
      6     ,; //X3_TAMANHO
      0     ,; //X3_DECIMAL
      'Pedido'    ,; //X3_TITULO
      'Pedido'    ,; //X3_TITSPA
      'Order'     ,; //X3_TITENG
      'Numero do Pedido'   ,; //X3_DESCRIC
      'Numero de Pedido'   ,; //X3_DESCSPA
      'Order Number'    ,; //X3_DESCENG
      '@!'   ,; //X3_PICTURE
      ''   ,; //X3_VALID
      cUsadoKey,; //X3_USADO
      ''   ,; //X3_RELACAO
      ''   ,; //X3_F3
      1     ,; //X3_NIVEL
      Chr(133) + Chr(128)   ,; //X3_RESERV
      ''   ,; //X3_CHECK
      ''   ,; //X3_TRIGGER
      ''   ,; //X3_PROPRI
      'S'   ,; //X3_BROWSE
      'A'   ,; //X3_VISUAL
      'R'   ,; //X3_CONTEXT
      ''   ,; //X3_OBRIGAT
      ''   ,; //X3_VLDUSER
      ''   ,; //X3_CBOX
      ''   ,; //X3_CBOXSPA
      ''   ,; //X3_CBOXENG
      ''   ,; //X3_PICTVAR
      ''   ,; //X3_WHEN
      ''   ,; //X3_INIBRW
      ''   ,; //X3_GRPSXG
      ''   ,; //X3_FOLDER
      'S'} ) //X3_PYME

   AAdd( aSX3, { ;
      'D00'   ,; //X3_ARQUIVO
      '04'   ,; //X3_ORDEM
      'D00_CODEND'   ,; //X3_CAMPO
      'C'   ,; //X3_TIPO
      15   ,; //X3_TAMANHO
      0     ,; //X3_DECIMAL
      'Endereco'   ,; //X3_TITULO
      'Direccion'   ,; //X3_TITSPA
      'Address'      ,; //X3_TITENG
      'Codigo do Endereco'   ,; //X3_DESCRIC
      'Codigo de Direccion'   ,; //X3_DESCSPA
      'Address Code'    ,; //X3_DESCENG
      '@!'   ,; //X3_PICTURE
      ''   ,; //X3_VALID
      cUsadoKey,; //X3_USADO
      ''   ,; //X3_RELACAO
      ''   ,; //X3_F3
      1     ,; //X3_NIVEL
      Chr(133) + Chr(128)   ,; //X3_RESERV
      ''   ,; //X3_CHECK
      ''   ,; //X3_TRIGGER
      ''   ,; //X3_PROPRI
      'S'   ,; //X3_BROWSE
      'A'   ,; //X3_VISUAL
      'R'   ,; //X3_CONTEXT
      ''   ,; //X3_OBRIGAT
      ''   ,; //X3_VLDUSER
      ''   ,; //X3_CBOX
      ''   ,; //X3_CBOXSPA
      ''   ,; //X3_CBOXENG
      ''   ,; //X3_PICTVAR
      ''   ,; //X3_WHEN
      ''   ,; //X3_INIBRW
      ''   ,; //X3_GRPSXG
      ''   ,; //X3_FOLDER
      'S'} ) //X3_PYME

   AAdd( aSX3, { ;
      'D00'   ,; //X3_ARQUIVO
      '05'   ,; //X3_ORDEM
      'D00_OPEEND'   ,; //X3_CAMPO
      'C'   ,; //X3_TIPO
      6     ,; //X3_TAMANHO
      0     ,; //X3_DECIMAL
      'Operador End'    ,; //X3_TITULO
      'Operador Dir'    ,; //X3_TITSPA
      'Addr. Oper.'   ,; //X3_TITENG
      'Codigo Operador Endereco',; //X3_DESCRIC
      'Codigo Operador Direccion'  ,; //X3_DESCSPA
      'Address Operator Code'   ,; //X3_DESCENG
      '@!'   ,; //X3_PICTURE
      ''   ,; //X3_VALID
      cUsadoNor,; //X3_USADO
      ''   ,; //X3_RELACAO
      ''   ,; //X3_F3
      1     ,; //X3_NIVEL
      Chr(132) + Chr(128)   ,; //X3_RESERV
      ''   ,; //X3_CHECK
      ''   ,; //X3_TRIGGER
      ''   ,; //X3_PROPRI
      'N'   ,; //X3_BROWSE
      'A'   ,; //X3_VISUAL
      'R'   ,; //X3_CONTEXT
      ''   ,; //X3_OBRIGAT
      ''   ,; //X3_VLDUSER
      ''   ,; //X3_CBOX
      ''   ,; //X3_CBOXSPA
      ''   ,; //X3_CBOXENG
      ''   ,; //X3_PICTVAR
      ''   ,; //X3_WHEN
      ''   ,; //X3_INIBRW
      ''   ,; //X3_GRPSXG
      ''   ,; //X3_FOLDER
      'S'} ) //X3_PYME

   AAdd( aSX3, { ;
      'D00'   ,; //X3_ARQUIVO
      '06'   ,; //X3_ORDEM
      'D00_NOPEND'   ,; //X3_CAMPO
      'C'   ,; //X3_TIPO
      30   ,; //X3_TAMANHO
      0     ,; //X3_DECIMAL
      'Operador End'    ,; //X3_TITULO
      'Operador Dir'    ,; //X3_TITSPA
      'Addr. Oper.'   ,; //X3_TITENG
      'Operador Endereco'   ,; //X3_DESCRIC
      'Operador Direccion'   ,; //X3_DESCSPA
      'Address Operator'   ,; //X3_DESCENG
      '@!'   ,; //X3_PICTURE
      ''   ,; //X3_VALID
      cUsadoNor,; //X3_USADO
      ''   ,; //X3_RELACAO
      ''   ,; //X3_F3
      1     ,; //X3_NIVEL
      Chr(132) + Chr(128)   ,; //X3_RESERV
      ''   ,; //X3_CHECK
      ''   ,; //X3_TRIGGER
      ''   ,; //X3_PROPRI
      'S'   ,; //X3_BROWSE
      'V'   ,; //X3_VISUAL
      'V'   ,; //X3_CONTEXT
      ''   ,; //X3_OBRIGAT
      ''   ,; //X3_VLDUSER
      ''   ,; //X3_CBOX
      ''   ,; //X3_CBOXSPA
      ''   ,; //X3_CBOXENG
      ''   ,; //X3_PICTVAR
      ''   ,; //X3_WHEN
      "Posicione('DCD',1,xFilial('DCD')+D00->(D00_OPEEND),'DCD_NOMFUN')"   ,; //X3_INIBRW
      ''   ,; //X3_GRPSXG
      ''   ,; //X3_FOLDER
      'S'} ) //X3_PYME

   AAdd( aSX3, { ;
      'D00'   ,; //X3_ARQUIVO
      '07'   ,; //X3_ORDEM
      'D00_DATEND'   ,; //X3_CAMPO
      'D'   ,; //X3_TIPO
      8     ,; //X3_TAMANHO
      0     ,; //X3_DECIMAL
      'Dt. Enderec.'    ,; //X3_TITULO
      'Fc. Direcc.'   ,; //X3_TITSPA
      'Addr. Date'   ,; //X3_TITENG
      'Data do Enderecamento'   ,; //X3_DESCRIC
      'Fecha de Direccionamiento'  ,; //X3_DESCSPA
      'Addressing Date'    ,; //X3_DESCENG
      ''   ,; //X3_PICTURE
      ''   ,; //X3_VALID
      cUsadoNor,; //X3_USADO
      ''   ,; //X3_RELACAO
      ''   ,; //X3_F3
      1     ,; //X3_NIVEL
      Chr(132) + Chr(128)   ,; //X3_RESERV
      ''   ,; //X3_CHECK
      ''   ,; //X3_TRIGGER
      ''   ,; //X3_PROPRI
      'S'   ,; //X3_BROWSE
      'A'   ,; //X3_VISUAL
      'R'   ,; //X3_CONTEXT
      ''   ,; //X3_OBRIGAT
      ''   ,; //X3_VLDUSER
      ''   ,; //X3_CBOX
      ''   ,; //X3_CBOXSPA
      ''   ,; //X3_CBOXENG
      ''   ,; //X3_PICTVAR
      ''   ,; //X3_WHEN
      ''   ,; //X3_INIBRW
      ''   ,; //X3_GRPSXG
      ''   ,; //X3_FOLDER
      'S'} ) //X3_PYME

   AAdd( aSX3, { ;
      'D00'   ,; //X3_ARQUIVO
      '08'   ,; //X3_ORDEM
      'D00_HOREND'   ,; //X3_CAMPO
      'C'   ,; //X3_TIPO
      5     ,; //X3_TAMANHO
      0     ,; //X3_DECIMAL
      'Hr. Enderec.'    ,; //X3_TITULO
      'Hr. Direcc.'   ,; //X3_TITSPA
      'Addr. Time'   ,; //X3_TITENG
      'Hora do Enderecamento'   ,; //X3_DESCRIC
      'Hora del Direccionam.'   ,; //X3_DESCSPA
      'Addressing Time'    ,; //X3_DESCENG
      '99:99'     ,; //X3_PICTURE
      ''   ,; //X3_VALID
      cUsadoNor,; //X3_USADO
      ''   ,; //X3_RELACAO
      ''   ,; //X3_F3
      1     ,; //X3_NIVEL
      Chr(132) + Chr(128)   ,; //X3_RESERV
      ''   ,; //X3_CHECK
      ''   ,; //X3_TRIGGER
      ''   ,; //X3_PROPRI
      'S'   ,; //X3_BROWSE
      'A'   ,; //X3_VISUAL
      'R'   ,; //X3_CONTEXT
      ''   ,; //X3_OBRIGAT
      ''   ,; //X3_VLDUSER
      ''   ,; //X3_CBOX
      ''   ,; //X3_CBOXSPA
      ''   ,; //X3_CBOXENG
      ''   ,; //X3_PICTVAR
      ''   ,; //X3_WHEN
      ''   ,; //X3_INIBRW
      ''   ,; //X3_GRPSXG
      ''   ,; //X3_FOLDER
      'S'} ) //X3_PYME

   AAdd( aSX3, { ;
      'D00'   ,; //X3_ARQUIVO
      '09'   ,; //X3_ORDEM
      'D00_CODDOC'   ,; //X3_CAMPO
      'C'   ,; //X3_TIPO
      15   ,; //X3_TAMANHO
      0     ,; //X3_DECIMAL
      'Doca'      ,; //X3_TITULO
      'Darsena'      ,; //X3_TITSPA
      'Dock'      ,; //X3_TITENG
      'Codigo da Doca'     ,; //X3_DESCRIC
      'Codigo da Darsena'   ,; //X3_DESCSPA
      'Dock Code'   ,; //X3_DESCENG
      '@!'   ,; //X3_PICTURE
      ''   ,; //X3_VALID
      cUsadoNor,; //X3_USADO
      ''   ,; //X3_RELACAO
      ''   ,; //X3_F3
      1     ,; //X3_NIVEL
      Chr(132) + Chr(128)   ,; //X3_RESERV
      ''   ,; //X3_CHECK
      ''   ,; //X3_TRIGGER
      ''   ,; //X3_PROPRI
      'S'   ,; //X3_BROWSE
      'A'   ,; //X3_VISUAL
      'R'   ,; //X3_CONTEXT
      ''   ,; //X3_OBRIGAT
      ''   ,; //X3_VLDUSER
      ''   ,; //X3_CBOX
      ''   ,; //X3_CBOXSPA
      ''   ,; //X3_CBOXENG
      ''   ,; //X3_PICTVAR
      ''   ,; //X3_WHEN
      ''   ,; //X3_INIBRW
      ''   ,; //X3_GRPSXG
      ''   ,; //X3_FOLDER
      'S'} ) //X3_PYME

   AAdd( aSX3, { ;
      'D00'   ,; //X3_ARQUIVO
      '10'   ,; //X3_ORDEM
      'D00_OPEDOC'   ,; //X3_CAMPO
      'C'   ,; //X3_TIPO
      6     ,; //X3_TAMANHO
      0     ,; //X3_DECIMAL
      'Op. Transf.'   ,; //X3_TITULO
      'Op. Transf.'   ,; //X3_TITSPA
      'Transf. Op.'   ,; //X3_TITENG
      'Codigo do Operador Transf'  ,; //X3_DESCRIC
      'Codigo de Operador Transf'  ,; //X3_DESCSPA
      'Transfer Operator Code' ,; //X3_DESCENG
      '@!'   ,; //X3_PICTURE
      ''   ,; //X3_VALID
      cUsadoNor,; //X3_USADO
      ''   ,; //X3_RELACAO
      ''   ,; //X3_F3
      1     ,; //X3_NIVEL
      Chr(132) + Chr(128)   ,; //X3_RESERV
      ''   ,; //X3_CHECK
      ''   ,; //X3_TRIGGER
      ''   ,; //X3_PROPRI
      'N'   ,; //X3_BROWSE
      'A'   ,; //X3_VISUAL
      'R'   ,; //X3_CONTEXT
      ''   ,; //X3_OBRIGAT
      ''   ,; //X3_VLDUSER
      ''   ,; //X3_CBOX
      ''   ,; //X3_CBOXSPA
      ''   ,; //X3_CBOXENG
      ''   ,; //X3_PICTVAR
      ''   ,; //X3_WHEN
      ''   ,; //X3_INIBRW
      ''   ,; //X3_GRPSXG
      ''   ,; //X3_FOLDER
      'S'} ) //X3_PYME

   AAdd( aSX3, { ;
      'D00'   ,; //X3_ARQUIVO
      '11'   ,; //X3_ORDEM
      'D00_NOPETR'   ,; //X3_CAMPO
      'C'   ,; //X3_TIPO
      30   ,; //X3_TAMANHO
      0     ,; //X3_DECIMAL
      'Op. Transf.'   ,; //X3_TITULO
      'Op. Transf.'   ,; //X3_TITSPA
      'Transf. Op.'   ,; //X3_TITENG
      'Operador Transferencia' ,; //X3_DESCRIC
      'Operador Transferencia' ,; //X3_DESCSPA
      'Transfer Operator'   ,; //X3_DESCENG
      '@!'   ,; //X3_PICTURE
      ''   ,; //X3_VALID
      cUsadoNor,; //X3_USADO
      ''   ,; //X3_RELACAO
      ''   ,; //X3_F3
      1     ,; //X3_NIVEL
      Chr(132) + Chr(128)   ,; //X3_RESERV
      ''   ,; //X3_CHECK
      ''   ,; //X3_TRIGGER
      ''   ,; //X3_PROPRI
      'S'   ,; //X3_BROWSE
      'V'   ,; //X3_VISUAL
      'V'   ,; //X3_CONTEXT
      ''   ,; //X3_OBRIGAT
      ''   ,; //X3_VLDUSER
      ''   ,; //X3_CBOX
      ''   ,; //X3_CBOXSPA
      ''   ,; //X3_CBOXENG
      ''   ,; //X3_PICTVAR
      ''   ,; //X3_WHEN
      "Posicione('DCD',1,xFilial('DCD')+D00->D00_OPEDOC,'DCD_NOMFUN')"     ,; //X3_INIBRW
      ''   ,; //X3_GRPSXG
      ''   ,; //X3_FOLDER
      'S'} ) //X3_PYME

   AAdd( aSX3, { ;
      'D00'   ,; //X3_ARQUIVO
      '12'   ,; //X3_ORDEM
      'D00_DATDOC'   ,; //X3_CAMPO
      'D'   ,; //X3_TIPO
      8     ,; //X3_TAMANHO
      0     ,; //X3_DECIMAL
      'Dt. Transf.'   ,; //X3_TITULO
      'Fc. Transfer'    ,; //X3_TITSPA
      'Transf. Date'    ,; //X3_TITENG
      'Data da Transferencia'   ,; //X3_DESCRIC
      'Fecha de Transferencia' ,; //X3_DESCSPA
      'Transfer Date'      ,; //X3_DESCENG
      ''   ,; //X3_PICTURE
      ''   ,; //X3_VALID
      cUsadoNor,; //X3_USADO
      ''   ,; //X3_RELACAO
      ''   ,; //X3_F3
      1     ,; //X3_NIVEL
      Chr(132) + Chr(128)   ,; //X3_RESERV
      ''   ,; //X3_CHECK
      ''   ,; //X3_TRIGGER
      ''   ,; //X3_PROPRI
      'S'   ,; //X3_BROWSE
      'A'   ,; //X3_VISUAL
      'R'   ,; //X3_CONTEXT
      ''   ,; //X3_OBRIGAT
      ''   ,; //X3_VLDUSER
      ''   ,; //X3_CBOX
      ''   ,; //X3_CBOXSPA
      ''   ,; //X3_CBOXENG
      ''   ,; //X3_PICTVAR
      ''   ,; //X3_WHEN
      ''   ,; //X3_INIBRW
      ''   ,; //X3_GRPSXG
      ''   ,; //X3_FOLDER
      'S'} ) //X3_PYME

   AAdd( aSX3, { ;
      'D00'   ,; //X3_ARQUIVO
      '13'   ,; //X3_ORDEM
      'D00_HORDOC'   ,; //X3_CAMPO
      'C'   ,; //X3_TIPO
      5     ,; //X3_TAMANHO
      0     ,; //X3_DECIMAL
      'Hr. Transf.'   ,; //X3_TITULO
      'Hr. Transf.'   ,; //X3_TITSPA
      'Transf. Time'    ,; //X3_TITENG
      'Hora da Transferencia'   ,; //X3_DESCRIC
      'Hora de Transferencia'   ,; //X3_DESCSPA
      'Transfer Time'      ,; //X3_DESCENG
      '99:99'     ,; //X3_PICTURE
      ''   ,; //X3_VALID
      cUsadoNor,; //X3_USADO
      ''   ,; //X3_RELACAO
      ''   ,; //X3_F3
      1     ,; //X3_NIVEL
      Chr(132) + Chr(128)   ,; //X3_RESERV
      ''   ,; //X3_CHECK
      ''   ,; //X3_TRIGGER
      ''   ,; //X3_PROPRI
      'S'   ,; //X3_BROWSE
      'A'   ,; //X3_VISUAL
      'R'   ,; //X3_CONTEXT
      ''   ,; //X3_OBRIGAT
      ''   ,; //X3_VLDUSER
      ''   ,; //X3_CBOX
      ''   ,; //X3_CBOXSPA
      ''   ,; //X3_CBOXENG
      ''   ,; //X3_PICTVAR
      ''   ,; //X3_WHEN
      ''   ,; //X3_INIBRW
      ''   ,; //X3_GRPSXG
      ''   ,; //X3_FOLDER
      'S'} ) //X3_PYME

   AAdd( aSX3, { ;
      'D00'   ,; //X3_ARQUIVO
      '14'   ,; //X3_ORDEM
      'D00_OPEEMB'   ,; //X3_CAMPO
      'C'   ,; //X3_TIPO
      6     ,; //X3_TAMANHO
      0     ,; //X3_DECIMAL
      'Op. Embarque'    ,; //X3_TITULO
      'Op. Embarque'    ,; //X3_TITSPA
      'Shipment Op.'    ,; //X3_TITENG
      'Codigo do Operador Embarq'  ,; //X3_DESCRIC
      'Codigo de Operador Embarq'  ,; //X3_DESCSPA
      'Shipment Operator Code' ,; //X3_DESCENG
      '@!'   ,; //X3_PICTURE
      ''   ,; //X3_VALID
      cUsadoNor,; //X3_USADO
      ''   ,; //X3_RELACAO
      ''   ,; //X3_F3
      1     ,; //X3_NIVEL
      Chr(132) + Chr(128)   ,; //X3_RESERV
      ''   ,; //X3_CHECK
      ''   ,; //X3_TRIGGER
      ''   ,; //X3_PROPRI
      'S'   ,; //X3_BROWSE
      'A'   ,; //X3_VISUAL
      'R'   ,; //X3_CONTEXT
      ''   ,; //X3_OBRIGAT
      ''   ,; //X3_VLDUSER
      ''   ,; //X3_CBOX
      ''   ,; //X3_CBOXSPA
      ''   ,; //X3_CBOXENG
      ''   ,; //X3_PICTVAR
      ''   ,; //X3_WHEN
      ''   ,; //X3_INIBRW
      ''   ,; //X3_GRPSXG
      ''   ,; //X3_FOLDER
      'S'} ) //X3_PYME

   AAdd( aSX3, { ;
      'D00'   ,; //X3_ARQUIVO
      '15'   ,; //X3_ORDEM
      'D00_NOPEMB'   ,; //X3_CAMPO
      'C'   ,; //X3_TIPO
      30   ,; //X3_TAMANHO
      0     ,; //X3_DECIMAL
      'Op. Embarque'    ,; //X3_TITULO
      'Op. Embarque'    ,; //X3_TITSPA
      'Shipment Op.'    ,; //X3_TITENG
      'Nome Operador Embarque' ,; //X3_DESCRIC
      'Nom Operador Embarque'   ,; //X3_DESCSPA
      'Shipment Operator Name' ,; //X3_DESCENG
      '@!'   ,; //X3_PICTURE
      ''   ,; //X3_VALID
      cUsadoNor,; //X3_USADO
      ''   ,; //X3_RELACAO
      ''   ,; //X3_F3
      1     ,; //X3_NIVEL
      Chr(132) + Chr(128)   ,; //X3_RESERV
      ''   ,; //X3_CHECK
      ''   ,; //X3_TRIGGER
      ''   ,; //X3_PROPRI
      'S'   ,; //X3_BROWSE
      'V'   ,; //X3_VISUAL
      'V'   ,; //X3_CONTEXT
      ''   ,; //X3_OBRIGAT
      ''   ,; //X3_VLDUSER
      ''   ,; //X3_CBOX
      ''   ,; //X3_CBOXSPA
      ''   ,; //X3_CBOXENG
      ''   ,; //X3_PICTVAR
      ''   ,; //X3_WHEN
      "Posicione('DCD',1,xFilial('DCD')+D00->D00_OPEEMB,'DCD_NOMFUN')"     ,; //X3_INIBRW
      ''   ,; //X3_GRPSXG
      ''   ,; //X3_FOLDER
      'S'} ) //X3_PYME

   AAdd( aSX3, { ;
      'D00'   ,; //X3_ARQUIVO
      '16'   ,; //X3_ORDEM
      'D00_DATEMB'   ,; //X3_CAMPO
      'D'   ,; //X3_TIPO
      8     ,; //X3_TAMANHO
      0     ,; //X3_DECIMAL
      'Dt. Embarque'    ,; //X3_TITULO
      'Fc. Embarque'    ,; //X3_TITSPA
      'Shipm. Date'   ,; //X3_TITENG
      'Data do Embarque'   ,; //X3_DESCRIC
      'Fecha del Embarque'   ,; //X3_DESCSPA
      'Shipment Date'      ,; //X3_DESCENG
      ''   ,; //X3_PICTURE
      ''   ,; //X3_VALID
      cUsadoNor,; //X3_USADO
      ''   ,; //X3_RELACAO
      ''   ,; //X3_F3
      1     ,; //X3_NIVEL
      Chr(132) + Chr(128)   ,; //X3_RESERV
      ''   ,; //X3_CHECK
      ''   ,; //X3_TRIGGER
      ''   ,; //X3_PROPRI
      'S'   ,; //X3_BROWSE
      'A'   ,; //X3_VISUAL
      'R'   ,; //X3_CONTEXT
      ''   ,; //X3_OBRIGAT
      ''   ,; //X3_VLDUSER
      ''   ,; //X3_CBOX
      ''   ,; //X3_CBOXSPA
      ''   ,; //X3_CBOXENG
      ''   ,; //X3_PICTVAR
      ''   ,; //X3_WHEN
      ''   ,; //X3_INIBRW
      ''   ,; //X3_GRPSXG
      ''   ,; //X3_FOLDER
      'S'} ) //X3_PYME

   AAdd( aSX3, { ;
      'D00'   ,; //X3_ARQUIVO
      '17'   ,; //X3_ORDEM
      'D00_HOREMB'   ,; //X3_CAMPO
      'C'   ,; //X3_TIPO
      5     ,; //X3_TAMANHO
      0     ,; //X3_DECIMAL
      'Hr. Embarque'    ,; //X3_TITULO
      'Hr. Embarque'    ,; //X3_TITSPA
      'Shipm. Time'   ,; //X3_TITENG
      'Hora do Embarque'   ,; //X3_DESCRIC
      'Hora del Embarque'   ,; //X3_DESCSPA
      'Shipment Time'      ,; //X3_DESCENG
      '99:99'     ,; //X3_PICTURE
      ''   ,; //X3_VALID
      cUsadoNor,; //X3_USADO
      ''   ,; //X3_RELACAO
      ''   ,; //X3_F3
      1     ,; //X3_NIVEL
      Chr(132) + Chr(128)   ,; //X3_RESERV
      ''   ,; //X3_CHECK
      ''   ,; //X3_TRIGGER
      ''   ,; //X3_PROPRI
      'S'   ,; //X3_BROWSE
      'A'   ,; //X3_VISUAL
      'R'   ,; //X3_CONTEXT
      ''   ,; //X3_OBRIGAT
      ''   ,; //X3_VLDUSER
      ''   ,; //X3_CBOX
      ''   ,; //X3_CBOXSPA
      ''   ,; //X3_CBOXENG
      ''   ,; //X3_PICTVAR
      ''   ,; //X3_WHEN
      ''   ,; //X3_INIBRW
      ''   ,; //X3_GRPSXG
      ''   ,; //X3_FOLDER
      'S'} ) //X3_PYME
EndIf //Fim da tabela D00

//
// Campos Tabela D01
//
If SX3->(!MsSeek("D01_FILIAL",.F.))
   AAdd( aSX3, { ;
      'D01'   ,; //X3_ARQUIVO
      '01'   ,; //X3_ORDEM
      'D01_FILIAL'   ,; //X3_CAMPO
      'C'   ,; //X3_TIPO
      2     ,; //X3_TAMANHO
      0     ,; //X3_DECIMAL
      'Filial'    ,; //X3_TITULO
      'Sucursal'   ,; //X3_TITSPA
      'Branch'    ,; //X3_TITENG
      'Filial'    ,; //X3_DESCRIC
      'Sucursal'   ,; //X3_DESCSPA
      'Branch'    ,; //X3_DESCENG
      ''   ,; //X3_PICTURE
      ''   ,; //X3_VALID
      cUsadoNor,; //X3_USADO
      ''   ,; //X3_RELACAO
      ''   ,; //X3_F3
      1     ,; //X3_NIVEL
      Chr(132) + Chr(128)   ,; //X3_RESERV
      ''   ,; //X3_CHECK
      ''   ,; //X3_TRIGGER
      ''   ,; //X3_PROPRI
      ''   ,; //X3_BROWSE
      ''   ,; //X3_VISUAL
      ''   ,; //X3_CONTEXT
      ''   ,; //X3_OBRIGAT
      ''   ,; //X3_VLDUSER
      ''   ,; //X3_CBOX
      ''   ,; //X3_CBOXSPA
      ''   ,; //X3_CBOXENG
      ''   ,; //X3_PICTVAR
      ''   ,; //X3_WHEN
      ''   ,; //X3_INIBRW
      '033'   ,; //X3_GRPSXG
      ''   ,; //X3_FOLDER
      'S'} ) //X3_PYME

   AAdd( aSX3, { ;
      'D01'   ,; //X3_ARQUIVO
      '02'   ,; //X3_ORDEM
      'D01_CARGA'   ,; //X3_CAMPO
      'C'   ,; //X3_TIPO
      6     ,; //X3_TAMANHO
      0     ,; //X3_DECIMAL
      'Carga'     ,; //X3_TITULO
      'Carga'     ,; //X3_TITSPA
      'Load'      ,; //X3_TITENG
      'Numero da Carga'    ,; //X3_DESCRIC
      'Numero de Carga'    ,; //X3_DESCSPA
      'Load Number'   ,; //X3_DESCENG
      '@!'   ,; //X3_PICTURE
      ''   ,; //X3_VALID
      cUsadoKey,; //X3_USADO
      ''   ,; //X3_RELACAO
      ''   ,; //X3_F3
      1     ,; //X3_NIVEL
      Chr(133) + Chr(128)   ,; //X3_RESERV
      ''   ,; //X3_CHECK
      ''   ,; //X3_TRIGGER
      ''   ,; //X3_PROPRI
      'S'   ,; //X3_BROWSE
      'A'   ,; //X3_VISUAL
      'R'   ,; //X3_CONTEXT
      ''   ,; //X3_OBRIGAT
      ''   ,; //X3_VLDUSER
      ''   ,; //X3_CBOX
      ''   ,; //X3_CBOXSPA
      ''   ,; //X3_CBOXENG
      ''   ,; //X3_PICTVAR
      ''   ,; //X3_WHEN
      ''   ,; //X3_INIBRW
      ''   ,; //X3_GRPSXG
      ''   ,; //X3_FOLDER
      'S'} ) //X3_PYME

   AAdd( aSX3, { ;
      'D01'   ,; //X3_ARQUIVO
      '03'   ,; //X3_ORDEM
      'D01_PEDIDO'   ,; //X3_CAMPO
      'C'   ,; //X3_TIPO
      6     ,; //X3_TAMANHO
      0     ,; //X3_DECIMAL
      'Pedido'    ,; //X3_TITULO
      'Pedido'    ,; //X3_TITSPA
      'Order'     ,; //X3_TITENG
      'Numero do Pedido'   ,; //X3_DESCRIC
      'Numero de Pedido'   ,; //X3_DESCSPA
      'Order Number'    ,; //X3_DESCENG
      '@!'   ,; //X3_PICTURE
      ''   ,; //X3_VALID
      cUsadoKey,; //X3_USADO
      ''   ,; //X3_RELACAO
      ''   ,; //X3_F3
      1     ,; //X3_NIVEL
      Chr(133) + Chr(128)   ,; //X3_RESERV
      ''   ,; //X3_CHECK
      ''   ,; //X3_TRIGGER
      ''   ,; //X3_PROPRI
      'S'   ,; //X3_BROWSE
      'A'   ,; //X3_VISUAL
      'R'   ,; //X3_CONTEXT
      ''   ,; //X3_OBRIGAT
      ''   ,; //X3_VLDUSER
      ''   ,; //X3_CBOX
      ''   ,; //X3_CBOXSPA
      ''   ,; //X3_CBOXENG
      ''   ,; //X3_PICTVAR
      ''   ,; //X3_WHEN
      ''   ,; //X3_INIBRW
      ''   ,; //X3_GRPSXG
      ''   ,; //X3_FOLDER
      'S'} ) //X3_PYME

   AAdd( aSX3, { ;
      'D01'   ,; //X3_ARQUIVO
      '04'   ,; //X3_ORDEM
      'D01_STATUS'   ,; //X3_CAMPO
      'C'   ,; //X3_TIPO
      1     ,; //X3_TAMANHO
      0     ,; //X3_DECIMAL
      'Status Conf.'    ,; //X3_TITULO
      'Estatus Veri'    ,; //X3_TITSPA
      'Check Status'    ,; //X3_TITENG
      'Status da Conferencia'   ,; //X3_DESCRIC
      'Estatus de Verific.'   ,; //X3_DESCSPA
      'Check Status'    ,; //X3_DESCENG
      '@!'   ,; //X3_PICTURE
      'Pertence("123")'    ,; //X3_VALID
      cUsadoNor,; //X3_USADO
      ''   ,; //X3_RELACAO
      ''   ,; //X3_F3
      1     ,; //X3_NIVEL
      Chr(133) + Chr(128)   ,; //X3_RESERV
      ''   ,; //X3_CHECK
      ''   ,; //X3_TRIGGER
      ''   ,; //X3_PROPRI
      'N'   ,; //X3_BROWSE
      'A'   ,; //X3_VISUAL
      'R'   ,; //X3_CONTEXT
      ''   ,; //X3_OBRIGAT
      ''   ,; //X3_VLDUSER
      '1=Aguardando Conferencia; 2=Conferencia em Andamento; 3=Conferido'     ,; //X3_CBOX
      '1=Aguardando Verificacion; 2=Verificacion en Proceso; 3=Verificado'    ,; //X3_CBOXSPA
      '1=Waiting for Check; 2=Checking; 3=Checked'                   ,; //X3_CBOXENG
      ''   ,; //X3_PICTVAR
      ''   ,; //X3_WHEN
      ''   ,; //X3_INIBRW
      ''   ,; //X3_GRPSXG
      ''   ,; //X3_FOLDER
      'S'} ) //X3_PYME

   AAdd( aSX3, { ;
      'D01'   ,; //X3_ARQUIVO
      '05'   ,; //X3_ORDEM
      'D01_DATA'   ,; //X3_CAMPO
      'D'   ,; //X3_TIPO
      8     ,; //X3_TAMANHO
      0     ,; //X3_DECIMAL
      'Dt. Geracao'   ,; //X3_TITULO
      'Fc. Generac.'    ,; //X3_TITSPA
      'Gener. Date'   ,; //X3_TITENG
      'Data da Geracao'    ,; //X3_DESCRIC
      'Fecha de Generacion'   ,; //X3_DESCSPA
      'Generation Date'    ,; //X3_DESCENG
      ''   ,; //X3_PICTURE
      ''   ,; //X3_VALID
      cUsadoNor,; //X3_USADO
      ''   ,; //X3_RELACAO
      ''   ,; //X3_F3
      1     ,; //X3_NIVEL
      Chr(133) + Chr(128)   ,; //X3_RESERV
      ''   ,; //X3_CHECK
      ''   ,; //X3_TRIGGER
      ''   ,; //X3_PROPRI
      'S'   ,; //X3_BROWSE
      'A'   ,; //X3_VISUAL
      'R'   ,; //X3_CONTEXT
      ''   ,; //X3_OBRIGAT
      ''   ,; //X3_VLDUSER
      ''   ,; //X3_CBOX
      ''   ,; //X3_CBOXSPA
      ''   ,; //X3_CBOXENG
      ''   ,; //X3_PICTVAR
      ''   ,; //X3_WHEN
      ''   ,; //X3_INIBRW
      ''   ,; //X3_GRPSXG
      ''   ,; //X3_FOLDER
      'S'} ) //X3_PYME

   AAdd( aSX3, { ;
      'D01'   ,; //X3_ARQUIVO
      '06'   ,; //X3_ORDEM
      'D01_HORA'   ,; //X3_CAMPO
      'C'   ,; //X3_TIPO
      5     ,; //X3_TAMANHO
      0     ,; //X3_DECIMAL
      'Hr. Geracao'   ,; //X3_TITULO
      'Hr. Generac.'    ,; //X3_TITSPA
      'Gener. Time'   ,; //X3_TITENG
      'Hora Geracao'    ,; //X3_DESCRIC
      'Hora Generacion'    ,; //X3_DESCSPA
      'Generation Time'    ,; //X3_DESCENG
      '99:99'     ,; //X3_PICTURE
      ''   ,; //X3_VALID
      cUsadoNor,; //X3_USADO
      ''   ,; //X3_RELACAO
      ''   ,; //X3_F3
      1     ,; //X3_NIVEL
      Chr(133) + Chr(128)   ,; //X3_RESERV
      ''   ,; //X3_CHECK
      ''   ,; //X3_TRIGGER
      ''   ,; //X3_PROPRI
      'S'   ,; //X3_BROWSE
      'A'   ,; //X3_VISUAL
      'R'   ,; //X3_CONTEXT
      ''   ,; //X3_OBRIGAT
      ''   ,; //X3_VLDUSER
      ''   ,; //X3_CBOX
      ''   ,; //X3_CBOXSPA
      ''   ,; //X3_CBOXENG
      ''   ,; //X3_PICTVAR
      ''   ,; //X3_WHEN
      ''   ,; //X3_INIBRW
      ''   ,; //X3_GRPSXG
      ''   ,; //X3_FOLDER
      'S'} ) //X3_PYME
EndIf //Fim da tabela D01

//
// Campos Tabela D02
//
If SX3->(!MsSeek("D02_FILIAL",.F.))
AAdd( aSX3, { ;
   'D02'   ,; //X3_ARQUIVO
   '01'   ,; //X3_ORDEM
   'D02_FILIAL'   ,; //X3_CAMPO
   'C'   ,; //X3_TIPO
   2     ,; //X3_TAMANHO
   0     ,; //X3_DECIMAL
   'Filial'    ,; //X3_TITULO
   'Sucursal'   ,; //X3_TITSPA
   'Branch'    ,; //X3_TITENG
   'Filial'    ,; //X3_DESCRIC
   'Sucursal'   ,; //X3_DESCSPA
   'Branch'    ,; //X3_DESCENG
   ''   ,; //X3_PICTURE
   ''   ,; //X3_VALID
   cUsadoFil,; //X3_USADO
   ''   ,; //X3_RELACAO
   ''   ,; //X3_F3
   1     ,; //X3_NIVEL
   Chr(128) + Chr(128)   ,; //X3_RESERV
   ''   ,; //X3_CHECK
   ''   ,; //X3_TRIGGER
   ''   ,; //X3_PROPRI
   ''   ,; //X3_BROWSE
   ''   ,; //X3_VISUAL
   ''   ,; //X3_CONTEXT
   ''   ,; //X3_OBRIGAT
   ''   ,; //X3_VLDUSER
   ''   ,; //X3_CBOX
   ''   ,; //X3_CBOXSPA
   ''   ,; //X3_CBOXENG
   ''   ,; //X3_PICTVAR
   ''   ,; //X3_WHEN
   ''   ,; //X3_INIBRW
   '033'   ,; //X3_GRPSXG
   ''   ,; //X3_FOLDER
   'S'} ) //X3_PYME

AAdd( aSX3, { ;
   'D02'   ,; //X3_ARQUIVO
   '02'   ,; //X3_ORDEM
   'D02_CARGA'   ,; //X3_CAMPO
   'C'   ,; //X3_TIPO
   6     ,; //X3_TAMANHO
   0     ,; //X3_DECIMAL
   'Carga'     ,; //X3_TITULO
   'Carga'     ,; //X3_TITSPA
   'Load'      ,; //X3_TITENG
   'Numero da Carga'    ,; //X3_DESCRIC
   'Numero de Carga'    ,; //X3_DESCSPA
   'Load Number'   ,; //X3_DESCENG
   '@!'   ,; //X3_PICTURE
   ''   ,; //X3_VALID
   cUsadoKey,; //X3_USADO
   ''   ,; //X3_RELACAO
   ''   ,; //X3_F3
   1     ,; //X3_NIVEL
   Chr(133) + Chr(128)   ,; //X3_RESERV
   ''   ,; //X3_CHECK
   ''   ,; //X3_TRIGGER
   ''   ,; //X3_PROPRI
   'S'   ,; //X3_BROWSE
   'A'   ,; //X3_VISUAL
   'R'   ,; //X3_CONTEXT
   ''   ,; //X3_OBRIGAT
   ''   ,; //X3_VLDUSER
   ''   ,; //X3_CBOX
   ''   ,; //X3_CBOXSPA
   ''   ,; //X3_CBOXENG
   ''   ,; //X3_PICTVAR
   ''   ,; //X3_WHEN
   ''   ,; //X3_INIBRW
   ''   ,; //X3_GRPSXG
   ''   ,; //X3_FOLDER
   'S'} ) //X3_PYME

AAdd( aSX3, { ;
   'D02'   ,; //X3_ARQUIVO
   '03'   ,; //X3_ORDEM
   'D02_PEDIDO'   ,; //X3_CAMPO
   'C'   ,; //X3_TIPO
   6     ,; //X3_TAMANHO
   0     ,; //X3_DECIMAL
   'Pedido'    ,; //X3_TITULO
   'Pedido'    ,; //X3_TITSPA
   'Order'     ,; //X3_TITENG
   'Numero do Pedido'   ,; //X3_DESCRIC
   'Numero de Pedido'   ,; //X3_DESCSPA
   'Order Number'    ,; //X3_DESCENG
   '@!'   ,; //X3_PICTURE
   ''   ,; //X3_VALID
   cUsadoKey,; //X3_USADO
   ''   ,; //X3_RELACAO
   ''   ,; //X3_F3
   1     ,; //X3_NIVEL
   Chr(133) + Chr(128)   ,; //X3_RESERV
   ''   ,; //X3_CHECK
   ''   ,; //X3_TRIGGER
   ''   ,; //X3_PROPRI
   'S'   ,; //X3_BROWSE
   'A'   ,; //X3_VISUAL
   'R'   ,; //X3_CONTEXT
   ''   ,; //X3_OBRIGAT
   ''   ,; //X3_VLDUSER
   ''   ,; //X3_CBOX
   ''   ,; //X3_CBOXSPA
   ''   ,; //X3_CBOXENG
   ''   ,; //X3_PICTVAR
   ''   ,; //X3_WHEN
   ''   ,; //X3_INIBRW
   ''   ,; //X3_GRPSXG
   ''   ,; //X3_FOLDER
   'S'} ) //X3_PYME

AAdd( aSX3, { ;
   'D02'   ,; //X3_ARQUIVO
   '04'   ,; //X3_ORDEM
   'D02_CODPRO'   ,; //X3_CAMPO
   'C'   ,; //X3_TIPO
   15   ,; //X3_TAMANHO
   0     ,; //X3_DECIMAL
   'Produto'      ,; //X3_TITULO
   'Producto'   ,; //X3_TITSPA
   'Product'      ,; //X3_TITENG
   'Codigo do Produto'   ,; //X3_DESCRIC
   'Codigo del Producto'   ,; //X3_DESCSPA
   'Product Code'    ,; //X3_DESCENG
   '@!'   ,; //X3_PICTURE
   ''   ,; //X3_VALID
   cUsadoKey,; //X3_USADO
   ''   ,; //X3_RELACAO
   ''   ,; //X3_F3
   1     ,; //X3_NIVEL
   Chr(133) + Chr(128)   ,; //X3_RESERV
   ''   ,; //X3_CHECK
   ''   ,; //X3_TRIGGER
   ''   ,; //X3_PROPRI
   'S'   ,; //X3_BROWSE
   'A'   ,; //X3_VISUAL
   'R'   ,; //X3_CONTEXT
   ''   ,; //X3_OBRIGAT
   ''   ,; //X3_VLDUSER
   ''   ,; //X3_CBOX
   ''   ,; //X3_CBOXSPA
   ''   ,; //X3_CBOXENG
   ''   ,; //X3_PICTVAR
   ''   ,; //X3_WHEN
   ''   ,; //X3_INIBRW
   '030'   ,; //X3_GRPSXG
   ''   ,; //X3_FOLDER
   'S'} ) //X3_PYME

AAdd( aSX3, { ;
   'D02'   ,; //X3_ARQUIVO
   '05'   ,; //X3_ORDEM
   'D02_DESPRO'   ,; //X3_CAMPO
   'C'   ,; //X3_TIPO
   30   ,; //X3_TAMANHO
   0     ,; //X3_DECIMAL
   'Descricao'   ,; //X3_TITULO
   'Descripcion'   ,; //X3_TITSPA
   'Description'   ,; //X3_TITENG
   'Descricao do Produto',; //X3_DESCRIC
   'Descripcion del Producto',; //X3_DESCSPA
   'Product Description'   ,; //X3_DESCENG
   '@!'   ,; //X3_PICTURE
   ''   ,; //X3_VALID
   cUsadoNor,; //X3_USADO
   ''   ,; //X3_RELACAO
   ''   ,; //X3_F3
   1     ,; //X3_NIVEL
   Chr(132) + Chr(128)   ,; //X3_RESERV
   ''   ,; //X3_CHECK
   ''   ,; //X3_TRIGGER
   ''   ,; //X3_PROPRI
   'S'   ,; //X3_BROWSE
   'V'   ,; //X3_VISUAL
   'V'   ,; //X3_CONTEXT
   ''   ,; //X3_OBRIGAT
   ''   ,; //X3_VLDUSER
   ''   ,; //X3_CBOX
   ''   ,; //X3_CBOXSPA
   ''   ,; //X3_CBOXENG
   ''   ,; //X3_PICTVAR
   ''   ,; //X3_WHEN
   "Posicione('SB1',1,xFilial('SB1')+D02->D02_CODPRO,'B1_DESC')"        ,; //X3_INIBRW
   ''   ,; //X3_GRPSXG
   ''   ,; //X3_FOLDER
   'S'} ) //X3_PYME

AAdd( aSX3, { ;
   'D02'   ,; //X3_ARQUIVO
   '06'   ,; //X3_ORDEM
   'D02_LOTE'   ,; //X3_CAMPO
   'C'   ,; //X3_TIPO
   10   ,; //X3_TAMANHO
   0     ,; //X3_DECIMAL
   'Lote'      ,; //X3_TITULO
   'Lote'      ,; //X3_TITSPA
   'Lot'   ,; //X3_TITENG
   'Numero do Lote'     ,; //X3_DESCRIC
   'Numero de Lote'     ,; //X3_DESCSPA
   'Lot Number'   ,; //X3_DESCENG
   ''   ,; //X3_PICTURE
   ''   ,; //X3_VALID
   cUsadoKey,; //X3_USADO
   ''   ,; //X3_RELACAO
   ''   ,; //X3_F3
   1     ,; //X3_NIVEL
   Chr(132) + Chr(128)   ,; //X3_RESERV
   ''   ,; //X3_CHECK
   ''   ,; //X3_TRIGGER
   ''   ,; //X3_PROPRI
   'S'   ,; //X3_BROWSE
   'A'   ,; //X3_VISUAL
   'R'   ,; //X3_CONTEXT
   ''   ,; //X3_OBRIGAT
   ''   ,; //X3_VLDUSER
   ''   ,; //X3_CBOX
   ''   ,; //X3_CBOXSPA
   ''   ,; //X3_CBOXENG
   ''   ,; //X3_PICTVAR
   ''   ,; //X3_WHEN
   ''   ,; //X3_INIBRW
   '068'   ,; //X3_GRPSXG
   ''   ,; //X3_FOLDER
   'S'} ) //X3_PYME

AAdd( aSX3, { ;
   'D02'   ,; //X3_ARQUIVO
   '07'   ,; //X3_ORDEM
   'D02_SUBLOT'   ,; //X3_CAMPO
   'C'   ,; //X3_TIPO
   6     ,; //X3_TAMANHO
   0     ,; //X3_DECIMAL
   'Sub-Lote'   ,; //X3_TITULO
   'Sublote'      ,; //X3_TITSPA
   'Sub-lot'      ,; //X3_TITENG
   'Sub-Lote'   ,; //X3_DESCRIC
   'Sublote'      ,; //X3_DESCSPA
   'Sub-lot'      ,; //X3_DESCENG
   '@!'   ,; //X3_PICTURE
   ''   ,; //X3_VALID
   cUsadoKey,; //X3_USADO
   ''   ,; //X3_RELACAO
   ''   ,; //X3_F3
   1     ,; //X3_NIVEL
   Chr(133) + Chr(128)   ,; //X3_RESERV
   ''   ,; //X3_CHECK
   ''   ,; //X3_TRIGGER
   ''   ,; //X3_PROPRI
   'S'   ,; //X3_BROWSE
   'A'   ,; //X3_VISUAL
   'R'   ,; //X3_CONTEXT
   ''   ,; //X3_OBRIGAT
   ''   ,; //X3_VLDUSER
   ''   ,; //X3_CBOX
   ''   ,; //X3_CBOXSPA
   ''   ,; //X3_CBOXENG
   ''   ,; //X3_PICTVAR
   ''   ,; //X3_WHEN
   ''   ,; //X3_INIBRW
   ''   ,; //X3_GRPSXG
   ''   ,; //X3_FOLDER
   'S'} ) //X3_PYME

AAdd( aSX3, { ;
   'D02'   ,; //X3_ARQUIVO
   '08'   ,; //X3_ORDEM
   'D02_IDDCF'   ,; //X3_CAMPO
   'C'   ,; //X3_TIPO
   6     ,; //X3_TAMANHO
   0     ,; //X3_DECIMAL
   'Seq.Servico'  ,; //X3_TITULO
   'Sec.Servicio'   ,; //X3_TITSPA
   'Doc.Sequence'   ,; //X3_TITENG
   'Seq.do Servico Executado',; //X3_DESCRIC
   'Sec.Servicio Ejecutado'   ,; //X3_DESCSPA
   'Executed Service Sequence'   ,; //X3_DESCENG
   '@!'   ,; //X3_PICTURE
   ''   ,; //X3_VALID
   cUsadoKey,; //X3_USADO
   ''   ,; //X3_RELACAO
   ''   ,; //X3_F3
   1     ,; //X3_NIVEL
   Chr(132) + Chr(128)   ,; //X3_RESERV
   ''   ,; //X3_CHECK
   ''   ,; //X3_TRIGGER
   ''   ,; //X3_PROPRI
   'N'   ,; //X3_BROWSE
   'A'   ,; //X3_VISUAL
   'R'   ,; //X3_CONTEXT
   ''   ,; //X3_OBRIGAT
   ''   ,; //X3_VLDUSER
   ''   ,; //X3_CBOX
   ''   ,; //X3_CBOXSPA
   ''   ,; //X3_CBOXENG
   ''   ,; //X3_PICTVAR
   ''   ,; //X3_WHEN
   ''   ,; //X3_INIBRW
   ''   ,; //X3_GRPSXG
   ''   ,; //X3_FOLDER
   'S'} ) //X3_PYME

AAdd( aSX3, { ;
   'D02'   ,; //X3_ARQUIVO
   '09'   ,; //X3_ORDEM
   'D02_STATUS'   ,; //X3_CAMPO
   'C'   ,; //X3_TIPO
   1     ,; //X3_TAMANHO
   0     ,; //X3_DECIMAL
   'Status'    ,; //X3_TITULO
   'Estatus'      ,; //X3_TITSPA
   'Status'    ,; //X3_TITENG
   'Status da Conferencia'   ,; //X3_DESCRIC
   'Estatus de Verific.'   ,; //X3_DESCSPA
   'Check Status'    ,; //X3_DESCENG
   '@!'   ,; //X3_PICTURE
   "Pertence('123')"    ,; //X3_VALID
   cUsadoNor,; //X3_USADO
   ''   ,; //X3_RELACAO
   ''   ,; //X3_F3
   1     ,; //X3_NIVEL
   Chr(133) + Chr(128)   ,; //X3_RESERV
   ''   ,; //X3_CHECK
   ''   ,; //X3_TRIGGER
   ''   ,; //X3_PROPRI
   'N'   ,; //X3_BROWSE
   'A'   ,; //X3_VISUAL
   'R'   ,; //X3_CONTEXT
   ''   ,; //X3_OBRIGAT
   ''   ,; //X3_VLDUSER
   '1=Aguardando Conferencia; 2=Conferencia em Andamento; 3=Conferido'     ,; //X3_CBOX
   '1=Aguardando Verificacion; 2=Verificacion en Proceso; 3=Verificado'    ,; //X3_CBOXSPA
   '1=Waiting for Check; 2=Checking; 3=Checked'                   ,; //X3_CBOXENG
   ''   ,; //X3_PICTVAR
   ''   ,; //X3_WHEN
   ''   ,; //X3_INIBRW
   ''   ,; //X3_GRPSXG
   ''   ,; //X3_FOLDER
   'S'} ) //X3_PYME

AAdd( aSX3, { ;
   'D02'   ,; //X3_ARQUIVO
   '10'   ,; //X3_ORDEM
   'D02_QTSEPA'   ,; //X3_CAMPO
   'N'   ,; //X3_TIPO
   12   ,; //X3_TAMANHO
   2     ,; //X3_DECIMAL
   'Qtd.Separada'    ,; //X3_TITULO
   'Cant.Separad'    ,; //X3_TITSPA
   'Separated Qt'    ,; //X3_TITENG
   'Quantidade Separada'   ,; //X3_DESCRIC
   'Cantidad Separada'   ,; //X3_DESCSPA
   'Separated Quantity'   ,; //X3_DESCENG
   '@E 999,999,999.99'   ,; //X3_PICTURE
   ''   ,; //X3_VALID
   cUsadoNor,; //X3_USADO
   ''   ,; //X3_RELACAO
   ''   ,; //X3_F3
   1     ,; //X3_NIVEL
   Chr(132) + Chr(128)   ,; //X3_RESERV
   ''   ,; //X3_CHECK
   ''   ,; //X3_TRIGGER
   ''   ,; //X3_PROPRI
   'S'   ,; //X3_BROWSE
   'A'   ,; //X3_VISUAL
   'R'   ,; //X3_CONTEXT
   ''   ,; //X3_OBRIGAT
   ''   ,; //X3_VLDUSER
   ''   ,; //X3_CBOX
   ''   ,; //X3_CBOXSPA
   ''   ,; //X3_CBOXENG
   ''   ,; //X3_PICTVAR
   ''   ,; //X3_WHEN
   ''   ,; //X3_INIBRW
   ''   ,; //X3_GRPSXG
   ''   ,; //X3_FOLDER
   'S'} ) //X3_PYME

AAdd( aSX3, { ;
   'D02'   ,; //X3_ARQUIVO
   '11'   ,; //X3_ORDEM
   'D02_QTCONF'   ,; //X3_CAMPO
   'N'   ,; //X3_TIPO
   12   ,; //X3_TAMANHO
   2     ,; //X3_DECIMAL
   'Qtd.Confer.'   ,; //X3_TITULO
   'Cant. Verif'   ,; //X3_TITSPA
   'Checked Qty'   ,; //X3_TITENG
   'Quantidade Conferida',; //X3_DESCRIC
   'Cantidad Verificada'   ,; //X3_DESCSPA
   'Checked Quantity'   ,; //X3_DESCENG
   '@E 999,999,999.99'   ,; //X3_PICTURE
   ''   ,; //X3_VALID
   cUsadoNor,; //X3_USADO
   ''   ,; //X3_RELACAO
   ''   ,; //X3_F3
   1     ,; //X3_NIVEL
   Chr(132) + Chr(128)   ,; //X3_RESERV
   ''   ,; //X3_CHECK
   ''   ,; //X3_TRIGGER
   ''   ,; //X3_PROPRI
   'S'   ,; //X3_BROWSE
   'A'   ,; //X3_VISUAL
   'R'   ,; //X3_CONTEXT
   ''   ,; //X3_OBRIGAT
   ''   ,; //X3_VLDUSER
   ''   ,; //X3_CBOX
   ''   ,; //X3_CBOXSPA
   ''   ,; //X3_CBOXENG
   ''   ,; //X3_PICTVAR
   ''   ,; //X3_WHEN
   ''   ,; //X3_INIBRW
   ''   ,; //X3_GRPSXG
   ''   ,; //X3_FOLDER
   'S'} ) //X3_PYME
EndIf //Fim da tabela D02
//
// Campos Tabela D03
//
If SX3->(!MsSeek("D03_FILIAL",.F.))
   AAdd( aSX3, { ;
      'D03'   ,; //X3_ARQUIVO
      '01'   ,; //X3_ORDEM
      'D03_FILIAL'   ,; //X3_CAMPO
      'C'   ,; //X3_TIPO
      2     ,; //X3_TAMANHO
      0     ,; //X3_DECIMAL
      'Filial'    ,; //X3_TITULO
      'Sucursal'   ,; //X3_TITSPA
      'Branch'    ,; //X3_TITENG
      'Filial'    ,; //X3_DESCRIC
      'Sucursal'   ,; //X3_DESCSPA
      'Branch'    ,; //X3_DESCENG
      ''   ,; //X3_PICTURE
      ''   ,; //X3_VALID
      cUsadoFil,; //X3_USADO
      ''   ,; //X3_RELACAO
      ''   ,; //X3_F3
      1     ,; //X3_NIVEL
      Chr(128) + Chr(128)   ,; //X3_RESERV
      ''   ,; //X3_CHECK
      ''   ,; //X3_TRIGGER
      ''   ,; //X3_PROPRI
      ''   ,; //X3_BROWSE
      ''   ,; //X3_VISUAL
      ''   ,; //X3_CONTEXT
      ''   ,; //X3_OBRIGAT
      ''   ,; //X3_VLDUSER
      ''   ,; //X3_CBOX
      ''   ,; //X3_CBOXSPA
      ''   ,; //X3_CBOXENG
      ''   ,; //X3_PICTVAR
      ''   ,; //X3_WHEN
      ''   ,; //X3_INIBRW
      '033'   ,; //X3_GRPSXG
      ''   ,; //X3_FOLDER
      'S'} ) //X3_PYME

   AAdd( aSX3, { ;
      'D03'   ,; //X3_ARQUIVO
      '02'   ,; //X3_ORDEM
      'D03_CARGA'   ,; //X3_CAMPO
      'C'   ,; //X3_TIPO
      6     ,; //X3_TAMANHO
      0     ,; //X3_DECIMAL
      'Carga'     ,; //X3_TITULO
      'Carga'     ,; //X3_TITSPA
      'Load'      ,; //X3_TITENG
      'Numero da Carga'    ,; //X3_DESCRIC
      'Numero de Carga'    ,; //X3_DESCSPA
      'Load Number'   ,; //X3_DESCENG
      '@!'   ,; //X3_PICTURE
      ''   ,; //X3_VALID
      cUsadoKey,; //X3_USADO
      ''   ,; //X3_RELACAO
      ''   ,; //X3_F3
      1     ,; //X3_NIVEL
      Chr(133) + Chr(128)   ,; //X3_RESERV
      ''   ,; //X3_CHECK
      ''   ,; //X3_TRIGGER
      ''   ,; //X3_PROPRI
      'S'   ,; //X3_BROWSE
      'A'   ,; //X3_VISUAL
      'R'   ,; //X3_CONTEXT
      ''   ,; //X3_OBRIGAT
      ''   ,; //X3_VLDUSER
      ''   ,; //X3_CBOX
      ''   ,; //X3_CBOXSPA
      ''   ,; //X3_CBOXENG
      ''   ,; //X3_PICTVAR
      ''   ,; //X3_WHEN
      ''   ,; //X3_INIBRW
      ''   ,; //X3_GRPSXG
      ''   ,; //X3_FOLDER
      'S'} ) //X3_PYME

   AAdd( aSX3, { ;
      'D03'   ,; //X3_ARQUIVO
      '03'   ,; //X3_ORDEM
      'D03_PEDIDO'   ,; //X3_CAMPO
      'C'   ,; //X3_TIPO
      6     ,; //X3_TAMANHO
      0     ,; //X3_DECIMAL
      'Pedido'    ,; //X3_TITULO
      'Pedido'    ,; //X3_TITSPA
      'Order'     ,; //X3_TITENG
      'Numero do Pedido'   ,; //X3_DESCRIC
      'Numero de Pedido'   ,; //X3_DESCSPA
      'Order Number'    ,; //X3_DESCENG
      '@!'   ,; //X3_PICTURE
      ''   ,; //X3_VALID
      cUsadoKey,; //X3_USADO
      ''   ,; //X3_RELACAO
      ''   ,; //X3_F3
      1     ,; //X3_NIVEL
      Chr(133) + Chr(128)   ,; //X3_RESERV
      ''   ,; //X3_CHECK
      ''   ,; //X3_TRIGGER
      ''   ,; //X3_PROPRI
      'S'   ,; //X3_BROWSE
      'A'   ,; //X3_VISUAL
      'R'   ,; //X3_CONTEXT
      ''   ,; //X3_OBRIGAT
      ''   ,; //X3_VLDUSER
      ''   ,; //X3_CBOX
      ''   ,; //X3_CBOXSPA
      ''   ,; //X3_CBOXENG
      ''   ,; //X3_PICTVAR
      ''   ,; //X3_WHEN
      ''   ,; //X3_INIBRW
      ''   ,; //X3_GRPSXG
      ''   ,; //X3_FOLDER
      'S'} ) //X3_PYME

   AAdd( aSX3, { ;
      'D03'   ,; //X3_ARQUIVO
      '04'   ,; //X3_ORDEM
      'D03_CODOPE'   ,; //X3_CAMPO
      'C'   ,; //X3_TIPO
      6     ,; //X3_TAMANHO
      0     ,; //X3_DECIMAL
      'Op. Embarque'    ,; //X3_TITULO
      'Op. Embarque'    ,; //X3_TITSPA
      'Shipment Op.'    ,; //X3_TITENG
      'Codigo do Operador'   ,; //X3_DESCRIC
      'Codigo de Operador'   ,; //X3_DESCSPA
      'Operator Code'      ,; //X3_DESCENG
      '@!'   ,; //X3_PICTURE
      ''   ,; //X3_VALID
      cUsadoKey,; //X3_USADO
      ''   ,; //X3_RELACAO
      ''   ,; //X3_F3
      1     ,; //X3_NIVEL
      Chr(133) + Chr(128)   ,; //X3_RESERV
      ''   ,; //X3_CHECK
      ''   ,; //X3_TRIGGER
      ''   ,; //X3_PROPRI
      'S'   ,; //X3_BROWSE
      'A'   ,; //X3_VISUAL
      'R'   ,; //X3_CONTEXT
      ''   ,; //X3_OBRIGAT
      ''   ,; //X3_VLDUSER
      ''   ,; //X3_CBOX
      ''   ,; //X3_CBOXSPA
      ''   ,; //X3_CBOXENG
      ''   ,; //X3_PICTVAR
      ''   ,; //X3_WHEN
      ''   ,; //X3_INIBRW
      ''   ,; //X3_GRPSXG
      ''   ,; //X3_FOLDER
      'S'} ) //X3_PYME
EndIf //Fim da tabela D03
//
// Campos Tabela D04
//
If SX3->(!MsSeek("D04_FILIAL",.F.))
AAdd( aSX3, { ;
   'D04'   ,; //X3_ARQUIVO
   '01'   ,; //X3_ORDEM
   'D04_FILIAL'   ,; //X3_CAMPO
   'C'   ,; //X3_TIPO
   2     ,; //X3_TAMANHO
   0     ,; //X3_DECIMAL
   'Filial'    ,; //X3_TITULO
   'Sucursal'   ,; //X3_TITSPA
   'Branch'    ,; //X3_TITENG
   'FIlial'    ,; //X3_DESCRIC
   'Sucursal'   ,; //X3_DESCSPA
   'Branch'    ,; //X3_DESCENG
   ''   ,; //X3_PICTURE
   ''   ,; //X3_VALID
   cUsadoFil,; //X3_USADO
   ''   ,; //X3_RELACAO
   ''   ,; //X3_F3
   1     ,; //X3_NIVEL
   Chr(128) + Chr(128)   ,; //X3_RESERV
   ''   ,; //X3_CHECK
   ''   ,; //X3_TRIGGER
   ''   ,; //X3_PROPRI
   ''   ,; //X3_BROWSE
   ''   ,; //X3_VISUAL
   ''   ,; //X3_CONTEXT
   ''   ,; //X3_OBRIGAT
   ''   ,; //X3_VLDUSER
   ''   ,; //X3_CBOX
   ''   ,; //X3_CBOXSPA
   ''   ,; //X3_CBOXENG
   ''   ,; //X3_PICTVAR
   ''   ,; //X3_WHEN
   ''   ,; //X3_INIBRW
   '033'   ,; //X3_GRPSXG
   ''   ,; //X3_FOLDER
   'S'} ) //X3_PYME

AAdd( aSX3, { ;
   'D04'   ,; //X3_ARQUIVO
   '02'   ,; //X3_ORDEM
   'D04_CARGA'   ,; //X3_CAMPO
   'C'   ,; //X3_TIPO
   6     ,; //X3_TAMANHO
   0     ,; //X3_DECIMAL
   'Carga'     ,; //X3_TITULO
   'Carga'     ,; //X3_TITSPA
   'Load'      ,; //X3_TITENG
   'Numero da Carga'    ,; //X3_DESCRIC
   'Numero de Carga'    ,; //X3_DESCSPA
   'Load Number'   ,; //X3_DESCENG
   '@!'   ,; //X3_PICTURE
   ''   ,; //X3_VALID
   cUsadoKey,; //X3_USADO
   ''   ,; //X3_RELACAO
   ''   ,; //X3_F3
   1     ,; //X3_NIVEL
   Chr(133) + Chr(128)   ,; //X3_RESERV
   ''   ,; //X3_CHECK
   ''   ,; //X3_TRIGGER
   ''   ,; //X3_PROPRI
   'S'   ,; //X3_BROWSE
   'A'   ,; //X3_VISUAL
   'R'   ,; //X3_CONTEXT
   ''   ,; //X3_OBRIGAT
   ''   ,; //X3_VLDUSER
   ''   ,; //X3_CBOX
   ''   ,; //X3_CBOXSPA
   ''   ,; //X3_CBOXENG
   ''   ,; //X3_PICTVAR
   ''   ,; //X3_WHEN
   ''   ,; //X3_INIBRW
   ''   ,; //X3_GRPSXG
   ''   ,; //X3_FOLDER
   'S'} ) //X3_PYME

AAdd( aSX3, { ;
   'D04'   ,; //X3_ARQUIVO
   '03'   ,; //X3_ORDEM
   'D04_PEDIDO'   ,; //X3_CAMPO
   'C'   ,; //X3_TIPO
   6     ,; //X3_TAMANHO
   0     ,; //X3_DECIMAL
   'Pedido'    ,; //X3_TITULO
   'Pedido'    ,; //X3_TITSPA
   'Order'     ,; //X3_TITENG
   'Numero do Pedido'   ,; //X3_DESCRIC
   'Numero de Pedido'   ,; //X3_DESCSPA
   'Order Number'    ,; //X3_DESCENG
   '@!'   ,; //X3_PICTURE
   ''   ,; //X3_VALID
   cUsadoKey,; //X3_USADO
   ''   ,; //X3_RELACAO
   ''   ,; //X3_F3
   1     ,; //X3_NIVEL
   Chr(133) + Chr(128)   ,; //X3_RESERV
   ''   ,; //X3_CHECK
   ''   ,; //X3_TRIGGER
   ''   ,; //X3_PROPRI
   'S'   ,; //X3_BROWSE
   'A'   ,; //X3_VISUAL
   'R'   ,; //X3_CONTEXT
   ''   ,; //X3_OBRIGAT
   ''   ,; //X3_VLDUSER
   ''   ,; //X3_CBOX
   ''   ,; //X3_CBOXSPA
   ''   ,; //X3_CBOXENG
   ''   ,; //X3_PICTVAR
   ''   ,; //X3_WHEN
   ''   ,; //X3_INIBRW
   ''   ,; //X3_GRPSXG
   ''   ,; //X3_FOLDER
   'S'} ) //X3_PYME

AAdd( aSX3, { ;
   'D04'   ,; //X3_ARQUIVO
   '04'   ,; //X3_ORDEM
   'D04_CODOPE'   ,; //X3_CAMPO
   'C'   ,; //X3_TIPO
   6     ,; //X3_TAMANHO
   0     ,; //X3_DECIMAL
   'Operador'   ,; //X3_TITULO
   'Operador'   ,; //X3_TITSPA
   'Operator'   ,; //X3_TITENG
   'Codigo do Operador'   ,; //X3_DESCRIC
   'Codigo de Operador'   ,; //X3_DESCSPA
   'Operator Code'      ,; //X3_DESCENG
   '@!'   ,; //X3_PICTURE
   ''   ,; //X3_VALID
   cUsadoKey,; //X3_USADO
   ''   ,; //X3_RELACAO
   ''   ,; //X3_F3
   1     ,; //X3_NIVEL
   Chr(133) + Chr(128)   ,; //X3_RESERV
   ''   ,; //X3_CHECK
   ''   ,; //X3_TRIGGER
   ''   ,; //X3_PROPRI
   'S'   ,; //X3_BROWSE
   'A'   ,; //X3_VISUAL
   'R'   ,; //X3_CONTEXT
   ''   ,; //X3_OBRIGAT
   ''   ,; //X3_VLDUSER
   ''   ,; //X3_CBOX
   ''   ,; //X3_CBOXSPA
   ''   ,; //X3_CBOXENG
   ''   ,; //X3_PICTVAR
   ''   ,; //X3_WHEN
   ''   ,; //X3_INIBRW
   ''   ,; //X3_GRPSXG
   ''   ,; //X3_FOLDER
   'S'} ) //X3_PYME

AAdd( aSX3, { ;
   'D04'   ,; //X3_ARQUIVO
   '05'   ,; //X3_ORDEM
   'D04_NOMOPE'   ,; //X3_CAMPO
   'C'   ,; //X3_TIPO
   30   ,; //X3_TAMANHO
   0     ,; //X3_DECIMAL
   'Nome Operad.'    ,; //X3_TITULO
   'Nombre Op'   ,; //X3_TITSPA
   'OperatorName'    ,; //X3_TITENG
   'Nome Operador'      ,; //X3_DESCRIC
   'Nombre Operador'    ,; //X3_DESCSPA
   'Operator Name'      ,; //X3_DESCENG
   '@!'   ,; //X3_PICTURE
   ''   ,; //X3_VALID
   cUsadoNor,; //X3_USADO
   ''   ,; //X3_RELACAO
   ''   ,; //X3_F3
   1     ,; //X3_NIVEL
   Chr(132) + Chr(128)   ,; //X3_RESERV
   ''   ,; //X3_CHECK
   ''   ,; //X3_TRIGGER
   ''   ,; //X3_PROPRI
   'S'   ,; //X3_BROWSE
   'V'   ,; //X3_VISUAL
   'V'   ,; //X3_CONTEXT
   ''   ,; //X3_OBRIGAT
   ''   ,; //X3_VLDUSER
   ''   ,; //X3_CBOX
   ''   ,; //X3_CBOXSPA
   ''   ,; //X3_CBOXENG
   ''   ,; //X3_PICTVAR
   ''   ,; //X3_WHEN
   "Posicione('DCD',1,xFilial('DCD')+D04->D04_CODOPE,'DCD_NOMFUN')"     ,; //X3_INIBRW
   ''   ,; //X3_GRPSXG
   ''   ,; //X3_FOLDER
   'S'} ) //X3_PYME

AAdd( aSX3, { ;
   'D04'   ,; //X3_ARQUIVO
   '06'   ,; //X3_ORDEM
   'D04_CODPRO'   ,; //X3_CAMPO
   'C'   ,; //X3_TIPO
   15   ,; //X3_TAMANHO
   0     ,; //X3_DECIMAL
   'Produto'      ,; //X3_TITULO
   'Producto'   ,; //X3_TITSPA
   'Product'      ,; //X3_TITENG
   'Codigo do Produto'   ,; //X3_DESCRIC
   'Codigo del Producto'   ,; //X3_DESCSPA
   'Product Code'    ,; //X3_DESCENG
   '@!'   ,; //X3_PICTURE
   ''   ,; //X3_VALID
   cUsadoKey,; //X3_USADO
   ''   ,; //X3_RELACAO
   ''   ,; //X3_F3
   1     ,; //X3_NIVEL
   Chr(133) + Chr(128)   ,; //X3_RESERV
   ''   ,; //X3_CHECK
   ''   ,; //X3_TRIGGER
   ''   ,; //X3_PROPRI
   'S'   ,; //X3_BROWSE
   'A'   ,; //X3_VISUAL
   'R'   ,; //X3_CONTEXT
   ''   ,; //X3_OBRIGAT
   ''   ,; //X3_VLDUSER
   ''   ,; //X3_CBOX
   ''   ,; //X3_CBOXSPA
   ''   ,; //X3_CBOXENG
   ''   ,; //X3_PICTVAR
   ''   ,; //X3_WHEN
   ''   ,; //X3_INIBRW
   '030'   ,; //X3_GRPSXG
   ''   ,; //X3_FOLDER
   'S'} ) //X3_PYME

AAdd( aSX3, { ;
   'D04'   ,; //X3_ARQUIVO
   '07'   ,; //X3_ORDEM
   'D04_DESPRO'   ,; //X3_CAMPO
   'C'   ,; //X3_TIPO
   30   ,; //X3_TAMANHO
   0     ,; //X3_DECIMAL
   'Descricao'   ,; //X3_TITULO
   'Descripcion'   ,; //X3_TITSPA
   'Description'   ,; //X3_TITENG
   'Descricao do Produto',; //X3_DESCRIC
   'Descripcion de Producto',; //X3_DESCSPA
   'Product Description'   ,; //X3_DESCENG
   '@!'   ,; //X3_PICTURE
   ''   ,; //X3_VALID
   cUsadoNor,; //X3_USADO
   ''   ,; //X3_RELACAO
   ''   ,; //X3_F3
   1     ,; //X3_NIVEL
   Chr(132) + Chr(128)   ,; //X3_RESERV
   ''   ,; //X3_CHECK
   ''   ,; //X3_TRIGGER
   ''   ,; //X3_PROPRI
   'S'   ,; //X3_BROWSE
   'V'   ,; //X3_VISUAL
   'V'   ,; //X3_CONTEXT
   ''   ,; //X3_OBRIGAT
   ''   ,; //X3_VLDUSER
   ''   ,; //X3_CBOX
   ''   ,; //X3_CBOXSPA
   ''   ,; //X3_CBOXENG
   ''   ,; //X3_PICTVAR
   ''   ,; //X3_WHEN
   "Posicione('SB1',1,xFilial('SB1')+D04->D04_CODPRO,'B1_DESC')"        ,; //X3_INIBRW
   ''   ,; //X3_GRPSXG
   ''   ,; //X3_FOLDER
   'S'} ) //X3_PYME

AAdd( aSX3, { ;
   'D04'   ,; //X3_ARQUIVO
   '08'   ,; //X3_ORDEM
   'D04_LOTE'   ,; //X3_CAMPO
   'C'   ,; //X3_TIPO
   10   ,; //X3_TAMANHO
   0     ,; //X3_DECIMAL
   'Lote'      ,; //X3_TITULO
   'Lote'      ,; //X3_TITSPA
   'Lot'   ,; //X3_TITENG
   'Numero do Lote'     ,; //X3_DESCRIC
   'Numero de Lote'     ,; //X3_DESCSPA
   'Lot Number'   ,; //X3_DESCENG
   ''   ,; //X3_PICTURE
   ''   ,; //X3_VALID
   cUsadoKey,; //X3_USADO
   ''   ,; //X3_RELACAO
   ''   ,; //X3_F3
   1     ,; //X3_NIVEL
   Chr(132) + Chr(128)   ,; //X3_RESERV
   ''   ,; //X3_CHECK
   ''   ,; //X3_TRIGGER
   ''   ,; //X3_PROPRI
   'S'   ,; //X3_BROWSE
   'A'   ,; //X3_VISUAL
   'R'   ,; //X3_CONTEXT
   ''   ,; //X3_OBRIGAT
   ''   ,; //X3_VLDUSER
   ''   ,; //X3_CBOX
   ''   ,; //X3_CBOXSPA
   ''   ,; //X3_CBOXENG
   ''   ,; //X3_PICTVAR
   ''   ,; //X3_WHEN
   ''   ,; //X3_INIBRW
   '068'   ,; //X3_GRPSXG
   ''   ,; //X3_FOLDER
   'S'} ) //X3_PYME

AAdd( aSX3, { ;
   'D04'   ,; //X3_ARQUIVO
   '09'   ,; //X3_ORDEM
   'D04_SUBLOT'   ,; //X3_CAMPO
   'C'   ,; //X3_TIPO
   6     ,; //X3_TAMANHO
   0     ,; //X3_DECIMAL
   'Sub-Lote'   ,; //X3_TITULO
   'Sublote'      ,; //X3_TITSPA
   'Sub-lot'      ,; //X3_TITENG
   'Sub-Lote'   ,; //X3_DESCRIC
   'Sublote'      ,; //X3_DESCSPA
   'Sub-lot'      ,; //X3_DESCENG
   '@!'   ,; //X3_PICTURE
   ''   ,; //X3_VALID
   cUsadoKey,; //X3_USADO
   ''   ,; //X3_RELACAO
   ''   ,; //X3_F3
   1     ,; //X3_NIVEL
   Chr(132) + Chr(128)   ,; //X3_RESERV
   ''   ,; //X3_CHECK
   ''   ,; //X3_TRIGGER
   ''   ,; //X3_PROPRI
   'S'   ,; //X3_BROWSE
   'A'   ,; //X3_VISUAL
   ''   ,; //X3_CONTEXT
   ''   ,; //X3_OBRIGAT
   ''   ,; //X3_VLDUSER
   ''   ,; //X3_CBOX
   ''   ,; //X3_CBOXSPA
   ''   ,; //X3_CBOXENG
   ''   ,; //X3_PICTVAR
   ''   ,; //X3_WHEN
   ''   ,; //X3_INIBRW
   ''   ,; //X3_GRPSXG
   ''   ,; //X3_FOLDER
   'S'} ) //X3_PYME

AAdd( aSX3, { ;
   'D04'   ,; //X3_ARQUIVO
   '10'   ,; //X3_ORDEM
   'D04_IDDCF'   ,; //X3_CAMPO
   'C'   ,; //X3_TIPO
   6     ,; //X3_TAMANHO
   0     ,; //X3_DECIMAL
   'Seq.Servico'  ,; //X3_TITULO
   'Sec.Servicio'   ,; //X3_TITSPA
   'Doc.Sequence'   ,; //X3_TITENG
   'Seq.do Servico Executado',; //X3_DESCRIC
   'Sec.Servicio Ejecutado'   ,; //X3_DESCSPA
   'Executed Service Sequence'   ,; //X3_DESCENG
   '@!'   ,; //X3_PICTURE
   ''   ,; //X3_VALID
   cUsadoKey,; //X3_USADO
   ''   ,; //X3_RELACAO
   ''   ,; //X3_F3
   1     ,; //X3_NIVEL
   Chr(132) + Chr(128)   ,; //X3_RESERV
   ''   ,; //X3_CHECK
   ''   ,; //X3_TRIGGER
   ''   ,; //X3_PROPRI
   'N'   ,; //X3_BROWSE
   'A'   ,; //X3_VISUAL
   'R'   ,; //X3_CONTEXT
   ''   ,; //X3_OBRIGAT
   ''   ,; //X3_VLDUSER
   ''   ,; //X3_CBOX
   ''   ,; //X3_CBOXSPA
   ''   ,; //X3_CBOXENG
   ''   ,; //X3_PICTVAR
   ''   ,; //X3_WHEN
   ''   ,; //X3_INIBRW
   ''   ,; //X3_GRPSXG
   ''   ,; //X3_FOLDER
   'S'} ) //X3_PYME

AAdd( aSX3, { ;
   'D04'   ,; //X3_ARQUIVO
   '11'   ,; //X3_ORDEM
   'D04_QTCONF'   ,; //X3_CAMPO
   'N'   ,; //X3_TIPO
   12   ,; //X3_TAMANHO
   2     ,; //X3_DECIMAL
   'Qtd.Confer.'   ,; //X3_TITULO
   'Cant Verif'   ,; //X3_TITSPA
   'Checked Qty'   ,; //X3_TITENG
   'Quantidade Conferida',; //X3_DESCRIC
   'Cantidad verificada'   ,; //X3_DESCSPA
   'Checked Quantity'   ,; //X3_DESCENG
   '@E 999,999,999.99'   ,; //X3_PICTURE
   ''   ,; //X3_VALID
   cUsadoNor,; //X3_USADO
   ''   ,; //X3_RELACAO
   ''   ,; //X3_F3
   1     ,; //X3_NIVEL
   Chr(132) + Chr(128)   ,; //X3_RESERV
   ''   ,; //X3_CHECK
   ''   ,; //X3_TRIGGER
   ''   ,; //X3_PROPRI
   'S'   ,; //X3_BROWSE
   'A'   ,; //X3_VISUAL
   'R'   ,; //X3_CONTEXT
   ''   ,; //X3_OBRIGAT
   ''   ,; //X3_VLDUSER
   ''   ,; //X3_CBOX
   ''   ,; //X3_CBOXSPA
   ''   ,; //X3_CBOXENG
   ''   ,; //X3_PICTVAR
   ''   ,; //X3_WHEN
   ''   ,; //X3_INIBRW
   ''   ,; //X3_GRPSXG
   ''   ,; //X3_FOLDER
   'S'} ) //X3_PYME
EndIf //Fim da tabela D04

SX3->(MsSeek('DCU_NOMOPE',.F.))
AAdd( aSX3, {'DCU',;
   SX3->X3_ORDEM,;
   'DCU_NOMOPE',;
   SX3->X3_TIPO,;
   SX3->X3_TAMANHO,;
   SX3->X3_DECIMAL,;
   SX3->X3_TITULO,;
   SX3->X3_TITSPA,;
   SX3->X3_TITENG,;
   SX3->X3_DESCRIC,;
   SX3->X3_DESCSPA,;
   SX3->X3_DESCENG,;
   SX3->X3_PICTURE,;
   SX3->X3_VALID,;
   SX3->X3_USADO,;
   SX3->X3_RELACAO,;
   SX3->X3_F3,;
   SX3->X3_NIVEL,;
   SX3->X3_RESERV,;
   SX3->X3_CHECK,;
   SX3->X3_TRIGGER,;
   SX3->X3_PROPRI,;
   'S',; //BROWSE
   'V',; //VISUAL
   'V',; //CONTEXT
   SX3->X3_OBRIGAT,;
   SX3->X3_VLDUSER,;
   SX3->X3_CBOX,;
   SX3->X3_CBOXSPA,;
   SX3->X3_CBOXENG,;
   SX3->X3_PICTVAR,;
   SX3->X3_WHEN,;
   "Posicione('DCD',1,xFilial('DCD')+DCU->DCU_OPERAD,'DCD_NOMFUN')",; //INIBRW
   SX3->X3_GRPSXG,;
   SX3->X3_FOLDER,;
   SX3->X3_PYME})

Return (aSX3)

//--------------------------------------------------------------------
// Função de processamento de rotinas customizadas de atualização
//--------------------------------------------------------------------
Static Function UpdAtuRot()
Local aRot := {}

aAdd( aRot, {|| UpdAtuHelp() })
aAdd( aRot, {|| UpdOrdSx3()  })

Return (aRot)

//--------------------------------------------------------------------
// Função para efetuar a atualização da tabela DCS
//--------------------------------------------------------------------
Static Function UpdAtuHelp()
Local cTexto  := ""
Local aHlpPor := {}
Local aHlpEng := {}
Local aHlpSpa := {}

   aHlpPor := {'Número de identificação do DCF.','(Ordem de Serviço)','Utilizado para identificar na montagem ','de volumes o item do pedido.'}
   aHlpSpa := {'Numero de identificacion del DCF.','(Orden de Servicio)','Utilizado para identificar en el montaje',' del volumen el item del pedido.'}
   aHlpEng := {'DCF identification number.','(Service Order)','Used to identify in volume assembly',' the order item.'}
   PutHelp( "PDCT_IDDCF", aHlpPor, aHlpEng, aHlpSpa, .T. )
   PutHelp( "PDCV_IDDCF", aHlpPor, aHlpEng, aHlpSpa, .T. )

   aHlpPor := {'Número de identificação do DCF.','(Ordem de Serviço)','Utilizado para identificar na ','conferência o item do pedido.'}
   aHlpSpa := {'Numero de identificacion del DCF.','(Orden de Servicio)','Utilizado para identificar en el',' verificacion el item del pedido.'}
   aHlpEng := {'DCF identification number.','(Service Order)','Used to identify in check',' the order item.'}
   PutHelp( "PD02_IDDCF", aHlpPor, aHlpEng, aHlpSpa, .T. )
   PutHelp( "PD04_IDDCF", aHlpPor, aHlpEng, aHlpSpa, .T. )

   cTexto := "Atualizado help dos campos DCT_IDDCF, DCV_IDDCF, D02_IDDCF e D04_IDDCF"
Return cTexto

Static Function UpdOrdSx3()
Local cTexto := ""

   ReOrderSx3({'DCS_FILIAL','DCS_CARGA','DCS_PEDIDO','DCS_STATUS','DCS_QTSEPA','DCS_QTEMBA','DCS_DATA','DCS_HORA'})
   ReOrderSx3({'DCT_FILIAL','DCT_CARGA','DCT_PEDIDO','DCT_CODPRO','DCT_LOTE','DCT_SUBLOT','DCT_IDDCF','DCT_STATUS','DCT_QTSEPA','DCT_QTEMBA','DCT_QTLIBE'})
   ReOrderSx3({'DCU_FILIAL','DCU_CARGA','DCU_PEDIDO','DCU_CODVOL','DCU_OPERAD','DCU_NOMOPE','DCU_IMPETI'})

   cTexto := "Reordenado campos das tabelas DCS, DCT e DCU"
Return cTexto

Static Function ReOrderSx3(aOrdem)
Local nX := 0
Local cOrdem := "01"

   DbSelectArea("SX3")
   SX3->(DbSetOrder(2))
   For nX := 1 To Len(aOrdem)
      If SX3->(DbSeek(aOrdem[nX]))
         RecLock("SX3",.F.)
         SX3->X3_ORDEM := cOrdem
         MsUnlock()
         cOrdem := Soma1(cOrdem)
      EndIf
   Next
Return Nil
