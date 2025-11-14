#INCLUDE "PROTHEUS.CH" 

//--------------------------------------------------------------------
// Função de update de dicionários para compatibilização
//--------------------------------------------------------------------
Function WMSU0038()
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
AAdd( aRet, 'WMSU0038')
AAdd( aRet, 'Alteração dos campos chave das tabelas de montagem de volumes (DCS, DCT, DCU e DCV)')
AAdd( aRet, 'MLOG-2125')
AAdd( aRet, '')
AAdd( aRet, {;
				 {"Alteração do X3_UNICO dos campos:",;
				  "DCS_CARGA",;
				  "DCS_PEDIDO",;
				  "DCT_CARGA",;
				  "DCT_PEDIDO",;
				  "DCT_LOTE",;
				  "DCT_SUBLOT",;
				  "DCU_CARGA",;
				  "DCU_PEDIDO",;
				  "DCV_LOTE",;
				  "DCV_SUBLOT"};
				})
Return (aRet)

//--------------------------------------------------------------------
// Função de processamento da gravação do SX3 - Campos
//--------------------------------------------------------------------
Static Function UpdAtuSX3()
Local aSX3      := {}
Local lRet      := .F.
Local cUsadoKey := Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
                   Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
                   Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)

	SX3->(DbSetOrder(2))

	If SX3->(DbSeek("DCS_CARGA"))
	   aAdd(aSX3,{;
	        SX3->X3_ARQUIVO ,;    //Arquivo             , ; //X3_ARQUIVO
	        SX3->X3_ORDEM   ,;    //Ordem               , ; //X3_ORDEM
	        SX3->X3_CAMPO   ,;    //Campo               , ; //X3_CAMPO
	        SX3->X3_TIPO    ,;    //Tipo                , ; //X3_TIPO
	        SX3->X3_TAMANHO ,;    //Tamanho             , ; //X3_TAMANHO
	        SX3->X3_DECIMAL ,;    //Decimal             , ; //X3_DECIMAL
	        SX3->X3_TITULO  ,;    //Titulo              , ; //X3_TITULO
	        SX3->X3_TITSPA  ,;    //Titulo SPA          , ; //X3_TITSPA
	        SX3->X3_TITENG  ,;    //Titulo ENG          , ; //X3_TITENG
	        SX3->X3_DESCRIC ,;    //Descricao           , ; //X3_DESCRIC
	        SX3->X3_DESCSPA ,;    //Descricao SPA       , ; //X3_DESCSPA
	        SX3->X3_DESCENG ,;    //Descricao ENG       , ; //X3_DESCENG
	        SX3->X3_PICTURE ,;    //Picture             , ; //X3_PICTURE
	        SX3->X3_VALID   ,;    //VALID               , ; //X3_VALID
	        cUsadoKey       ,;    //USADO               , ; //X3_USADO
	        SX3->X3_RELACAO ,;    //RELACAO             , ; //X3_RELACAO
	        SX3->X3_F3      ,;    //F3                  , ; //X3_F3
	        SX3->X3_NIVEL   ,;    //NIVEL               , ; //X3_NIVEL
	        SX3->X3_RESERV  ,;    //RESERV              , ; //X3_RESERV
	        SX3->X3_CHECK   ,;    //CHECK               , ; //X3_CHECK
	        SX3->X3_TRIGGER ,;    //TRIGGER             , ; //X3_TRIGGER
	        SX3->X3_PROPRI  ,;    //PROPRI              , ; //X3_PROPRI
	        SX3->X3_BROWSE  ,;    //BROWSE              , ; //X3_BROWSE
	        SX3->X3_VISUAL  ,;    //VISUAL              , ; //X3_VISUAL
	        SX3->X3_CONTEXT ,;    //CONTEXT             , ; //X3_CONTEXT
	        SX3->X3_OBRIGAT ,;    //OBRIGAT             , ; //X3_OBRIGAT
	        SX3->X3_VLDUSER ,;    //VLDUSER             , ; //X3_VLDUSER
	        SX3->X3_CBOX    ,;    //CBOX                , ; //X3_CBOX
	        SX3->X3_CBOXSPA ,;    //CBOX SPA            , ; //X3_CBOXSPA
	        SX3->X3_CBOXENG ,;    //CBOX ENG            , ; //X3_CBOXENG
	        SX3->X3_PICTVAR ,;    //PICTVAR             , ; //X3_PICTVAR
	        SX3->X3_WHEN    ,;    //WHEN                , ; //X3_WHEN
	        SX3->X3_INIBRW  ,;    //INIBRW              , ; //X3_INIBRW
	        SX3->X3_GRPSXG  ,;    //SXG                 , ; //X3_GRPSXG
	        SX3->X3_FOLDER  ,;    //FOLDER              , ; //X3_FOLDER
	        SX3->X3_PYME    })    //PYME                , ; //X3_PYME
	EndIf                                               , ; //X3_ORTOGRA
                                                       } ) //X3_IDXFLD
	If SX3->(DbSeek("DCS_PEDIDO"))                      
	   aAdd(aSX3,{;                                    
	        SX3->X3_ARQUIVO ,;    //Arquivo
	        SX3->X3_ORDEM   ,;    //Ordem
	        SX3->X3_CAMPO   ,;    //Campo
	        SX3->X3_TIPO    ,;    //Tipo
	        SX3->X3_TAMANHO ,;    //Tamanho
	        SX3->X3_DECIMAL ,;    //Decimal
	        SX3->X3_TITULO  ,;    //Titulo
	        SX3->X3_TITSPA  ,;    //Titulo SPA
	        SX3->X3_TITENG  ,;    //Titulo ENG
	        SX3->X3_DESCRIC ,;    //Descricao
	        SX3->X3_DESCSPA ,;    //Descricao SPA
	        SX3->X3_DESCENG ,;    //Descricao ENG
	        SX3->X3_PICTURE ,;    //Picture
	        SX3->X3_VALID   ,;    //VALID
	        cUsadoKey       ,;    //USADO
	        SX3->X3_RELACAO ,;    //RELACAO
	        SX3->X3_F3      ,;    //F3
	        SX3->X3_NIVEL   ,;    //NIVEL
	        SX3->X3_RESERV  ,;    //RESERV
	        SX3->X3_CHECK   ,;    //CHECK
	        SX3->X3_TRIGGER ,;    //TRIGGER
	        SX3->X3_PROPRI  ,;    //PROPRI
	        SX3->X3_BROWSE  ,;    //BROWSE
	        SX3->X3_VISUAL  ,;    //VISUAL
	        SX3->X3_CONTEXT ,;    //CONTEXT
	        SX3->X3_OBRIGAT ,;    //OBRIGAT
	        SX3->X3_VLDUSER ,;    //VLDUSER
	        SX3->X3_CBOX    ,;    //CBOX
	        SX3->X3_CBOXSPA ,;    //CBOX SPA
	        SX3->X3_CBOXENG ,;    //CBOX ENG
	        SX3->X3_PICTVAR ,;    //PICTVAR
	        SX3->X3_WHEN    ,;    //WHEN
	        SX3->X3_INIBRW  ,;    //INIBRW
	        SX3->X3_GRPSXG  ,;    //SXG
	        SX3->X3_FOLDER  ,;    //FOLDER
	        SX3->X3_PYME    })    //PYME
	EndIf

	If SX3->(DbSeek("DCT_CARGA"))
	   aAdd(aSX3,{;
	        SX3->X3_ARQUIVO ,;    //Arquivo
	        SX3->X3_ORDEM   ,;    //Ordem
	        SX3->X3_CAMPO   ,;    //Campo
	        SX3->X3_TIPO    ,;    //Tipo
	        SX3->X3_TAMANHO ,;    //Tamanho
	        SX3->X3_DECIMAL ,;    //Decimal
	        SX3->X3_TITULO  ,;    //Titulo
	        SX3->X3_TITSPA  ,;    //Titulo SPA
	        SX3->X3_TITENG  ,;    //Titulo ENG
	        SX3->X3_DESCRIC ,;    //Descricao
	        SX3->X3_DESCSPA ,;    //Descricao SPA
	        SX3->X3_DESCENG ,;    //Descricao ENG
	        SX3->X3_PICTURE ,;    //Picture
	        SX3->X3_VALID   ,;    //VALID
	        cUsadoKey       ,;    //USADO
	        SX3->X3_RELACAO ,;    //RELACAO
	        SX3->X3_F3      ,;    //F3
	        SX3->X3_NIVEL   ,;    //NIVEL
	        SX3->X3_RESERV  ,;    //RESERV
	        SX3->X3_CHECK   ,;    //CHECK
	        SX3->X3_TRIGGER ,;    //TRIGGER
	        SX3->X3_PROPRI  ,;    //PROPRI
	        SX3->X3_BROWSE  ,;    //BROWSE
	        SX3->X3_VISUAL  ,;    //VISUAL
	        SX3->X3_CONTEXT ,;    //CONTEXT
	        SX3->X3_OBRIGAT ,;    //OBRIGAT
	        SX3->X3_VLDUSER ,;    //VLDUSER
	        SX3->X3_CBOX    ,;    //CBOX
	        SX3->X3_CBOXSPA ,;    //CBOX SPA
	        SX3->X3_CBOXENG ,;    //CBOX ENG
	        SX3->X3_PICTVAR ,;    //PICTVAR
	        SX3->X3_WHEN    ,;    //WHEN
	        SX3->X3_INIBRW  ,;    //INIBRW
	        SX3->X3_GRPSXG  ,;    //SXG
	        SX3->X3_FOLDER  ,;    //FOLDER
	        SX3->X3_PYME    })    //PYME
	EndIf

	If SX3->(DbSeek("DCT_PEDIDO"))
	   aAdd(aSX3,{;
	        SX3->X3_ARQUIVO ,;    //Arquivo
	        SX3->X3_ORDEM   ,;    //Ordem
	        SX3->X3_CAMPO   ,;    //Campo
	        SX3->X3_TIPO    ,;    //Tipo
	        SX3->X3_TAMANHO ,;    //Tamanho
	        SX3->X3_DECIMAL ,;    //Decimal
	        SX3->X3_TITULO  ,;    //Titulo
	        SX3->X3_TITSPA  ,;    //Titulo SPA
	        SX3->X3_TITENG  ,;    //Titulo ENG
	        SX3->X3_DESCRIC ,;    //Descricao
	        SX3->X3_DESCSPA ,;    //Descricao SPA
	        SX3->X3_DESCENG ,;    //Descricao ENG
	        SX3->X3_PICTURE ,;    //Picture
	        SX3->X3_VALID   ,;    //VALID
	        cUsadoKey       ,;    //USADO
	        SX3->X3_RELACAO ,;    //RELACAO
	        SX3->X3_F3      ,;    //F3
	        SX3->X3_NIVEL   ,;    //NIVEL
	        SX3->X3_RESERV  ,;    //RESERV
	        SX3->X3_CHECK   ,;    //CHECK
	        SX3->X3_TRIGGER ,;    //TRIGGER
	        SX3->X3_PROPRI  ,;    //PROPRI
	        SX3->X3_BROWSE  ,;    //BROWSE
	        SX3->X3_VISUAL  ,;    //VISUAL
	        SX3->X3_CONTEXT ,;    //CONTEXT
	        SX3->X3_OBRIGAT ,;    //OBRIGAT
	        SX3->X3_VLDUSER ,;    //VLDUSER
	        SX3->X3_CBOX    ,;    //CBOX
	        SX3->X3_CBOXSPA ,;    //CBOX SPA
	        SX3->X3_CBOXENG ,;    //CBOX ENG
	        SX3->X3_PICTVAR ,;    //PICTVAR
	        SX3->X3_WHEN    ,;    //WHEN
	        SX3->X3_INIBRW  ,;    //INIBRW
	        SX3->X3_GRPSXG  ,;    //SXG
	        SX3->X3_FOLDER  ,;    //FOLDER
	        SX3->X3_PYME    })    //PYME
	EndIf

	If SX3->(DbSeek("DCT_LOTE"))
	   aAdd(aSX3,{;
	        SX3->X3_ARQUIVO ,;    //Arquivo
	        SX3->X3_ORDEM   ,;    //Ordem
	        SX3->X3_CAMPO   ,;    //Campo
	        SX3->X3_TIPO    ,;    //Tipo
	        SX3->X3_TAMANHO ,;    //Tamanho
	        SX3->X3_DECIMAL ,;    //Decimal
	        SX3->X3_TITULO  ,;    //Titulo
	        SX3->X3_TITSPA  ,;    //Titulo SPA
	        SX3->X3_TITENG  ,;    //Titulo ENG
	        SX3->X3_DESCRIC ,;    //Descricao
	        SX3->X3_DESCSPA ,;    //Descricao SPA
	        SX3->X3_DESCENG ,;    //Descricao ENG
	        SX3->X3_PICTURE ,;    //Picture
	        SX3->X3_VALID   ,;    //VALID
	        cUsadoKey       ,;    //USADO
	        SX3->X3_RELACAO ,;    //RELACAO
	        SX3->X3_F3      ,;    //F3
	        SX3->X3_NIVEL   ,;    //NIVEL
	        SX3->X3_RESERV  ,;    //RESERV
	        SX3->X3_CHECK   ,;    //CHECK
	        SX3->X3_TRIGGER ,;    //TRIGGER
	        SX3->X3_PROPRI  ,;    //PROPRI
	        SX3->X3_BROWSE  ,;    //BROWSE
	        SX3->X3_VISUAL  ,;    //VISUAL
	        SX3->X3_CONTEXT ,;    //CONTEXT
	        SX3->X3_OBRIGAT ,;    //OBRIGAT
	        SX3->X3_VLDUSER ,;    //VLDUSER
	        SX3->X3_CBOX    ,;    //CBOX
	        SX3->X3_CBOXSPA ,;    //CBOX SPA
	        SX3->X3_CBOXENG ,;    //CBOX ENG
	        SX3->X3_PICTVAR ,;    //PICTVAR
	        SX3->X3_WHEN    ,;    //WHEN
	        SX3->X3_INIBRW  ,;    //INIBRW
	        SX3->X3_GRPSXG  ,;    //SXG
	        SX3->X3_FOLDER  ,;    //FOLDER
	        SX3->X3_PYME    })    //PYME
	EndIf

	If SX3->(DbSeek("DCT_SUBLOT"))
	   aAdd(aSX3,{;
	        SX3->X3_ARQUIVO ,;    //Arquivo
	        SX3->X3_ORDEM   ,;    //Ordem
	        SX3->X3_CAMPO   ,;    //Campo
	        SX3->X3_TIPO    ,;    //Tipo
	        SX3->X3_TAMANHO ,;    //Tamanho
	        SX3->X3_DECIMAL ,;    //Decimal
	        SX3->X3_TITULO  ,;    //Titulo
	        SX3->X3_TITSPA  ,;    //Titulo SPA
	        SX3->X3_TITENG  ,;    //Titulo ENG
	        SX3->X3_DESCRIC ,;    //Descricao
	        SX3->X3_DESCSPA ,;    //Descricao SPA
	        SX3->X3_DESCENG ,;    //Descricao ENG
	        SX3->X3_PICTURE ,;    //Picture
	        SX3->X3_VALID   ,;    //VALID
	        cUsadoKey       ,;    //USADO
	        SX3->X3_RELACAO ,;    //RELACAO
	        SX3->X3_F3      ,;    //F3
	        SX3->X3_NIVEL   ,;    //NIVEL
	        SX3->X3_RESERV  ,;    //RESERV
	        SX3->X3_CHECK   ,;    //CHECK
	        SX3->X3_TRIGGER ,;    //TRIGGER
	        SX3->X3_PROPRI  ,;    //PROPRI
	        SX3->X3_BROWSE  ,;    //BROWSE
	        SX3->X3_VISUAL  ,;    //VISUAL
	        SX3->X3_CONTEXT ,;    //CONTEXT
	        SX3->X3_OBRIGAT ,;    //OBRIGAT
	        SX3->X3_VLDUSER ,;    //VLDUSER
	        SX3->X3_CBOX    ,;    //CBOX
	        SX3->X3_CBOXSPA ,;    //CBOX SPA
	        SX3->X3_CBOXENG ,;    //CBOX ENG
	        SX3->X3_PICTVAR ,;    //PICTVAR
	        SX3->X3_WHEN    ,;    //WHEN
	        SX3->X3_INIBRW  ,;    //INIBRW
	        SX3->X3_GRPSXG  ,;    //SXG
	        SX3->X3_FOLDER  ,;    //FOLDER
	        SX3->X3_PYME    })    //PYME
	EndIf

	If SX3->(DbSeek("DCU_CARGA"))
	   aAdd(aSX3,{;
	        SX3->X3_ARQUIVO ,;    //Arquivo
	        SX3->X3_ORDEM   ,;    //Ordem
	        SX3->X3_CAMPO   ,;    //Campo
	        SX3->X3_TIPO    ,;    //Tipo
	        SX3->X3_TAMANHO ,;    //Tamanho
	        SX3->X3_DECIMAL ,;    //Decimal
	        SX3->X3_TITULO  ,;    //Titulo
	        SX3->X3_TITSPA  ,;    //Titulo SPA
	        SX3->X3_TITENG  ,;    //Titulo ENG
	        SX3->X3_DESCRIC ,;    //Descricao
	        SX3->X3_DESCSPA ,;    //Descricao SPA
	        SX3->X3_DESCENG ,;    //Descricao ENG
	        SX3->X3_PICTURE ,;    //Picture
	        SX3->X3_VALID   ,;    //VALID
	        cUsadoKey       ,;    //USADO
	        SX3->X3_RELACAO ,;    //RELACAO
	        SX3->X3_F3      ,;    //F3
	        SX3->X3_NIVEL   ,;    //NIVEL
	        SX3->X3_RESERV  ,;    //RESERV
	        SX3->X3_CHECK   ,;    //CHECK
	        SX3->X3_TRIGGER ,;    //TRIGGER
	        SX3->X3_PROPRI  ,;    //PROPRI
	        SX3->X3_BROWSE  ,;    //BROWSE
	        SX3->X3_VISUAL  ,;    //VISUAL
	        SX3->X3_CONTEXT ,;    //CONTEXT
	        SX3->X3_OBRIGAT ,;    //OBRIGAT
	        SX3->X3_VLDUSER ,;    //VLDUSER
	        SX3->X3_CBOX    ,;    //CBOX
	        SX3->X3_CBOXSPA ,;    //CBOX SPA
	        SX3->X3_CBOXENG ,;    //CBOX ENG
	        SX3->X3_PICTVAR ,;    //PICTVAR
	        SX3->X3_WHEN    ,;    //WHEN
	        SX3->X3_INIBRW  ,;    //INIBRW
	        SX3->X3_GRPSXG  ,;    //SXG
	        SX3->X3_FOLDER  ,;    //FOLDER
	        SX3->X3_PYME    })    //PYME
	EndIf

	If SX3->(DbSeek("DCU_PEDIDO"))
	   aAdd(aSX3,{;
	        SX3->X3_ARQUIVO ,;    //Arquivo
	        SX3->X3_ORDEM   ,;    //Ordem
	        SX3->X3_CAMPO   ,;    //Campo
	        SX3->X3_TIPO    ,;    //Tipo
	        SX3->X3_TAMANHO ,;    //Tamanho
	        SX3->X3_DECIMAL ,;    //Decimal
	        SX3->X3_TITULO  ,;    //Titulo
	        SX3->X3_TITSPA  ,;    //Titulo SPA
	        SX3->X3_TITENG  ,;    //Titulo ENG
	        SX3->X3_DESCRIC ,;    //Descricao
	        SX3->X3_DESCSPA ,;    //Descricao SPA
	        SX3->X3_DESCENG ,;    //Descricao ENG
	        SX3->X3_PICTURE ,;    //Picture
	        SX3->X3_VALID   ,;    //VALID
	        cUsadoKey       ,;    //USADO
	        SX3->X3_RELACAO ,;    //RELACAO
	        SX3->X3_F3      ,;    //F3
	        SX3->X3_NIVEL   ,;    //NIVEL
	        SX3->X3_RESERV  ,;    //RESERV
	        SX3->X3_CHECK   ,;    //CHECK
	        SX3->X3_TRIGGER ,;    //TRIGGER
	        SX3->X3_PROPRI  ,;    //PROPRI
	        SX3->X3_BROWSE  ,;    //BROWSE
	        SX3->X3_VISUAL  ,;    //VISUAL
	        SX3->X3_CONTEXT ,;    //CONTEXT
	        SX3->X3_OBRIGAT ,;    //OBRIGAT
	        SX3->X3_VLDUSER ,;    //VLDUSER
	        SX3->X3_CBOX    ,;    //CBOX
	        SX3->X3_CBOXSPA ,;    //CBOX SPA
	        SX3->X3_CBOXENG ,;    //CBOX ENG
	        SX3->X3_PICTVAR ,;    //PICTVAR
	        SX3->X3_WHEN    ,;    //WHEN
	        SX3->X3_INIBRW  ,;    //INIBRW
	        SX3->X3_GRPSXG  ,;    //SXG
	        SX3->X3_FOLDER  ,;    //FOLDER
	        SX3->X3_PYME    })    //PYME
	EndIf

	If SX3->(DbSeek("DCV_LOTE"))
	   aAdd(aSX3,{;
	        SX3->X3_ARQUIVO ,;    //Arquivo
	        SX3->X3_ORDEM   ,;    //Ordem
	        SX3->X3_CAMPO   ,;    //Campo
	        SX3->X3_TIPO    ,;    //Tipo
	        SX3->X3_TAMANHO ,;    //Tamanho
	        SX3->X3_DECIMAL ,;    //Decimal
	        SX3->X3_TITULO  ,;    //Titulo
	        SX3->X3_TITSPA  ,;    //Titulo SPA
	        SX3->X3_TITENG  ,;    //Titulo ENG
	        SX3->X3_DESCRIC ,;    //Descricao
	        SX3->X3_DESCSPA ,;    //Descricao SPA
	        SX3->X3_DESCENG ,;    //Descricao ENG
	        SX3->X3_PICTURE ,;    //Picture
	        SX3->X3_VALID   ,;    //VALID
	        cUsadoKey       ,;    //USADO
	        SX3->X3_RELACAO ,;    //RELACAO
	        SX3->X3_F3      ,;    //F3
	        SX3->X3_NIVEL   ,;    //NIVEL
	        SX3->X3_RESERV  ,;    //RESERV
	        SX3->X3_CHECK   ,;    //CHECK
	        SX3->X3_TRIGGER ,;    //TRIGGER
	        SX3->X3_PROPRI  ,;    //PROPRI
	        SX3->X3_BROWSE  ,;    //BROWSE
	        SX3->X3_VISUAL  ,;    //VISUAL
	        SX3->X3_CONTEXT ,;    //CONTEXT
	        SX3->X3_OBRIGAT ,;    //OBRIGAT
	        SX3->X3_VLDUSER ,;    //VLDUSER
	        SX3->X3_CBOX    ,;    //CBOX
	        SX3->X3_CBOXSPA ,;    //CBOX SPA
	        SX3->X3_CBOXENG ,;    //CBOX ENG
	        SX3->X3_PICTVAR ,;    //PICTVAR
	        SX3->X3_WHEN    ,;    //WHEN
	        SX3->X3_INIBRW  ,;    //INIBRW
	        SX3->X3_GRPSXG  ,;    //SXG
	        SX3->X3_FOLDER  ,;    //FOLDER
	        SX3->X3_PYME    })    //PYME
	EndIf

	If SX3->(DbSeek("DCV_SUBLOT"))
	   aAdd(aSX3,{;
	        SX3->X3_ARQUIVO ,;    //Arquivo
	        SX3->X3_ORDEM   ,;    //Ordem
	        SX3->X3_CAMPO   ,;    //Campo
	        SX3->X3_TIPO    ,;    //Tipo
	        SX3->X3_TAMANHO ,;    //Tamanho
	        SX3->X3_DECIMAL ,;    //Decimal
	        SX3->X3_TITULO  ,;    //Titulo
	        SX3->X3_TITSPA  ,;    //Titulo SPA
	        SX3->X3_TITENG  ,;    //Titulo ENG
	        SX3->X3_DESCRIC ,;    //Descricao
	        SX3->X3_DESCSPA ,;    //Descricao SPA
	        SX3->X3_DESCENG ,;    //Descricao ENG
	        SX3->X3_PICTURE ,;    //Picture
	        SX3->X3_VALID   ,;    //VALID
	        cUsadoKey       ,;    //USADO
	        SX3->X3_RELACAO ,;    //RELACAO
	        SX3->X3_F3      ,;    //F3
	        SX3->X3_NIVEL   ,;    //NIVEL
	        SX3->X3_RESERV  ,;    //RESERV
	        SX3->X3_CHECK   ,;    //CHECK
	        SX3->X3_TRIGGER ,;    //TRIGGER
	        SX3->X3_PROPRI  ,;    //PROPRI
	        SX3->X3_BROWSE  ,;    //BROWSE
	        SX3->X3_VISUAL  ,;    //VISUAL
	        SX3->X3_CONTEXT ,;    //CONTEXT
	        SX3->X3_OBRIGAT ,;    //OBRIGAT
	        SX3->X3_VLDUSER ,;    //VLDUSER
	        SX3->X3_CBOX    ,;    //CBOX
	        SX3->X3_CBOXSPA ,;    //CBOX SPA
	        SX3->X3_CBOXENG ,;    //CBOX ENG
	        SX3->X3_PICTVAR ,;    //PICTVAR
	        SX3->X3_WHEN    ,;    //WHEN
	        SX3->X3_INIBRW  ,;    //INIBRW
	        SX3->X3_GRPSXG  ,;    //SXG
	        SX3->X3_FOLDER  ,;    //FOLDER
	        SX3->X3_PYME    })    //PYME
	EndIf

Return aSX3