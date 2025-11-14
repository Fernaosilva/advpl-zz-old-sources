/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ TMS11R132บ Autor ณ Katia              บ Data ณ  14/06/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Atualizacoes de Tabela - Praca de Pedagio por Categoria    ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ Praca de Pedagio por Categoria                             ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function TMS11R132()
Local aRet      := { {}, {}, {}, {}, {}, {}, {}, {}, {} }

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ ESTRUTURA DO ARRAY aRET:                                             ณ
//รฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
//ณ aRet[01] - Array com os dados SX2                                    ณ
//ณ aRet[02] - Array com os dados SIX                                    ณ
//ณ aRet[03] - Array com os dados SX3                                    ณ
//ณ aRet[04] - Array com os dados SX5                                    ณ
//ณ aRet[05] - Array com os dados SX7                                    ณ
//ณ aRet[06] - Array com os dados SXA                                    ณ
//ณ aRet[07] - Array com os dados SXB                                    ณ
//ณ aRet[08] - Array com os dados SX6                                    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Retorna a Descricao do Update                                        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
TMS11R132Des()
TMS132SX1()

aRet[1] := TMS132SX2()
aRet[2] := TMS132SIX()
aRet[3] := TMS132SX3()
aRet[5] := TMS132SX7()
aRet[7] := TMS132SXB()
TMSAtuHlp()

Return ( aRet )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณTMS132SX2 ณ Autor ณKatia                  ณ Data ณ 14.06.13 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Retorna os dados para atualizacao do SX2                   ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function TMS132SX2()
Local aSX2 := {}
Local cEmpr     := ""
Local cPath     := ""

dbSelectArea( "SX2" )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cPath := IIf( Right( AllTrim( cPath ), 1 ) <> "\", PadR( AllTrim( cPath ) + "\", Len( cPath ) ), cPath )
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

aAdd( aSX2, { ;
	'DYO'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'DYO'+cEmpr																, ; //X2_ARQUIVO
	'Composicao de Tipo de Veiculo'											, ; //X2_NOME
	''																		, ; //X2_NOMESPA
	''																		, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'DYO_FILIAL+DYO_CODCPO+DYO_ITEM'										, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	43																		} ) //X2_MODULO

aAdd( aSX2, { ;
	'DYP'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'DYP'+cEmpr																, ; //X2_ARQUIVO
	'Composicao Pra็a de Pedagio'											, ; //X2_NOME
	''																		, ; //X2_NOMESPA
	''																		, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'DYP_FILIAL+DYP_CODROD+DYP_SEQPDG+DYP_ITEM+DYP_TIPVEI'					, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	43																		} ) //X2_MODULO

Return ( aSX2 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ TMS132SX3บ Autor ณ Katia              บ Data ณ  14/06/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX3 - Campos        ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ Praca de Pedagio por Categoria                             ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function TMS132SX3()
Local aPropCpos := {}
Local aSX3      := {}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVERIFICA AS PROPRIEDADES DOS CAMPOSณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("SX3")
SX3->(DbSetOrder(2))

AAdd( aPropCpos, {'FILIAL'} )
AAdd( aPropCpos, {'OBRIGATORIO-NAO ALTERAVEL'} )
AAdd( aPropCpos, {'VIRTUAL'} )
AAdd( aPropCpos, {'NORMAL'} )
AAdd( aPropCpos, {'OBRIGATORIO-ALTERAVEL'})

//--Pesquisa um campo existente para gravar o Reserv e o Usado (Campo Filial)
If SX3->( MsSeek( "DUT_FILIAL" ) )
	AAdd( aPropCpos[1], {SX3->X3_USADO, SX3->X3_RESERV} )
EndIf

//--Pesquisa um campo existente para gravar o Reserv e o Usado (Campo Obrigatorio - Nao Alteravel)
If SX3->( MsSeek( "DTC_LOTNFC" ) )
	AAdd( aPropCpos[2], {SX3->X3_USADO, SX3->X3_RESERV} )
EndIf

//--Pesquisa um campo existente para gravar o Reserv e o Usado (Campo Virtual)
If SX3->( MsSeek( "DTY_NOMFOR" ) )
	AAdd( aPropCpos[3], {SX3->X3_USADO, SX3->X3_RESERV} )
EndIf

//--Pesquisa um campo existente para gravar o Reserv e o Usado (Campo Normal, sem obrigatoriedade)
If SX3->( MsSeek( "DT3_ATALHO" ) )
	AAdd( aPropCpos[4], {SX3->X3_USADO, SX3->X3_RESERV} )
EndIf

//--Pesquisa um campo OBRIGATORIO existente para gravar o Reserv e o Usado (Campo Obrigatorio - Alteravel)
If SX3->( MsSeek( "DT3_DESCRI" ) )
	AAdd( aPropCpos[5], {SX3->X3_USADO, SX3->X3_RESERV} )
EndIf

SX3->(DbSetOrder(2))
If SX3->(DbSeek("DUT_CATVEI"))
	RecLock("SX3", .F. )
	SX3->X3_VALID  := 'Pertence("123456")'
	SX3->X3_CBOX   := "1=Comum;2=Cavalo;3=Carreta;4=Especial;5=Utilitario;6=Composi็ใo"
	SX3->X3_CBOXSPA:= "1=Comun;2=Camion Tractor;3=Semi reboque;4=Especial;5=Utilitario;6=Composition"
	SX3->X3_CBOXENG:= "1=Common;2=Horse;3=Cart;4=Special;5=Utilitary;6=Composici๓n"
	MsUnlock()
EndIf

//-- Tabela DYO - Composicao Tipo de Veiculo
aAdd( aSX3, { ;
	'DYO'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DYO_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DUT_FILIAL')[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial do Sistema'														, ; //X3_DESCRIC
	'Sucursal'																, ; //X3_DESCSPA
	'Branch of the System'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	aPropCpos[1][2][1]														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[1][2][2]														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYO'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DYO_CODCPO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DUT_TIPVEI')[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod.Compos.'															, ; //X3_TITULO
	'Cod.Compos.'															, ; //X3_TITSPA
	'Compos.Code'															, ; //X3_TITENG
	'Codigo Comp.Tp.Veiculo'												, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("DUT",M->DYO_CODCPO,1)'										, ; //X3_VALID
	aPropCpos[1][2][1]														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DUT'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[1][2][2]														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYO'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DYO_DESCPO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DUT_DESCRI')[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc.Compos.'															, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Descricao Comp.Tp.Veiculo'												, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	aPropCpos[3][2][1]														, ; //X3_USADO
	'If(Inclui,"",Posicione("DUT",1,xFilial("DUT")+DYO->DYO_CODCPO,"DUT_DESCRI"))', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[3][2][2]														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'N'																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'V'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYO'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'DYO_ITEM'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2                      													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Item'																	, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Item'																	, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	aPropCpos[4][2][1]														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[4][2][2]														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'N'																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYO'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'DYO_TIPVEI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DUT_TIPVEI')[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo Veiculo'															, ; //X3_TITULO
	'Tipo Vehicul'															, ; //X3_TITSPA
	'Vehicle Type'															, ; //X3_TITENG
	'Tipo do Veiculo'														, ; //X3_DESCRIC
	'Tipo de Vehiculo'														, ; //X3_DESCSPA
	'Type of Vehicle'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("DUT",M->DYO_TIPVEI,1)'										, ; //X3_VALID
	aPropCpos[4][2][1]														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DYO'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[4][2][2]														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYO'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'DYO_DESTIP'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DUT_DESCRI')[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc.Tipo'																, ; //X3_TITULO
	'Desc.Tipo'																, ; //X3_TITSPA
	'Type Desc.'															, ; //X3_TITENG
	'Descricao Tipo'														, ; //X3_DESCRIC
	'Type Description'														, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	aPropCpos[3][2][1]														, ; //X3_USADO
	'If(Inclui,"",Posicione("DUT",1,xFilial("DUT")+DYO->DYO_TIPVEI,"DUT_DESCRI"))', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[3][2][2]														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'N'																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'V'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

//-- Tabela DYP - Composicao Pra็a de Pedแgio
aAdd( aSX3, { ;
	'DYP'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DYP_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DUT_FILIAL')[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial do Sistema'														, ; //X3_DESCRIC
	'Sucursal'																, ; //X3_DESCSPA
	'Branch of the System'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	aPropCpos[1][2][1]														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[1][2][2]														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYP'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DYP_ITEM'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Item'																	, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Item'																	, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	aPropCpos[4][2][1]														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[4][2][2]														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'N'																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYP'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DYP_CODROD'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DTZ_CODROD')[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod. Rodovia'															, ; //X3_TITULO
	'Cod. Carrete'															, ; //X3_TITSPA
	'Highw.Code'															, ; //X3_TITENG
	'Codigo da Rodovia'														, ; //X3_DESCRIC
	'Codigo da Carretera'													, ; //X3_DESCSPA
	'Highway Code'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("DTZ")'														, ; //X3_VALID
	aPropCpos[4][2][1]														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[4][2][2]														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'N'																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME
	
aAdd( aSX3, { ;
	'DYP'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'DYP_SEQPDG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Seq. Pedagio'															, ; //X3_TITULO
	'Sec. Peaje'															, ; //X3_TITSPA
	'Toll Seq.'																, ; //X3_TITENG
	'Seq. Pedagio'															, ; //X3_DESCRIC
	'Sec. Peaje'															, ; //X3_DESCSPA
	'Toll sequence'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	aPropCpos[4][2][1]														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[4][2][2]														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'N'																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYP'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'DYP_TIPVEI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DUT_TIPVEI')[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo Veiculo'															, ; //X3_TITULO
	'Tipo Vehicul'															, ; //X3_TITSPA
	'Vehicle Type'															, ; //X3_TITENG
	'Tipo do Veiculo'														, ; //X3_DESCRIC
	'Tipo de Vehiculo'														, ; //X3_DESCSPA
	'Type of Vehicle'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("DUT",M->DYP_TIPVEI,1)'										, ; //X3_VALID
	aPropCpos[4][2][1]														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DUT'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[4][2][2]														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYP'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'DYP_DESTIP'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DUT_DESCRI')[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc.Compos.'															, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Descricao Comp.Tp.Veiculo'												, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	aPropCpos[3][2][1]														, ; //X3_USADO
	'If(Inclui,"",Posicione("DUT",1,xFilial("DUT")+DYP->DYP_TIPVEI,"DUT_DESCRI"))', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[3][2][2]														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'N'																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'V'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYP'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'DYP_VALOR'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Vlr Pedagio'															, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Valor do Pedagio'														, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'@E 99,999,999,999.99'													, ; //X3_PICTURE
	''																		, ; //X3_VALID
	aPropCpos[4][2][1]														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[4][2][2]														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'N'																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME



//--- Ajuste do campo DUT_CATVEI
SX3->(dBsetOrder(2))
If SX3->(dbSeek('DUT_CATVEI')) .And. AllTrim(SX3->X3_VALID) <> 'Pertence("123456")'
	RecLock('SX3',.F.)
	SX3->X3_VALID   := 'Pertence("123456")'
	SX3->X3_CBOX    := '1=Comum;2=Cavalo;3=Carreta;4=Especial;5=Utilitario;6=Composicao'
	SX3->X3_CBOXSPA := '1=Comun;2=Camion Tractor;3=Semi reboque;4=Especial;5=Utilitario;6=Composition'
	SX3->X3_CBOXENG := '1=Common;2=Horse;3=Cart;4=Special;5=Utilitary;6=Composicion'
	MsUnLock()
EndIf

Return ( aSX3 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณTMS132SIX บ Autor ณ Katia              บ Data ณ  14/06/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SIX - Indices       ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ Pra็a de Pedagio por Categoria                             ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function TMS132SIX()
Local aSIX      := {}

aAdd( aSIX, { ;
	'DYO'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'DYO_FILIAL+DYO_CODCPO+DYO_ITEM'										,; //CHAVE
	'Cod.Compos.+Item'														, ; //DESCRICAO
	'Cod.Compos.+Item'														, ; //DESCSPA
	'Compos.Code+Item'														, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ
	
aAdd( aSIX, { ;
	'DYP'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'DYP_FILIAL+DYP_CODROD+DYP_SEQPDG+DYP_ITEM+DYP_TIPVEI'					,; //CHAVE
	'Cod. Rodovia+Seq. Pedagio+Item+Tipo Veiculo'							, ; //DESCRICAO
	'Cod. Carrete+Sec. Peaje+Item+Tipo Vehicul'								, ; //DESCSPA
	'Highw.Code+Toll Seq.+Item+Vehicle Type'				 				, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'DYP'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'DYP_FILIAL+DYP_CODROD+DYP_SEQPDG+DYP_TIPVEI'							,; //CHAVE
	'Cod. Rodovia+Seq. Pedagio+Tipo Veiculo'								, ; //DESCRICAO
	'Cod. Carrete+Sec. Peaje+Tipo Vehicul.'									, ; //DESCSPA
	'Highw.Code+Toll Seq.+Vehicle Type'					 					, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

Return ( aSIX )

/*
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณTMS132SX7 บ Autor ณ Katia              บ Data ณ  14/06/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX7 - Gatilhos      ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ Pra็a de Pedagio por Categoria                             ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function TMS132SX7()
Local aSX7      := {}    

aAdd( aSX7, { ;
	'DYO_TIPVEI'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'DUT->DUT_DESCRI'						   								, ; //X7_REGRA
	'DYO_DESTIP'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'DUT'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("DUT")+M->DYO_TIPVEI'											, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	'!Empty(M->DYO_TIPVEI)'													} ) //X7_CONDIC

aAdd( aSX7, { ;
	'DYP_TIPVEI'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'DUT->DUT_DESCRI'						   								, ; //X7_REGRA
	'DYP_DESTIP'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'DUT'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("DUT")+M->DYP_TIPVEI'											, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	'!Empty(M->DYP_TIPVEI)'													} ) //X7_CONDIC

Return aClone( aSX7 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ TMS132SXBบ Autor ณ Katia              บ Data ณ  31/072013  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SXB - Consultas Pad ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ TMS132SXB                                                  ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function TMS132SXB()
Local aSXB      := {}      

SXB->(dbSetOrder(1))
If !SXB->(MsSeek('DYO'))
		
	Aadd(aSXB,{'DYO',;			// Alias
	'1',;							// Tipo
	"01",;							// Sequencia
	"DB",;							// Coluna
	"Consulta Tipo Veiculo",;	 	// Descricao
	"",;							// Descricao - Espanhol
	"",;							// Descricao - Ingles
	"DUT",;					     	// Conteudo
	"" 	} )			      			// WContem
	
	Aadd(aSXB,{'DYO',;			// Alias
	'2',;							// Tipo
	"01",;							// Sequencia
	"02",;							// Coluna
	'Filial+Tipo Veiculo',;			// Descricao
	'',;							// Descricao - Espanhol
	'',;							// Descricao - Ingles
	"",;		     				// Conteudo
	"" } )		      		   		// WContem
	
	Aadd(aSXB,{'DYO',;			// Alias
	'4',;							// Tipo
	"01",;							// Sequencia
	"01",;							// Coluna
	'Tipo Veiculo',;				// Descricao
	'Tipo Vehiculo',;				// Descricao - Espanhol
	'Vehicle Type',;				// Descricao - Ingles
	"DUT_TIPVEI",; 	   				// Conteudo
	"" } )		      		   		// WContem
	
	Aadd(aSXB,{'DYO',;			// Alias
	'4',;							// Tipo
	"01",;							// Sequencia
	"02",;							// Coluna
	"Descricao",;					// Descricao
	"Descripcion",;					// Descricao - Espanhol
	"Description",;  				// Descricao - Ingles
	"DUT_DESCRI",;			     	// Conteudo
	"" } )		      		   		// WContem
	
	Aadd(aSXB,{'DYO',;			// Alias
	'5',;							// Tipo
	"01",;							// Sequencia
	"",;							// Coluna
	"",;							// Descricao
	"",;							// Descricao - Espanhol
	"",;			 				// Descricao - Ingles
	"DUT->DUT_TIPVEI",;		   		// Conteudo
	"" } )	      		   			// WContem    
	
	Aadd(aSXB,{'DYO',;			// Alias
	'5',;							// Tipo
	"02",;							// Sequencia
	"",;							// Coluna
	"",;							// Descricao
	"",;							// Descricao - Espanhol
	"",;			 				// Descricao - Ingles
	"DUT->DUT_DESCRI",;		   		// Conteudo
	"" } )	      		   			// WContem    

	Aadd(aSXB,{'DYO',;			// Alias
	'6',;							// Tipo
	"01",;							// Sequencia
	"",;							// Coluna
	"",;							// Descricao
	"",;							// Descricao - Espanhol
	"",;			  				// Descricao - Ingles
	"DUT->DUT_CATVEI <> '6'",;	   	// Conteudo
	"" } )		      		   		// WContem
		
EndIf

Return aClone( aSXB )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณTMSAtuHlp ณ Autor ณ Katia              	ณ Data ณ14/06/2013ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Retorna os dados para atualizacao dos Helps                ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function TMSAtuHlp()  
								
PutHelp('PDYO_FILIAL',{'Filial do Sistema.'		},{'Sucursal del Sistema.'}, {'System Branch.'		},.F.)   
PutHelp('PDYO_CODCPO',{'Informa o codigo da composi็ใo',' do veiculo.'},{''},{''},.F.)  
PutHelp('PDYO_DESCPO',{'Descri็ใo da Composicao do Veiculo'},{''},{''},.F.)  
PutHelp('PDYO_ITEM',  {'Numero Sequencial'},{''},{''},.F.)  
PutHelp('PDYO_TIPVEI',{'Codigo do Tipo do Veiculo'},{''},{''},.F.)  
PutHelp('PDYO_DESTIP',{'Descri็ใo do Tipo do Veiculo'},{''},{''},.F.)                
                                         
PutHelp('PDYP_FILIAL',{'Filial do Sistema.'		},{'Sucursal del Sistema.'}, {'System Branch.'		},.F.)                   
PutHelp('PDYP_ITEM',  {'Numero Sequencial'},{''},{''},.F.)                
PutHelp('PDYP_CODROD',{'Codigo de Identificacao da Rodovia'},{''},{''},.F.)                
PutHelp('PDYP_SEQPDG',{'Sequencia do Pedagio'},{''},{''},.F.)                
PutHelp('PDYP_TIPVEI',{'Codigo do Tipo do Veiculo'},{''},{''},.F.)                
PutHelp('PDYP_DESTIP',{'Descri็ใo do Tipo do Veiculo'},{''},{''},.F.)                
PutHelp('PDYP_VALOR', {'Informe o valor do pedแgio para','a Categoria.'},{''},{''},.F.)                

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณTMS1R132Des บ Autor ณKatia             บ Data ณ  14/06/2013 บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Retorna a Descricao do Update                              ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ Pra็a de Pedagio por Categoria                             ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function  TMS11R132Des()
Local aRet := {}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ ESTRUTURA DO ARRAY aRET:                                             ณ
//รฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
//ณ aRet[01] - (C) Nome da Function                                      ณ
//ณ aRet[02] - (C) Descritivo do Update                                  ณ
//ณ aRet[03] - (L) Situacao para determinar se o Update ja foi executado ณ
//ณ aRet[04] - (C) Projeto L๓gico                                        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aAdd( aRet, "TMS11R132")
aAdd( aRet, "Pra็a de Pedagio por Categoria")
aAdd( aRet, (AliasIndic('DYP') ))
aAdd( aRet, "TGSWNH/00000004821/2013" )
aAdd( aRet, "" )

Return ( aRet )