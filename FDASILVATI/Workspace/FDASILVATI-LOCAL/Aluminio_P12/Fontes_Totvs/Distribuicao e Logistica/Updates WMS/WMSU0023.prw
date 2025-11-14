#INCLUDE "PROTHEUS.CH" 

//--------------------------------------------------------------------
// Função de update de dicionários para compatibilização
//--------------------------------------------------------------------
Function WMSU0023()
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

DbSelectArea('DCF')
DbSelectArea('SDB')

//-- ESTRUTURA DO ARRAY aRET:
//-- aRet[01] - (C) Nome da Function
//-- aRet[02] - (C) Descritivo do Update
//-- aRet[03] - (C) Numero do Chamado
//-- aRet[04] - (C) Update pré-requisito
//-- aRet[05] - (A) Array contendo o Help e a Validação
AAdd( aRet, 'WMSU0023')
AAdd( aRet, 'Alteração na Sequencia de Abastecimento (DC3)')
AAdd( aRet, 'TQIRZC')
AAdd( aRet, '')
AAdd( aRet, {;
             {"Criação do campo DC3_TIPSEP",;
              "Ajuste dos campos DC3"};
            })
Return (aRet)

//--------------------------------------------------------------------
// Função de processamento da gravação do SX2 - Arquivos
//--------------------------------------------------------------------
Static Function UpdAtuSX2()
Local aSX2  := {}
Local cEmpr := ""
Local cPath := ""

DbSelectArea( "SX2" )
SX2->(DbSetOrder(1))
SX2->(DbGoTop())
cPath := SX2->X2_PATH
cPath := Iif( Right( AllTrim( cPath ), 1 ) <> "\", PadR( AllTrim( cPath ) + "\", Len( cPath ) ), cPath )
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

If SX2->(!MsSeek("DC3"))
AAdd(aSX2, {'DC3',;                       //Chave
            cPath,;                       //Path
            'DC3'+cEmpr,;                 //Nome do Arquivo
            'Sequencia de Abastecimento',; //Nome Português
            'Secuencia de Abastecimiento',; //Nome Espanhol
            'Supply Sequence',;           //Nome Inglês
            0,;                           //Delete
            'C',;                         //Modo - (C)Compartilhado ou (E)Exclusivo
            '',;                          //TTS
            '',;                          //Rotina
            'N',;                         //Pyme
            'DC3_FILIAL+DC3_LOCAL+DC3_CODPRO+DC3_ORDEM',; //Unico
            'E',;                         //Modo Empresa
            'E',;                         //Modo Unidade
            42})                          //Módulo
EndIf

Return (aSX2)


//--------------------------------------------------------------------
// Função de processamento da gravação do SX3 - Campos
//--------------------------------------------------------------------
Static Function UpdAtuSX3()
Local aSX3   := {}

//-- Criacao de novos campos em uma tabela nova, verificando ordem
SX3->(DbSetOrder(2))
If SX3->(MsSeek("DC3_FILIAL"))
   aAdd( aSX3, {'DC3', ;            //Arquivo
         '01',;                     //Ordem
         'DC3_FILIAL',;             //Campo
         SX3->X3_TIPO,;             //Tipo
         SX3->X3_TAMANHO,;          //Tamanho
         SX3->X3_DECIMAL,;          //Decimal
         SX3->X3_TITULO ,;          //Titulo
         SX3->X3_TITSPA ,;          //Titulo SPA
         SX3->X3_TITENG ,;          //Titulo ENG
         SX3->X3_DESCRIC,;          //Descricao
         SX3->X3_DESCSPA,;          //Descricao SPA
         SX3->X3_DESCENG,;          //Descricao ENG
         SX3->X3_PICTURE,;          //Picture
         SX3->X3_VALID  ,;          //VALID
         '€€€€€€€€€€€€€€€',;        //USADO
         SX3->X3_RELACAO,;          //RELACAO
         SX3->X3_F3     ,;          //F3
         SX3->X3_NIVEL  ,;          //NIVEL
         '€€',;                     //RESERV
         SX3->X3_CHECK  ,;          //CHECK
         SX3->X3_TRIGGER,;          //TRIGGER
         SX3->X3_PROPRI ,;          //PROPRI
         SX3->X3_BROWSE ,;          //BROWSE
         SX3->X3_VISUAL ,;          //VISUAL
         SX3->X3_CONTEXT,;          //CONTEXT
         SX3->X3_OBRIGAT,;          //OBRIGAT
         SX3->X3_VLDUSER,;          //VLDUSER
         SX3->X3_CBOX   ,;          //CBOX
         SX3->X3_CBOXSPA,;          //CBOX SPA
         SX3->X3_CBOXENG,;          //CBOX ENG
         SX3->X3_PICTVAR,;          //PICTVAR
         SX3->X3_WHEN   ,;          //WHEN
         SX3->X3_INIBRW ,;          //INIBRW
         SX3->X3_GRPSXG ,;          //SXG
         SX3->X3_FOLDER ,;          //FOLDER
         'N'})                      //PYME
Else
   AAdd(aSX3,{'DC3','01','DC3_FILIAL','C',FWSizeFilial(),0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal del Sistema','System Branch','@!','','€€€€€€€€€€€€€€€','','',1,'€€','','','','N','A','R','','','','','','','','','033','','N','N','N'})
EndIf

If SX3->(MsSeek("DC3_LOCAL"))
   AAdd( aSX3, {'DC3', ;            //Arquivo
         '02',;                     //Ordem
         'DC3_LOCAL',;              //Campo
         SX3->X3_TIPO,;             //Tipo
         SX3->X3_TAMANHO,;          //Tamanho
         SX3->X3_DECIMAL,;          //Decimal
         SX3->X3_TITULO ,;          //Titulo
         SX3->X3_TITSPA ,;          //Titulo SPA
         SX3->X3_TITENG ,;          //Titulo ENG
         SX3->X3_DESCRIC,;          //Descricao
         SX3->X3_DESCSPA,;          //Descricao SPA
         SX3->X3_DESCENG,;          //Descricao ENG
         SX3->X3_PICTURE,;          //Picture
         SX3->X3_VALID  ,;          //VALID
         '€€€€€€€€€€€€€€°',;        //USADO
         SX3->X3_RELACAO,;          //RELACAO
         SX3->X3_F3     ,;          //F3
         SX3->X3_NIVEL  ,;          //NIVEL
         '—€',;                     //RESERV
         SX3->X3_CHECK  ,;          //CHECK
         SX3->X3_TRIGGER,;          //TRIGGER
         SX3->X3_PROPRI ,;          //PROPRI
         SX3->X3_BROWSE ,;          //BROWSE
         SX3->X3_VISUAL ,;          //VISUAL
         SX3->X3_CONTEXT,;          //CONTEXT
         SX3->X3_OBRIGAT,;          //OBRIGAT
         SX3->X3_VLDUSER,;          //VLDUSER
         SX3->X3_CBOX   ,;          //CBOX
         SX3->X3_CBOXSPA,;          //CBOX SPA
         SX3->X3_CBOXENG,;          //CBOX ENG
         SX3->X3_PICTVAR,;          //PICTVAR
         SX3->X3_WHEN   ,;          //WHEN
         SX3->X3_INIBRW ,;          //INIBRW
         SX3->X3_GRPSXG ,;          //SXG
         SX3->X3_FOLDER ,;          //FOLDER
         'N'})                      //PYME
Else
   AAdd(aSX3,{'DC3','02','DC3_LOCAL','C',2,0,'Armazem','Deposito','Warehouse','Armazem','Deposito','Warehouse','@!','ExistCpo("NNR")','€€€€€€€€€€€€€€°','','NNR',1,'—€','','','','S','A','R','','','','','','','','','LOC','','N','N','N'})
EndIf

If SX3->(MsSeek("DC3_CODPRO"))
   AAdd( aSX3, {'DC3', ;            //Arquivo
         '03',;                     //Ordem
         'DC3_CODPRO',;             //Campo
         SX3->X3_TIPO,;             //Tipo
         SX3->X3_TAMANHO,;          //Tamanho
         SX3->X3_DECIMAL,;          //Decimal
         SX3->X3_TITULO ,;          //Titulo
         SX3->X3_TITSPA ,;          //Titulo SPA
         SX3->X3_TITENG ,;          //Titulo ENG
         SX3->X3_DESCRIC,;          //Descricao
         SX3->X3_DESCSPA,;          //Descricao SPA
         SX3->X3_DESCENG,;          //Descricao ENG
         SX3->X3_PICTURE,;          //Picture
         SX3->X3_VALID  ,;          //VALID
         '€€€€€€€€€€€€€€°',;        //USADO
         SX3->X3_RELACAO,;          //RELACAO
         SX3->X3_F3     ,;          //F3
         SX3->X3_NIVEL  ,;          //NIVEL
         '“€',;                     //RESERV
         SX3->X3_CHECK  ,;          //CHECK
         SX3->X3_TRIGGER,;          //TRIGGER
         SX3->X3_PROPRI ,;          //PROPRI
         SX3->X3_BROWSE ,;          //BROWSE
         SX3->X3_VISUAL ,;          //VISUAL
         SX3->X3_CONTEXT,;          //CONTEXT
         SX3->X3_OBRIGAT,;          //OBRIGAT
         SX3->X3_VLDUSER,;          //VLDUSER
         SX3->X3_CBOX   ,;          //CBOX
         SX3->X3_CBOXSPA,;          //CBOX SPA
         SX3->X3_CBOXENG,;          //CBOX ENG
         SX3->X3_PICTVAR,;          //PICTVAR
         SX3->X3_WHEN   ,;          //WHEN
         SX3->X3_INIBRW ,;          //INIBRW
         SX3->X3_GRPSXG ,;          //SXG
         SX3->X3_FOLDER ,;          //FOLDER
         'N'})                      //PYME
Else
   AAdd(aSX3,{'DC3','03','DC3_CODPRO','C',15,0,'Cod. Produto','Cod.Producto','Product Code','Codigo do Produto','Codigo del Producto','Product Code','@!','ExistCpo("SB1") .And. ExistChav("DC3",M->DC3_CODPRO+M->DC3_LOCAL) .And. ExistCpo("SB5")','€€€€€€€€€€€€€€°','','SB5',1,'“€','','S','','S','A','R','','','','','','','','','030','','N','N','N'})
EndIf

If SX3->(MsSeek("DC3_DESPRO"))
   AAdd( aSX3, {'DC3', ;            //Arquivo
         '04',;                     //Ordem
         'DC3_DESPRO',;             //Campo
         SX3->X3_TIPO,;             //Tipo
         SX3->X3_TAMANHO,;          //Tamanho
         SX3->X3_DECIMAL,;          //Decimal
         SX3->X3_TITULO ,;          //Titulo
         SX3->X3_TITSPA ,;          //Titulo SPA
         SX3->X3_TITENG ,;          //Titulo ENG
         SX3->X3_DESCRIC,;          //Descricao
         SX3->X3_DESCSPA,;          //Descricao SPA
         SX3->X3_DESCENG,;          //Descricao ENG
         SX3->X3_PICTURE,;          //Picture
         SX3->X3_VALID  ,;          //VALID
         '€€€€€€€€€€€€€€ ',;        //USADO
         SX3->X3_RELACAO,;          //RELACAO
         SX3->X3_F3     ,;          //F3
         SX3->X3_NIVEL  ,;          //NIVEL
         '’€',;                     //RESERV
         SX3->X3_CHECK  ,;          //CHECK
         SX3->X3_TRIGGER,;          //TRIGGER
         SX3->X3_PROPRI ,;          //PROPRI
         SX3->X3_BROWSE ,;          //BROWSE
         SX3->X3_VISUAL ,;          //VISUAL
         SX3->X3_CONTEXT,;          //CONTEXT
         SX3->X3_OBRIGAT,;          //OBRIGAT
         SX3->X3_VLDUSER,;          //VLDUSER
         SX3->X3_CBOX   ,;          //CBOX
         SX3->X3_CBOXSPA,;          //CBOX SPA
         SX3->X3_CBOXENG,;          //CBOX ENG
         SX3->X3_PICTVAR,;          //PICTVAR
         SX3->X3_WHEN   ,;          //WHEN
         SX3->X3_INIBRW ,;          //INIBRW
         SX3->X3_GRPSXG ,;          //SXG
         SX3->X3_FOLDER ,;          //FOLDER
         'N'})                      //PYME
Else
   AAdd(aSX3,{'DC3','04','DC3_DESPRO','C',20,0,'Desc.Produto','Dsc.Producto','Product Desc','Descricao do Produto','Descripcion del Producto','Product Description','@!','','€€€€€€€€€€€€€€ ','Iif(Inclui,"",Posicione("SB1",1,xFilial("SB1")+DC3->DC3_CODPRO,"B1_DESC"))','',1,'’€','','','','S','V','V','','','','','','','','Posicione("SB1",1,xFilial("SB1")+DC3->DC3_CODPRO,"B1_DESC")','','','N','N','N'})
EndIf

If SX3->(MsSeek("DC3_REABAS"))
   AAdd( aSX3, {'DC3', ;            //Arquivo
         '05',;                     //Ordem
         'DC3_REABAS',;             //Campo
         SX3->X3_TIPO,;             //Tipo
         SX3->X3_TAMANHO,;          //Tamanho
         SX3->X3_DECIMAL,;          //Decimal
         SX3->X3_TITULO ,;          //Titulo
         SX3->X3_TITSPA ,;          //Titulo SPA
         SX3->X3_TITENG ,;          //Titulo ENG
         SX3->X3_DESCRIC,;          //Descricao
         SX3->X3_DESCSPA,;          //Descricao SPA
         SX3->X3_DESCENG,;          //Descricao ENG
         SX3->X3_PICTURE,;          //Picture
         'Vazio() .Or. StaticCall(DLGA030,ValidField,A,B,C)',;          //VALID
         '€€€€€€€€€€€€€€ ',;        //USADO
         SX3->X3_RELACAO,;          //RELACAO
         SX3->X3_F3     ,;          //F3
         SX3->X3_NIVEL  ,;          //NIVEL
         '–€',;                     //RESERV
         SX3->X3_CHECK  ,;          //CHECK
         SX3->X3_TRIGGER,;          //TRIGGER
         SX3->X3_PROPRI ,;          //PROPRI
         'N',;                      //BROWSE
         SX3->X3_VISUAL ,;          //VISUAL
         SX3->X3_CONTEXT,;          //CONTEXT
         SX3->X3_OBRIGAT,;          //OBRIGAT
         SX3->X3_VLDUSER,;          //VLDUSER
         SX3->X3_CBOX   ,;          //CBOX
         SX3->X3_CBOXSPA,;          //CBOX SPA
         SX3->X3_CBOXENG,;          //CBOX ENG
         SX3->X3_PICTVAR,;          //PICTVAR
         SX3->X3_WHEN   ,;          //WHEN
         SX3->X3_INIBRW ,;          //INIBRW
         SX3->X3_GRPSXG ,;          //SXG
         SX3->X3_FOLDER ,;          //FOLDER
         'N'})                      //PYME
Else
   AAdd(aSX3,{'DC3','05','DC3_REABAS','C',3,0,'Serv.Reabast','Serv.Reabast','Refuel Serv.','Servico Reabastecimento','Servicio Reabastecimiento','Refueling Service','@!','Vazio() .Or. StaticCall(DLGA030,ValidField,A,B,C)','€€€€€€€€€€€€€€ ','','DC5',1,'–€','','','','N','A','R','','','','','','','','','012','','N','N','N'})
EndIf

If SX3->(MsSeek("DC3_ORDEM"))
   AAdd( aSX3, {'DC3', ;            //Arquivo
         '06',;                     //Ordem
         'DC3_ORDEM',;              //Campo
         SX3->X3_TIPO,;             //Tipo
         SX3->X3_TAMANHO,;          //Tamanho
         SX3->X3_DECIMAL,;          //Decimal
         SX3->X3_TITULO ,;          //Titulo
         SX3->X3_TITSPA ,;          //Titulo SPA
         SX3->X3_TITENG ,;          //Titulo ENG
         SX3->X3_DESCRIC,;          //Descricao
         SX3->X3_DESCSPA,;          //Descricao SPA
         SX3->X3_DESCENG,;          //Descricao ENG
         SX3->X3_PICTURE,;          //Picture
         SX3->X3_VALID  ,;          //VALID
         '€€€€€€€€€€€€€€°',;        //USADO
         SX3->X3_RELACAO,;          //RELACAO
         SX3->X3_F3     ,;          //F3
         SX3->X3_NIVEL  ,;          //NIVEL
         '‡€',;                     //RESERV
         SX3->X3_CHECK  ,;          //CHECK
         SX3->X3_TRIGGER,;          //TRIGGER
         SX3->X3_PROPRI ,;          //PROPRI
         SX3->X3_BROWSE ,;          //BROWSE
         SX3->X3_VISUAL ,;          //VISUAL
         SX3->X3_CONTEXT,;          //CONTEXT
         SX3->X3_OBRIGAT,;          //OBRIGAT
         SX3->X3_VLDUSER,;          //VLDUSER
         SX3->X3_CBOX   ,;          //CBOX
         SX3->X3_CBOXSPA,;          //CBOX SPA
         SX3->X3_CBOXENG,;          //CBOX ENG
         SX3->X3_PICTVAR,;          //PICTVAR
         SX3->X3_WHEN   ,;          //WHEN
         SX3->X3_INIBRW ,;          //INIBRW
         SX3->X3_GRPSXG ,;          //SXG
         SX3->X3_FOLDER ,;          //FOLDER
         'N'})                      //PYME
Else
   AAdd(aSX3,{'DC3','06','DC3_ORDEM','C',2,0,'Ordem','Orden','Order','Ordem','Orden','Order','@!','','€€€€€€€€€€€€€€°','','',1,'‡€','','','','S','V','R','','','','','','','','','','','N','N','N'})
EndIf

If SX3->(MsSeek("DC3_TPESTR"))
   AAdd( aSX3, {'DC3', ;            //Arquivo
         '07',;                     //Ordem
         'DC3_TPESTR',;             //Campo
         SX3->X3_TIPO,;             //Tipo
         SX3->X3_TAMANHO,;          //Tamanho
         SX3->X3_DECIMAL,;          //Decimal
         SX3->X3_TITULO ,;          //Titulo
         SX3->X3_TITSPA ,;          //Titulo SPA
         SX3->X3_TITENG ,;          //Titulo ENG
         SX3->X3_DESCRIC,;          //Descricao
         SX3->X3_DESCSPA,;          //Descricao SPA
         SX3->X3_DESCENG,;          //Descricao ENG
         SX3->X3_PICTURE,;          //Picture
         'StaticCall(DLGA030,ValidField,A,B,C)',;          //VALID
         '€€€€€€€€€€€€€€ ',;        //USADO
         SX3->X3_RELACAO,;          //RELACAO
         SX3->X3_F3     ,;          //F3
         SX3->X3_NIVEL  ,;          //NIVEL
         '—€',;                     //RESERV
         SX3->X3_CHECK  ,;          //CHECK
         SX3->X3_TRIGGER,;          //TRIGGER
         SX3->X3_PROPRI ,;          //PROPRI
         SX3->X3_BROWSE ,;          //BROWSE
         SX3->X3_VISUAL ,;          //VISUAL
         SX3->X3_CONTEXT,;          //CONTEXT
         SX3->X3_OBRIGAT,;          //OBRIGAT
         SX3->X3_VLDUSER,;          //VLDUSER
         SX3->X3_CBOX   ,;          //CBOX
         SX3->X3_CBOXSPA,;          //CBOX SPA
         SX3->X3_CBOXENG,;          //CBOX ENG
         SX3->X3_PICTVAR,;          //PICTVAR
         'StaticCall(DLGA030,WhenField,A,B)',;          //WHEN
         SX3->X3_INIBRW ,;          //INIBRW
         SX3->X3_GRPSXG ,;          //SXG
         SX3->X3_FOLDER ,;          //FOLDER
         'N'})                      //PYME
Else
   AAdd(aSX3,{'DC3','07','DC3_TPESTR','C',6,0,'Estr.Fisica','Estr.Fisica','Phys.Struct.','Cod. da Estrutura Fisica','Cod. de Estructura Fisica','Physical Structure Code','999999','StaticCall(DLGA030,ValidField,A,B,C)','€€€€€€€€€€€€€€ ','','DC8',1,'—€','','S','','S','A','R','','','','','','','StaticCall(DLGA030,WhenField,A,B)','','','','N','N','N'})
EndIf

If SX3->(MsSeek("DC3_DESEST"))
   AAdd( aSX3, {'DC3', ;            //Arquivo
         '08',;                     //Ordem
         'DC3_DESEST',;             //Campo
         SX3->X3_TIPO,;             //Tipo
         SX3->X3_TAMANHO,;          //Tamanho
         SX3->X3_DECIMAL,;          //Decimal
         SX3->X3_TITULO ,;          //Titulo
         SX3->X3_TITSPA ,;          //Titulo SPA
         SX3->X3_TITENG ,;          //Titulo ENG
         SX3->X3_DESCRIC,;          //Descricao
         SX3->X3_DESCSPA,;          //Descricao SPA
         SX3->X3_DESCENG,;          //Descricao ENG
         SX3->X3_PICTURE,;          //Picture
         SX3->X3_VALID  ,;          //VALID
         '€€€€€€€€€€€€€€ ',;        //USADO
         'StaticCall(DLGA030,GetDesField,A,B)',;          //RELACAO
         SX3->X3_F3     ,;          //F3
         SX3->X3_NIVEL  ,;          //NIVEL
         '–€',;                     //RESERV
         SX3->X3_CHECK  ,;          //CHECK
         SX3->X3_TRIGGER,;          //TRIGGER
         SX3->X3_PROPRI ,;          //PROPRI
         SX3->X3_BROWSE ,;          //BROWSE
         SX3->X3_VISUAL ,;          //VISUAL
         SX3->X3_CONTEXT,;          //CONTEXT
         SX3->X3_OBRIGAT,;          //OBRIGAT
         SX3->X3_VLDUSER,;          //VLDUSER
         SX3->X3_CBOX   ,;          //CBOX
         SX3->X3_CBOXSPA,;          //CBOX SPA
         SX3->X3_CBOXENG,;          //CBOX ENG
         SX3->X3_PICTVAR,;          //PICTVAR
         SX3->X3_WHEN   ,;          //WHEN
         SX3->X3_INIBRW ,;          //INIBRW
         SX3->X3_GRPSXG ,;          //SXG
         SX3->X3_FOLDER ,;          //FOLDER
         'N'})                      //PYME
Else
   AAdd(aSX3,{'DC3','08','DC3_DESEST','C',20,0,'Dsc.Est.Fis.','Dsc.Est.Fis.','Phy.St.Des.','Dsc.Estrutura Fisica','Dsc.Estructura Fisica','Phys.Structure Descript.','@!','','€€€€€€€€€€€€€€ ','StaticCall(DLGA030,GetDesField,A,B)','',1,'–€','','','','S','V','V','','','','','','','','Posicione("DC8",1,xFilial("DC8")+DC3->DC3_TPESTR,"DC8_DESEST")','','','N','N','N'})
EndIf

If SX3->(MsSeek("DC3_CODNOR"))
   AAdd( aSX3, {'DC3', ;            //Arquivo
         '09',;                     //Ordem
         'DC3_CODNOR',;             //Campo
         SX3->X3_TIPO,;             //Tipo
         SX3->X3_TAMANHO,;          //Tamanho
         SX3->X3_DECIMAL,;          //Decimal
         SX3->X3_TITULO ,;          //Titulo
         SX3->X3_TITSPA ,;          //Titulo SPA
         SX3->X3_TITENG ,;          //Titulo ENG
         SX3->X3_DESCRIC,;          //Descricao
         SX3->X3_DESCSPA,;          //Descricao SPA
         SX3->X3_DESCENG,;          //Descricao ENG
         SX3->X3_PICTURE,;          //Picture
         'ExistCpo("DC2")',;        //VALID
         '€€€€€€€€€€€€€€ ',;        //USADO
         SX3->X3_RELACAO,;          //RELACAO
         SX3->X3_F3     ,;          //F3
         SX3->X3_NIVEL  ,;          //NIVEL
         '—€',;                     //RESERV
         SX3->X3_CHECK  ,;          //CHECK
         SX3->X3_TRIGGER,;          //TRIGGER
         SX3->X3_PROPRI ,;          //PROPRI
         SX3->X3_BROWSE ,;          //BROWSE
         SX3->X3_VISUAL ,;          //VISUAL
         SX3->X3_CONTEXT,;          //CONTEXT
         SX3->X3_OBRIGAT,;          //OBRIGAT
         SX3->X3_VLDUSER,;          //VLDUSER
         SX3->X3_CBOX   ,;          //CBOX
         SX3->X3_CBOXSPA,;          //CBOX SPA
         SX3->X3_CBOXENG,;          //CBOX ENG
         SX3->X3_PICTVAR,;          //PICTVAR
         ' ',;          //WHEN
         SX3->X3_INIBRW ,;          //INIBRW
         SX3->X3_GRPSXG ,;          //SXG
         SX3->X3_FOLDER ,;          //FOLDER
         'N'})                      //PYME
Else
   AAdd(aSX3,{'DC3','09','DC3_CODNOR','C',6,0,'Cod. Norma','Cod.Norma','Rule Code','Codigo da Norma','Codigo de la Norma','Rule Code','999999','ExistCpo("DC2")','€€€€€€€€€€€€€€ ','','DC2',1,'—€','','S','','S','A','R','','','','','','','','','','','N','N','N'})
EndIf

If SX3->(MsSeek("DC3_DESNOR"))
   AAdd( aSX3, {'DC3', ;            //Arquivo
         '10',;                     //Ordem
         'DC3_DESNOR',;             //Campo
         SX3->X3_TIPO,;             //Tipo
         SX3->X3_TAMANHO,;          //Tamanho
         SX3->X3_DECIMAL,;          //Decimal
         SX3->X3_TITULO ,;          //Titulo
         SX3->X3_TITSPA ,;          //Titulo SPA
         SX3->X3_TITENG ,;          //Titulo ENG
         SX3->X3_DESCRIC,;          //Descricao
         SX3->X3_DESCSPA,;          //Descricao SPA
         SX3->X3_DESCENG,;          //Descricao ENG
         SX3->X3_PICTURE,;          //Picture
         SX3->X3_VALID  ,;          //VALID
         '€€€€€€€€€€€€€€ ',;        //USADO
         'StaticCall(DLGA030,GetDesField,A,B)',;//RELACAO
         SX3->X3_F3     ,;          //F3
         SX3->X3_NIVEL  ,;          //NIVEL
         '–€',;                     //RESERV
         SX3->X3_CHECK  ,;          //CHECK
         SX3->X3_TRIGGER,;          //TRIGGER
         SX3->X3_PROPRI ,;          //PROPRI
         SX3->X3_BROWSE ,;          //BROWSE
         SX3->X3_VISUAL ,;          //VISUAL
         SX3->X3_CONTEXT,;          //CONTEXT
         SX3->X3_OBRIGAT,;          //OBRIGAT
         SX3->X3_VLDUSER,;          //VLDUSER
         SX3->X3_CBOX   ,;          //CBOX
         SX3->X3_CBOXSPA,;          //CBOX SPA
         SX3->X3_CBOXENG,;          //CBOX ENG
         SX3->X3_PICTVAR,;          //PICTVAR
         SX3->X3_WHEN,;             //WHEN
         SX3->X3_INIBRW ,;          //INIBRW
         SX3->X3_GRPSXG ,;          //SXG
         SX3->X3_FOLDER ,;          //FOLDER
         'N'})                      //PYME
Else
   AAdd(aSX3,{'DC3','10','DC3_DESNOR','C',20,0,'Desc. Norma','Desc. Norma','Norm Descr.','Descricao da Norma','Descripcion de la Norma','Norm Description','@!','','€€€€€€€€€€€€€€ ','StaticCall(DLGA030,GetDesField,A,B)','',1,'–€','','','','S','V','V','','','','','','','','Posicione("DC2",1,xFilial("DC2")+DC3->DC3_CODNOR,"DC2_DESNOR")','','','S','N','N'})
EndIf

If SX3->(MsSeek("DC3_DESPIC"))
   AAdd( aSX3, {'DC3', ;            //Arquivo
         '11',;                     //Ordem
         'DC3_DESPIC',;             //Campo
         SX3->X3_TIPO,;             //Tipo
         SX3->X3_TAMANHO,;          //Tamanho
         SX3->X3_DECIMAL,;          //Decimal
         SX3->X3_TITULO ,;          //Titulo
         SX3->X3_TITSPA ,;          //Titulo SPA
         SX3->X3_TITENG ,;          //Titulo ENG
         SX3->X3_DESCRIC,;          //Descricao
         SX3->X3_DESCSPA,;          //Descricao SPA
         SX3->X3_DESCENG,;          //Descricao ENG
         SX3->X3_PICTURE,;          //Picture
         SX3->X3_VALID  ,;          //VALID
         '€€€€€€€€€€€€€€ ',;        //USADO
         SX3->X3_RELACAO,;          //RELACAO
         SX3->X3_F3     ,;          //F3
         SX3->X3_NIVEL  ,;          //NIVEL
         '–€',;                     //RESERV
         SX3->X3_CHECK  ,;          //CHECK
         SX3->X3_TRIGGER,;          //TRIGGER
         SX3->X3_PROPRI ,;          //PROPRI
         SX3->X3_BROWSE ,;          //BROWSE
         SX3->X3_VISUAL ,;          //VISUAL
         SX3->X3_CONTEXT,;          //CONTEXT
         SX3->X3_OBRIGAT,;          //OBRIGAT
         SX3->X3_VLDUSER,;          //VLDUSER
         SX3->X3_CBOX   ,;          //CBOX
         SX3->X3_CBOXSPA,;          //CBOX SPA
         SX3->X3_CBOXENG,;          //CBOX ENG
         SX3->X3_PICTVAR,;          //PICTVAR
         SX3->X3_WHEN   ,;          //WHEN
         SX3->X3_INIBRW ,;          //INIBRW
         SX3->X3_GRPSXG ,;          //SXG
         SX3->X3_FOLDER ,;          //FOLDER
         'N'})                      //PYME
Else
   AAdd(aSX3,{'DC3','11','DC3_DESPIC','C',30,0,'Desc.Sequen.','Desc.Secuen.','Seq.Desc.','Descricao da Sequencia','Descripcion de Secuencia','Sequence Description','@!','','€€€€€€€€€€€€€€ ','','',1,'–€','','','','S','A','R','','','','','','','','','','','N','N','N'})
EndIf

If SX3->(MsSeek("DC3_TIPREP"))
   AAdd( aSX3, {'DC3', ;            //Arquivo
         '12',;                     //Ordem
         'DC3_TIPREP',;             //Campo
         'C',;                      //Tipo
         1,;                        //Tamanho
         0,;                        //Decimal
         SX3->X3_TITULO ,;          //Titulo
         SX3->X3_TITSPA ,;          //Titulo SPA
         SX3->X3_TITENG ,;          //Titulo ENG
         SX3->X3_DESCRIC,;          //Descricao
         SX3->X3_DESCSPA,;          //Descricao SPA
         SX3->X3_DESCENG,;          //Descricao ENG
         SX3->X3_PICTURE,;          //Picture
         'Pertence("12")',;         //VALID
         '€€€€€€€€€€€€€€ ',;        //USADO
         SX3->X3_RELACAO,;          //RELACAO
         SX3->X3_F3     ,;          //F3
         SX3->X3_NIVEL  ,;          //NIVEL
         '†€',;                     //RESERV
         SX3->X3_CHECK  ,;          //CHECK
         SX3->X3_TRIGGER,;          //TRIGGER
         SX3->X3_PROPRI ,;          //PROPRI
         SX3->X3_BROWSE ,;          //BROWSE
         SX3->X3_VISUAL ,;          //VISUAL
         SX3->X3_CONTEXT,;          //CONTEXT
         SX3->X3_OBRIGAT,;          //OBRIGAT
         SX3->X3_VLDUSER,;          //VLDUSER
         SX3->X3_CBOX   ,;          //CBOX
         SX3->X3_CBOXSPA,;          //CBOX SPA
         SX3->X3_CBOXENG,;          //CBOX ENG
         SX3->X3_PICTVAR,;          //PICTVAR
         'StaticCall(DLGA030,WhenField,A,B)',;          //WHEN
         SX3->X3_INIBRW ,;          //INIBRW
         SX3->X3_GRPSXG ,;          //SXG
         SX3->X3_FOLDER ,;          //FOLDER
         'N'})                      //PYME
Else
   AAdd(aSX3,{'DC3','12','DC3_TIPREP','C',1,0,'Tipo Repos.','Tp. Repos.','Repl. Type','Tipo Reposicao','Tipo Reposicion','Replacement Type','9','Pertence("12")','€€€€€€€€€€€€€€ ','','',1,'†€','','','','N','A','R','','','1=Norma;2=Completar','1=Norma;2=Completar','1=Standard;2=Complete','','StaticCall(DLGA030,WhenField,A,B)','','','','N','N','N'})
EndIf

If SX3->(MsSeek("DC3_PERREP"))
   AAdd( aSX3, {'DC3', ;            //Arquivo
         '13',;                     //Ordem
         'DC3_PERREP',;             //Campo
         SX3->X3_TIPO,;             //Tipo
         SX3->X3_TAMANHO,;          //Tamanho
         SX3->X3_DECIMAL,;          //Decimal
         SX3->X3_TITULO ,;          //Titulo
         SX3->X3_TITSPA ,;          //Titulo SPA
         SX3->X3_TITENG ,;          //Titulo ENG
         SX3->X3_DESCRIC,;          //Descricao
         SX3->X3_DESCSPA,;          //Descricao SPA
         SX3->X3_DESCENG,;          //Descricao ENG
         SX3->X3_PICTURE,;          //Picture
         SX3->X3_VALID  ,;          //VALID
         '€€€€€€€€€€€€€€ ',;        //USADO
         SX3->X3_RELACAO,;          //RELACAO
         SX3->X3_F3     ,;          //F3
         SX3->X3_NIVEL  ,;          //NIVEL
         'ž€',;                     //RESERV
         SX3->X3_CHECK  ,;          //CHECK
         SX3->X3_TRIGGER,;          //TRIGGER
         SX3->X3_PROPRI ,;          //PROPRI
         SX3->X3_BROWSE ,;          //BROWSE
         SX3->X3_VISUAL ,;          //VISUAL
         SX3->X3_CONTEXT,;          //CONTEXT
         SX3->X3_OBRIGAT,;          //OBRIGAT
         SX3->X3_VLDUSER,;          //VLDUSER
         SX3->X3_CBOX   ,;          //CBOX
         SX3->X3_CBOXSPA,;          //CBOX SPA
         SX3->X3_CBOXENG,;          //CBOX ENG
         SX3->X3_PICTVAR,;          //PICTVAR
         'StaticCall(DLGA030,WhenField,A,B)',;          //WHEN
         SX3->X3_INIBRW ,;          //INIBRW
         SX3->X3_GRPSXG ,;          //SXG
         SX3->X3_FOLDER ,;          //FOLDER
         'N'})                      //PYME
Else
AAdd(aSX3,{'DC3','13','DC3_PERREP','N',9,2,'Tx. Repos. %','Ts. Repos. %','Repl. %','Percentual para Reposicao','Porcentaje para Reposic.','Percent. for Replacement','@E 999999.99','','€€€€€€€€€€€€€€ ','','',1,'ž€','','','','N','A','R','','','','','','','StaticCall(DLGA030,WhenField,A,B)','','','','N','N','N'})
EndIf

If SX3->(MsSeek("DC3_PERAPM"))
   AAdd( aSX3, {'DC3', ;            //Arquivo
         '14',;                     //Ordem
         'DC3_PERAPM',;             //Campo
         SX3->X3_TIPO,;             //Tipo
         SX3->X3_TAMANHO,;          //Tamanho
         SX3->X3_DECIMAL,;          //Decimal
         SX3->X3_TITULO ,;          //Titulo
         SX3->X3_TITSPA ,;          //Titulo SPA
         SX3->X3_TITENG ,;          //Titulo ENG
         SX3->X3_DESCRIC,;          //Descricao
         SX3->X3_DESCSPA,;          //Descricao SPA
         SX3->X3_DESCENG,;          //Descricao ENG
         SX3->X3_PICTURE,;          //Picture
         SX3->X3_VALID  ,;          //VALID
         '€€€€€€€€€€€€€€ ',;        //USADO
         SX3->X3_RELACAO,;          //RELACAO
         SX3->X3_F3     ,;          //F3
         SX3->X3_NIVEL  ,;          //NIVEL
         'ž€',;                     //RESERV
         SX3->X3_CHECK  ,;          //CHECK
         SX3->X3_TRIGGER,;          //TRIGGER
         SX3->X3_PROPRI ,;          //PROPRI
         SX3->X3_BROWSE ,;          //BROWSE
         SX3->X3_VISUAL ,;          //VISUAL
         SX3->X3_CONTEXT,;          //CONTEXT
         SX3->X3_OBRIGAT,;          //OBRIGAT
         SX3->X3_VLDUSER,;          //VLDUSER
         SX3->X3_CBOX   ,;          //CBOX
         SX3->X3_CBOXSPA,;          //CBOX SPA
         SX3->X3_CBOXENG,;          //CBOX ENG
         SX3->X3_PICTVAR,;          //PICTVAR
         'StaticCall(DLGA030,WhenField,A,B)',;          //WHEN
         SX3->X3_INIBRW ,;          //INIBRW
         SX3->X3_GRPSXG ,;          //SXG
         SX3->X3_FOLDER ,;          //FOLDER
         'N'})                      //PYME
Else
   AAdd(aSX3,{'DC3','14','DC3_PERAPM','N',9,2,'%Apanhe Max','%Recol Max','Max.Pickup%','Percentual Apanhe Maximo','Porcentaje Recol. Maxima','Maximum Pickup Percentage','@E 999999.99','','€€€€€€€€€€€€€€ ','','',1,'ž€','','','','N','A','R','','','','','','','StaticCall(DLGA030,WhenField,A,B)','','','','N','N','N'})
EndIf

If SX3->(MsSeek("DC3_TIPSEP"))
   AAdd( aSX3, {'DC3', ;            //Arquivo
         '15',;                     //Ordem
         'DC3_TIPSEP',;             //Campo
         'C',;                      //Tipo
         1,;                        //Tamanho
         0,;                        //Decimal
         SX3->X3_TITULO ,;          //Titulo
         SX3->X3_TITSPA ,;          //Titulo SPA
         SX3->X3_TITENG ,;          //Titulo ENG
         SX3->X3_DESCRIC,;          //Descricao
         SX3->X3_DESCSPA,;          //Descricao SPA
         SX3->X3_DESCENG,;          //Descricao ENG
         SX3->X3_PICTURE,;          //Picture
         'Pertence("123")',;        //VALID
         '€€€€€€€€€€€€€€ ',;        //USADO
         SX3->X3_RELACAO,;          //RELACAO
         SX3->X3_F3     ,;          //F3
         SX3->X3_NIVEL  ,;          //NIVEL
         '†€',;                     //RESERV
         SX3->X3_CHECK  ,;          //CHECK
         SX3->X3_TRIGGER,;          //TRIGGER
         SX3->X3_PROPRI ,;          //PROPRI
         SX3->X3_BROWSE ,;          //BROWSE
         SX3->X3_VISUAL ,;          //VISUAL
         SX3->X3_CONTEXT,;          //CONTEXT
         SX3->X3_OBRIGAT,;          //OBRIGAT
         SX3->X3_VLDUSER,;          //VLDUSER
         SX3->X3_CBOX   ,;          //CBOX
         SX3->X3_CBOXSPA,;          //CBOX SPA
         SX3->X3_CBOXENG,;          //CBOX ENG
         SX3->X3_PICTVAR,;          //PICTVAR
         SX3->X3_WHEN   ,;          //WHEN
         SX3->X3_INIBRW ,;          //INIBRW
         SX3->X3_GRPSXG ,;          //SXG
         SX3->X3_FOLDER ,;          //FOLDER
         'N'})                      //PYME
Else
   AAdd(aSX3,{'DC3','15','DC3_TIPSEP','C',1,0,'Tipo Separ.','Tipo Separ.','Separ.Type','Tipo de Separacao','Tipo de Separación','Separation Type','9','Pertence("123")','€€€€€€€€€€€€€€ ','"3"','',1,'†€','','','','N','A','R','','','1=Somente Norma;2=Saldo Restante;3=Quantidade Mínima;','1=Sólo Norma;2=Saldo Restante;3=Cantidad Mínima;','1=Only Norm;2=Remaining Balance;3=Minimum Quantity;','','','','','','N','N','N'})
EndIf

If SX3->(MsSeek("DC3_QTDUNI"))
   AAdd( aSX3, {'DC3', ;            //Arquivo
         '16',;                     //Ordem
         'DC3_QTDUNI',;             //Campo
         SX3->X3_TIPO,;             //Tipo
         SX3->X3_TAMANHO,;          //Tamanho
         SX3->X3_DECIMAL,;          //Decimal
         SX3->X3_TITULO ,;          //Titulo
         SX3->X3_TITSPA ,;          //Titulo SPA
         SX3->X3_TITENG ,;          //Titulo ENG
         SX3->X3_DESCRIC,;          //Descricao
         SX3->X3_DESCSPA,;          //Descricao SPA
         SX3->X3_DESCENG,;          //Descricao ENG
         SX3->X3_PICTURE,;          //Picture
         SX3->X3_VALID  ,;          //VALID
         '€€€€€€€€€€€€€€ ',;        //USADO
         SX3->X3_RELACAO,;          //RELACAO
         SX3->X3_F3     ,;          //F3
         SX3->X3_NIVEL  ,;          //NIVEL
         'ž€',;                     //RESERV
         SX3->X3_CHECK  ,;          //CHECK
         SX3->X3_TRIGGER,;          //TRIGGER
         SX3->X3_PROPRI ,;          //PROPRI
         SX3->X3_BROWSE ,;          //BROWSE
         SX3->X3_VISUAL ,;          //VISUAL
         SX3->X3_CONTEXT,;          //CONTEXT
         SX3->X3_OBRIGAT,;          //OBRIGAT
         SX3->X3_VLDUSER,;          //VLDUSER
         SX3->X3_CBOX   ,;          //CBOX
         SX3->X3_CBOXSPA,;          //CBOX SPA
         SX3->X3_CBOXENG,;          //CBOX ENG
         SX3->X3_PICTVAR,;          //PICTVAR
         SX3->X3_WHEN   ,;          //WHEN
         SX3->X3_INIBRW ,;          //INIBRW
         SX3->X3_GRPSXG ,;          //SXG
         SX3->X3_FOLDER ,;          //FOLDER
         'N'})                      //PYME
Else
   AAdd(aSX3,{'DC3','16','DC3_QTDUNI','N',9,2,'Sep Minima','Minimo Manej','Min.Pick','Qtd Min Manipul no Endere','Ctd.Min.Manej.en Direcc.','Min.Qtty.Handled at Addr.','@E 999999.99','','€€€€€€€€€€€€€€ ','','',1,'ž€','','','','N','A','R','','','','','','','','','','','N','N','N'})
EndIf

If SX3->(MsSeek("DC3_NUNITI"))
   AAdd( aSX3, {'DC3', ;            //Arquivo
         '17',;                     //Ordem
         'DC3_NUNITI',;             //Campo
         SX3->X3_TIPO,;             //Tipo
         SX3->X3_TAMANHO,;          //Tamanho
         SX3->X3_DECIMAL,;          //Decimal
         SX3->X3_TITULO ,;          //Titulo
         SX3->X3_TITSPA ,;          //Titulo SPA
         SX3->X3_TITENG ,;          //Titulo ENG
         SX3->X3_DESCRIC,;          //Descricao
         SX3->X3_DESCSPA,;          //Descricao SPA
         SX3->X3_DESCENG,;          //Descricao ENG
         SX3->X3_PICTURE,;          //Picture
         SX3->X3_VALID  ,;          //VALID
         '€€€€€€€€€€€€€€ ',;        //USADO
         SX3->X3_RELACAO,;          //RELACAO
         SX3->X3_F3     ,;          //F3
         SX3->X3_NIVEL  ,;          //NIVEL
         '–€',;                     //RESERV
         SX3->X3_CHECK  ,;          //CHECK
         SX3->X3_TRIGGER,;          //TRIGGER
         SX3->X3_PROPRI ,;          //PROPRI
         SX3->X3_BROWSE ,;          //BROWSE
         SX3->X3_VISUAL ,;          //VISUAL
         SX3->X3_CONTEXT,;          //CONTEXT
         SX3->X3_OBRIGAT,;          //OBRIGAT
         SX3->X3_VLDUSER,;          //VLDUSER
         SX3->X3_CBOX   ,;          //CBOX
         SX3->X3_CBOXSPA,;          //CBOX SPA
         SX3->X3_CBOXENG,;          //CBOX ENG
         SX3->X3_PICTVAR,;          //PICTVAR
         SX3->X3_WHEN   ,;          //WHEN
         SX3->X3_INIBRW ,;          //INIBRW
         SX3->X3_GRPSXG ,;          //SXG
         SX3->X3_FOLDER ,;          //FOLDER
         'N'})                      //PYME
Else
   AAdd(aSX3,{'DC3','17','DC3_NUNITI','N',3,0,'Unitizadores','Unitizadores','Unitizer','Quantidade Unitizadores','Cantidad Unitizadores','Unitizers quantity','999','','€€€€€€€€€€€€€€ ','1','',1,'–€','','','','S','A','R','','','','','','','','','','','N','N','N'})
EndIf

If SX3->(MsSeek("DC3_EMBDES"))
   AAdd( aSX3, {'DC3', ;            //Arquivo
         '18',;                     //Ordem
         'DC3_EMBDES',;             //Campo
         'C',;                      //Tipo
         1,;                        //Tamanho
         0,;                        //Decimal
         SX3->X3_TITULO ,;          //Titulo
         SX3->X3_TITSPA ,;          //Titulo SPA
         SX3->X3_TITENG ,;          //Titulo ENG
         SX3->X3_DESCRIC,;          //Descricao
         SX3->X3_DESCSPA,;          //Descricao SPA
         SX3->X3_DESCENG,;          //Descricao ENG
         SX3->X3_PICTURE,;          //Picture
         'Pertence("12")',;         //VALID
         '€€€€€€€€€€€€€€ ',;        //USADO
         SX3->X3_RELACAO,;          //RELACAO
         SX3->X3_F3     ,;          //F3
         SX3->X3_NIVEL  ,;          //NIVEL
         '‡€',;                     //RESERV
         SX3->X3_CHECK  ,;          //CHECK
         SX3->X3_TRIGGER,;          //TRIGGER
         SX3->X3_PROPRI ,;          //PROPRI
         SX3->X3_BROWSE ,;          //BROWSE
         SX3->X3_VISUAL ,;          //VISUAL
         SX3->X3_CONTEXT,;          //CONTEXT
         SX3->X3_OBRIGAT,;          //OBRIGAT
         SX3->X3_VLDUSER,;          //VLDUSER
         SX3->X3_CBOX   ,;          //CBOX
         SX3->X3_CBOXSPA,;          //CBOX SPA
         SX3->X3_CBOXENG,;          //CBOX ENG
         SX3->X3_PICTVAR,;          //PICTVAR
         SX3->X3_WHEN   ,;          //WHEN
         SX3->X3_INIBRW ,;          //INIBRW
         SX3->X3_GRPSXG ,;          //SXG
         SX3->X3_FOLDER ,;          //FOLDER
         'N'})                      //PYME
Else
   AAdd(aSX3,{'DC3','18','DC3_EMBDES','C',1,0,'Tp.Sequencia','Tp.Secuencia','Sequ.Type','Tipo da Sequencia','Tipo de Secuencia','Sequence Type','9','Pertence("12")','€€€€€€€€€€€€€€ ','"1"','',1,'‡€','','','','S','A','R','','','1=Abastecimento;2=Embarque/Desembarque','1=Suministro;2=Embarque/Desembarque','1=Supply;2=Load/Unload','','','','','','N','N','N'})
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
// Função para efetuar a atualização da tabela DC3
//--------------------------------------------------------------------
Static Function UpdAtuDC3()
Local cQuery     := ''
Local cTexto     := ''

   oProcess:IncRegua2( "Atualizando tabela DC3 ..." )
   DbSelectArea("DC3")
   DbSelectArea("DC8")

   BeginTran()

   conout("Atualizando campo DC3_NUNITI")
   cQuery := "UPDATE "+RetSqlName("DC3")+" SET DC3_NUNITI = 1"
   cQuery += " WHERE DC3_NUNITI = 0"
   If ( TcSqlExec(cQuery) <> 0 )
      DisarmTransaction()
      UserException( TCSQLError() )
   EndIf

   conout("Atualizando campo DC3_TIPSEP para PULMAO")
   cQuery := "UPDATE "+RetSqlName("DC3")+" SET DC3_TIPSEP = '1'"
   cQuery += " WHERE DC3_TPESTR IN (SELECT DC8_CODEST FROM "+RetSqlName("DC8")+" WHERE DC8_TPESTR = '1')"
   cQuery +=   " AND DC3_TIPSEP = ' '"
   If ( TcSqlExec(cQuery) <> 0 )
      DisarmTransaction()
      UserException( TCSQLError() )
   EndIf

   conout("Atualizando campo DC3_TIPSEP para outras estruturas")
   cQuery := "UPDATE "+RetSqlName("DC3")+" SET DC3_TIPSEP = '3'"
   cQuery += " WHERE DC3_TIPSEP = ' '"
   If ( TcSqlExec(cQuery) <> 0 )
      DisarmTransaction()
      UserException( TCSQLError() )
   EndIf

   conout("Atualizando campo DC3_TIPREP para outras estruturas")
   cQuery := "UPDATE "+RetSqlName("DC3")+" SET DC3_TIPREP = ' ', DC3_PERAPM = 0, DC3_PERREP = 0"
   cQuery += " WHERE DC3_TPESTR IN (SELECT DC8_CODEST FROM "+RetSqlName("DC8")+" WHERE DC8_TPESTR <> '2')"
   If ( TcSqlExec(cQuery) <> 0 )
      DisarmTransaction()
      UserException( TCSQLError() )
   EndIf
   EndTran()

   cTexto += "Atualizado o valor dos campos DC3_NUNITI, DC3_TIPSEP , DC3_TIPREP"
Return cTexto

//--------------------------------------------------------------------
// Função para efetuar a atualização dos HELPS da tabela DC3
//--------------------------------------------------------------------
Static Function UpdHlpDC3()
Local cTexto   := ''
Local aHelpPor :={}
Local aHelpEng :={}
Local aHelpSpa :={}

aHelpPor := {"Informar se reabastecimento deve ser a ","quantidade total do endereço de pulmão, ","ou seja, baixar a norma completa (1) ou ","a quantidade suficiente para completar ","o endereço de picking (2)."}
aHelpSpa := {"Informar si el reabastecimiento debe ","ser la cantidad total de la direcion de ","pulmon, o sea, dar de baja la norma ","completa (1) o la cantidad suficiente ","para completar la direccion ","de picking (2)."}
aHelpEng := {"Indicate if the replenishment must be ","the total amount of buffer address, ","that is, if the entire rule (1) or the ","amount enough to complete the picking ","address (2) is written off."}      
PutHelp( "PDC3_TIPREP", aHelpPor, aHelpEng, aHelpSpa, .T. )

aHelpPor := {"Indica como deve ser considerado o ","saldo para efetuar uma separação nos ","endereços deste tipo de estrutura.",;
"1 - Somente Norma; Não permite separar ","menos que uma norma completa deste ","tipo de estrutura.",;
"2 - Saldo Restante; Permite separar ","desde que a quantidade total restante ","do saldo seja consumida. Para ","considerar o saldo restante sempre será ","levado em conta o Rastro x Endereço.",;
"3 - Quantidade Mínima; Será levado em ",'conta o campo "Sep Minima" (DC3_QTDUNI).',"Por exemplo, supondo que no pulmão só ","permita separar uma caixa fechada, ","considerando um múltiplo de 10 unidades ","para a caixa, poderia ser colocado a ","quantidade minima de 10 unidades e no ","picking colocado a quantidade minima ","de 1 unidade."}

aHelpSpa := {"Indica cómo se debe considerar el saldo ","para efectuar una separación en la ","dirección de este tipo de estructura.",; 
"1 - Sólo Norma; No permite separado a ","menos que una norma completa de este ","tipo de estructura.",; 
"2 - Saldo restante; Siempre que permite ","separar se consume la cantidad total ","del saldo restante. Para considerar el ","saldo restante se toma siempre en cuenta ","el Rastro x Dirección.",; 
"3 - Cantidad Mínima; Se tendrá en cuenta ",'el campo "Sep Mínima" (DC3_QTDUNI). ',"Por ejemplo, suponiendo que el pulmón ","sólo permite la separación de una caja ","cerrada, teniendo en cuenta un múltiplo ","de 10 unidades per caja, la cantidad ","mínima de 10 unidades podría ser ","colocado y recogiendo colocado cantidad ","minima de 1 unidad."}

aHelpEng := {"Indicates how the balance should be ","considered to effect a separation in ","addresses of this type of structure.",; 
"1 - Only Norma; Does not allow separate ","unless a complete norm of this kind of ","structure.",;
"2 - Remaining Balance; Provided that ","allows to separate the total amount of ","the remaining balance is consumed. ","To consider the remaining balance will ","be always taken into account the ","Rastro x Address.",;
"3 - Minimum Quantity; Will be taken ",'into account "Minimum Sep" (DC3_QTDUNI) ',"field. For example, assuming that the ","lung only allows separating a closed ","box, considering a multiple of 10 units ","for box, the minimum quantity of 10 ","units could be placed in the picking ","and put the minimum amount of 1 unit."}
PutHelp( "PDC3_TIPSEP", aHelpPor, aHelpEng, aHelpSpa, .T. )

aHelpPor := {"Preencha com um código de servico de ","reabastecimento. Caso o serviço não ","seja preenchido será utilizado o ","primeiro código de serviço encontrado ",'no cadastro de "Serviços x Tarefas" ',"para reabastecimento."}
aHelpSpa := {"Digite el codigo de servicio de ","reabastecimiento. Si el servicio no se ","ha completado se utilizará del primer ","código de servicio que se encuentra ",'en registros "Servicio x Tareas" ',"para reabastecimiento."}
aHelpEng := {"Fill in with a replenishment service ","code. If the service is not filled the ","first service code found in the ",'register of "Services x Tasks" is used ',"for replenishment."}
PutHelp( "PDC3_REABAS", aHelpPor, aHelpEng, aHelpSpa, .T. )

aHelpPor := {"Quantidade de apanhe minimo permitido ","para enderecos da estrutura.","Este campo somente é considerado caso ",'no campo "Tipo Separação" seja ',"escolhida a opção 3-Quantidade Mínima."}
aHelpSpa := {"Cantidad minima de productos que pueden ","ser sustraidos de la estructura.","Este campo sólo se considera si ",'el campo "Tipo de Separación" se ',"elige la opción 3-Cantidad Minima."}
aHelpEng := {"Minimum quantity of products that can ","be picked from the structure.","This field is only considered if the ",'"Separation Type" field is chosen ',"to 3-Minimum Quantity."}
PutHelp( "PDC3_QTDUNI", aHelpPor, aHelpEng, aHelpSpa, .T. )

   cTexto += "Atualizado help dos campos DC3_QTDUNI, DC3_NUNITI, DC3_TIPSEP , DC3_TIPREP"
Return cTexto


