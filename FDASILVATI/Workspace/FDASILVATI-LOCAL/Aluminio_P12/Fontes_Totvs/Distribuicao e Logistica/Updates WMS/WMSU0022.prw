#INCLUDE "PROTHEUS.CH" 

//--------------------------------------------------------------------
// Função de update de dicionários para compatibilização
//--------------------------------------------------------------------
Function WMSU0022()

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
AAdd( aRet, 'WMSU0022')
AAdd( aRet, 'Alteração de uso do campo Estrutura Física (SC6,SC9,SD1,SD3)')
AAdd( aRet, 'TQATQA')
AAdd( aRet, '')
AAdd( aRet, {;
				 {'Alteração de uso do campo Estrutura Física das tabela SC6, SC9, SD1 e SD3'};
				})
Return (aRet)

//--------------------------------------------------------------------
// Função de processamento da alteração do SX3 - Campos
//--------------------------------------------------------------------
Static Function UpdAtuSX3()
Local aAreaAnt := GetArea()
Local aSX3     := {}

SX3->(DbSetOrder(2)) //X3_CAMPO
If SX3->(MsSeek('C6_TPESTR'))
	AAdd(aSX3,{'SC6',;               //Arquivo
			SX3->X3_ORDEM    ,;        //Ordem
			SX3->X3_CAMPO    ,;        //Campo
			SX3->X3_TIPO     ,;        //Tipo
			SX3->X3_TAMANHO  ,;        //Tamanho
			SX3->X3_DECIMAL  ,;        //Decimal
			SX3->X3_TITULO   ,;        //Titulo
			SX3->X3_TITSPA   ,;        //Titulo SPA
			SX3->X3_TITENG   ,;        //Titulo ENG
			SX3->X3_DESCRIC  ,;        //Descricao
			SX3->X3_DESCSPA  ,;        //Descricao SPA
			SX3->X3_DESCENG  ,;        //Descricao ENG
			SX3->X3_PICTURE  ,;        //Picture
			SX3->X3_VALID    ,;        //VALID
			'€€€€€€€€€€€€€€€',;        //USADO
			SX3->X3_RELACAO  ,;        //RELACAO
			SX3->X3_F3       ,;        //F3
			SX3->X3_NIVEL    ,;        //NIVEL
			SX3->X3_RESERV   ,;        //RESERV
			SX3->X3_CHECK    ,;        //CHECK
			SX3->X3_TRIGGER  ,;        //TRIGGER
			SX3->X3_PROPRI   ,;        //PROPRI
			SX3->X3_BROWSE   ,;        //BROWSE
			SX3->X3_VISUAL   ,;        //VISUAL
			SX3->X3_CONTEXT  ,;        //CONTEXT
			SX3->X3_OBRIGAT  ,;        //OBRIGAT
			SX3->X3_VLDUSER  ,;        //VLDUSER
			SX3->X3_CBOX     ,;        //CBOX
			SX3->X3_CBOXSPA  ,;        //CBOX SPA
			SX3->X3_CBOXENG  ,;        //CBOX ENG
			SX3->X3_PICTVAR  ,;        //PICTVAR
			SX3->X3_WHEN     ,;        //WHEN
			SX3->X3_INIBRW   ,;        //INIBRW
			SX3->X3_GRPSXG   ,;        //SXG
			SX3->X3_FOLDER   ,;        //FOLDER
			SX3->X3_PYME})             //PYME
EndIf

If SX3->(MsSeek('C9_TPESTR'))
	AAdd(aSX3,{'SC9',;               //Arquivo
			SX3->X3_ORDEM    ,;        //Ordem
			SX3->X3_CAMPO    ,;        //Campo
			SX3->X3_TIPO     ,;        //Tipo
			SX3->X3_TAMANHO  ,;        //Tamanho
			SX3->X3_DECIMAL  ,;        //Decimal
			SX3->X3_TITULO   ,;        //Titulo
			SX3->X3_TITSPA   ,;        //Titulo SPA
			SX3->X3_TITENG   ,;        //Titulo ENG
			SX3->X3_DESCRIC  ,;        //Descricao
			SX3->X3_DESCSPA  ,;        //Descricao SPA
			SX3->X3_DESCENG  ,;        //Descricao ENG
			SX3->X3_PICTURE  ,;        //Picture
			SX3->X3_VALID    ,;        //VALID
			'€€€€€€€€€€€€€€€',;        //USADO
			SX3->X3_RELACAO  ,;        //RELACAO
			SX3->X3_F3       ,;        //F3
			SX3->X3_NIVEL    ,;        //NIVEL
			SX3->X3_RESERV   ,;        //RESERV
			SX3->X3_CHECK    ,;        //CHECK
			SX3->X3_TRIGGER  ,;        //TRIGGER
			SX3->X3_PROPRI   ,;        //PROPRI
			SX3->X3_BROWSE   ,;        //BROWSE
			SX3->X3_VISUAL   ,;        //VISUAL
			SX3->X3_CONTEXT  ,;        //CONTEXT
			SX3->X3_OBRIGAT  ,;        //OBRIGAT
			SX3->X3_VLDUSER  ,;        //VLDUSER
			SX3->X3_CBOX     ,;        //CBOX
			SX3->X3_CBOXSPA  ,;        //CBOX SPA
			SX3->X3_CBOXENG  ,;        //CBOX ENG
			SX3->X3_PICTVAR  ,;        //PICTVAR
			SX3->X3_WHEN     ,;        //WHEN
			SX3->X3_INIBRW   ,;        //INIBRW
			SX3->X3_GRPSXG   ,;        //SXG
			SX3->X3_FOLDER   ,;        //FOLDER
			SX3->X3_PYME})             //PYME
EndIf

If SX3->(MsSeek('D1_TPESTR'))
	AAdd(aSX3,{'SD1',;               //Arquivo
			SX3->X3_ORDEM    ,;        //Ordem
			SX3->X3_CAMPO    ,;        //Campo
			SX3->X3_TIPO     ,;        //Tipo
			SX3->X3_TAMANHO  ,;        //Tamanho
			SX3->X3_DECIMAL  ,;        //Decimal
			SX3->X3_TITULO   ,;        //Titulo
			SX3->X3_TITSPA   ,;        //Titulo SPA
			SX3->X3_TITENG   ,;        //Titulo ENG
			SX3->X3_DESCRIC  ,;        //Descricao
			SX3->X3_DESCSPA  ,;        //Descricao SPA
			SX3->X3_DESCENG  ,;        //Descricao ENG
			SX3->X3_PICTURE  ,;        //Picture
			SX3->X3_VALID    ,;        //VALID
			'€€€€€€€€€€€€€€€',;        //USADO
			SX3->X3_RELACAO  ,;        //RELACAO
			SX3->X3_F3       ,;        //F3
			SX3->X3_NIVEL    ,;        //NIVEL
			SX3->X3_RESERV   ,;        //RESERV
			SX3->X3_CHECK    ,;        //CHECK
			SX3->X3_TRIGGER  ,;        //TRIGGER
			SX3->X3_PROPRI   ,;        //PROPRI
			SX3->X3_BROWSE   ,;        //BROWSE
			SX3->X3_VISUAL   ,;        //VISUAL
			SX3->X3_CONTEXT  ,;        //CONTEXT
			SX3->X3_OBRIGAT  ,;        //OBRIGAT
			SX3->X3_VLDUSER  ,;        //VLDUSER
			SX3->X3_CBOX     ,;        //CBOX
			SX3->X3_CBOXSPA  ,;        //CBOX SPA
			SX3->X3_CBOXENG  ,;        //CBOX ENG
			SX3->X3_PICTVAR  ,;        //PICTVAR
			SX3->X3_WHEN     ,;        //WHEN
			SX3->X3_INIBRW   ,;        //INIBRW
			SX3->X3_GRPSXG   ,;        //SXG
			SX3->X3_FOLDER   ,;        //FOLDER
			SX3->X3_PYME})             //PYME
EndIf

If SX3->(MsSeek('D1_DESEST'))
	AAdd(aSX3,{'SD1',;               //Arquivo
			SX3->X3_ORDEM    ,;        //Ordem
			SX3->X3_CAMPO    ,;        //Campo
			SX3->X3_TIPO     ,;        //Tipo
			SX3->X3_TAMANHO  ,;        //Tamanho
			SX3->X3_DECIMAL  ,;        //Decimal
			SX3->X3_TITULO   ,;        //Titulo
			SX3->X3_TITSPA   ,;        //Titulo SPA
			SX3->X3_TITENG   ,;        //Titulo ENG
			SX3->X3_DESCRIC  ,;        //Descricao
			SX3->X3_DESCSPA  ,;        //Descricao SPA
			SX3->X3_DESCENG  ,;        //Descricao ENG
			SX3->X3_PICTURE  ,;        //Picture
			SX3->X3_VALID    ,;        //VALID
			'€€€€€€€€€€€€€€€',;        //USADO
			SX3->X3_RELACAO  ,;        //RELACAO
			SX3->X3_F3       ,;        //F3
			SX3->X3_NIVEL    ,;        //NIVEL
			SX3->X3_RESERV   ,;        //RESERV
			SX3->X3_CHECK    ,;        //CHECK
			SX3->X3_TRIGGER  ,;        //TRIGGER
			SX3->X3_PROPRI   ,;        //PROPRI
			SX3->X3_BROWSE   ,;        //BROWSE
			SX3->X3_VISUAL   ,;        //VISUAL
			SX3->X3_CONTEXT  ,;        //CONTEXT
			SX3->X3_OBRIGAT  ,;        //OBRIGAT
			SX3->X3_VLDUSER  ,;        //VLDUSER
			SX3->X3_CBOX     ,;        //CBOX
			SX3->X3_CBOXSPA  ,;        //CBOX SPA
			SX3->X3_CBOXENG  ,;        //CBOX ENG
			SX3->X3_PICTVAR  ,;        //PICTVAR
			SX3->X3_WHEN     ,;        //WHEN
			SX3->X3_INIBRW   ,;        //INIBRW
			SX3->X3_GRPSXG   ,;        //SXG
			SX3->X3_FOLDER   ,;        //FOLDER
			SX3->X3_PYME})             //PYME
EndIf

If SX3->(MsSeek('D3_TPESTR'))
	AAdd(aSX3,{'SD3',;               //Arquivo
			SX3->X3_ORDEM    ,;        //Ordem
			SX3->X3_CAMPO    ,;        //Campo
			SX3->X3_TIPO     ,;        //Tipo
			SX3->X3_TAMANHO  ,;        //Tamanho
			SX3->X3_DECIMAL  ,;        //Decimal
			SX3->X3_TITULO   ,;        //Titulo
			SX3->X3_TITSPA   ,;        //Titulo SPA
			SX3->X3_TITENG   ,;        //Titulo ENG
			SX3->X3_DESCRIC  ,;        //Descricao
			SX3->X3_DESCSPA  ,;        //Descricao SPA
			SX3->X3_DESCENG  ,;        //Descricao ENG
			SX3->X3_PICTURE  ,;        //Picture
			SX3->X3_VALID    ,;        //VALID
			'€€€€€€€€€€€€€€€',;        //USADO
			SX3->X3_RELACAO  ,;        //RELACAO
			SX3->X3_F3       ,;        //F3
			SX3->X3_NIVEL    ,;        //NIVEL
			SX3->X3_RESERV   ,;        //RESERV
			SX3->X3_CHECK    ,;        //CHECK
			SX3->X3_TRIGGER  ,;        //TRIGGER
			SX3->X3_PROPRI   ,;        //PROPRI
			SX3->X3_BROWSE   ,;        //BROWSE
			SX3->X3_VISUAL   ,;        //VISUAL
			SX3->X3_CONTEXT  ,;        //CONTEXT
			SX3->X3_OBRIGAT  ,;        //OBRIGAT
			SX3->X3_VLDUSER  ,;        //VLDUSER
			SX3->X3_CBOX     ,;        //CBOX
			SX3->X3_CBOXSPA  ,;        //CBOX SPA
			SX3->X3_CBOXENG  ,;        //CBOX ENG
			SX3->X3_PICTVAR  ,;        //PICTVAR
			SX3->X3_WHEN     ,;        //WHEN
			SX3->X3_INIBRW   ,;        //INIBRW
			SX3->X3_GRPSXG   ,;        //SXG
			SX3->X3_FOLDER   ,;        //FOLDER
			SX3->X3_PYME})             //PYME
EndIf 

RestArea(aAreaAnt)
Return aSX3

//--------------------------------------------------------------------
// Função de processamento de rotinas customizadas de atualização
//--------------------------------------------------------------------
Static Function UpdAtuRot()
Local aRot := {}

aAdd( aRot, {|| UpdDelSX3()})

Return (aRot)

//--------------------------------------------------------------------
// Função que deleta os campos D1_TPESTR, D3_TPESTR, C6_TPESTR e 
// C9_TPESTR do dicionário de dados 
//--------------------------------------------------------------------
Static Function UpdDelSX3()
Local aAreaAnt := GetArea()
Local cQuery   := ''
Local cTexto   := ''

DbSelectArea('SX3')
SX3->(DbSetOrder(2))
If SX3->(MsSeek('D1_TPESTR',.F.))
	RecLock('SX3', .F.)
	SX3->(DbDelete())
	SX3->(MsUnlock())
EndIf 
If SX3->(MsSeek('D1_DESEST',.F.))
	RecLock('SX3', .F.)
	SX3->(DbDelete())
	SX3->(MsUnlock())
EndIf 
If SX3->(MsSeek('D3_TPESTR',.F.))
	RecLock('SX3', .F.)
	SX3->(DbDelete())
	SX3->(MsUnlock())
EndIf 
If SX3->(MsSeek('C6_TPESTR',.F.))
	RecLock('SX3', .F.)
	SX3->(DbDelete())
	SX3->(MsUnlock())
EndIf 
If SX3->(MsSeek('C9_TPESTR',.F.))
	RecLock('SX3', .F.)
	SX3->(DbDelete())
	SX3->(MsUnlock())
EndIf 

DbSelectArea('SD1')
DbSelectArea('SD3')
DbSelectArea('SC6')
DbSelectArea('SC9')

cQuery := "ALTER TABLE "+RetSqlName('SD1')+ " DROP CONSTRAINT "+RetSqlName('SD1')+"_D1_TPESTR_DF"
TcSQLExec(cQuery)
cQuery := "ALTER TABLE "+RetSqlName('SD1')+ " DROP CONSTRAINT "+RetSqlName('SD1')+"_D1_DESEST_DF"
TcSQLExec(cQuery)
cQuery := "ALTER TABLE "+RetSqlName('SD3')+ " DROP CONSTRAINT "+RetSqlName('SD3')+"_D3_TPESTR_DF"
TcSQLExec(cQuery)
cQuery := "ALTER TABLE "+RetSqlName('SC6')+ " DROP CONSTRAINT "+RetSqlName('SC6')+"_C6_TPESTR_DF"
TcSQLExec(cQuery)
cQuery := "ALTER TABLE "+RetSqlName('SC9')+ " DROP CONSTRAINT "+RetSqlName('SC9')+"_C9_TPESTR_DF"
TcSQLExec(cQuery)

cQuery := "ALTER TABLE "+RetSqlName('SD1')+ " DROP COLUMN D1_TPESTR"
TcSQLExec(cQuery)
cQuery := "ALTER TABLE "+RetSqlName('SD1')+ " DROP COLUMN D1_DESEST"
TcSQLExec(cQuery)
cQuery := "ALTER TABLE "+RetSqlName('SD3')+ " DROP COLUMN D3_TPESTR"
TcSQLExec(cQuery)
cQuery := "ALTER TABLE "+RetSqlName('SC6')+ " DROP COLUMN C6_TPESTR"
TcSQLExec(cQuery)
cQuery := "ALTER TABLE "+RetSqlName('SC9')+ " DROP COLUMN C9_TPESTR"
TcSQLExec(cQuery)

cTexto := 'Campos D1_TPESTR, D1_DESEST, D3_TPESTR, C6_TPESTR e C9_TPESTR excluidos com sucesso!'

RestArea(aAreaAnt)
Return cTexto