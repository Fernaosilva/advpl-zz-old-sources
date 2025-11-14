#INCLUDE "PROTHEUS.CH"
#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS11R146º Autor ³ TOTVS Protheus     º Data ³  17/01/2014 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Atualizações referente Melhorias Integracao Pamcard        ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMS11R146  - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R146()  

Local aRet      := { {}, {}, {}, {}, {}, {}, {}, {}, {} }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ESTRUTURA DO ARRAY aRET:                                             ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ aRet[01] - Array com os dados SX2                                    ³
//³ aRet[02] - Array com os dados SIX                                    ³
//³ aRet[03] - Array com os dados SX3                                    ³
//³ aRet[04] - Array com os dados SX5                                    ³
//³ aRet[05] - Array com os dados SX7                                    ³
//³ aRet[06] - Array com os dados SXA                                    ³
//³ aRet[07] - Array com os dados SXB                                    ³
//³ aRet[09] - Array com os dados SX6                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TMS11R146Des()

aRet[1] := TMS146SX2()
aRet[2] := TMS146SIX()
aRet[3] := TMS146SX3()
aRet[4] := TMS146SX5()
aRet[5] := TMS146SX7()
aRet[7] := TMS146SXB()

TMSAtuHlp()

Return( aRet )

//--------------------------------------------------------------------
/*/{Protheus.doc} TMS146SX2
Função de processamento da gravação do SX2 - Arquivos

@author TOTVS Protheus
@since  17/01/2014
@obs    Gerado por EXPORDIC - V.4.19.8.1 EFS / Upd. V.4.17.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function TMS146SX2()
Local aSX2      := {}

dbSelectArea( "SX2" )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cPath := IIf( Right( AllTrim( cPath ), 1 ) <> "\", PadR( AllTrim( cPath ) + "\", Len( cPath ) ), cPath )
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

//
// Tabela DDQ
//
aAdd( aSX2, { ;
	'DDQ'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'DDQ'+cEmpr															, ; //X2_ARQUIVO
	'Cartao Operadora de Frota'									, ; //X2_NOME
	'Tarjeta operadora flota'										, ; //X2_NOMESPA
	'Fleet Operator Card'											, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																	, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																	, ; //X2_PYME
	'DDQ_FILIAL+DDQ_IDCART'											, ; //X2_UNICO
	'E'																	, ; //X2_MODOEMP
	'C'																	, ; //X2_MODOUN
	43																		, ; //X2_MODULO
	'TMSA017'															, ; //X2_SYSOBJ
	''																		} ) //X2_USROBJ 
	
Return aClone( aSX2 )


//--------------------------------------------------------------------
/*/{Protheus.doc} TMS146SIX
Função de processamento da gravação do SIX - Indices

@author TOTVS Protheus
@since  17/01/2014
@obs    Gerado por EXPORDIC - V.4.19.8.1 EFS / Upd. V.4.17.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function TMS146SIX()
Local aSIX      := {}

//
// Tabela DDQ
//
aAdd( aSIX, { ;
	'DDQ'																	, ; //INDICE
	'1'																	, ; //ORDEM
	'DDQ_FILIAL+DDQ_IDCART+DDQ_CODFOR+DDQ_LOJFOR'			, ; //CHAVE
	'Num.Cartao + Cod.Fornec. + Loja Fornec.'					, ; //DESCRICAO
	'No.Tarjeta + Cod.Provee. + Tienda Prov'					, ; //DESCSPA
	'Card Numb. + Supplier Cod + Supp Store'					, ; //DESCENG
	'S'																	, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																	} ) //SHOWPESQ

aAdd( aSIX, { ;
	'DDQ'																	, ; //INDICE
	'2'																	, ; //ORDEM
	'DDQ_FILIAL+DDQ_CODFOR+DDQ_LOJFOR'							, ; //CHAVE
	'Cod.Fornec. + Loja Fornec.'									, ; //DESCRICAO
	'Cod.Provee. + Tienda Prov'									, ; //DESCSPA
	'Supplier Cod + Supp Store'									, ; //DESCENG
	'S'																	, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																	} ) //SHOWPESQ


Return aClone(aSIX)


//--------------------------------------------------------------------
/*/{Protheus.doc} TMS146SX3
Função de processamento da gravação do SX3 - Campos

@author TOTVS Protheus
@since  17/01/2014
@obs    Gerado por EXPORDIC - V.4.19.8.1 EFS / Upd. V.4.17.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function TMS146SX3()
Local aSX3      := {}
Local cOrdem	 := ""
Local cOrdemOdl := ""

DbSelectArea("SX3")
SX3->(DbSetOrder(2))
If SX3->( !MsSeek( "DDQ_FILIAL" ) )	
	//
	// Campos Tabela DDQ
	//
	aAdd( aSX3, { ;
		'DDQ'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'DDQ_FILIAL'														, ; //X3_CAMPO
		'C'																	, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Filial'																, ; //X3_TITULO
		'Sucursal'															, ; //X3_TITSPA
		'Branch'																, ; //X3_TITENG
		'Filial do Sistema'												, ; //X3_DESCRIC
		'Sucursal del Sistema'											, ; //X3_DESCSPA
		'System Branch'													, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)	, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(148) + Chr(128)												, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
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
		'S'																	, ; //X3_PYME
		''																		} ) //X3_AGRUP
EndIf	                              

If SX3->( !MsSeek( "DDQ_CODFOR" ) )	
	aAdd( aSX3, { ;
		'DDQ'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'DDQ_CODFOR'														, ; //X3_CAMPO
		'C'																	, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cod.Fornec.'														, ; //X3_TITULO
		'Cod.Provee.'														, ; //X3_TITSPA
		'Supplier Cod'														, ; //X3_TITENG
		'Codigo do Fornecedor'											, ; //X3_DESCRIC
		'Codigo de proveedor'											, ; //X3_DESCSPA
		'Supplier Code'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Tmsa017Vld()'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)	, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'FOR'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(151) + Chr(128)												, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																	, ; //X3_BROWSE
		'A'																	, ; //X3_VISUAL
		'R'																	, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		'001'																	, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'N'																		, ; //X3_PYME
		''																		} ) //X3_AGRUP
EndIf

If SX3->( !MsSeek( "DDQ_LOJFOR" ) )	
	aAdd( aSX3, { ;
		'DDQ'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'DDQ_LOJFOR'														, ; //X3_CAMPO
		'C'																	, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Loja Fornec.'														, ; //X3_TITULO
		'Tienda Prov'														, ; //X3_TITSPA
		'Supp Store'														, ; //X3_TITENG
		'Loja do Fornec. Cartao'										, ; //X3_DESCRIC
		'Tienda proveed. tarjeta'										, ; //X3_DESCSPA
		'Supplier Store Card'											, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Tmsa017Vld()'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)	, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(151) + Chr(128)												, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																	, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																	, ; //X3_BROWSE
		'A'																	, ; //X3_VISUAL
		'R'																	, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		'002'																	, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'N'																	, ; //X3_PYME
		''																		} ) //X3_AGRUP
EndIf

If SX3->( !MsSeek( "DDQ_IDCART" ) )	
	aAdd( aSX3, { ;
		'DDQ'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'DDQ_IDCART'														, ; //X3_CAMPO
		'C'																	, ; //X3_TIPO
		20																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Num.Cartao'														, ; //X3_TITULO
		'No.Tarjeta'														, ; //X3_TITSPA
		'Card Numb.'														, ; //X3_TITENG
		'Numero Cartao Op.Frota'										, ; //X3_DESCRIC
		'Numero tarj. op. flota'										, ; //X3_DESCSPA
		'Fleet Op Card Number'											, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		"OS040VldId('02')"												, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)	, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(151) + Chr(192)												, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																	, ; //X3_BROWSE
		'A'																	, ; //X3_VISUAL
		'R'																	, ; //X3_CONTEXT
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
		'N'																	, ; //X3_PYME
		''																		} ) //X3_AGRUP
EndIf

If SX3->( !MsSeek( "DDQ_STATUS" ) )		
	aAdd( aSX3, { ;
		'DDQ'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'DDQ_STATUS'														, ; //X3_CAMPO
		'C'																	, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Status Cart.'														, ; //X3_TITULO
		'Estatus tarj'														, ; //X3_TITSPA
		'Card Status'														, ; //X3_TITENG
		'Status do Cartão'												, ; //X3_DESCRIC
		'Estatus tarjeta'													, ; //X3_DESCSPA
		'Card Status'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)	, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(150) + Chr(192)												, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																	, ; //X3_BROWSE
		'V'																	, ; //X3_VISUAL
		'R'																	, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		'1=Liberado;2=Bloqueado;3=Cancelado'						, ; //X3_CBOX
		'1=Autorizado;2=Bloqueado;3=Anulado'						, ; //X3_CBOXSPA
		'1=Relaesed;2=Blocked;3=Canceled'							, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'N'																	, ; //X3_PYME
		''																		} ) //X3_AGRUP
EndIf

If SX3->( !MsSeek( "DDQ_NOME" ) )	
	aAdd( aSX3, { ;
		'DDQ'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'DDQ_NOME'															, ; //X3_CAMPO
		'C'																	, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Nome'																, ; //X3_TITULO
		'Nombre'																, ; //X3_TITSPA
		'Name'																, ; //X3_TITENG
		'Nome do Fornecedor'												, ; //X3_DESCRIC
		'Nombre de proveedor'											, ; //X3_DESCSPA
		'Supplier Name'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)	, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(150) + Chr(192)												, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																	, ; //X3_BROWSE
		'A'																	, ; //X3_VISUAL
		'R'																	, ; //X3_CONTEXT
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
		'S'																	, ; //X3_PYME
		''																		} ) //X3_AGRUP
EndIf

If SX3->( !MsSeek( "DDQ_CGC" ) )	
	aAdd( aSX3, { ;
		'DDQ'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'DDQ_CGC'															, ; //X3_CAMPO
		'C'																	, ; //X3_TIPO
		14																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'CNPJ/CPF'															, ; //X3_TITULO
		'RCPJ/RPF'															, ; //X3_TITSPA
		'CNPJ/CPF'															, ; //X3_TITENG
		'CNPJ/CPF do responsavel'										, ; //X3_DESCRIC
		'RCPJ/RPF de responsable'										, ; //X3_DESCSPA
		'CNPJ/CPF Responsible'											, ; //X3_DESCENG
		'@R 99.999.999/9999-99'											, ; //X3_PICTURE
		'Vazio() .Or. TmsA017CGC()'									, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)	, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(150) + Chr(128)												, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																	, ; //X3_BROWSE
		'A'																	, ; //X3_VISUAL
		'R'																	, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		'PICPES(M->DDQ_TIPO)'											, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'N'																		, ; //X3_PYME
		''																		} ) //X3_AGRUP
EndIf

If SX3->( !MsSeek( "DDQ_RG" ) )	
	aAdd( aSX3, { ;
		'DDQ'																	, ; //X3_ARQUIVO
		'08'																	, ; //X3_ORDEM
		'DDQ_RG'																, ; //X3_CAMPO
		'C'																	, ; //X3_TIPO
		15																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'R.G.'																, ; //X3_TITULO
		'D.I.'																, ; //X3_TITSPA
		'R.G.'																, ; //X3_TITENG
		'R.G. - Registro Geral'											, ; //X3_DESCRIC
		'D.I. - Registro general'										, ; //X3_DESCSPA
		'R.G - General Register'										, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)	, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(150) + Chr(192)												, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																	, ; //X3_BROWSE
		'A'																	, ; //X3_VISUAL
		'R'																	, ; //X3_CONTEXT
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
		'N'																	, ; //X3_PYME
		''																		} ) //X3_AGRUP
EndIf

If SX3->( !MsSeek( "DDQ_RGORG" ) )	
	aAdd( aSX3, { ;
		'DDQ'																	, ; //X3_ARQUIVO
		'09'																	, ; //X3_ORDEM
		'DDQ_RGORG'															, ; //X3_CAMPO
		'C'																	, ; //X3_TIPO
		3																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Org.Emissor'														, ; //X3_TITULO
		'Org.Emisor'														, ; //X3_TITSPA
		'Issuer Organ'														, ; //X3_TITENG
		'Orgao Emissor do R.G.'											, ; //X3_DESCRIC
		'Organo emisor de D.I.'											, ; //X3_DESCSPA
		'R.G. Issuer'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Vazio() .Or. ExistCpo("SX5","O2"+M->DDQ_RGORG)'		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)	, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'O2'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(192)												, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																	, ; //X3_BROWSE
		'A'																	, ; //X3_VISUAL
		'R'																	, ; //X3_CONTEXT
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
		'N'																	, ; //X3_PYME
		''																		} ) //X3_AGRUP
EndIf                                                      

If SX3->( !MsSeek( "DDQ_RGEST" ) )	
	aAdd( aSX3, { ;
		'DDQ'																	, ; //X3_ARQUIVO
		'10'																	, ; //X3_ORDEM
		'DDQ_RGEST'															, ; //X3_CAMPO
		'C'																	, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Estado Emis.'														, ; //X3_TITULO
		'Estado Emis.'														, ; //X3_TITSPA
		'Issue State'														, ; //X3_TITENG
		'Estado Emissao do RG'											, ; //X3_DESCRIC
		'Estado emsor de DI'												, ; //X3_DESCSPA
		'R.G. Issue State'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Vazio().Or.ExistCpo("SX5","12"+M->DDQ_RGEST)'			, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)	, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'12'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(150) + Chr(192)												, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																	, ; //X3_BROWSE
		'A'																	, ; //X3_VISUAL
		'R'																	, ; //X3_CONTEXT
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
		'N'																	, ; //X3_PYME
		''																		} ) //X3_AGRUP
EndIf

If SX3->( !MsSeek( "DDQ_RGDT" ) )
	aAdd( aSX3, { ;
		'DDQ'																	, ; //X3_ARQUIVO
		'11'																	, ; //X3_ORDEM
		'DDQ_RGDT'															, ; //X3_CAMPO
		'D'																	, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Data Emi.R.G'														, ; //X3_TITULO
		'Fc.Em.D.I.'														, ; //X3_TITSPA
		'R.G. Iss Dat'														, ; //X3_TITENG
		'Data Emissao R.G.'												, ; //X3_DESCRIC
		'Fch.Emision D.I.'												, ; //X3_DESCSPA
		'R.G. Issue Date'													, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		'M->DDQ_RGDT <= ddatabase'										, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)	, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(150) + Chr(192)												, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																	, ; //X3_BROWSE
		'A'																	, ; //X3_VISUAL
		'R'																	, ; //X3_CONTEXT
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
		'S'																	, ; //X3_PYME
		''																		} ) //X3_AGRUP
EndIf

If SX3->( !MsSeek( "DDQ_SEXO" ) )	
	aAdd( aSX3, { ;
		'DDQ'																	, ; //X3_ARQUIVO
		'12'																	, ; //X3_ORDEM
		'DDQ_SEXO'															, ; //X3_CAMPO
		'C'																	, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Sexo'																, ; //X3_TITULO
		'Sexo'																, ; //X3_TITSPA
		'Gender'																, ; //X3_TITENG
		'Sexo do Responsável'											, ; //X3_DESCRIC
		'Sexo del responsable'											, ; //X3_DESCSPA
		'Responsible Gender'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		"Vazio() .Or. Pertence('12')"									, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)	, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(192)												, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																	, ; //X3_BROWSE
		'A'																	, ; //X3_VISUAL
		'R'																	, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		'1=Masculino;2=Feminino'										, ; //X3_CBOX
		'1=Masculino;2=Femenino'										, ; //X3_CBOXSPA
		'1=Male;2=Female'													, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		'M->DDQ_TIPO == "F"'												, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'N'																	, ; //X3_PYME
		''																		} ) //X3_AGRUP
EndIf

If SX3->( !MsSeek( "DDQ_END" ) )	
	aAdd( aSX3, { ;
		'DDQ'																	, ; //X3_ARQUIVO
		'13'																	, ; //X3_ORDEM
		'DDQ_END'															, ; //X3_CAMPO
		'C'																	, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Endereco'															, ; //X3_TITULO
		'Direccion'															, ; //X3_TITSPA
		'Address'															, ; //X3_TITENG
		'Endereco Responsavel'											, ; //X3_DESCRIC
		'Direccion responsable'											, ; //X3_DESCSPA
		'Responsible Address'											, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)	, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(150) + Chr(192)												, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																	, ; //X3_BROWSE
		'A'																	, ; //X3_VISUAL
		'R'																	, ; //X3_CONTEXT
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
		'N'																	, ; //X3_PYME
		''																		} ) //X3_AGRUP
EndIf

If SX3->( !MsSeek( "DDQ_BAIRRO" ) )		
	aAdd( aSX3, { ;
		'DDQ'																	, ; //X3_ARQUIVO
		'14'																	, ; //X3_ORDEM
		'DDQ_BAIRRO'														, ; //X3_CAMPO
		'C'																	, ; //X3_TIPO
		20																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Bairro'																, ; //X3_TITULO
		'Barrio'																, ; //X3_TITSPA
		'District'															, ; //X3_TITENG
		'Bairro do Responsavel'											, ; //X3_DESCRIC
		'Barrio del responsable'										, ; //X3_DESCSPA
		'District Responsible'											, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)	, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(150) + Chr(192)												, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																	, ; //X3_BROWSE
		'A'																	, ; //X3_VISUAL
		'R'																	, ; //X3_CONTEXT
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
		'N'																	, ; //X3_PYME
		''																		} ) //X3_AGRUP
EndIf

If SX3->( !MsSeek( "DDQ_EST" ) )	
	aAdd( aSX3, { ;
		'DDQ'																	, ; //X3_ARQUIVO
		'15'																	, ; //X3_ORDEM
		'DDQ_EST'															, ; //X3_CAMPO
		'C'																	, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Estado'																, ; //X3_TITULO
		'E/P/R'																, ; //X3_TITSPA
		'State'																, ; //X3_TITENG
		'Estado do Responsável'											, ; //X3_DESCRIC
		'Estado do Responsável'											, ; //X3_DESCSPA
		'Responsible State'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistCpo("SX5","12"+M->DDQ_EST)'							, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)	, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'12'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(150) + Chr(192)												, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'S'																	, ; //X3_BROWSE
		'A'																	, ; //X3_VISUAL
		'R'																	, ; //X3_CONTEXT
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
		'N'																	, ; //X3_PYME
		''																		} ) //X3_AGRUP
EndIf

If SX3->( !MsSeek( "DDQ_CODMUN" ) )	
	aAdd( aSX3, { ;
		'DDQ'																	, ; //X3_ARQUIVO
		'16'																	, ; //X3_ORDEM
		'DDQ_CODMUN'														, ; //X3_CAMPO
		'C'																	, ; //X3_TIPO
		5																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cod.Municip.'														, ; //X3_TITULO
		'Cod.Municip.'														, ; //X3_TITSPA
		'City Code'															, ; //X3_TITENG
		'Codigo do Municipio'											, ; //X3_DESCRIC
		'Codigo del Municipio'											, ; //X3_DESCSPA
		'City Code'															, ; //X3_DESCENG
		'@99999'																, ; //X3_PICTURE
		'Vazio() .Or. ExistCpo("CC2",M->DDQ_EST+M->DDQ_CODMUN)', ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)	, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'CC2DDQ'																, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(150) + Chr(192)												, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																	, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																	, ; //X3_BROWSE
		'A'																	, ; //X3_VISUAL
		'R'																	, ; //X3_CONTEXT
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
		'N'																	, ; //X3_PYME
		''																		} ) //X3_AGRUP
EndIf

If SX3->( !MsSeek( "DDQ_MUN" ) )	
	aAdd( aSX3, { ;
		'DDQ'																	, ; //X3_ARQUIVO
		'17'																	, ; //X3_ORDEM
		'DDQ_MUN'															, ; //X3_CAMPO
		'C'																	, ; //X3_TIPO
		60																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Municipio'															, ; //X3_TITULO
		'Municipio'															, ; //X3_TITSPA
		'City'																, ; //X3_TITENG
		'Municipio do Responsavel'										, ; //X3_DESCRIC
		'Municipio do Responsavel'										, ; //X3_DESCSPA
		'Responsible City'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Texto()'															, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)	, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(150) + Chr(192)												, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																	, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																	, ; //X3_BROWSE
		'A'																	, ; //X3_VISUAL
		'R'																	, ; //X3_CONTEXT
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
		'N'																	, ; //X3_PYME
		''																		} ) //X3_AGRUP
EndIf

If SX3->( !MsSeek( "DDQ_PAIS" ) )	
	aAdd( aSX3, { ;
		'DDQ'																	, ; //X3_ARQUIVO
		'18'																	, ; //X3_ORDEM
		'DDQ_PAIS'															, ; //X3_CAMPO
		'C'																	, ; //X3_TIPO
		3																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'País'																, ; //X3_TITULO
		'Pais'																, ; //X3_TITSPA
		'Country'															, ; //X3_TITENG
		'País do Responsável'											, ; //X3_DESCRIC
		'Pais del responsable'											, ; //X3_DESCSPA
		'Country of Responsible'										, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Vazio() .or. ExistCpo("SYA",M->DDQ_PAIS)'				, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)	, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'SYA'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(150) + Chr(192)												, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																	, ; //X3_BROWSE
		'A'																	, ; //X3_VISUAL
		'R'																	, ; //X3_CONTEXT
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
		'N'																	, ; //X3_PYME
		''																		} ) //X3_AGRUP
EndIf

If SX3->( !MsSeek( "DDQ_PAISDS" ) )	
	aAdd( aSX3, { ;
		'DDQ'																	, ; //X3_ARQUIVO
		'19'																	, ; //X3_ORDEM
		'DDQ_PAISDS'															, ; //X3_CAMPO
		'C'																	, ; //X3_TIPO
		25																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Descr. País '														, ; //X3_TITULO
		'Descr. País'											, ; //X3_TITSPA
		'Descr. Country'													, ; //X3_TITENG
		'Descricao Pais'													, ; //X3_DESCRIC
		'Descripción del País'											, ; //X3_DESCSPA
		'Description of the Country'									, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Vazio() .or. ExistCpo("SYA",M->DDQ_PAIS)'				, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)	, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'SYA'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(150) + Chr(192)												, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																	, ; //X3_BROWSE
		'A'																	, ; //X3_VISUAL
		'R'																	, ; //X3_CONTEXT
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
		'N'																	, ; //X3_PYME
		''																		} ) //X3_AGRUP
EndIf




If SX3->( !MsSeek( "DDQ_CEP" ) )	
	aAdd( aSX3, { ;
		'DDQ'																	, ; //X3_ARQUIVO
		'20'																	, ; //X3_ORDEM
		'DDQ_CEP'															, ; //X3_CAMPO
		'C'																	, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'CEP'																	, ; //X3_TITULO
		'CP'																	, ; //X3_TITSPA
		'ZIP'																	, ; //X3_TITENG
		'CEP do Responsável'												, ; //X3_DESCRIC
		'CP del responsable'												, ; //X3_DESCSPA
		'ZIP of Responsible'												, ; //X3_DESCENG
		'@R 99999-999'														, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)	, ; //X3_USADO
		'A020Cep()'															, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(150) + Chr(192)												, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																	, ; //X3_BROWSE
		'A'																	, ; //X3_VISUAL
		'R'																	, ; //X3_CONTEXT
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
		'N'																	, ; //X3_PYME
		''																		} ) //X3_AGRUP
EndIf

If SX3->( !MsSeek( "DDQ_DDD" ) )		
	aAdd( aSX3, { ;
		'DDQ'																	, ; //X3_ARQUIVO
		'21'																	, ; //X3_ORDEM
		'DDQ_DDD'															, ; //X3_CAMPO
		'C'																	, ; //X3_TIPO
		3																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'DDD'																	, ; //X3_TITULO
		'DDD'																	, ; //X3_TITSPA
		'Area Code'															, ; //X3_TITENG
		'Código DDD'														, ; //X3_DESCRIC
		'Codigo DDD'														, ; //X3_DESCSPA
		'Area Code'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)	, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(150) + Chr(192)												, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																	, ; //X3_BROWSE
		'A'																	, ; //X3_VISUAL
		'R'																	, ; //X3_CONTEXT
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
		'N'																	, ; //X3_PYME
		''																		} ) //X3_AGRUP
EndIf

If SX3->( !MsSeek( "DDQ_TEL" ) )
	aAdd( aSX3, { ;
		'DDQ'																	, ; //X3_ARQUIVO
		'22'																	, ; //X3_ORDEM
		'DDQ_TEL'															, ; //X3_CAMPO
		'C'																	, ; //X3_TIPO
		50																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Telefone'															, ; //X3_TITULO
		'Telefono'															, ; //X3_TITSPA
		'Phone'																, ; //X3_TITENG
		'NUmero Telefone'													, ; //X3_DESCRIC
		'Numero telefono'													, ; //X3_DESCSPA
		'Phone Number'														, ; //X3_DESCENG
		'@R 99999-9999'													, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)	, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(150) + Chr(192)												, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																	, ; //X3_BROWSE
		'A'																	, ; //X3_VISUAL
		'R'																	, ; //X3_CONTEXT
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
		'N'																	, ; //X3_PYME
		''																		} ) //X3_AGRUP
EndIf

If SX3->( !MsSeek( "DDQ_TPPROP" ) )	
	aAdd( aSX3, { ;
		'DDQ'																	, ; //X3_ARQUIVO
		'23'																	, ; //X3_ORDEM
		'DDQ_TPPROP'														, ; //X3_CAMPO
		'C'																	, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tp.Propried.'														, ; //X3_TITULO
		'Tp.Propied.'														, ; //X3_TITSPA
		'Tp Property'														, ; //X3_TITENG
		'Tipo da Propriedade'											, ; //X3_DESCRIC
		'Tipo de propiedad'												, ; //X3_DESCSPA
		'Type Property'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Vazio() .Or. ExistCpo("SX5","O3"+M->DDQ_TPPROP)'		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)	, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(150) + Chr(192)												, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																	, ; //X3_BROWSE
		'A'																	, ; //X3_VISUAL
		'R'																	, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		'01=Proprio;02=Proprio Financiado;03=Alugado;04=Familiar;05=Cedido'	, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		'1=Own;2=Own Financed;3=Rented;4=Family;5=Ceeded'		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		'M->DDQ_TIPO == "F"'												, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'N'																	, ; //X3_PYME
		''																		} ) //X3_AGRUP
EndIf

If SX3->( !MsSeek( "DDQ_RESDES" ) )	
	aAdd( aSX3, { ;
		'DDQ'																	, ; //X3_ARQUIVO
		'24'																	, ; //X3_ORDEM
		'DDQ_RESDES'														, ; //X3_CAMPO
		'C'																	, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Reside Desde'														, ; //X3_TITULO
		'Reside desde'														, ; //X3_TITSPA
		'Reside Since'														, ; //X3_TITENG
		'Reside Desde...'													, ; //X3_DESCRIC
		'Reside desde hace...'											, ; //X3_DESCSPA
		'Reside since...'													, ; //X3_DESCENG
		'@R 99/9999'														, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)	, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(192)												, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																	, ; //X3_BROWSE
		'A'																	, ; //X3_VISUAL
		'R'																	, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		'M->DDQ_TIPO == "F"'												, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'N'																	, ; //X3_PYME
		''																		} ) //X3_AGRUP
EndIf

If SX3->( !MsSeek( "DDQ_DTNASC" ) )	
	aAdd( aSX3, { ;
		'DDQ'																	, ; //X3_ARQUIVO
		'25'																	, ; //X3_ORDEM
		'DDQ_DTNASC'														, ; //X3_CAMPO
		'D'																	, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Dt.Nascto.'														, ; //X3_TITULO
		'Fch.Nacim.'														, ; //X3_TITSPA
		'Date Birth'														, ; //X3_TITENG
		'Data de Nascimento'												, ; //X3_DESCRIC
		'Fecha de nacimiento'											, ; //X3_DESCSPA
		'Date of Birth'													, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		'M->DDQ_DTNASC <= ddatabase'									, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)	, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(150) + Chr(192)												, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																	, ; //X3_BROWSE
		'A'																	, ; //X3_VISUAL
		'R'																	, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		'M->DDQ_TIPO == "F"'												, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'N'																	, ; //X3_PYME
		''																		} ) //X3_AGRUP
EndIf

If SX3->( !MsSeek( "DDQ_ESTNAT" ) )	
	aAdd( aSX3, { ;
		'DDQ'																	, ; //X3_ARQUIVO
		'26'																	, ; //X3_ORDEM
		'DDQ_ESTNAT'														, ; //X3_CAMPO
		'C'																	, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Estado Nat.'														, ; //X3_TITULO
		'E/P/R Nat.'														, ; //X3_TITSPA
		'State Birth'														, ; //X3_TITENG
		'Estado Naturalidade'											, ; //X3_DESCRIC
		'Est/Prov/Reg naturalidad'										, ; //X3_DESCSPA
		'State of Birth'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Vazio() .Or. ExistCpo("SX5","12"+M->DDQ_ESTNAT)'		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)	, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'12'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(150) + Chr(192)												, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																	, ; //X3_BROWSE
		'A'																	, ; //X3_VISUAL
		'R'																	, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		'M->DDQ_TIPO == "F"'												, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'N'																	, ; //X3_PYME
		''																		} ) //X3_AGRUP
EndIf

If SX3->( !MsSeek( "DDQ_CMUNAT" ) )		
	aAdd( aSX3, { ;
		'DDQ'																	, ; //X3_ARQUIVO
		'27'																	, ; //X3_ORDEM
		'DDQ_CMUNAT'														, ; //X3_CAMPO
		'C'																	, ; //X3_TIPO
		5																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cd.Mun.Nat.'														, ; //X3_TITULO
		'Cd.Mun.Nat.'														, ; //X3_TITSPA
		'Cd.Mun.Nat.'														, ; //X3_TITENG
		'Cd.Municipio Naturalidade'									, ; //X3_DESCRIC
		'Cd.Municipio Naturalidad'										, ; //X3_DESCSPA
		'City Code Naturality'											, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Vazio() .Or. ExistCpo("CC2",M->DDQ_ESTNAT+M->DDQ_CMUNAT)', ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(144)	, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'CC2NAT'																, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(150) + Chr(192)												, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																	, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																	, ; //X3_BROWSE
		'A'																	, ; //X3_VISUAL
		'R'																	, ; //X3_CONTEXT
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
		'N'																	, ; //X3_PYME
		''																		} ) //X3_AGRUP
EndIf

If SX3->( !MsSeek( "DDQ_NOMMAT" ) )		
	aAdd( aSX3, { ;
		'DDQ'																	, ; //X3_ARQUIVO
		'28'																	, ; //X3_ORDEM
		'DDQ_NOMMAT'														, ; //X3_CAMPO
		'C'																	, ; //X3_TIPO
		60																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Mun. Natur.'														, ; //X3_TITULO
		'Mun. Natur.'														, ; //X3_TITSPA
		'City Natural'														, ; //X3_TITENG
		'Nome Municipio Naturalid.'									, ; //X3_DESCRIC
		'Nombre municipio natural.'									, ; //X3_DESCSPA
		'City Naturality'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Texto()'															, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)	, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(150) + Chr(192)												, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																	, ; //X3_BROWSE
		'A'																	, ; //X3_VISUAL
		'R'																	, ; //X3_CONTEXT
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
		'N'																	, ; //X3_PYME
		''																		} ) //X3_AGRUP
EndIf

If SX3->( !MsSeek( "DDQ_TIPO" ) )		
	aAdd( aSX3, { ;
		'DDQ'																	, ; //X3_ARQUIVO
		'29'																	, ; //X3_ORDEM
		'DDQ_TIPO'															, ; //X3_CAMPO
		'C'																	, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo Resp.'														, ; //X3_TITULO
		'Tipo Resp.'														, ; //X3_TITSPA
		'Tipo Resp.'														, ; //X3_TITENG
		'Tipo Responsavel Cartao'										, ; //X3_DESCRIC
		'Tipo Responsavel Cartao'										, ; //X3_DESCSPA
		'Tipo Responsavel Cartao'										, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		"Pertence('FJX')"													, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)	, ; //X3_USADO
		'"F"'																	, ; //X3_RELACAO
		''																		, ; //X3_F3
		0																		, ; //X3_NIVEL
		Chr(254) + Chr(192)												, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																	, ; //X3_BROWSE
		'A'																	, ; //X3_VISUAL
		'R'																	, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		"Pertence('FJX')"													, ; //X3_VLDUSER
		'F=Fisico;J=Juridico;X=Outros'								, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_PYME
		''																		} ) //X3_AGRUP
EndIf

SX3->(DbSetOrder(1))
SX3->(MsSeek("DUP"+"z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DUP"
	cOrdemOld  := SX3->X3_ORDEM
EndIf
cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
cOrdem    := cOrdemOld		//Guarda o Ultima ordem

                                                                             
SX3->(DbSetOrder(2))
If SX3->( !MsSeek( "DUP_FORADT" ) )		
	aAdd( aSX3, { ;
		'DUP'																	, ; //X3_ARQUIVO
		'cOrdem'																, ; //X3_ORDEM
		'DUP_FORADT'														, ; //X3_CAMPO
		'C'																	, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Meio Pg.Adto'														, ; //X3_TITULO
		'Moda Pg.Ante'														, ; //X3_TITSPA
		'Form of Adv.'														, ; //X3_TITENG
		'Meio Pagto. Adiantamento'										, ; //X3_DESCRIC
		'Forma de pago anticipado'										, ; //X3_DESCSPA
		'Form of advance payment'										, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		"Pertence('12')"													, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)	, ; //X3_USADO
		'"1"'																	, ; //X3_RELACAO
		''																		, ; //X3_F3
		0																		, ; //X3_NIVEL
		Chr(254) + Chr(192)												, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																	, ; //X3_BROWSE
		'A'																	, ; //X3_VISUAL
		'R'																	, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		""																		, ; //X3_VLDUSER
		'1=Cartao;2=Conta Deposito'									, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_PYME
		''																		} ) //X3_AGRUP
EndIf

//---- Ajuste do SX3, devido conversao do fonte TMSAR05 para MVC
dbSetOrder(2)
If SX3->( MsSeek( "DUP_FORPAG" ) ) .And. ("Ambos"$(SX3->X3_CBOX))
	RecLock('SX3',.F.)
	SX3->X3_CBOX 	 := "0=Nao Utiliza;1=Cartao;2=Conta Deposito"
	SX3->X3_CBOXSPA:= "0=No Utiliza;1=Tarjeta;2=Cuenta Deposito"
	SX3->X3_CBOXENG:= "0=Do not use;1=Card;2=Depposit Account"	
	MsUnlock()		
EndIf



Return aClone(aSX3)



//--------------------------------------------------------------------
/*/{Protheus.doc} TMS146SX5
Função de processamento da gravação do SX5 - Tabelas Genericas
@author TOTVS Protheus
@since  17/01/2014
@obs    Gerado por EXPORDIC - V.4.19.8.1 EFS / Upd. V.4.17.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function TMS146SX5()
Local aSX5      := {}
//
// Tabela 00
//

If !SX5->(Msseek(xFilial('SX5') + PadR('00',Len(SX5->X5_TABELA)) + PadR('O2',Len(SX5->X5_CHAVE))))
	aAdd( aSX5, { ;
		'00'																	, ; //X5_TABELA
		'O2'																	, ; //X5_CHAVE
		'ORGAOS EMISSORES DO RG'										, ; //X5_DESCRI
		''																		, ; //X5_DESCSPA
		''																		} ) //X5_DESCENG
	
	//
	// Tabela O2
	//
	aAdd( aSX5, { ;
		'O2'																	, ; //X5_TABELA
		'CNH'																	, ; //X5_CHAVE
		'CARTEIRA NACIONAL DE HABILITACAO'							, ; //X5_DESCRI
		'CARTEIRA NACIONAL DE HABILITACAO'							, ; //X5_DESCSPA
		'CARTEIRA NACIONAL DE HABILITACAO'							} ) //X5_DESCENG
	
	aAdd( aSX5, { ;
		'O2'																	, ; //X5_TABELA
		'DIC'																	, ; //X5_CHAVE
		'DIRETORIA DE IDENTIFICACAO CIVIL'							, ; //X5_DESCRI
		'DIRETORIA DE IDENTIFICACAO CIVIL'							, ; //X5_DESCSPA
		'DIRETORIA DE IDENTIFICACAO CIVIL'							} ) //X5_DESCENG
	
	aAdd( aSX5, { ;
		'O2'																	, ; //X5_TABELA
		'IFP'																	, ; //X5_CHAVE
		'INSTITUTO FELIX PACHECO'										, ; //X5_DESCRI
		'INSTITUTO FELIX PACHECO'										, ; //X5_DESCSPA
		'INSTITUTO FELIX PACHECO'										} ) //X5_DESCENG
	
	aAdd( aSX5, { ;
		'O2'																	, ; //X5_TABELA
		'IPF'																	, ; //X5_CHAVE
		'INSTITUTO PEREIRA FAUSTINO'									, ; //X5_DESCRI
		'INSTITUTO PEREIRA FAUSTINO'									, ; //X5_DESCSPA
		'INSTITUTO PEREIRA FAUSTINO'									} ) //X5_DESCENG
	
	aAdd( aSX5, { ;
		'O2'																	, ; //X5_TABELA
		'MAE'																	, ; //X5_CHAVE
		'MINISTERIO DA  AERONAUTICA'									, ; //X5_DESCRI
		'MINISTERIO DA  AERONAUTICA'									, ; //X5_DESCSPA
		'MINISTERIO DA  AERONAUTICA'									} ) //X5_DESCENG
	
	aAdd( aSX5, { ;
		'O2'																	, ; //X5_TABELA
		'MEX'																	, ; //X5_CHAVE
		'MINISTERIO DO EXERCITO'										, ; //X5_DESCRI
		'MINISTERIO DO EXERCITO'										, ; //X5_DESCSPA
		'MINISTERIO DO EXERCITO'										} ) //X5_DESCENG
	
	aAdd( aSX5, { ;
		'O2'																	, ; //X5_TABELA
		'MMA'																	, ; //X5_CHAVE
		'MINISTERIO DA MARINHA'											, ; //X5_DESCRI
		'MINISTERIO DA MARINHA'											, ; //X5_DESCSPA
		'MINISTERIO DA MARINHA'											} ) //X5_DESCENG
	
	aAdd( aSX5, { ;
		'O2'																	, ; //X5_TABELA
		'POF'																	, ; //X5_CHAVE
		'POLICIA FEDERAL'													, ; //X5_DESCRI
		'POLICIA FEDERAL'													, ; //X5_DESCSPA
		'POLICIA FEDERAL'													} ) //X5_DESCENG
	
	aAdd( aSX5, { ;
		'O2'																	, ; //X5_TABELA
		'POM'																	, ; //X5_CHAVE
		'POLICIA MILITAR'													, ; //X5_DESCRI
		'POLICIA MILITAR'													, ; //X5_DESCSPA
		'POLICIA MILITAR'													} ) //X5_DESCENG
	
	aAdd( aSX5, { ;
		'O2'																	, ; //X5_TABELA
		'SES'																	, ; //X5_CHAVE
		'CARTEIRA DE ESTRANGEIRO'										, ; //X5_DESCRI
		'CARTEIRA DE ESTRANGEIRO'										, ; //X5_DESCSPA
		'CARTEIRA DE ESTRANGEIRO'										} ) //X5_DESCENG
	
	aAdd( aSX5, { ;
		'O2'																	, ; //X5_TABELA
		'SSP'																	, ; //X5_CHAVE
		'SECRETARIA DE SEGURANCA PUBLICA'							, ; //X5_DESCRI
		'SECRETARIA DE SEGURANCA PUBLICA'							, ; //X5_DESCSPA
		'SECRETARIA DE SEGURANCA PUBLICA'							} ) //X5_DESCENG
EndIf	                                                                                            

If !SX5->(Msseek(xFilial('SX5') + PadR('00',Len(SX5->X5_TABELA)) + PadR('O3',Len(SX5->X5_CHAVE))))
	//
	// Tabela O3
	//
	aAdd( aSX5, { ;
		'O3'																	, ; //X5_TABELA
		'01'																	, ; //X5_CHAVE
		'PROPRIA'															, ; //X5_DESCRI
		'PROPIA'																, ; //X5_DESCSPA
		'OWN'																	} ) //X5_DESCENG
	
	aAdd( aSX5, { ;
		'O3'																	, ; //X5_TABELA
		'02'																	, ; //X5_CHAVE
		'PROPRIA FINANCIADA'												, ; //X5_DESCRI
		'PROPIA FINANCIADA'												, ; //X5_DESCSPA
		'OWN FINANCED'														} ) //X5_DESCENG
	
	aAdd( aSX5, { ;
		'O3'																	, ; //X5_TABELA
		'03'																	, ; //X5_CHAVE
		'ALUGADA'															, ; //X5_DESCRI
		'ALQUILADA'															, ; //X5_DESCSPA
		'RENT'																} ) //X5_DESCENG
	
	aAdd( aSX5, { ;
		'O3'																	, ; //X5_TABELA
		'04'																	, ; //X5_CHAVE
		'FAMILIAR'															, ; //X5_DESCRI
		'FAMILIAR'															, ; //X5_DESCSPA
		'FAMILY'																} ) //X5_DESCENG
	
	aAdd( aSX5, { ;
		'O3'																	, ; //X5_TABELA
		'05'																	, ; //X5_CHAVE
		'CEDIDA'																, ; //X5_DESCRI
		'CEDIDA'																, ; //X5_DESCSPA
		'CEDED'																} ) //X5_DESCENG

EndIf
	
Return aClone(aSX5)


//--------------------------------------------------------------------
/*/{Protheus.doc} TMS146SX7
Função de processamento da gravação do SX7 - Gatilhos

@author TOTVS Protheus
@since  17/01/2014
@obs    Gerado por EXPORDIC - V.4.19.8.1 EFS / Upd. V.4.17.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function TMS146SX7()
Local aSX7      := {}

//
// Campo DDQ_CMUNAT
//
aAdd( aSX7, { ;
	'DDQ_CMUNAT'														, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'CC2->CC2_MUN'														, ; //X7_REGRA
	'DDQ_NOMMAT'														, ; //X7_CDOMIN
	'P'																	, ; //X7_TIPO
	'S'																	, ; //X7_SEEK
	'CC2'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	"xFilial('CC2')+M->DDQ_ESTNAT+M->DDQ_CMUNAT"				, ; //X7_CHAVE
	'S'																	, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo DDQ_CODMUN
//
aAdd( aSX7, { ;
	'DDQ_CODMUN'														, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'CC2->CC2_MUN'														, ; //X7_REGRA
	'DDQ_MUN'															, ; //X7_CDOMIN
	'P'																	, ; //X7_TIPO
	'S'																	, ; //X7_SEEK
	'CC2'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	"xFilial('CC2')+M->DDQ_EST+M->DDQ_CODMUN"					, ; //X7_CHAVE
	'S'																	, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo DDQ_LOJFOR
//
aAdd( aSX7, { ;
	'DDQ_LOJFOR'														, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SA2->A2_CGC'														, ; //X7_REGRA
	'DDQ_CGC'															, ; //X7_CDOMIN
	'P'																	, ; //X7_TIPO
	'S'																	, ; //X7_SEEK
	'SA2'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("SA2")+M->DDQ_CODFOR+M->DDQ_LOJFOR'				, ; //X7_CHAVE
	'S'																	, ; //X7_PROPRI
	'SA2->A2_TIPO == "F"'											} ) //X7_CONDIC

aAdd( aSX7, { ;
	'DDQ_LOJFOR'														, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'SA2->A2_PFISICA'													, ; //X7_REGRA
	'DDQ_RG'																, ; //X7_CDOMIN
	'P'																	, ; //X7_TIPO
	'N'																	, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																	, ; //X7_PROPRI
	'SA2->A2_TIPO == "F"'											} ) //X7_CONDIC

aAdd( aSX7, { ;
	'DDQ_LOJFOR'														, ; //X7_CAMPO
	'003'																	, ; //X7_SEQUENC
	'SA2->A2_NOME'														, ; //X7_REGRA
	'DDQ_NOME'															, ; //X7_CDOMIN
	'P'																	, ; //X7_TIPO
	'N'																	, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																	, ; //X7_PROPRI
	'SA2->A2_TIPO == "F"'											} ) //X7_CONDIC

aAdd( aSX7, { ;
	'DDQ_LOJFOR'														, ; //X7_CAMPO
	'004'																	, ; //X7_SEQUENC
	'SA2->A2_END'														, ; //X7_REGRA
	'DDQ_END'															, ; //X7_CDOMIN
	'P'																	, ; //X7_TIPO
	'N'																	, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																	, ; //X7_PROPRI
	'SA2->A2_TIPO == "F"'											} ) //X7_CONDIC

aAdd( aSX7, { ;
	'DDQ_LOJFOR'														, ; //X7_CAMPO
	'005'																	, ; //X7_SEQUENC
	'SA2->A2_BAIRRO'													, ; //X7_REGRA
	'DDQ_BAIRRO'														, ; //X7_CDOMIN
	'P'																	, ; //X7_TIPO
	'N'																	, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																	, ; //X7_PROPRI
	'SA2->A2_TIPO == "F"'											} ) //X7_CONDIC

aAdd( aSX7, { ;
	'DDQ_LOJFOR'														, ; //X7_CAMPO
	'006'																	, ; //X7_SEQUENC
	'SA2->A2_EST'														, ; //X7_REGRA
	'DDQ_EST'															, ; //X7_CDOMIN
	'P'																	, ; //X7_TIPO
	'N'																	, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																	, ; //X7_PROPRI
	'SA2->A2_TIPO == "F"'											} ) //X7_CONDIC

aAdd( aSX7, { ;
	'DDQ_LOJFOR'														, ; //X7_CAMPO
	'007'																	, ; //X7_SEQUENC
	'SA2->A2_PAIS'														, ; //X7_REGRA
	'DDQ_PAIS'															, ; //X7_CDOMIN
	'P'																	, ; //X7_TIPO
	'N'																	, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																	, ; //X7_PROPRI
	'SA2->A2_TIPO == "F"'											} ) //X7_CONDIC

aAdd( aSX7, { ;
	'DDQ_LOJFOR'														, ; //X7_CAMPO
	'008'																	, ; //X7_SEQUENC
	'SA2->A2_DDD'														, ; //X7_REGRA
	'DDQ_DDD'															, ; //X7_CDOMIN
	'P'																	, ; //X7_TIPO
	'N'																	, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																	, ; //X7_PROPRI
	'SA2->A2_TIPO == "F"'											} ) //X7_CONDIC

aAdd( aSX7, { ;
	'DDQ_LOJFOR'														, ; //X7_CAMPO
	'009'																	, ; //X7_SEQUENC
	'SA2->A2_TEL'														, ; //X7_REGRA
	'DDQ_TEL'															, ; //X7_CDOMIN
	'P'																	, ; //X7_TIPO
	'N'																	, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																	, ; //X7_PROPRI
	'SA2->A2_TIPO == "F"'											} ) //X7_CONDIC


Return aClone(aSX7)

//--------------------------------------------------------------------
/*/{Protheus.doc} TMS146SXB
Função de processamento da gravação do SXB - Consultas

@author TOTVS Protheus
@since  17/01/2014
@obs    Gerado por EXPORDIC - V.4.19.8.1 EFS / Upd. V.4.17.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function TMS146SXB()
Local aSXB      := {}

SXB->(dbSetOrder(1))
If !SXB->(MsSeek('DDQDEL'))
	
	Aadd(aSXB,{'DDQDEL',;	// Alias
	'1',;							// Tipo
	"01",;						// Sequencia
	"RE",;						// Coluna
	"Cartoes Operadores",;	// Descricao
	"",;							// Descricao - Espanhol
	"",;							// Descricao - Ingles
	"SX5",;					  	// Conteudo
	"" 	} )			    	// WContem
	
	Aadd(aSXB,{'DDQDEL',;	// Alias
	'2',;							// Tipo
	"01",;						// Sequencia
	"01",;						// Coluna
	'',;							// Descricao
	'',;							// Descricao - Espanhol
	'',;							// Descricao - Ingles
	"TM240Card()",;			// Conteudo
	"" } )		      		// WContem
	
	Aadd(aSXB,{'DDQDEL',;	// Alias
	'5',;							// Tipo
	"01",;						// Sequencia
	"",;							// Coluna
	"",;							// Descricao
	"",;  						// Descricao - Espanhol
	"",;   				 		// Descricao - Ingles
	"VAR_IXB",;				  	// Conteudo
	"" } )		      		// WContem
			
EndIf                      


If !SXB->(MsSeek('CC2DDQ'))

	Aadd(aSXB,{'CC2DDQ',;	// Alias
	'1',;							// Tipo
	"01",;						// Sequencia
	"DB",;						// Coluna
	"Mun.Responsaveis",;		// Descricao
	"Mun.Responsables",;		// Descricao - Espanhol
	"Resp.P. Cities",;		// Descricao - Ingles
	"CC2",;					  	// Conteudo
	"" 	} )			    	// WContem
	
	Aadd(aSXB,{'CC2DDQ',;	// Alias
	'2',;							// Tipo
	"01",;						// Sequencia
	"01",;						// Coluna
	'Estado+Cod.IBGE',;		// Descricao
	'Estado+Cod.IBGE',;		// Descricao - Espanhol
	'State+IBGE Code',;		// Descricao - Ingles
	"",;							// Conteudo
	"" } )		      		// WContem
	
	Aadd(aSXB,{'CC2DDQ',;	// Alias
	'2',;							// Tipo
	"02",;						// Sequencia
	"02",;						// Coluna
	"Municipio",;				// Descricao
	"Municipio",;  			// Descricao - Espanhol
	"City",;				 		// Descricao - Ingles
	"",;						  	// Conteudo
	"" } )		      		// WContem

	Aadd(aSXB,{'CC2DDQ',;	// Alias
	'4',;							// Tipo
	"01",;						// Sequencia
	"01",;						// Coluna
	"Estado",;					// Descricao
	"Estado",;  				// Descricao - Espanhol
	"State",;			 		// Descricao - Ingles
	"CC2_EST",;				  	// Conteudo
	"" } )		      		// WContem

	Aadd(aSXB,{'CC2DDQ',;	// Alias
	'4',;							// Tipo
	"01",;						// Sequencia
	"02",;						// Coluna
	"Cod.IBGE",;				// Descricao
	"Cod.IBGE",;	 			// Descricao - Espanhol
	"IBGE Code",;		 		// Descricao - Ingles
	"CC2_CODMUN",;						  	// Conteudo
	"" } )		      		// WContem
         
	Aadd(aSXB,{'CC2DDQ',;	// Alias
	'4',;							// Tipo
	"01",;						// Sequencia
	"03",;						// Coluna
	"Municipio",;				// Descricao
	"Municipio",;	 			// Descricao - Espanhol
	"City",;				 		// Descricao - Ingles
	"CC2_MUN",;				  	// Conteudo
	"" } )		      		// WContem


	Aadd(aSXB,{'CC2DDQ',;	// Alias
	'4',;							// Tipo
	"02",;						// Sequencia
	"01",;						// Coluna
	"Estado",;					// Descricao
	"Estado",;		 			// Descricao - Espanhol
	"State",;			 		// Descricao - Ingles
	"CC2_EST",;						  	// Conteudo
	"" } )		      		// WContem
	
	Aadd(aSXB,{'CC2DDQ',;	// Alias
	'4',;							// Tipo
	"02",;						// Sequencia
	"02",;						// Coluna
	"Cod.IBGE",;				// Descricao
	"Cod.IBGE",;	 			// Descricao - Espanhol
	"IBGE Code",;		 		// Descricao - Ingles
	"CC2_COODMUN",;						  	// Conteudo
	"" } )		      		// WContem	          
	
	Aadd(aSXB,{'CC2DDQ',;	// Alias
	"4",;							// Tipo
	"02",;						// Sequencia
	"03",;						// Coluna
	"Municipio",;				// Descricao
	"Municipio",;	 			// Descricao - Espanhol
	"City",;				 		// Descricao - Ingles
	"CC2_MUN",;				  	// Conteudo
	"" } )		      		// WContem	          

	Aadd(aSXB,{'CC2DDQ',;	// Alias
	'5',;							// Tipo
	"01",;						// Sequencia
	"",;							// Coluna
	"",;							// Descricao
	"",;	 						// Descricao - Espanhol
	"",;				 	  		// Descricao - Ingles
	"CC2->CC2_CODMUN",;	  	// Conteudo
	"" } )		      		// WContem	          
		
	Aadd(aSXB,{'CC2DDQ',;	// Alias
	"6",;							// Tipo
	"01",;						// Sequencia
	"",;							// Coluna
	"",;							// Descricao
	"",;	 						// Descricao - Espanhol
	"",;				 	  		// Descricao - Ingles
	"CC2->CC2_EST==M->DDQ_EST",;	  	// Conteudo
	"" } )		      		// WContem	  
			                                                                                                          
EndIf


If !SXB->(MsSeek('CC2NAT'))

	Aadd(aSXB,{'CC2NAT',;	// Alias
	'1',;							// Tipo
	"01",;						// Sequencia
	"DB",;						// Coluna
	"Municipio Naturalida",;// Descricao
	"Municipio naturalid.",;// Descricao - Espanhol
	"CitiznshpMunicipalty",;// Descricao - Ingles
	"CC2",;					  	// Conteudo
	"" 	} )			    	// WContem
	
	Aadd(aSXB,{'CC2NAT',;	// Alias
	'2',;							// Tipo
	"01",;						// Sequencia
	"01",;						// Coluna
	'Estado+Cod.IBGE',;		// Descricao
	'Estado+Cod.IBGE',;		// Descricao - Espanhol
	'State+IBGE Code',;		// Descricao - Ingles
	"",;							// Conteudo
	"" } )		      		// WContem
	
	Aadd(aSXB,{'CC2NAT',;	// Alias
	'2',;							// Tipo
	"02",;						// Sequencia
	"02",;						// Coluna
	"Municipio",;				// Descricao
	"Municipio",;  			// Descricao - Espanhol
	"City",;				 		// Descricao - Ingles
	"",;						  	// Conteudo
	"" } )		      		// WContem

	Aadd(aSXB,{'CC2NAT',;	// Alias
	'4',;							// Tipo
	"01",;						// Sequencia
	"01",;						// Coluna
	"Estado",;					// Descricao
	"Estado",;  				// Descricao - Espanhol
	"State",;		 			// Descricao - Ingles
	"CC2_EST",;				  	// Conteudo
	"" } )		      		// WContem

	Aadd(aSXB,{'CC2NAT',;	// Alias
	'4',;							// Tipo
	"01",;						// Sequencia
	"02",;						// Coluna
	"Cod.IBGE",;				// Descricao
	"Cod.IBGE",;	 			// Descricao - Espanhol
	"IBGE Code",;		 		// Descricao - Ingles
	"CC2_CODMUN",;			  	// Conteudo
	"" } )		      		// WContem
         
	Aadd(aSXB,{'CC2NAT',;	// Alias
	'4',;							// Tipo
	"01",;						// Sequencia
	"03",;						// Coluna
	"Municipio",;				// Descricao
	"Municipio",;	 			// Descricao - Espanhol
	"City",;				 		// Descricao - Ingles
	"CC2_MUN",;				  	// Conteudo
	"" } )		      		// WContem


	Aadd(aSXB,{'CC2NAT',;	// Alias
	'4',;							// Tipo
	"02",;						// Sequencia
	"01",;						// Coluna
	"Estado",;					// Descricao
	"Estado",;		 			// Descricao - Espanhol
	"State",;			 		// Descricao - Ingles
	"CC2_EST",;				  	// Conteudo
	"" } )		      		// WContem
	
	Aadd(aSXB,{'CC2NAT',;	// Alias
	'4',;							// Tipo
	"02",;						// Sequencia
	"02",;						// Coluna
	"Cod.IBGE",;				// Descricao
	"Cod.IBGE",;	 			// Descricao - Espanhol
	"IBGE Code",;		 		// Descricao - Ingles
	"CC2_CODMUN",;			  	// Conteudo
	"" } )		      		// WContem	          
	
	Aadd(aSXB,{'CC2NAT',;	// Alias
	"4",;							// Tipo
	"02",;						// Sequencia
	"03",;						// Coluna
	"Municipio",;				// Descricao
	"Municipio",;	 			// Descricao - Espanhol
	"City",;				 		// Descricao - Ingles
	"CC2_MUN",;				  	// Conteudo
	"" } )		      		// WContem	          

	Aadd(aSXB,{'CC2NAT',;	// Alias
	"5",;							// Tipo
	"01",;						// Sequencia
	"",;							// Coluna
	"",;							// Descricao
	"",;	 						// Descricao - Espanhol
	"",;				 	  		// Descricao - Ingles
	"CC2->CC2_MUN",;	  	// Conteudo
	"" } )		      		// WContem	          
	

	Aadd(aSXB,{'CC2NAT',;	// Alias
	"6",;							// Tipo
	"01",;						// Sequencia
	"",;							// Coluna
	"",;							// Descricao
	"",;	 						// Descricao - Espanhol
	"",;				 	  		// Descricao - Ingles
	"CC2->CC2_EST == M->DDQ_ESTNAT",;	  	// Conteudo
	"" } )		      		// WContem	  
		                                                                                                          
EndIf


Return aClone( aSXB )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSAtuHlp ³ Autor ³Leandro Paulino        ³ Data ³ 20.Jan.14³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao dos Helps                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMSAtuHlp()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajustando os Helps de Campos                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ         

//-- DDQ
PutHelp('PDDQ_BAIRRO',{'Bairro em que reside o responsável pelo ','cartão.'	 		  },;
						  	 {'Barrio en que reside el responsable de  ','la tarjeta.'		  },;
		  					 {'District in which the responsible for '  ,'the card lives in.'},.T.)     
		  					   					 	  					 		  					 	  					 
PutHelp('PDDQ_CEP',	 {'CEP do endereço do responsável pelo '  ,'cartão.'  	 },;
					  	 	 {'CP de la direccion del responsable de' ,' tarjeta.'	 },;
	  					 	 {'Zip code (CEP) of the person in charge',' of the card.'},.T.)  
		  						  					
PutHelp('PDDQ_CGC',	 {'CNPJ/CPF do Responsável pelo Cartão.'     },;
					  	 	 {'RNPJ/RPF del responsable de la tarjeta.'  },;
	  					 	 {'CNPJ/CPF of the Responsible for the Card.'},.T.)  

PutHelp('PDDQ_CMUNAT',{'Codigo do Município onde o responsável ' ,'pelo cartão nasceu(Naturalidade).'						 },;
					  	 	 {'Codigo del municipio donde el '          ,'responsable por la tarjeta nacio ','(Naturalidad).'},;
	  					 	 {'Code of municipality in which the person',' in charge of the card was born ' ,'(birthplace).' },.T.)  

PutHelp('PDDQ_CODMUN',{'Código do Município do responsável pelo ','cartão.'	 },;
					  	 	 {'Codigo del Municipio del responsable de ','la tarjeta.'},;
	  					 	 {'City code of person in charge of the '   ,'card.' 		 },.T.)  
		  							  					 				                            
PutHelp('PDDQ_DDD',	 {'Código DDD do telefone do responsável '  ,'pelo cartão.'						 },;
					  	 	 {'Codigo DDD del telefono del responsable ','de la tarjeta.'					 },;
	  					 	 {'Area code (DDD) of telephone number of ' ,'person in charge of the card.'},.T.)
	  					 	 
PutHelp('PDDQ_DTNASC',{'Data de nascimento do responsável pelo ' ,'cartão.'		},;
					  	 	 {'Fecha de nacimiento del responsable de ' ,'la tarjeta.'	},;
	  					 	 {'Date of birth of person in charge of the',' card.'			},.T.)	  					 	 

PutHelp('PDDQ_END'	,{'Endereço do responsável pelo cartão.'	  },;
					  	 	 {'Direccion del responsable de la tarjeta.'},;
	  					 	 {'Address of the responsible for the card.'},.T.)

PutHelp('PDDQ_EST'	,{'Estado onde reside o responsável pelo ','cartão.'				 },;
					  	 	 {'Estado en que reside el responsable de',' la tarjeta.'		 },;
	  					 	 {'State in which the person in charge of',' the card lives in.'},.T.)

PutHelp('PDDQ_ESTNAT',{'Estado onde o fornecedor nasceu (naturalidade).'},;
					  	 	 {'Estado donde el proveedor nacio (natural).'		},;
	  					 	 {'State where the supplier was born (birthplace)'	},.T.)

PutHelp('PDDQ_FILIAL',{'Filial do Sistema.'	 },;
					  	 	 {'Sucursal del sistema.'},;
	  					 	 {'System Branch.'		 },.T.)

PutHelp('PDDQ_IDCART',{'Número do cartão junto a Operadora de ' ,'Frota.'	 },;
					  	 	 {'Número de la tarjeta junto a Operadora ','de flota.'},;
	  					 	 {'Card number with Fleet Operator.'		 				 },.T.)


PutHelp('PDDQ_LOJFOR',{'Loja do Fornecedor proprietário do ','cartão.'		},;
					  	 	 {'Tienda del Proveedor propietario de','la tarjeta.' },;
	  					 	 {'Supplier store card owner.'								},.T.)		  							  					 	

PutHelp('PDDQ_MUN'	,{'Nome do Município do responsável pelo '  ,'cartão.'			},;
					  	 	 {'Nombre del Municipio del responsable de ','de la tarjeta.'	},;
	  					 	 {'Name of city of person in charge of the ','card.'			   },.T.)
	  					 	 

PutHelp('PDDQ_MUN'	,{'Nome do Município do responsável pelo '  ,'cartão.'			},;
					  	 	 {'Nombre del Municipio del responsable de ','de la tarjeta.'	},;
	  					 	 {'Name of city of person in charge of the ','card.'				},.T.)	  					 	 
		 				                                                             
PutHelp('PDDQ_MUNAT'	,{'Codigo do Município onde o responsável ','pelo cartão nasceu(Naturalidade).'			},;
					  	 	 {'Codigo del Municipio donde nacio el '	 ,'responsable de la tarjeta (natural).'		},;
	  					 	 {'Code of municipality where person in' 	 ,'charge of the card was born (birthplace).'},.T.)	  					 	 

PutHelp('PDDQ_NOME'	,{'Nome do Fornecedor Proprietário do Cartão.'				},;
					  	 	 {'Nombre del Proveedor Propietario de la ','Tarjeta.'	},;
	  					 	 {'Name of Supplier Card Owner.'									},.T.)	  					 	 

PutHelp('PDDQ_NOMNAT',{'Nome do Município onde o responsável pelo',' cartão nasceu (Naturalidade).'						},;
					  	 	 {'Nombre del Municipio donde nacio el ', 'responsable de la tarjeta (natural).'						},;
	  					 	 {'Name of municipality in which the person',' in charge of the card was born ', '(birthplace).'},.T.)	  					 	 

PutHelp('PDDQ_PAIS'	,{'País onde reside o responsável pelo '		,'cartão.'						},;
					  	 	 {'Pais en que reside el responsable de la ' ,'tarjeta.'						},;
	  					 	 {'Country in which the responsible for the ','card lives in.'				},.T.)	  					 	 

PutHelp('PDDQ_PAISDS',{'Descriçao do Pais onde o responsável ' 	,'pelo cartão reside.' 					 },;
					  	 	 {'Descripcion del pais donde el '				,'responsable por la tarjeta reside.'},;
	  					 	 {'Description of country in which person in',' charge of the card resides.'		 },.T.)	  					 	 
                            
PutHelp('PDDQ_RESDES',{'Data desde que o Fornecedor reside ou '	,'está instalado no imóvel. Campo a ser '  ,'utilizado quando o responsável pelo  '	  ,'cartão for pessoa física.'},;
					  	 	 {'Fecha desde que el Proveedor reside o '   ,'esta instalado en el inmueble. Campo a ' ,'utilizar cuando el responsable de la '   ,'tarjeta sea persona fisica.'},;
	  					 	 {'Since when the Supplier lives in that '   ,'place or is in that property. Field to ' ,'be used when the person in charge of the',' card is a Natural Person.' },.T.)	  					 	 

PutHelp('PDDQ_RG'		,{'RG do responsável pelo cartão.'			},;
					  	 	 {'DNI del responsable de la tarjeta.'		},;
	  					 	 {'Identity Card (RG0 No. of card holder.'},.T.)	  					 	 


PutHelp('PDDQ_RG'		,{'Data da Emissão do RG.Campo a ser '   ,'utilizado quando o fornecedor for pessoa' ,' física.'},;
					  	 	 {'Fecha de la Emision del DNI.Campo a ' ,'utilizar cuando el proveedor sea Persona ','Fisica.' },;
	  					 	 {'ID card issue date. Field to be used ','when the supplier is a Natural Person.'					},.T.)	  					 	 
	  					 	 

PutHelp('PDDQ_RGEST'	,{'Estado onde foi emitido o RG.Campo a ser',' utilizado quando o fornecedor for '		 ,'Pessoa Física.'		 },;
					  	 	 {'Estado donde se emitio el DNI. Campo a ' ,'utilizar cuando el proveedor sea Persona ','Fisica.'		 			 },;
	  					 	 {'State where the Identity Card (RG) was ' ,'issued.Field to be used when the supplier',' is a Natural Person.'},.T.)

PutHelp('PDDQ_RGORG'	,{'Orgão Emissor do RG (Carteira de '		  ,'Identidade). Campo a ser utilizado '			 , 'quando o fornecedor for Pessoa Física.'},;
					  	 	 {'Organismo Emisor del DNI (Documento de ' ,'Identidad). Campo a ser utilizado cuando el ','proveedor sea Persona Fisica.'			 },;
	  					 	 {'Identity Card (RG) Issuing Body. Field ' ,'to be used when the supplier is an '			 ,'individual.'									 },.T.)

PutHelp('PDDQ_SEXO'	,{'Indica o sexo do responsável pelo cartão ','(pessoa física: 1:Masculino; 2:Feminino.)'					},;
					  	 	 {'Indica el sexo del responsable de la '		,'tarjeta (persona fisica: 1:Masculino; ','2:Femenino.)'	},;
	  					 	 {'Enter the gender of the responsible for ' ,'the card (natural person: 1=Male; '	  ,'2=Female.)' 	},.T.)

PutHelp('PDDQ_STATUS',{'Numero do telefone do responsável pelo '	,'cartão.'		},;
					  	 	 {'Numero del telefono del responsable de '	,'la tarjeta.'	},;
	  					 	 {'Telephone number of person in charge of ' ,'the card.'  	},.T.)
	  					 	 
PutHelp('PDDQ_TIPO'	,{'Devera ser informado J para pessoa '		,'Juridica e F para pessoa Fisica e X para ','Importacao.'		},;
					  	 	 {'Se debera informar J para persona '			,'juridica y F para persona Fisica y X ' ,'para Importacion.'	},;
	  					 	 {'J must be entered for Legal Entity, F for',' Individual and X for Import.'  										},.T.)

PutHelp('PDDQ_TIPOID',{'Informar qual será o orgão responsável '  ,'pelo controle de pagamento com o cartão.'					},;
					  	 	 {'Informar cual sera el organismo ' 			,'responsable del control de pago con la '	,'tarjeta.'	},;
	  					 	 {'Enter which agency is responsible for '	,'the card payment control.'  									},.T.)
	  					 	 
PutHelp('PDDQ_TPPROP',{'Tipo da Propriedade do Fornecedor.Ex: '	,'1:Proprio; 2:Proprio Financiado; 				','3:Alugado; 4:Familiar; 5:Cedido'	},;
					  	 	 {'Tipo de la Propiedad del Proveedor.Ej:'	,'1:Propio; 2:Propio Financiado; 3:Alquilado' ,'4:Familiar; 5:Cedido'				},;
	  					 	 {'Supplier Property Type. Ex:1 Own '			,'2:Financed Own; 3:Rented; 4:Familiar; '		 ,'5:Assigned'								},.T.)
	  					 	 	  					 	 	  					 					 	 	  					 	 
	  					 	 	  					 	 

		 						 						 						 				
Return NIL



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS146Desº Autor ³ TOTVS Protheus     º Data ³  22/01/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Retorna a Descricao do Update                              ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMS11R146  - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R146Des()
Local aRet := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ESTRUTURA DO ARRAY aRET:                                             ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ aRet[01] - (C) Nome da Function                                      ³
//³ aRet[02] - (C) Descritivo do Update                                  ³
//³ aRet[03] - (L) Situacao para determinar se o Update ja foi executado ³
//³ aRet[04] - (C) Projeto Lógico                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd( aRet, "TMS11R146")
aAdd( aRet, "Melhorias Integracao Pamcard")
aAdd( aRet, AliasIndic('DDQ'))
AAdd( aRet, 'TIFXY5')
AAdd( aRet, '' )     

Return( aRet )