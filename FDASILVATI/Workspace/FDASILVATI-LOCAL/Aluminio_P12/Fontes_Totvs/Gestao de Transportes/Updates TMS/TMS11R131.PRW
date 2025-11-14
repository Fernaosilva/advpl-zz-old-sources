/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ TMS11R131บ Autor ณ Katia              บ Data ณ  01/04/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Atualizacoes de Tabela - Campos MDF-e                      ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ Manifesto Eletronico                                       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function TMS11R131()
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
TMS11R131Des()
TMS131SX1()

aRet[1] := TMS131SX2()
aRet[2] := TMS131SIX()
aRet[3] := TMS131SX3()

TMSAtuHlp()

Return ( aRet )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณTMS131SX2 ณ Autor ณKatia                  ณ Data ณ 01.04.13 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Retorna os dados para atualizacao do SX2                   ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function TMS131SX2()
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
	'DYN'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'DYN'+cEmpr																, ; //X2_ARQUIVO
	'Manifesto Eletronico Cancelado'										, ; //X2_NOME
	'Manifiesto Eletronico'													, ; //X2_NOMESPA
	'Eletronic Manifest Canceled'											, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	''																		, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	43																		} ) //X2_MODULO


Return ( aSX2 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ TMS131SX3บ Autor ณ Katia              บ Data ณ  01/04/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX3 - Campos        ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ Manifesto Eletronico                                       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function TMS131SX3()
Local aPropCpos := {}
Local aSX3      := {}
Local cOrdem    := ""
Local cOrdemOld := "" 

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
If SX3->( MsSeek( "DT6_FILIAL" ) )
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

//-- Tabela DYN

aAdd( aSX3, { ;
	'DYN'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DYN_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DTX_FILIAL')[1]													, ; //X3_TAMANHO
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
	'DYN'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DYN_FILMAN'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DTX_FILMAN')[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fil.Manifes.'															, ; //X3_TITULO
	'Suc.Manifes.'															, ; //X3_TITSPA
	'Manif.Branch'															, ; //X3_TITENG
	'Filial do Manifesto'													, ; //X3_DESCRIC
	'Sucursal del Manifiesto'												, ; //X3_DESCSPA
	'Manifest Branch'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	aPropCpos[2][2][1]														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	aPropCpos[2][2][2]														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'N'																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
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
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYN'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DYN_MANIFE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DTX_MANIFE')[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'No.Manifesto'                     										, ; //X3_TITULO
	'Nบ Manif.'  															, ; //X3_TITSPA
	'Manifest No.'		 													, ; //X3_TITENG
	'Numero do Manifesto'													, ; //X3_DESCRIC
	'Numero de Manifesto'													, ; //X3_DESCSPA
	'Manifest Number'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	aPropCpos[2][2][1]														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[2][2][2]														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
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
	'DYN'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'DYN_FILORI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DTX_FILORI')[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fil.Origem'															, ; //X3_TITULO
	'Suc.Origen'															, ; //X3_TITSPA
	'Orig.Branch'															, ; //X3_TITENG
	'Filial de Origem'														, ; //X3_DESCRIC
	'Sucursal de Origen'													, ; //X3_DESCSPA
	'Origin Branchument'	   												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	aPropCpos[2][2][1]														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[2][2][2]														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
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
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME


aAdd( aSX3, { ;
	'DYN'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'DYN_VIAGEM'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DTX_VIAGEM')[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Viagem'																, ; //X3_TITULO
	'Viaje'																	, ; //X3_TITSPA
	'Trip'																	, ; //X3_TITENG
	'Numero da Viagem'														, ; //X3_DESCRIC
	'Numero de Viaje'														, ; //X3_DESCSPA
	'Trip Number'			   												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	aPropCpos[2][2][1]														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[2][2][2]														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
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
	'DYN'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'DYN_DATMAN'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Data'																	, ; //X3_TITULO
	'Fecha'																	, ; //X3_TITSPA
	'Date'																	, ; //X3_TITENG
	'Data Manifesto'														, ; //X3_DESCRIC
	'Fecha del Manifiesto'													, ; //X3_DESCSPA
	'Manifest Date'			   												, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	aPropCpos[4][2][1]														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[4][2][2]														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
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
	'DYN'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'DYN_HORMAN'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Hora'																	, ; //X3_TITULO
	'Hora'																	, ; //X3_TITSPA
	'Time'																	, ; //X3_TITENG
	'Hora Manifesto'														, ; //X3_DESCRIC
	'Hora Manifiesto'														, ; //X3_DESCSPA
	'Manifest Time'			   												, ; //X3_DESCENG
	'@R 99:99'																, ; //X3_PICTURE
	''																		, ; //X3_VALID
	aPropCpos[4][2][1]														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[4][2][2]														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'N'																		, ; //X3_OBRIGAT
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
	'DYN'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'DYN_FILDCA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DTX_FILDCA')[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fil.Descarga'															, ; //X3_TITULO
	'Suc.Descarga'															, ; //X3_TITSPA
	'Unload Br.'															, ; //X3_TITENG
	'Filial de Descarga'													, ; //X3_DESCRIC
	'Sucursal de Descarga'													, ; //X3_DESCSPA
	'Unload Branch'			   												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	aPropCpos[4][2][1]														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[4][2][2]														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'N'																		, ; //X3_OBRIGAT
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
	'DYN'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'DYN_CDRDES'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DTX_CDRDES')[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod.Reg.Des.'															, ; //X3_TITULO
	'Cod.Reg.Des.'															, ; //X3_TITSPA
	'Des.Reg.Code'															, ; //X3_TITENG
	'Codigo Regiao Destino'													, ; //X3_DESCRIC
	'Codigo Region Destino'													, ; //X3_DESCSPA
	'Destin. Region Code'			   												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	aPropCpos[4][2][1]														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[4][2][2]														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'N'																		, ; //X3_OBRIGAT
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
	'DYN'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'DYN_CODVEI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DA3_COD')[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod.Veiculo'															, ; //X3_TITULO
	'Cod.Vehiculo'															, ; //X3_TITSPA
	'Vehicle cd'															, ; //X3_TITENG
	'Codigo do Veiculo'														, ; //X3_DESCRIC
	'Codigo del Vehiculo'													, ; //X3_DESCSPA
	'Vehicle Code'			   												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	aPropCpos[4][2][1]														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[4][2][2]														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'N'																		, ; //X3_OBRIGAT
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
	'DYN'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'DYN_CHVMDF'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	44																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Chave Acesso'															, ; //X3_TITULO
	'Clave Acceso'															, ; //X3_TITSPA
	'Key Acess'																, ; //X3_TITENG
	'Chave de Acesso SEFAZ'													, ; //X3_DESCRIC
	'Clave de Acceso SEFAZ'													, ; //X3_DESCSPA
	'Access Key SEFAZ'	 	  												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	aPropCpos[4][2][1]														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[4][2][2]														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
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
	'DYN'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'DYN_PRIMDF'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Prot.Env.MDF'															, ; //X3_TITULO
	'Prot.Env.MDF'															, ; //X3_TITSPA
	'MDFe Receipt'															, ; //X3_TITENG
	'Protocolo Envio a SEFAZ'												, ; //X3_DESCRIC
	'Protocolo Envio a SEFAZ'		  										, ; //X3_DESCSPA
	'SEFAZ Receipt'	   														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	aPropCpos[4][2][1]														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[4][2][2]														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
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
	'DYN'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'DYN_STIMDF'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1 																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Sit.Env.MDF' 															, ; //X3_TITULO
	'Sit.Env.MDF'															, ; //X3_TITSPA
	'MDF Send.Sit' 															, ; //X3_TITENG
	'Situacao do Envio a SEFAZ'												, ; //X3_DESCRIC
	'Situacion Envio SEFAZ'													, ; //X3_DESCSPA
	''                  	   												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("0123456")'													, ; //X3_VALID
	aPropCpos[4][2][1]														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[4][2][2]														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'0=Nao Se Aplica;1=Aguardando;2=Autorizado;3=Nao Autorizado;4=Em Contingencia;5=Falha Comunicacao;6=Nao Transmitido'   	,; //X3_CBOX
	'0=No Se Aplica;1=Aguardando;2=Autorizado;3=No Autorizado;4=En Contingencia;5=Falla Comunicacion;6=No Transmitido'		, ; //X3_CBOXSPA
	'0=Does Not Apply;1=Waiting;2=Authorized;3=Not Authorized;4=In Contingence;5=Communication Failure;6=Not Sent'			, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYN'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'DYN_RTIMDF'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	150																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Ret.Env.MDF'															, ; //X3_TITULO
	'Ret.Enc.MDF'															, ; //X3_TITSPA
	'' 																		, ; //X3_TITENG
	'Cd.Retorno Envio a SEFAZ'												, ; //X3_DESCRIC
	'Codigo retorno de SEFAZ'												, ; //X3_DESCSPA
	''                         												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	aPropCpos[4][2][1]														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[4][2][2]														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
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
	'DYN'																	, ; //X3_ARQUIVO
	'15'																	, ; //X3_ORDEM
	'DYN_IDIMDF'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'ID Rej.Env.'															, ; //X3_TITULO
	''                 														, ; //X3_TITSPA
	'' 				   														, ; //X3_TITENG
	'ID Rejeicao Envio a SEFAZ'												, ; //X3_DESCRIC
	''                         												, ; //X3_DESCSPA
	''                           											, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	aPropCpos[4][2][1]														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[4][2][2]														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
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
	'DYN'																	, ; //X3_ARQUIVO
	'16'																	, ; //X3_ORDEM
	'DYN_PRCMDF'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Prot.Can.MDF'															, ; //X3_TITULO
	'Prot.Can.MDF'															, ; //X3_TITSPA
	'MDFe Receipt'															, ; //X3_TITENG
	'Protocolo Canc. a SEFAZ'												, ; //X3_DESCRIC
	'Protocolo Canc. a SEFAZ'		  										, ; //X3_DESCSPA
	''                 														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	aPropCpos[4][2][1]														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[4][2][2]														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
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
	'DYN'																	, ; //X3_ARQUIVO
	'17'																	, ; //X3_ORDEM
	'DYN_STCMDF'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1 																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Sit.Can.MDF' 															, ; //X3_TITULO
	'Sit.Can.MDF'															, ; //X3_TITSPA
	'MDF Canc.Sit' 															, ; //X3_TITENG
	'Situacao do Canc. a SEFAZ'												, ; //X3_DESCRIC
	'Situacion Canc. SEFAZ'													, ; //X3_DESCSPA
	''                  	   												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("0123456")'													, ; //X3_VALID
	aPropCpos[4][2][1]														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[4][2][2]														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'0=Nao Se Aplica;1=Aguardando;2=Autorizado;3=Nao Autorizado;4=Em Contingencia;5=Falha Comunicacao;6=Nao Transmitido'   	,; //X3_CBOX
	'0=No Se Aplica;1=Aguardando;2=Autorizado;3=No Autorizado;4=En Contingencia;5=Falla Comunicacion;6=No Transmitido'		, ; //X3_CBOXSPA
	'0=Does Not Apply;1=Waiting;2=Authorized;3=Not Authorized;4=In Contingence;5=Communication Failure;6=Not Sent'			, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYN'																	, ; //X3_ARQUIVO
	'18'																	, ; //X3_ORDEM
	'DYN_RTCMDF'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	150																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Ret.Can.MDF'															, ; //X3_TITULO
	'Ret.Can.MDF'															, ; //X3_TITSPA
	'' 																		, ; //X3_TITENG
	'Cd.Retorno Canc. a SEFAZ'												, ; //X3_DESCRIC
	'Cd.Retorno Canc.de SEFAZ'												, ; //X3_DESCSPA
	''                         												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	aPropCpos[4][2][1]														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[4][2][2]														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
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
	'DYN'																	, ; //X3_ARQUIVO
	'19'																	, ; //X3_ORDEM
	'DYN_IDCMDF'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'ID Rej.Can.'															, ; //X3_TITULO
	''                 														, ; //X3_TITSPA
	'' 				   														, ; //X3_TITENG
	'ID Rejeicao Canc. a SEFAZ'												, ; //X3_DESCRIC
	''                         												, ; //X3_DESCSPA
	''                           											, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	aPropCpos[4][2][1]														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[4][2][2]														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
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
	'DYN'																	, ; //X3_ARQUIVO
	'20'																	, ; //X3_ORDEM
	'DYN_CTGMDF'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	44																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Chv.Conting.'															, ; //X3_TITULO
	''                 														, ; //X3_TITSPA
	'' 				   														, ; //X3_TITENG
	'Chave de Contingencia SEF'												, ; //X3_DESCRIC
	''                         												, ; //X3_DESCSPA
	''                           											, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	aPropCpos[4][2][1]														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[4][2][2]														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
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
	'DYN'																	, ; //X3_ARQUIVO
	'21'																	, ; //X3_ORDEM
	'DYN_CODEVE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod.Evento'															, ; //X3_TITULO
	'Cod.Evento'       														, ; //X3_TITSPA
	'Event Code'	   														, ; //X3_TITENG
	'Status do Evento'														, ; //X3_DESCRIC
	'Estatus del Evento'       												, ; //X3_DESCSPA
	'Event Status'                											, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	aPropCpos[4][2][1]														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[4][2][2]														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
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
	'DYN'																	, ; //X3_ARQUIVO
	'22'																	, ; //X3_ORDEM
	'DYN_CODOBS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Observacao'															, ; //X3_TITULO
	'Observacion'															, ; //X3_TITSPA
	'Note'																	, ; //X3_TITENG
	'Observacao'															, ; //X3_DESCRIC
	'Observacion'															, ; //X3_DESCSPA
	'Note'																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	aPropCpos[4][2][1]														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[4][2][2]														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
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

//-- Tabela DTX
//-- Pesquisa ultima ordem da tabela DTX    
SX3->(DbSetOrder(1))
SX3->(MsSeek("DTX"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DTX"
	cOrdemOld  := SX3->X3_ORDEM
EndIf                                          

//-- Incrementa 1 na ordem
SX3->(DbSetOrder(2))
If SX3->(MsSeek("DTX_TIPMAN"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem     := cOrdemOld		//Guarda a Ultima ordem
EndIf

aAdd( aSX3, { ;
	'DTX'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DTX_TIPMAN'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo Manif.'															, ; //X3_TITULO
	'Tipo Manif.'															, ; //X3_TITSPA
	'Manifest Tp.'															, ; //X3_TITENG
	'Tipo do Manifesto'														, ; //X3_DESCRIC
	'Tipo de Manifiesto'													, ; //X3_DESCSPA
	'Manifest Type'			   												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("12")'														, ; //X3_VALID
	aPropCpos[5][2][1]														, ; //X3_USADO
	'1'																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[5][2][2]														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Normal;2=Eletronico'													, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME                                                                                         

//-- Incrementa 1 na ordem
SX3->(DbSetOrder(2))
If SX3->(MsSeek("DTX_CHVMDF"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem     := cOrdemOld		//Guarda a Ultima ordem
EndIf

aAdd( aSX3, { ;
	'DTX'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DTX_CHVMDF'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	44																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Ch.Aces.Env.'															, ; //X3_TITULO
	'Ch.Aces.Env.'															, ; //X3_TITSPA
	'Key.Aces.Sen'															, ; //X3_TITENG
	'Chv.Acesso Envio SEFAZ'												, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''			   															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	aPropCpos[4][2][1]														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[4][2][2]														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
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
	
	
//-- Incrementa 1 na ordem
SX3->(DbSetOrder(2))
If SX3->(MsSeek("DTX_PRIMDF"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem     := cOrdemOld		//Guarda a Ultima ordem
EndIf

aAdd( aSX3, { ;
	'DTX'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DTX_PRIMDF'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Prot.Env.MDF'															, ; //X3_TITULO
	'Prot.Env.MDF'															, ; //X3_TITSPA
	'MDFe Receipt'															, ; //X3_TITENG
	'Protocolo Envio a SEFAZ'												, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''			   															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	aPropCpos[4][2][1]														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[4][2][2]														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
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
	
//-- Incrementa 1 na ordem
SX3->(DbSetOrder(2))
If SX3->(MsSeek("DTX_PRFMDF"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem     := cOrdemOld		//Guarda a Ultima ordem
EndIf

aAdd( aSX3, { ;
	'DTX'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DTX_PRFMDF'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Prot.Enc.MDF'															, ; //X3_TITULO
	'Prot.Enc.MDF'															, ; //X3_TITSPA
	'MDFe Finished'															, ; //X3_TITENG
	'Protocolo Encto a SEFAZ'												, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''			   															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	aPropCpos[4][2][1]														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[4][2][2]														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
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

//-- Incrementa 1 na ordem
SX3->(DbSetOrder(2))
If SX3->(MsSeek("DTX_STIMDF"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem     := cOrdemOld		//Guarda a Ultima ordem
EndIf

aAdd( aSX3, { ;
	'DTX'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DTX_STIMDF'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1 																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Sit.Env.MDF' 															, ; //X3_TITULO
	'Sit.Env.MDF'															, ; //X3_TITSPA
	'MDF Send.Sit' 															, ; //X3_TITENG
	'Situacao do Envio a SEFAZ'												, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''			   															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("0123456")'													, ; //X3_VALID
	aPropCpos[4][2][1]														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[4][2][2]														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'0=Nao Se Aplica;1=Aguardando;2=Autorizado;3=Nao Autorizado;4=Em Contingencia;5=Falha Comunicacao;6=Nao Transmitido', ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME
	
//-- Incrementa 1 na ordem
SX3->(DbSetOrder(2))
If SX3->(MsSeek("DTX_STFMDF"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem     := cOrdemOld		//Guarda a Ultima ordem
EndIf

aAdd( aSX3, { ;
	'DTX'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DTX_STFMDF'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1 																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Sit.Enc.MDF'															, ; //X3_TITULO
	'Sit.Enc.MDF'															, ; //X3_TITSPA
	'MDF Fin.Sit.' 															, ; //X3_TITENG
	'Situacao do Encto a SEFAZ'												, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''			   															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("0123456")'													, ; //X3_VALID
	aPropCpos[4][2][1]														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[4][2][2]														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'0=Nao Se Aplica;1=Aguardando;2=Autorizado;3=Nao Autorizado;4=Em Contingencia;5=Falha Comunicacao;6=Nao Transmitido', ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

//-- Incrementa 1 na ordem
SX3->(DbSetOrder(2))
If SX3->(MsSeek("DTX_RTIMDF"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem     := cOrdemOld		//Guarda a Ultima ordem
EndIf

aAdd( aSX3, { ;
	'DTX'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DTX_RTIMDF'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	150																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Ret.Env.MDF'															, ; //X3_TITULO
	'Ret.Enc.MDF'															, ; //X3_TITSPA
	'' 																		, ; //X3_TITENG
	'Cd.Retorno Envio a SEFAZ'												, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''			   															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	aPropCpos[4][2][1]														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[4][2][2]														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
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

//-- Incrementa 1 na ordem
SX3->(DbSetOrder(2))
If SX3->(MsSeek("DTX_RTFMDF"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem     := cOrdemOld		//Guarda a Ultima ordem
EndIf

aAdd( aSX3, { ;
	'DTX'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DTX_RTFMDF'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	150																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Ret.Enc.MDF'															, ; //X3_TITULO
	'Ret.Enc.MDF'															, ; //X3_TITSPA
	'' 																		, ; //X3_TITENG
	'Cd.Retorno Encto a SEFAZ'												, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''			   															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	aPropCpos[4][2][1]														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[4][2][2]														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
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

//-- Incrementa 1 na ordem
SX3->(DbSetOrder(2))
If SX3->(MsSeek("DTX_IDIMDF"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem     := cOrdemOld		//Guarda a Ultima ordem
EndIf

aAdd( aSX3, { ;
	'DTX'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DTX_IDIMDF'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3 																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'ID Rej.Env.'															, ; //X3_TITULO
	''                 														, ; //X3_TITSPA
	'' 				   														, ; //X3_TITENG
	'ID Rejeicao Envio a SEFAZ'												, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''			   															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	aPropCpos[4][2][1]														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[4][2][2]														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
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

//-- Incrementa 1 na ordem
SX3->(DbSetOrder(2))
If SX3->(MsSeek("DTX_IDFMDF"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem     := cOrdemOld		//Guarda a Ultima ordem
EndIf

aAdd( aSX3, { ;
	'DTX'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DTX_IDFMDF'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3 																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'ID Rej.Enc.'															, ; //X3_TITULO
	''                 														, ; //X3_TITSPA
	'' 				   														, ; //X3_TITENG
	'ID Rejeicao Encto a SEFAZ'												, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''			   															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	aPropCpos[4][2][1]														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[4][2][2]														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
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
                                                                                         
//-- Incrementa 1 na ordem
SX3->(DbSetOrder(2))
If SX3->(MsSeek("DTX_CTGMDF"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem     := cOrdemOld		//Guarda a Ultima ordem
EndIf

aAdd( aSX3, { ;
	'DTX'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DTX_CTGMDF'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	44 																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Chv.Conting.'															, ; //X3_TITULO
	''                 														, ; //X3_TITSPA
	'' 				   														, ; //X3_TITENG
	'Chave de Contingencia SEF'												, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''			   															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	aPropCpos[4][2][1]														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[4][2][2]														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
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


//-- Incrementa 1 na ordem
SX3->(DbSetOrder(2))
If SX3->(MsSeek("DTX_STATUS"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem     := cOrdemOld		//Guarda a Ultima ordem
EndIf

aAdd( aSX3, { ;
	'DTX'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DTX_STATUS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1 																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Status MDFe'															, ; //X3_TITULO
	''                 														, ; //X3_TITSPA
	'' 				   														, ; //X3_TITENG
	'Status Manif. Eletronico'												, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''			   															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	aPropCpos[4][2][1]														, ; //X3_USADO
	"'0'"																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[4][2][2]														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'0=Nao se Aplica;1=Em Aberto;2=Enviado;3=Encerrado"'					, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

//-- Incrementa 1 na ordem
SX3->(DbSetOrder(2))
If SX3->(MsSeek("DTX_CODEVE"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem     := cOrdemOld		//Guarda a Ultima ordem
EndIf

aAdd( aSX3, { ;
	'DTX'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DTX_CODEVE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod.Evento'															, ; //X3_TITULO
	'Cod.Evento'       														, ; //X3_TITSPA
	'Event Code'	   														, ; //X3_TITENG
	'Status do Evento'														, ; //X3_DESCRIC
	'Estatus del Evento'       												, ; //X3_DESCSPA
	'Event Status'                											, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	aPropCpos[4][2][1]														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[4][2][2]														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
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

//-- Incrementa 1 na ordem
SX3->(DbSetOrder(2))
If SX3->(MsSeek("DTX_FIMP"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem     := cOrdemOld		//Guarda a Ultima ordem
EndIf

aAdd( aSX3, { ;
	'DTX'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DTX_FIMP'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1 																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Flag Imp.'																, ; //X3_TITULO
	'Flag Imp.'		   														, ; //X3_TITSPA
	'Print Flag'															, ; //X3_TITENG
	'Flag de Impressao'														, ; //X3_DESCRIC
	'Flag Impresion'														, ; //X3_DESCSPA
	'Printing Flag'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	aPropCpos[4][2][1]														, ; //X3_USADO
	"'0'"																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[4][2][2]														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'0=Nao Impresso;1=Impresso'												, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

//-- Incrementa 1 na ordem
SX3->(DbSetOrder(2))
If SX3->(MsSeek("DTX_DATIMP"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem     := cOrdemOld		//Guarda a Ultima ordem
EndIf

aAdd( aSX3, { ;
	'DTX'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DTX_DATIMP'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Data Imp.'																, ; //X3_TITULO
	'Data Imp.'       														, ; //X3_TITSPA
	'Print Date'  	   														, ; //X3_TITENG
	'Data da Impressao'														, ; //X3_DESCRIC
	'Data del Impresso'       												, ; //X3_DESCSPA
	'Printing Date'                											, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	aPropCpos[4][2][1]														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[4][2][2]														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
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

//-- Incrementa 1 na ordem
SX3->(DbSetOrder(2))
If SX3->(MsSeek("DTX_HORIMP"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem     := cOrdemOld		//Guarda a Ultima ordem
EndIf

aAdd( aSX3, { ;
	'DTX'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DTX_HORIMP'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Hora Imp.'																, ; //X3_TITULO
	'Hora Imp.'       														, ; //X3_TITSPA
	'Print Time'	   	  													, ; //X3_TITENG
	'Hora da Impressao'														, ; //X3_DESCRIC
	'Hora del Impresso'       												, ; //X3_DESCSPA
	'Printing Time'                											, ; //X3_DESCENG
	'@R 99:99'																, ; //X3_PICTURE
	''																		, ; //X3_VALID
	aPropCpos[4][2][1]														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[4][2][2]														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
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

//-- Incrementa 1 na ordem
SX3->(DbSetOrder(2))
If SX3->(MsSeek("DTX_QTDCTE"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem     := cOrdemOld		//Guarda a Ultima ordem
EndIf

aAdd( aSX3, { ;
	'DTX'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DTX_QTDCTE'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Qtde CTe'																, ; //X3_TITULO
	'Ctd. CTe'	       														, ; //X3_TITSPA
	'Cte Amt'	   	   														, ; //X3_TITENG
	"Qtde. CTe's"															, ; //X3_DESCRIC
	"Ctd. CTe's"					    									, ; //X3_DESCSPA
	"Amt. CTe's"                   											, ; //X3_DESCENG
	'99999'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	aPropCpos[4][2][1]														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[4][2][2]														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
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

//-- Incrementa 1 na ordem
SX3->(DbSetOrder(2))
If SX3->(MsSeek("DTX_AMBIEN"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem     := cOrdemOld		//Guarda a Ultima ordem
EndIf

aAdd( aSX3, { ;
	'DTX'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DTX_AMBIEN'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Ambiente MDFe'															, ; //X3_TITULO
	'Entorno MDFe'															, ; //X3_TITSPA
	'MDFe Environm'   														, ; //X3_TITENG
	'Ambiente de Emissao MDFe'												, ; //X3_DESCRIC
	'Entorno del emision MDFe' 												, ; //X3_DESCSPA
	'MDFe issuance environment'    											, ; //X3_DESCENG
	'9'																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	aPropCpos[4][2][1]														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[4][2][2]														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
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

Return ( aSX3 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณTMS131SIX บ Autor ณ Katia              บ Data ณ  01/04/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SIX - Indices       ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ Manifesto Eletronico                                       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function TMS131SIX()
Local aSIX      := {}

aAdd( aSIX, { ;
	'DYN'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'DYN_FILIAL+DYN_FILMAN+DYN_MANIFE+DYN_STCMDF'							,; //CHAVE
	'Fil.Manifes.+No.Manifesto+Sit.Can.MDF'									, ; //DESCRICAO
	'Suc.Origen+Viaje+Suc.Manifes.+Nบ Manif.+Sit.Can.MDF'					, ; //DESCSPA
	'Orig.Branch+Trip+Manif.Branch+Manifest No.+MDF Canc.Sit'				, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ
	
aAdd( aSIX, { ;
	'DYN'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'DYN_FILIAL+DYN_FILMAN+DYN_CHVMDF'										,; //CHAVE
	'Fil.Manifes+Chave Acesso'												, ; //DESCRICAO
	'Suc.Manifes+Clave Acceso'												, ; //DESCSPA
	'Manif.Branch+Key Acess.'								 				, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'DTX'																	, ; //INDICE
	'6'																		, ; //ORDEM
	'DTX_FILIAL+DTX_TIPMAN+DTX_STATUS+DTX_FILMAN+DTX_MANIFE'				,; //CHAVE
	'Tipo.Manif+Status+Fil.Manifes+No.Manifesto'							, ; //DESCRICAO
	'Tipo.Manif+Estatus+Suc.Manifes+No.Manifiest'							, ; //DESCSPA
	'Manif.Type+Status+Manif.Branch+Manifest No.'	 		 				, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ
                                                     
//- Indice para atualiza็ใo do evento de encerramento
aAdd( aSIX, { ;
	'DTX'																	, ; //INDICE
	'7'																		, ; //ORDEM
	'DTX_FILIAL+DTX_FILMAN+DTX_CHVMDF'										,; //CHAVE
	'Fil.Manifes+Chave Acesso'												, ; //DESCRICAO
	'Suc.Manifes+Clave Acceso'												, ; //DESCSPA
	'Manif.Branch+Key Acess.'								 				, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ


Return ( aSIX )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณTMSAtuHlp ณ Autor ณ Katia              	ณ Data ณ01/04/2013ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Retorna os dados para atualizacao dos Helps                ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function TMSAtuHlp()  
								
PutHelp('PDYN_FILIAL',{'Filial do Sistema.'		},{'Sucursal del Sistema.'}, {'System Branch.'		},.F.)   
PutHelp('PDYN_FILMAN',{'Filial Origem do Manifesto.'},{''},{''},.F.)  
PutHelp('PDYN_MANIFE',{'Identifica o numero do Manifesto'},{''},{''},.F.)	 
PutHelp('PDYN_FILORI',{'Filial de Origem da viagem'},{''},{''},.F.)	 
PutHelp('PDYN_VIAGEM',{'Numero da viagem. Para esta viagem',' criamos o manifesto.'},{''},{''},.F.)       
PutHelp('PDYN_DATMAN',{'Data em que foi gerado o Manifesto'},{''},{''},.F.)       
PutHelp('PDYN_HORMAN',{'Hora em que foi gerado o Manifesto'},{''},{''},.F.)       
PutHelp('PDYN_FILDCA',{'Filial de Descarga da viagem'},{''},{''},.F.)       
PutHelp('PDYN_CDRDES',{'Codigo da Regiao de Destino',' da viagem'},{''},{''},.F.)      
PutHelp('PDYN_REGDES',{'Regiao de Destino da viagem'},{''},{''},.F.)       
PutHelp('PDYN_CODVEI',{'Codigo do Veiculo utilizado na viagem'},{''},{''},.F.)      
PutHelp('PDYN_CHVMDF',{'Chave de acesso gerado para o MDF-e'},{''},{''},.F.)        

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณTMS131SX1 ณ Autor ณKatia                  ณ Data ณ 04.04.13 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Atualiza a tabela de perguntas SX1                         ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function TMS131SX1()

Local aArea    := GetArea()
Local aAreaDic := SX1->( GetArea() )
Local aEstrut  := {}
Local aStruDic := SX1->( dbStruct() )
Local aDados   := {}
Local nI       := 0
Local nJ       := 0
Local nTam1    := Len( SX1->X1_GRUPO )
Local nTam2    := Len( SX1->X1_ORDEM )

aEstrut := { "X1_GRUPO"  , "X1_ORDEM"  , "X1_PERGUNT", "X1_PERSPA" , "X1_PERENG" , "X1_VARIAVL", "X1_TIPO"   , ;
             "X1_TAMANHO", "X1_DECIMAL", "X1_PRESEL" , "X1_GSC"    , "X1_VALID"  , "X1_VAR01"  , "X1_DEF01"  , ;
             "X1_DEFSPA1", "X1_DEFENG1", "X1_CNT01"  , "X1_VAR02"  , "X1_DEF02"  , "X1_DEFSPA2", "X1_DEFENG2", ;
             "X1_CNT02"  , "X1_VAR03"  , "X1_DEF03"  , "X1_DEFSPA3", "X1_DEFENG3", "X1_CNT03"  , "X1_VAR04"  , ;
             "X1_DEF04"  , "X1_DEFSPA4", "X1_DEFENG4", "X1_CNT04"  , "X1_VAR05"  , "X1_DEF05"  , "X1_DEFSPA5", ;
             "X1_DEFENG5", "X1_CNT05"  , "X1_F3"     , "X1_PYME"   , "X1_GRPSXG" , "X1_HELP"   , "X1_PICTURE", ;
             "X1_IDFIL"   }

//
// Perguntas TMSAE73
//
aAdd( aDados, {'TMSAE73','01','Manifesto De ?','ฟDe Manifiesto ?','Manifest From ?','MV_CH1','C',6,0,0,'G','','mv_par01','','','','','','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aDados, {'TMSAE73','02','Manifesto Ate ?','ฟA Manifiesto ?','Manifest To ?','MV_CH2','C',6,0,0,'G','','mv_par02','','','','ZZZZZZ','','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aDados, {'TMSAE73','03','Status do Manifesto ?','ฟEstatus del Manifiesto?','Manifest Status ?','MV_CH3','C',1,0,0,'C','','mv_par03','Nao Autorizado','No Autorizado','Not Authorized','','','Autorizado','Autorizado','Authorized','','','Ambos','Ambos','Both','','','','','','','','','','','','','S','','','',''} )
aAdd( aDados, {'TMSAE73','04','Data De ?','ฟDe Fecha ?','Date From ?','MV_CH4','D',8,0,0,'G','','mv_par04','','','','','','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aDados, {'TMSAE73','05','Data Ate ?','ฟA Fecha ?','Date To ?','MV_CH5','D',8,0,0,'G','','mv_par05','','','','','','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aDados, {'TMSAE73','06','Transmissใo ?','ฟTransmision ?','Transmission ?','MV_CH6','C',1,0,0,'C','','mv_par06','Envio MDF-e','Envio MDF-e','Envio MDF-e','','','Encerramento','Encerramento','Encerramento','','','Cancelamento','Cancelamento','Cancelamento','','','','','','','','','','','','','S','','','',''} )

//
// Atualizando dicionแrio
//

dbSelectArea( "SX1" )
SX1->( dbSetOrder( 1 ) )

For nI := 1 To Len( aDados )
	If SX1->( dbSeek( PadR( aDados[nI][1], nTam1 ) + PadR( aDados[nI][2], nTam2 ) ) )
		RecLock('SX1',.F.)
		dbDelete()
		MsUnLock()
	EndIf
Next nI

For nI := 1 To Len( aDados )
	If !SX1->( dbSeek( PadR( aDados[nI][1], nTam1 ) + PadR( aDados[nI][2], nTam2 ) ) )
		RecLock( "SX1", .T. )
		For nJ := 1 To Len( aDados[nI] )
			If aScan( aStruDic, { |aX| PadR( aX[1], 10 ) == PadR( aEstrut[nJ], 10 ) } ) > 0
				SX1->( FieldPut( FieldPos( aEstrut[nJ] ), aDados[nI][nJ] ) )
			EndIf
		Next nJ
		MsUnLock()
	EndIf
Next nI

RestArea( aAreaDic )
RestArea( aArea )

Return NIL
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณTMS1R131Des บ Autor ณKatia             บ Data ณ  04/01/2013 บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Retorna a Descricao do Update                              ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ Manifesto Eletronico                                       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function  TMS11R131Des()
Local aRet := {}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ ESTRUTURA DO ARRAY aRET:                                             ณ
//รฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
//ณ aRet[01] - (C) Nome da Function                                      ณ
//ณ aRet[02] - (C) Descritivo do Update                                  ณ
//ณ aRet[03] - (L) Situacao para determinar se o Update ja foi executado ณ
//ณ aRet[04] - (C) Projeto L๓gico                                        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aAdd( aRet, "TMS11R131")
aAdd( aRet, "Manifesto Eletr๔nico")
aAdd( aRet, (AliasIndic('DYN') ))
aAdd( aRet, "THHNRK/00000013185/2013" )
aAdd( aRet, "" )

Return ( aRet )

