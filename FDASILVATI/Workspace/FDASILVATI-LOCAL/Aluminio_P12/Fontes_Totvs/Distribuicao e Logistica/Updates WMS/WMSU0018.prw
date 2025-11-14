#INCLUDE "PROTHEUS.CH" 

#define X3_USADO_EMUSO "€€€€€€€€€€€€€€ "
#define X3_RESERV_USADO "þÀ"

//--------------------------------------------------------------------
// Função de update de dicionários para compatibilização
//--------------------------------------------------------------------
Function WMSU0018()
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
// Função de processamento da gravação do SIX - Indices
//--------------------------------------------------------------------
Static Function UpdAtuSIX()
Local aSIX := {}

AAdd( aSIX, {'DCS','1','DCS_FILIAL+DCS_CARGA+DCS_PEDIDO','Carga + Pedido','Carga + Pedido','Load + Order','S','','','S'} )
AAdd( aSIX, {'DCT','1','DCT_FILIAL+DCT_CARGA+DCT_PEDIDO+DCT_CODPRO+DCT_LOTE+DCT_SUBLOT','Carga + Pedido + Produto + Lote + Sublote','Carga + Pedido + Producto + Lote + Sublote','Load + Order + Product + Lot + Sub-lot','S','','','S'} )
AAdd( aSIX, {'DCT','2','DCT_FILIAL+DCT_IDDCF','Seq.Servico','Sec.Servicio','Serv.Sequence','S','','','S'} )
AAdd( aSIX, {'DCU','2','DCU_FILIAL+DCU_CARGA+DCU_PEDIDO+DCU_CODVOL','Carga + Pedido + Cod.Volume','Carga + Pedido + Cod.Volum','Load + Order + Vol. Cd.','S','','','S'} )
AAdd( aSIX, {'DCV','1','DCV_FILIAL+DCV_CODVOL+DCV_CODPRO+DCV_LOTE+DCV_SUBLOT+DCV_IDDCF+DCV_SEQUEN','Volume + Cod.Produto + Lote + SubLote + Seq.Servico + Seq.Docto','Volumen + Cod.Producto + Lote + Sublote + Sec.Servicio + Sec.Documen','S','','','S'} )
AAdd( aSIX, {'DCV','2','DCV_FILIAL+DCV_CODPRO+DCV_LOTE+DCV_SUBLOT+DCV_IDDCF+DCV_SEQUEN','Cod.Produto + Lote + SubLote + Seq.Servico + Seq.Docto','Cod.Producto + Lote + Sublote + Sec.Servicio + Sec.Documen','Product Code + Lot + SubLot + ServSequence + Doc.Sequence','S','','','S'} )

Return (aSIX)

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
AAdd( aRet, 'WMSU0018')
AAdd( aRet, 'Alteração nas tabelas de montagem de volumes (DCS,DCT,DCU)')
AAdd( aRet, 'THVOUC')
AAdd( aRet, 'WMSU0014')
AAdd( aRet, {;
				 {"Criação do campo DCS_CARGA",;
				  "Criação do campo DCS_PEDIDO",;
				  "Criação do campo DCT_CARGA",;
				  "Criação do campo DCS_PEDIDO",;
				  "Criação do campo DCU_CARGA",;
				  "Criação do campo DCU_PEDIDO",;
				  "Ajuste Tabelas DCS, DCT e DCU"};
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

SX2->(MsSeek("DCS",.F.))
If AllTrim(SX2->X2_UNICO) <> 'DCS_FILIAL+DCS_CARGA+DCS_PEDIDO'
	AAdd(aSX2, {'DCS',;                 //Chave
					SX2->X2_PATH,;          //Path
					SX2->X2_ARQUIVO,;       //Nome do Arquivo
					SX2->X2_NOME,;          //Nome Português
					SX2->X2_NOMESPA,;       //Nome Espanhol
					SX2->X2_NOMEENG,;       //Nome Inglês
					SX2->X2_DELET,;         //Delete
					SX2->X2_MODO,;          //Modo - (C)Compartilhado ou (E)Exclusivo
					SX2->X2_TTS,;           //TTS
					SX2->X2_ROTINA,;        //Rotina
					'N',;                   //Pyme
					'',;                    //Unico
					SX2->X2_MODOEMP,;       //Modo Empresa
					SX2->X2_MODOUN,;        //Modo Unidade
					42})                    //Módulo
EndIf

SX2->(MsSeek("DCT",.F.))
If AllTrim(SX2->X2_UNICO) <> 'DCT_FILIAL+DCT_CARGA+DCT_PEDIDO+DCT_CODPRO+DCT_LOTE+DCT_SUBLOT+DCT_IDDCF'
	AAdd(aSX2, {'DCT',;                 //Chave
					SX2->X2_PATH,;          //Path
					SX2->X2_ARQUIVO,;       //Nome do Arquivo
					SX2->X2_NOME,;          //Nome Português
					SX2->X2_NOMESPA,;       //Nome Espanhol
					SX2->X2_NOMEENG,;       //Nome Inglês
					SX2->X2_DELET,;         //Delete
					SX2->X2_MODO,;          //Modo - (C)Compartilhado ou (E)Exclusivo
					SX2->X2_TTS,;           //TTS
					SX2->X2_ROTINA,;        //Rotina
					'N',;                   //Pyme
					'',;                    //Unico
					SX2->X2_MODOEMP,;       //Modo Empresa
					SX2->X2_MODOUN,;        //Modo Unidade
					42})                    //Módulo
EndIf

SX2->(MsSeek("DCU",.F.))
If AllTrim(SX2->X2_UNICO) <> 'DCU_FILIAL+DCU_CARGA+DCU_PEDIDO+DCU_CODVOL'
	AAdd(aSX2, {'DCU',;                 //Chave
					SX2->X2_PATH,;          //Path
					SX2->X2_ARQUIVO,;       //Nome do Arquivo
					SX2->X2_NOME,;          //Nome Português
					SX2->X2_NOMESPA,;       //Nome Espanhol
					SX2->X2_NOMEENG,;       //Nome Inglês
					SX2->X2_DELET,;         //Delete
					SX2->X2_MODO,;          //Modo - (C)Compartilhado ou (E)Exclusivo
					SX2->X2_TTS,;           //TTS
					SX2->X2_ROTINA,;        //Rotina
					'N',;                   //Pyme
					'',;                    //Unico
					SX2->X2_MODOEMP,;       //Modo Empresa
					SX2->X2_MODOUN,;        //Modo Unidade
					42})                    //Módulo
EndIf

If !(SX2->(MsSeek("DCV",.F.)))
	AAdd(aSX2, {'DCV',;                 //Chave
					cPath,;                 //Path
					'DCV'+cEmpr,;           //Nome do Arquivo
					'Itens do Volume',;     //Nome Português
					'Items del Volumen',;   //Nome Espanhol
					'Volume Items',;        //Nome Inglês
					'',;                    //Delete
					'E',;                   //Modo - (C)Compartilhado ou (E)Exclusivo
					'',;                    //TTS
					'',;                    //Rotina
					'S',;                   //Pyme
					'DCV_FILIAL+DCV_CODVOL+DCV_CODPRO+DCV_LOTE+DCV_SUBLOT+DCV_IDDCF+DCV_SEQUEN',; //Unico
					'E',;                   //Modo Empresa
					'E',;                   //Modo Unidade
					42})                    //Módulo
EndIf

Return (aSX2)

//--------------------------------------------------------------------
// Função de processamento da gravação do SX3 - Campos
//--------------------------------------------------------------------
Static Function UpdAtuSX3()
Local aSX3       := {}
Local lRet       := .F.
Local lFindField := .F.
Local cOrdem     := ''
Local cUsadoKey := Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
                   Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
                   Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)

//-- Criacao de novos campos em uma tabela nova, verificando ordem
lRet := .F.
SX3->(DbSetOrder(1))
SX3->(MsSeek("DCSZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO=="DCS"
	cOrdem := SX3->X3_ORDEM
	lRet   := .T.
EndIf
SX3->(DbSetOrder(2))
//Verifica se o campo existe
lFindField := SX3->(MsSeek("DCS_CARGA",.F.))
//-- Busca um campo semelhante
If SX3->(!MsSeek("C9_CARGA",.F.))
	Alert("Não foi possível encontrar o campo C9_CARGA para copiar as informações")
	lRet := .F.
EndIf

If lRet .And. !lFindField
	cOrdem := Soma1(cOrdem)
	aAdd(aSX3,{ 'DCS',;     //Arquivo
		cOrdem,;             //Ordem
		'DCS_CARGA',;        //Campo
		SX3->X3_TIPO,;       //Tipo
		SX3->X3_TAMANHO,;    //Tamanho
		SX3->X3_DECIMAL,;    //Decimal
		SX3->X3_TITULO,;     //Titulo
		SX3->X3_TITSPA,;     //Titulo SPA
		SX3->X3_TITENG,;     //Titulo ENG
		SX3->X3_DESCRIC,;    //Descricao
		SX3->X3_DESCSPA,;    //Descricao SPA
		SX3->X3_DESCENG,;    //Descricao ENG
		SX3->X3_PICTURE,;    //Picture
		SX3->X3_VALID,;      //VALID
		cUsadoKey,;          //USADO
		SX3->X3_RELACAO,;    //RELACAO
		SX3->X3_F3,;         //F3
		SX3->X3_NIVEL,;      //NIVEL
		SX3->X3_RESERV,;     //RESERV
		SX3->X3_CHECK,;      //CHECK
		'',;                 //TRIGGER
		SX3->X3_PROPRI,;     //PROPRI
		SX3->X3_BROWSE,;     //BROWSE
		SX3->X3_VISUAL,;     //VISUAL
		SX3->X3_CONTEXT,;    //CONTEXT
		SX3->X3_OBRIGAT,;    //OBRIGAT
		'',;                 //VLDUSER
		'',;                 //CBOX
		'',;                 //CBOX SPA
		'',;                 //CBOX ENG
		'',;                 //PICTVAR
		'',;                 //WHEN
		SX3->X3_INIBRW,;     //INIBRW
		SX3->X3_GRPSXG,;     //SXG
		'',;                 //FOLDER
		SX3->X3_PYME})       //PYME
EndIf

lRet := .T.
SX3->(DbSetOrder(2))
//Verifica se o campo existe
lFindField := SX3->(MsSeek("DCS_PEDIDO",.F.))
//-- Busca um campo semelhante
If SX3->(!MsSeek("C9_PEDIDO",.F.))
	Alert("Não foi possível encontrar o campo C9_PEDIDO para copiar as informações")
	lRet := .F.
EndIf

If lRet .And. !lFindField
	cOrdem := Soma1(cOrdem)
	aAdd(aSX3,{ 'DCS',;     //Arquivo
		cOrdem,;             //Ordem
		'DCS_PEDIDO',;       //Campo
		SX3->X3_TIPO,;       //Tipo
		SX3->X3_TAMANHO,;    //Tamanho
		SX3->X3_DECIMAL,;    //Decimal
		SX3->X3_TITULO,;     //Titulo
		SX3->X3_TITSPA,;     //Titulo SPA
		SX3->X3_TITENG,;     //Titulo ENG
		SX3->X3_DESCRIC,;    //Descricao
		SX3->X3_DESCSPA,;    //Descricao SPA
		SX3->X3_DESCENG,;    //Descricao ENG
		SX3->X3_PICTURE,;    //Picture
		SX3->X3_VALID,;      //VALID
		cUsadoKey,;          //USADO
		SX3->X3_RELACAO,;    //RELACAO
		SX3->X3_F3,;         //F3
		SX3->X3_NIVEL,;      //NIVEL
		SX3->X3_RESERV,;     //RESERV
		SX3->X3_CHECK,;      //CHECK
		'',;                 //TRIGGER
		SX3->X3_PROPRI,;     //PROPRI
		SX3->X3_BROWSE,;     //BROWSE
		SX3->X3_VISUAL,;     //VISUAL
		SX3->X3_CONTEXT,;    //CONTEXT
		SX3->X3_OBRIGAT,;    //OBRIGAT
		'',;                 //VLDUSER
		'',;                 //CBOX
		'',;                 //CBOX SPA
		'',;                 //CBOX ENG
		'',;                 //PICTVAR
		'',;                 //WHEN
		SX3->X3_INIBRW,;     //INIBRW
		SX3->X3_GRPSXG,;     //SXG
		'',;                 //FOLDER
		SX3->X3_PYME})       //PYME
EndIf

//-- Criacao de novos campos em uma tabela nova, verificando ordem
lRet := .F.
SX3->(DbSetOrder(1))
SX3->(MsSeek("DCTZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO=="DCT"
	cOrdem := SX3->X3_ORDEM
	lRet   := .T.
EndIf
SX3->(DbSetOrder(2))
//Verifica se o campo existe
lFindField := SX3->(MsSeek("DCT_CARGA",.F.))
//-- Busca um campo semelhante
If SX3->(!MsSeek("C9_CARGA",.F.))
	Alert("Não foi possível encontrar o campo C9_CARGA para copiar as informações")
	lRet := .F.
EndIf

If lRet .And. !lFindField
	cOrdem := Soma1(cOrdem)
	aAdd(aSX3,{ 'DCT',;     //Arquivo
		cOrdem,;             //Ordem
		'DCT_CARGA',;        //Campo
		SX3->X3_TIPO,;       //Tipo
		SX3->X3_TAMANHO,;    //Tamanho
		SX3->X3_DECIMAL,;    //Decimal
		SX3->X3_TITULO,;     //Titulo
		SX3->X3_TITSPA,;     //Titulo SPA
		SX3->X3_TITENG,;     //Titulo ENG
		SX3->X3_DESCRIC,;    //Descricao
		SX3->X3_DESCSPA,;    //Descricao SPA
		SX3->X3_DESCENG,;    //Descricao ENG
		SX3->X3_PICTURE,;    //Picture
		SX3->X3_VALID,;      //VALID
		cUsadoKey,;          //USADO
		SX3->X3_RELACAO,;    //RELACAO
		SX3->X3_F3,;         //F3
		SX3->X3_NIVEL,;      //NIVEL
		SX3->X3_RESERV,;     //RESERV
		SX3->X3_CHECK,;      //CHECK
		'',;                 //TRIGGER
		SX3->X3_PROPRI,;     //PROPRI
		SX3->X3_BROWSE,;     //BROWSE
		SX3->X3_VISUAL,;     //VISUAL
		SX3->X3_CONTEXT,;    //CONTEXT
		SX3->X3_OBRIGAT,;    //OBRIGAT
		'',;                 //VLDUSER
		'',;                 //CBOX
		'',;                 //CBOX SPA
		'',;                 //CBOX ENG
		'',;                 //PICTVAR
		'',;                 //WHEN
		SX3->X3_INIBRW,;     //INIBRW
		SX3->X3_GRPSXG,;     //SXG
		'',;                 //FOLDER
		SX3->X3_PYME})       //PYME
EndIf

lRet := .T.
SX3->(DbSetOrder(2))
//Verifica se o campo existe
lFindField := SX3->(MsSeek("DCT_PEDIDO",.F.))
//-- Busca um campo semelhante
If SX3->(!MsSeek("C9_PEDIDO",.F.))
	Alert("Não foi possível encontrar o campo C9_PEDIDO para copiar as informações")
	lRet := .F.
EndIf

If lRet .And. !lFindField
	cOrdem := Soma1(cOrdem)
	aAdd(aSX3,{ 'DCT',;     //Arquivo
		cOrdem,;             //Ordem
		'DCT_PEDIDO',;       //Campo
		SX3->X3_TIPO,;       //Tipo
		SX3->X3_TAMANHO,;    //Tamanho
		SX3->X3_DECIMAL,;    //Decimal
		SX3->X3_TITULO,;     //Titulo
		SX3->X3_TITSPA,;     //Titulo SPA
		SX3->X3_TITENG,;     //Titulo ENG
		SX3->X3_DESCRIC,;    //Descricao
		SX3->X3_DESCSPA,;    //Descricao SPA
		SX3->X3_DESCENG,;    //Descricao ENG
		SX3->X3_PICTURE,;    //Picture
		SX3->X3_VALID,;      //VALID
		cUsadoKey,;          //USADO
		SX3->X3_RELACAO,;    //RELACAO
		SX3->X3_F3,;         //F3
		SX3->X3_NIVEL,;      //NIVEL
		SX3->X3_RESERV,;     //RESERV
		SX3->X3_CHECK,;      //CHECK
		'',;                 //TRIGGER
		SX3->X3_PROPRI,;     //PROPRI
		SX3->X3_BROWSE,;     //BROWSE
		SX3->X3_VISUAL,;     //VISUAL
		SX3->X3_CONTEXT,;    //CONTEXT
		SX3->X3_OBRIGAT,;    //OBRIGAT
		'',;                 //VLDUSER
		'',;                 //CBOX
		'',;                 //CBOX SPA
		'',;                 //CBOX ENG
		'',;                 //PICTVAR
		'',;                 //WHEN
		SX3->X3_INIBRW,;     //INIBRW
		SX3->X3_GRPSXG,;     //SXG
		'',;                 //FOLDER
		SX3->X3_PYME})       //PYME
EndIf

//-- Criacao de novos campos em uma tabela nova, verificando ordem
lRet := .F.
SX3->(DbSetOrder(1))
SX3->(MsSeek("DCUZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO=="DCU"
	cOrdem := SX3->X3_ORDEM
	lRet   := .T.
EndIf
SX3->(DbSetOrder(2))
//Verifica se o campo existe
lFindField := SX3->(MsSeek("DCU_CARGA",.F.))
//-- Busca um campo semelhante
If SX3->(!MsSeek("C9_CARGA",.F.))
	Alert("Não foi possível encontrar o campo C9_CARGA para copiar as informações")
	lRet := .F.
EndIf

If lRet .And. !lFindField
	cOrdem := Soma1(cOrdem)
	aAdd(aSX3,{ 'DCU',;     //Arquivo
		cOrdem,;             //Ordem
		'DCU_CARGA',;        //Campo
		SX3->X3_TIPO,;       //Tipo
		SX3->X3_TAMANHO,;    //Tamanho
		SX3->X3_DECIMAL,;    //Decimal
		SX3->X3_TITULO,;     //Titulo
		SX3->X3_TITSPA,;     //Titulo SPA
		SX3->X3_TITENG,;     //Titulo ENG
		SX3->X3_DESCRIC,;    //Descricao
		SX3->X3_DESCSPA,;    //Descricao SPA
		SX3->X3_DESCENG,;    //Descricao ENG
		SX3->X3_PICTURE,;    //Picture
		SX3->X3_VALID,;      //VALID
		cUsadoKey,;          //USADO
		SX3->X3_RELACAO,;    //RELACAO
		SX3->X3_F3,;         //F3
		SX3->X3_NIVEL,;      //NIVEL
		SX3->X3_RESERV,;     //RESERV
		SX3->X3_CHECK,;      //CHECK
		'',;                 //TRIGGER
		SX3->X3_PROPRI,;     //PROPRI
		SX3->X3_BROWSE,;     //BROWSE
		SX3->X3_VISUAL,;     //VISUAL
		SX3->X3_CONTEXT,;    //CONTEXT
		SX3->X3_OBRIGAT,;    //OBRIGAT
		'',;                 //VLDUSER
		'',;                 //CBOX
		'',;                 //CBOX SPA
		'',;                 //CBOX ENG
		'',;                 //PICTVAR
		'',;                 //WHEN
		SX3->X3_INIBRW,;     //INIBRW
		SX3->X3_GRPSXG,;     //SXG
		'',;                 //FOLDER
		SX3->X3_PYME})       //PYME
EndIf

lRet := .T.
SX3->(DbSetOrder(2))
//Verifica se o campo existe
lFindField := SX3->(MsSeek("DCU_PEDIDO",.F.))
//-- Busca um campo semelhante
If SX3->(!MsSeek("C9_PEDIDO",.F.))
	Alert("Não foi possível encontrar o campo C9_PEDIDO para copiar as informações")
	lRet := .F.
EndIf

If lRet .And. !lFindField
	cOrdem := Soma1(cOrdem)
	aAdd(aSX3,{ 'DCU',;     //Arquivo
		cOrdem,;             //Ordem
		'DCU_PEDIDO',;       //Campo
		SX3->X3_TIPO,;       //Tipo
		SX3->X3_TAMANHO,;    //Tamanho
		SX3->X3_DECIMAL,;    //Decimal
		SX3->X3_TITULO,;     //Titulo
		SX3->X3_TITSPA,;     //Titulo SPA
		SX3->X3_TITENG,;     //Titulo ENG
		SX3->X3_DESCRIC,;    //Descricao
		SX3->X3_DESCSPA,;    //Descricao SPA
		SX3->X3_DESCENG,;    //Descricao ENG
		SX3->X3_PICTURE,;    //Picture
		SX3->X3_VALID,;      //VALID
		cUsadoKey,;          //USADO
		SX3->X3_RELACAO,;    //RELACAO
		SX3->X3_F3,;         //F3
		SX3->X3_NIVEL,;      //NIVEL
		SX3->X3_RESERV,;     //RESERV
		SX3->X3_CHECK,;      //CHECK
		'',;                 //TRIGGER
		SX3->X3_PROPRI,;     //PROPRI
		SX3->X3_BROWSE,;     //BROWSE
		SX3->X3_VISUAL,;     //VISUAL
		SX3->X3_CONTEXT,;    //CONTEXT
		SX3->X3_OBRIGAT,;    //OBRIGAT
		'',;                 //VLDUSER
		'',;                 //CBOX
		'',;                 //CBOX SPA
		'',;                 //CBOX ENG
		'',;                 //PICTVAR
		'',;                 //WHEN
		SX3->X3_INIBRW,;     //INIBRW
		SX3->X3_GRPSXG,;     //SXG
		'',;                 //FOLDER
		SX3->X3_PYME})       //PYME
EndIf

If !(SX3->(MsSeek("DCV_FILIAL",.F.)))

	AAdd(aSX3, {'DCV',;                                         //X3_ARQUIVO
		'01',;                                                   //X3_ORDEM
		'DCV_FILIAL',;                                           //X3_CAMPO
		'C',;                                                    //X3_TIPO
		2,;                                                      //X3_TAMANHO
		0,;                                                      //X3_DECIMAL
		'Filial',;                                               //X3_TITULO
		'Sucursal',;                                             //X3_TITSPA
		'Branch',;                                               //X3_TITENG
		'Filial do Sistema',;                                    //X3_DESCRIC
		'Sucursal del Sistema',;                                 //X3_DESCSPA
		'System Branch',;                                        //X3_DESCENG
		'',;                                                     //X3_PICTURE
		'',;                                                     //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),;   //X3_USADO
		'',;                                                     //X3_RELACAO
		'',;                                                     //X3_F3
		1,;                                                      //X3_NIVEL
		Chr(128) + Chr(128),;                                    //X3_RESERV
		'',;                                                     //X3_CHECK
		'',;                                                     //X3_TRIGGER
		'',;                                                     //X3_PROPRI
		'S',;                                                    //X3_BROWSE
		'',;                                                     //X3_VISUAL
		'',;                                                     //X3_CONTEXT
		'',;                                                     //X3_OBRIGAT
		'',;                                                     //X3_VLDUSER
		'',;                                                     //X3_CBOX
		'',;                                                     //X3_CBOXSPA
		'',;                                                     //X3_CBOXENG
		'',;                                                     //X3_PICTVAR
		'',;                                                     //X3_WHEN
		'',;                                                     //X3_INIBRW
		'033',;                                                  //X3_GRPSXG
		'',;                                                     //X3_FOLDER
		'S'})                                                    //X3_PYME

	AAdd(aSX3, {'DCV',;                                         //X3_ARQUIVO
		'02',;                                                   //X3_ORDEM
		'DCV_CODVOL',;                                           //X3_CAMPO
		'C',;                                                    //X3_TIPO
		10,;                                                     //X3_TAMANHO
		0,;                                                      //X3_DECIMAL
		'Volume',;                                               //X3_TITULO
		'Volumen',;                                              //X3_TITSPA
		'Volume',;                                               //X3_TITENG
		'Codigo do Volume',;                                     //X3_DESCRIC
		'Codigo del Volumen',;                                   //X3_DESCSPA
		'Volume Code',;                                          //X3_DESCENG
		'@!',;                                                   //X3_PICTURE
		'',;                                                     //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(129) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),;   //X3_USADO
		'',;                                                     //X3_RELACAO
		'',;                                                     //X3_F3
		1,;                                                      //X3_NIVEL
		Chr(134) + Chr(128),;                                    //X3_RESERV
		'',;                                                     //X3_CHECK
		'',;                                                     //X3_TRIGGER
		'',;                                                     //X3_PROPRI
		'N',;                                                    //X3_BROWSE
		'V',;                                                    //X3_VISUAL
		'',;                                                     //X3_CONTEXT
		'',;                                                     //X3_OBRIGAT
		'',;                                                     //X3_VLDUSER
		'',;                                                     //X3_CBOX
		'',;                                                     //X3_CBOXSPA
		'',;                                                     //X3_CBOXENG
		'',;                                                     //X3_PICTVAR
		'',;                                                     //X3_WHEN
		'',;                                                     //X3_INIBRW
		'',;                                                     //X3_GRPSXG
		'',;                                                     //X3_FOLDER
		'S'})                                                    //X3_PYME

	AAdd(aSX3, {'DCV',;                                         //X3_ARQUIVO
		'03',;                                                   //X3_ORDEM
		'DCV_CODPRO',;                                           //X3_CAMPO
		'C',;                                                    //X3_TIPO
		15,;                                                     //X3_TAMANHO
		0,;                                                      //X3_DECIMAL
		'Cod.Produto',;                                          //X3_TITULO
		'Cod.Producto',;                                         //X3_TITSPA
		'Product Code',;                                         //X3_TITENG
		'Codigo do Produto',;                                    //X3_DESCRIC
		'Codigo do Producto',;                                   //X3_DESCSPA
		'Product Code',;                                         //X3_DESCENG
		'@!',;                                                   //X3_PICTURE
		'',;                                                     //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(129) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(144),;   //X3_USADO
		'',;                                                     //X3_RELACAO
		'',;                                                     //X3_F3
		1,;                                                      //X3_NIVEL
		Chr(150) + Chr(128),;                                    //X3_RESERV
		'',;                                                     //X3_CHECK
		'',;                                                     //X3_TRIGGER
		'',;                                                     //X3_PROPRI
		'S',;                                                    //X3_BROWSE
		'V',;                                                    //X3_VISUAL
		'',;                                                     //X3_CONTEXT
		'',;                                                     //X3_OBRIGAT
		'',;                                                     //X3_VLDUSER
		'',;                                                     //X3_CBOX
		'',;                                                     //X3_CBOXSPA
		'',;                                                     //X3_CBOXENG
		'',;                                                     //X3_PICTVAR
		'',;                                                     //X3_WHEN
		'',;                                                     //X3_INIBRW
		'030',;                                                  //X3_GRPSXG
		'',;                                                     //X3_FOLDER
		'N'})                                                    //X3_PYME

	AAdd(aSX3, {'DCV',;                                         //X3_ARQUIVO
		'04',;                                                   //X3_ORDEM
		'DCV_LOTE',;                                             //X3_CAMPO
		'C',;                                                    //X3_TIPO
		10,;                                                     //X3_TAMANHO
		0,;                                                      //X3_DECIMAL
		'Lote',;                                                 //X3_TITULO
		'Lote',;                                                 //X3_TITSPA
		'Lot',;                                                  //X3_TITENG
		'Numero do Lote',;                                       //X3_DESCRIC
		'Numero de Lote',;                                       //X3_DESCSPA
		'Lot Number',;                                           //X3_DESCENG
		'',;                                                     //X3_PICTURE
		'',;                                                     //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),;   //X3_USADO
		'',;                                                     //X3_RELACAO
		'',;                                                     //X3_F3
		1,;                                                      //X3_NIVEL
		Chr(132) + Chr(128),;                                    //X3_RESERV
		'',;                                                     //X3_CHECK
		'',;                                                     //X3_TRIGGER
		'',;                                                     //X3_PROPRI
		'S',;                                                    //X3_BROWSE
		'A',;                                                    //X3_VISUAL
		'R',;                                                    //X3_CONTEXT
		'',;                                                     //X3_OBRIGAT
		'',;                                                     //X3_VLDUSER
		'',;                                                     //X3_CBOX
		'',;                                                     //X3_CBOXSPA
		'',;                                                     //X3_CBOXENG
		'',;                                                     //X3_PICTVAR
		'',;                                                     //X3_WHEN
		'',;                                                     //X3_INIBRW
		'068',;                                                  //X3_GRPSXG
		'',;                                                     //X3_FOLDER
		'N'})                                                    //X3_PYME

	AAdd(aSX3, {'DCV',;                                         //X3_ARQUIVO
		'05',;                                                   //X3_ORDEM
		'DCV_SUBLOT',;                                           //X3_CAMPO
		'C',;                                                    //X3_TIPO
		6,;                                                      //X3_TAMANHO
		0,;                                                      //X3_DECIMAL
		'SubLote',;                                              //X3_TITULO
		'Sublote',;                                              //X3_TITSPA
		'SubLot',;                                               //X3_TITENG
		'Numero do SubLote',;                                    //X3_DESCRIC
		'Numero de Sublote',;                                    //X3_DESCSPA
		'SubLot Number',;                                        //X3_DESCENG
		'@!',;                                                   //X3_PICTURE
		'',;                                                     //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176),;   //X3_USADO
		'',;                                                     //X3_RELACAO
		'',;                                                     //X3_F3
		1,;                                                      //X3_NIVEL
		Chr(132) + Chr(128),;                                    //X3_RESERV
		'',;                                                     //X3_CHECK
		'',;                                                     //X3_TRIGGER
		'',;                                                     //X3_PROPRI
		'S',;                                                    //X3_BROWSE
		'A',;                                                    //X3_VISUAL
		'R',;                                                    //X3_CONTEXT
		'',;                                                     //X3_OBRIGAT
		'',;                                                     //X3_VLDUSER
		'',;                                                     //X3_CBOX
		'',;                                                     //X3_CBOXSPA
		'',;                                                     //X3_CBOXENG
		'',;                                                     //X3_PICTVAR
		'',;                                                     //X3_WHEN
		'',;                                                     //X3_INIBRW
		'',;                                                     //X3_GRPSXG
		'',;                                                     //X3_FOLDER
		'N'})                                                    //X3_PYME

	AAdd(aSX3, {'DCV',;                                         //X3_ARQUIVO
		'06',;                                                   //X3_ORDEM
		'DCV_QUANT',;                                            //X3_CAMPO
		'N',;                                                    //X3_TIPO
		12,;                                                     //X3_TAMANHO
		2,;                                                      //X3_DECIMAL
		'Qtd.Produtos',;                                         //X3_TITULO
		'Cant.Prod.',;                                           //X3_TITSPA
		'Amt products',;                                         //X3_TITENG
		'Quantidade de Produtos',;                               //X3_DESCRIC
		'Cantidad de Productos',;                                //X3_DESCSPA
		'Amount of Products',;                                   //X3_DESCENG
		'@E 999,999,999.99',;                                    //X3_PICTURE
		'',;                                                     //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),;   //X3_USADO
		'',;                                                     //X3_RELACAO
		'',;                                                     //X3_F3
		1,;                                                      //X3_NIVEL
		Chr(158) + Chr(128),;                                    //X3_RESERV
		'',;                                                     //X3_CHECK
		'',;                                                     //X3_TRIGGER
		'',;                                                     //X3_PROPRI
		'S',;                                                    //X3_BROWSE
		'V',;                                                    //X3_VISUAL
		'',;                                                     //X3_CONTEXT
		'',;                                                     //X3_OBRIGAT
		'',;                                                     //X3_VLDUSER
		'',;                                                     //X3_CBOX
		'',;                                                     //X3_CBOXSPA
		'',;                                                     //X3_CBOXENG
		'',;                                                     //X3_PICTVAR
		'',;                                                     //X3_WHEN
		'',;                                                     //X3_INIBRW
		'',;                                                     //X3_GRPSXG
		'',;                                                     //X3_FOLDER
		'S'})                                                    //X3_PYME

	AAdd(aSX3, {'DCV',;                                         //X3_ARQUIVO
		'07',;                                                   //X3_ORDEM
		'DCV_IDDCF',;                                            //X3_CAMPO
		'C',;                                                    //X3_TIPO
		6,;                                                      //X3_TAMANHO
		0,;                                                      //X3_DECIMAL
		'Seq.Servico',;                                          //X3_TITULO
		'Sec.Servicio',;                                         //X3_TITSPA
		'ServSequence',;                                         //X3_TITENG
		'Seq.do Servico Executado',;                             //X3_DESCRIC
		'Sec.Servicio Ejecutado',;                               //X3_DESCSPA
		'Executed Service Sequence',;                            //X3_DESCENG
		'@!',;                                                   //X3_PICTURE
		'',;                                                     //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(129) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(144),;   //X3_USADO
		'',;                                                     //X3_RELACAO
		'',;                                                     //X3_F3
		1,;                                                      //X3_NIVEL
		Chr(134) + Chr(128),;                                    //X3_RESERV
		'',;                                                     //X3_CHECK
		'',;                                                     //X3_TRIGGER
		'',;                                                     //X3_PROPRI
		'S',;                                                    //X3_BROWSE
		'V',;                                                    //X3_VISUAL
		'',;                                                     //X3_CONTEXT
		'',;                                                     //X3_OBRIGAT
		'',;                                                     //X3_VLDUSER
		'',;                                                     //X3_CBOX
		'',;                                                     //X3_CBOXSPA
		'',;                                                     //X3_CBOXENG
		'',;                                                     //X3_PICTVAR
		'',;                                                     //X3_WHEN
		'',;                                                     //X3_INIBRW
		'',;                                                     //X3_GRPSXG
		'',;                                                     //X3_FOLDER
		'N'})                                                    //X3_PYME

	AAdd(aSX3, {'DCV',;                                         //X3_ARQUIVO
		'08',;                                                   //X3_ORDEM
		'DCV_SEQUEN',;                                           //X3_CAMPO
		'C',;                                                    //X3_TIPO
		2,;                                                      //X3_TAMANHO
		0,;                                                      //X3_DECIMAL
		'Seq.Docto',;                                            //X3_TITULO
		'Sec.Documen',;                                          //X3_TITSPA
		'Doc.Sequence',;                                         //X3_TITENG
		'Sequencia do Pedido',;                                  //X3_DESCRIC
		'Secuencia del Pedido',;                                 //X3_DESCSPA
		'Sequence of Order',;                                    //X3_DESCENG
		'@!',;                                                   //X3_PICTURE
		'',;                                                     //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(129) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(144),;   //X3_USADO
		'',;                                                     //X3_RELACAO
		'',;                                                     //X3_F3
		1,;                                                      //X3_NIVEL
		Chr(134) + Chr(128),;                                    //X3_RESERV
		'',;                                                     //X3_CHECK
		'',;                                                     //X3_TRIGGER
		'',;                                                     //X3_PROPRI
		'S',;                                                    //X3_BROWSE
		'V',;                                                    //X3_VISUAL
		'',;                                                     //X3_CONTEXT
		'',;                                                     //X3_OBRIGAT
		'',;                                                     //X3_VLDUSER
		'',;                                                     //X3_CBOX
		'',;                                                     //X3_CBOXSPA
		'',;                                                     //X3_CBOXENG
		'',;                                                     //X3_PICTVAR
		'',;                                                     //X3_WHEN
		'',;                                                     //X3_INIBRW
		'',;                                                     //X3_GRPSXG
		'',;                                                     //X3_FOLDER
		'N'})                                                    //X3_PYME

	AAdd(aSX3, {'DCV',;                                         //X3_ARQUIVO
		'09',;                                                   //X3_ORDEM
		'DCV_STATUS',;                                           //X3_CAMPO
		'C',;                                                    //X3_TIPO
		1,;                                                      //X3_TAMANHO
		0,;                                                      //X3_DECIMAL
		'Status',;                                               //X3_TITULO
		'Estatus',;                                              //X3_TITSPA
		'Status',;                                               //X3_TITENG
		'Status do Item',;                                       //X3_DESCRIC
		'Estatus del Item',;                                     //X3_DESCSPA
		'Status of Item',;                                       //X3_DESCENG
		'@!',;                                                   //X3_PICTURE
		'',;                                                     //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(129) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),;   //X3_USADO
		'',;                                                     //X3_RELACAO
		'',;                                                     //X3_F3
		1,;                                                      //X3_NIVEL
		Chr(134) + Chr(128),;                                    //X3_RESERV
		'',;                                                     //X3_CHECK
		'',;                                                     //X3_TRIGGER
		'',;                                                     //X3_PROPRI
		'S',;                                                    //X3_BROWSE
		'V',;                                                    //X3_VISUAL
		'',;                                                     //X3_CONTEXT
		'',;                                                     //X3_OBRIGAT
		'',;                                                     //X3_VLDUSER
		'0=Nao Liberado;1=Liberado',;                            //X3_CBOX
		'0=No Liberado;1=Liberado',;                             //X3_CBOXSPA
		'0=Not Released;1=Released',;                            //X3_CBOXENG
		'',;                                                     //X3_PICTVAR
		'',;                                                     //X3_WHEN
		'',;                                                     //X3_INIBRW
		'',;                                                     //X3_GRPSXG
		'',;                                                     //X3_FOLDER
		'N'})                                                    //X3_PYME

EndIf
Return (aSX3)

//--------------------------------------------------------------------
// Função de processamento de rotinas customizadas de atualização
//--------------------------------------------------------------------
Static Function UpdAtuRot()
Local aRot := {}

aAdd( aRot, {|| UpdAtuDCU()})
aAdd( aRot, {|| UpdAtuDCT()})
aAdd( aRot, {|| UpdAtuDCS()})

Return (aRot)

//--------------------------------------------------------------------
// Função para efetuar a atualização da tabela DCS
//--------------------------------------------------------------------
Static Function UpdAtuDCS()
Local aAreaAnt   := GetArea()
Local cQuery     := ''
Local cAliasQry  := GetNextAlias()
Local cTexto     := ''

	DbSelectArea('DCS')
	If DCS->(FieldPos("DCS_ORIGEM")) <= 0
		Return "Tabela DCS já atualizada"
	EndIf
	oProcess:IncRegua2( "Atualizando valor DCS_CARGA e DCS_PEDIDO ..." )

	Begin Transaction
	cQuery := "SELECT SC9.C9_FILIAL, SC9.C9_CARGA, SC9.C9_PEDIDO, SUM(SC9.C9_QTDLIB) C9_QTDLIB,"
	cQuery +=       " DCS.DCS_STATUS, DCS.DCS_DATA, DCS.DCS_HORA"
	cQuery +=  " FROM "+RetSqlName('SC9')+" SC9, "+RetSqlName('DCS')+" DCS"
	cQuery += " WHERE SC9.C9_FILIAL  = '"+xFilial('SC9')+"'"
	cQuery +=   " AND DCS.DCS_FILIAL = '"+xFilial('DCS')+"'"
	cQuery +=   " AND ((DCS.DCS_ORIGEM = '1' AND DCS.DCS_DOCTO = SC9.C9_PEDIDO)"
	cQuery +=   "  OR (DCS.DCS_ORIGEM = '2' AND DCS.DCS_DOCTO = SC9.C9_CARGA))"
	cQuery +=   " AND SC9.D_E_L_E_T_ = ' '"
	cQuery +=   " AND DCS.D_E_L_E_T_ = ' '"
	cQuery += " GROUP BY SC9.C9_FILIAL, SC9.C9_CARGA, SC9.C9_PEDIDO, DCS.DCS_STATUS, DCS.DCS_DATA, DCS.DCS_HORA"
	cQuery += " ORDER BY SC9.C9_FILIAL, SC9.C9_CARGA, SC9.C9_PEDIDO"
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
	TCSetField(cAliasQry,"C9_QTDLIB","N",10,3)
	TCSetField(cAliasQry,"DCS_DATA","D",8,0)
	While (cAliasQry)->(!Eof())
		RecLock('DCS', .T.)
		DCS->DCS_FILIAL := (cAliasQry)->C9_FILIAL
		DCS->DCS_ORIGEM := '0'
		DCS->DCS_CARGA  := (cAliasQry)->C9_CARGA
		DCS->DCS_PEDIDO := (cAliasQry)->C9_PEDIDO
		DCS->DCS_QTSEPA := (cAliasQry)->C9_QTDLIB
		DCS->DCS_QTEMBA := 0
		DCS->DCS_STATUS := (cAliasQry)->DCS_STATUS
		DCS->DCS_DATA   := (cAliasQry)->DCS_DATA
		DCS->DCS_HORA   := (cAliasQry)->DCS_HORA
		MsUnlock()
		(cAliasQry)->(dbSkip())
	EndDo
	(cAliasQry)->(DbCloseArea())

	//Delete os registros da tabela auxiliar
	cQuery := " DELETE FROM "+RetSqlName('DCS')
	cQuery += " WHERE DCS_ORIGEM IN ('1','2')"
	If ( TcSqlExec(cQuery) <> 0 )
		UserException( TCSQLError() )
	EndIf

	//-- Ataulizando a quantidade embalada por produto
	cQuery := "UPDATE "+RetSqlName('DCS')
	cQuery +=   " SET DCS_QTEMBA = "
	cQuery += "(SELECT CASE WHEN SUM(DCT.DCT_QTEMBA) IS NULL THEN 0 ELSE SUM(DCT.DCT_QTEMBA) END"
	cQuery += "  FROM "+RetSqlName('DCT')+" DCT"
	cQuery += " WHERE DCT.DCT_FILIAL = '"+xFilial('SC9')+"'"
	cQuery +=   " AND DCT.DCT_CARGA  = DCS_CARGA"
	cQuery +=   " AND DCT.DCT_PEDIDO = DCS_PEDIDO"
	cQuery +=   " AND DCT.D_E_L_E_T_ = ' ')"
	cQuery += " WHERE DCS_FILIAL = '"+xFilial('SC9')+"'"
	cQuery +=   " AND D_E_L_E_T_ = ' '"
	If ( TcSqlExec(cQuery) <> 0 )
		UserException( TCSQLError() )
	EndIf
	//-- Atualizando a situação da embalagem para finalizado
	cQuery := "UPDATE "+RetSqlName('DCS')
	cQuery +=   " SET DCS_STATUS = '3'"
	cQuery += " WHERE DCS_FILIAL = '"+xFilial('SC9')+"'"
	cQuery +=   " AND DCS_QTEMBA >= DCS_QTSEPA"
	cQuery +=   " AND D_E_L_E_T_ = ' '"
	If ( TcSqlExec(cQuery) <> 0 )
		UserException( TCSQLError() )
	EndIf
	//-- Atualizando a situação da embalagem para em andamento
	cQuery := "UPDATE "+RetSqlName('DCS')
	cQuery +=   " SET DCS_STATUS = '2'"
	cQuery += " WHERE DCS_FILIAL = '"+xFilial('SC9')+"'"
	cQuery +=   " AND DCS_QTEMBA < DCS_QTSEPA"
	cQuery +=   " AND DCS_QTEMBA > 0"
	cQuery +=   " AND D_E_L_E_T_ = ' '"
	If ( TcSqlExec(cQuery) <> 0 )
		UserException( TCSQLError() )
	EndIf
	End Transaction

	SX3->(DbSetOrder(2))
	If SX3->(MsSeek("DCS_ORIGEM",.F.))
		RecLock('SX3', .F.)
		SX3->(DbDelete())
		MsUnlock()
	EndIf
	If SX3->(MsSeek("DCS_DOCTO",.F.))
		RecLock('SX3', .F.)
		SX3->(DbDelete())
		MsUnlock()
	EndIf

	cTexto := "Atualizado o campo DCS_CARGA e DCS_PEDIDO na tabela DCS"
RestArea(aAreaAnt)
Return cTexto

//--------------------------------------------------------------------
// Função para efetuar a atualização da tabela DCT
//--------------------------------------------------------------------
Static Function UpdAtuDCT()
Local aAreaAnt   := GetArea()
Local cQuery     := ''
Local cAliasQry  := GetNextAlias()
Local cTexto     := ''

	DbSelectArea('DCT')
	DbSelectArea('DCV')
	If DCT->(FieldPos("DCT_ORIGEM")) <= 0
		Return "Tabela DCT já atualizada"
	EndIf
	oProcess:IncRegua2( "Atualizando valor DCT_CARGA e DCT_PEDIDO ..." )

	Begin Transaction
	cQuery := "SELECT SC9.C9_FILIAL, SC9.C9_CARGA, SC9.C9_PEDIDO, SC9.C9_ITEM,"
	cQuery +=       " SC9.C9_PRODUTO, SC9.C9_LOTECTL, SC9.C9_NUMLOTE, SC9.C9_IDDCF, SUM(SC9.C9_QTDLIB) C9_QTDLIB"
	cQuery +=  " FROM "+RetSqlName('SC9')+" SC9, "+RetSqlName('DCT')+" DCT"
	cQuery += " WHERE SC9.C9_FILIAL  = '"+xFilial('SC9')+"'"
	cQuery +=   " AND DCT.DCT_FILIAL = '"+xFilial('DCT')+"'"
	cQuery +=   " AND ((DCT.DCT_ORIGEM = '1' AND DCT.DCT_DOCTO = SC9.C9_PEDIDO)"
	cQuery +=   "  OR (DCT.DCT_ORIGEM = '2' AND DCT.DCT_DOCTO = SC9.C9_CARGA))"
	cQuery +=   " AND DCT.DCT_CODPRO = SC9.C9_PRODUTO"
	cQuery +=   " AND DCT.DCT_LOTE   = SC9.C9_LOTECTL"
	cQuery +=   " AND DCT.DCT_SUBLOT = SC9.C9_NUMLOTE"
	cQuery +=   " AND DCT.DCT_IDDCF  = SC9.C9_IDDCF"
	cQuery +=   " AND SC9.D_E_L_E_T_ = ' '"
	cQuery +=   " AND DCT.D_E_L_E_T_ = ' '"
	cQuery += " GROUP BY SC9.C9_FILIAL, SC9.C9_CARGA, SC9.C9_PEDIDO, SC9.C9_ITEM,"
	cQuery +=       " SC9.C9_PRODUTO, SC9.C9_LOTECTL, SC9.C9_NUMLOTE, SC9.C9_IDDCF"
	cQuery += " ORDER BY SC9.C9_FILIAL, SC9.C9_CARGA, SC9.C9_PEDIDO, SC9.C9_ITEM"
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
	TCSetField(cAliasQry,"C9_QTDLIB","N",10,3)
	While (cAliasQry)->(!Eof())
		RecLock('DCT', .T.)
		DCT->DCT_FILIAL := (cAliasQry)->C9_FILIAL
		DCT->DCT_ORIGEM := '0'
		DCT->DCT_CARGA  := (cAliasQry)->C9_CARGA
		DCT->DCT_PEDIDO := (cAliasQry)->C9_PEDIDO
		DCT->DCT_CODPRO := (cAliasQry)->C9_PRODUTO
		DCT->DCT_LOTE   := (cAliasQry)->C9_LOTECTL
		DCT->DCT_SUBLOT := (cAliasQry)->C9_NUMLOTE
		DCT->DCT_IDDCF  := (cAliasQry)->C9_IDDCF
		DCT->DCT_QTSEPA := (cAliasQry)->C9_QTDLIB
		DCT->DCT_QTEMBA := 0
		DCT->DCT_QTLIBE := 0
		DCT->DCT_STATUS := '1'
		MsUnlock()
		(cAliasQry)->(dbSkip())
	EndDo
	(cAliasQry)->(DbCloseArea())

	//Delete os registros da tabela auxiliar
	cQuery := " DELETE FROM "+RetSqlName('DCT')
	cQuery += " WHERE DCT_ORIGEM IN ('1','2')"
	If ( TcSqlExec(cQuery) <> 0 )
		UserException( TCSQLError() )
	EndIf

	//-- Ataulizando a quantidade embalada por produto
	cQuery := "UPDATE "+RetSqlName('DCT')
	cQuery +=   " SET DCT_QTEMBA = "
	cQuery += "(SELECT CASE WHEN SUM(DCV.DCV_QUANT) IS NULL THEN 0 ELSE SUM(DCV.DCV_QUANT) END"
	cQuery += "  FROM "+RetSqlName('DCU')+" DCU, "+RetSqlName('DCV')+" DCV"
	cQuery += " WHERE DCU.DCU_FILIAL = '"+xFilial('SC9')+"'"
	cQuery +=   " AND DCU.DCU_CARGA  = DCT_CARGA"
	cQuery +=   " AND DCU.DCU_PEDIDO = DCT_PEDIDO"
	cQuery +=   " AND DCU.D_E_L_E_T_ = ' '"
	cQuery +=   " AND DCV.DCV_FILIAL = '"+xFilial('SC9')+"'"
	cQuery +=   " AND DCV.DCV_CODVOL = DCU_CODVOL"
	cQuery +=   " AND DCV.DCV_CODPRO = DCT_CODPRO"
	cQuery +=   " AND DCV.DCV_LOTE   = DCT_LOTE"
	cQuery +=   " AND DCV.DCV_SUBLOT = DCT_SUBLOT"
	cQuery +=   " AND DCV.DCV_IDDCF  = DCT_IDDCF"
	cQuery +=   " AND DCV.D_E_L_E_T_ = ' ')"
	cQuery += " WHERE DCT_FILIAL = '"+xFilial('SC9')+"'"
	cQuery +=   " AND D_E_L_E_T_ = ' '"
	If ( TcSqlExec(cQuery) <> 0 )
		UserException( TCSQLError() )
	EndIf
	//-- Atualizando a situação da embalagem para finalizado
	cQuery := "UPDATE "+RetSqlName('DCT')
	cQuery +=   " SET DCT_STATUS = '3'"
	cQuery += " WHERE DCT_FILIAL = '"+xFilial('SC9')+"'"
	cQuery +=   " AND DCT_QTEMBA >= DCT_QTSEPA"
	cQuery +=   " AND D_E_L_E_T_ = ' '"
	If ( TcSqlExec(cQuery) <> 0 )
		UserException( TCSQLError() )
	EndIf
	//-- Atualizando a situação da embalagem para em andamento
	cQuery := "UPDATE "+RetSqlName('DCT')
	cQuery +=   " SET DCT_STATUS = '2'"
	cQuery += " WHERE DCT_FILIAL = '"+xFilial('SC9')+"'"
	cQuery +=   " AND DCT_QTEMBA < DCT_QTSEPA"
	cQuery +=   " AND DCT_QTEMBA > 0"
	cQuery +=   " AND D_E_L_E_T_ = ' '"
	If ( TcSqlExec(cQuery) <> 0 )
		UserException( TCSQLError() )
	EndIf

	End Transaction

	SX3->(DbSetOrder(2))
	If SX3->(MsSeek("DCT_ORIGEM",.F.))
		RecLock('SX3', .F.)
		SX3->(DbDelete())
		MsUnlock()
	EndIf
	If SX3->(MsSeek("DCT_DOCTO",.F.))
		RecLock('SX3', .F.)
		SX3->(DbDelete())
		MsUnlock()
	EndIf

	cTexto := "Atualizado o campo DCT_CARGA e DCT_PEDIDO na tabela DCT"
RestArea(aAreaAnt)
Return cTexto

//--------------------------------------------------------------------
// Função para efetuar a atualização da tabela DCU
//--------------------------------------------------------------------
Static Function UpdAtuDCU()
Local aAreaAnt   := GetArea()
Local cQuery     := ''
Local cAliasQry  := GetNextAlias()
Local cTexto     := ''

	DbSelectArea('DCU')
	If DCU->(FieldPos("DCU_ORIGEM")) <= 0
		Return "Tabela DCU já atualizada"
	EndIf
	oProcess:IncRegua2( "Atualizando valor DCU_CARGA e DCU_PEDIDO ..." )

	Begin Transaction
	cQuery := "SELECT SC9.C9_FILIAL, SC9.C9_CARGA, SC9.C9_PEDIDO,"
	cQuery +=       " DCU_CODVOL, DCU_OPERAD, DCU_IMPETI"
	cQuery +=  " FROM "+RetSqlName('SC9')+" SC9, "+RetSqlName('DCU')+" DCU"
	cQuery += " WHERE SC9.C9_FILIAL  = '"+xFilial('SC9')+"'"
	cQuery +=   " AND DCU.DCU_FILIAL = '"+xFilial('DCU')+"'"
	cQuery +=   " AND ((DCU.DCU_ORIGEM = '1' AND DCU.DCU_DOCTO = SC9.C9_PEDIDO)"
	cQuery +=   "  OR (DCU.DCU_ORIGEM = '2' AND DCU.DCU_DOCTO = SC9.C9_CARGA))"
	cQuery +=   " AND SC9.D_E_L_E_T_ = ' '"
	cQuery +=   " AND DCU.D_E_L_E_T_ = ' '"
	cQuery += " GROUP BY SC9.C9_FILIAL, SC9.C9_CARGA, SC9.C9_PEDIDO,"
	cQuery +=       " DCU_CODVOL, DCU_OPERAD, DCU_IMPETI"
	cQuery += " ORDER BY SC9.C9_FILIAL, SC9.C9_CARGA, SC9.C9_PEDIDO, DCU_CODVOL"
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
	While (cAliasQry)->(!Eof())
		RecLock('DCU', .T.)
		DCU->DCU_FILIAL := (cAliasQry)->C9_FILIAL
		DCU->DCU_ORIGEM := '0'
		DCU->DCU_CARGA  := (cAliasQry)->C9_CARGA
		DCU->DCU_PEDIDO := (cAliasQry)->C9_PEDIDO
		DCU->DCU_CODVOL := (cAliasQry)->DCU_CODVOL
		DCU->DCU_OPERAD := (cAliasQry)->DCU_OPERAD
		DCU->DCU_IMPETI := (cAliasQry)->DCU_IMPETI
		MsUnlock()
		(cAliasQry)->(dbSkip())
	EndDo
	(cAliasQry)->(DbCloseArea())

	//Delete os registros da tabela auxiliar
	cQuery := " DELETE FROM "+RetSqlName('DCU')
	cQuery += " WHERE DCU_ORIGEM IN ('1','2')"
	If ( TcSqlExec(cQuery) <> 0 )
		UserException( TCSQLError() )
	EndIf
	End Transaction

	SX3->(DbSetOrder(2))
	If SX3->(MsSeek("DCU_ORIGEM",.F.))
		RecLock('SX3', .F.)
		SX3->(DbDelete())
		MsUnlock()
	EndIf
	If SX3->(MsSeek("DCU_DOCTO",.F.))
		RecLock('SX3', .F.)
		SX3->(DbDelete())
		MsUnlock()
	EndIf
	If SX3->(MsSeek("D02_DTVALI",.F.))
		RecLock('SX3', .F.)
		SX3->(DbDelete())
		MsUnlock()
	EndIf
	If SX3->(MsSeek("D04_DTVALI",.F.))
		RecLock('SX3', .F.)
		SX3->(DbDelete())
		MsUnlock()
	EndIf

	cTexto := "Atualizado o campo DCU_CARGA e DCU_PEDIDO na tabela DCU"
RestArea(aAreaAnt)
Return cTexto
