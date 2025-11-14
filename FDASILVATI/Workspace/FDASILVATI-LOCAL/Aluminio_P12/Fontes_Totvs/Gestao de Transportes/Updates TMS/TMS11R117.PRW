#INCLUDE "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ TMS11R117บ Autor ณGabriela Kamimoto   บ Data ณ  27/06/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Atualiza็๕es referente XXXXXXXXXXXXXXXXXXXXXX PL XX        ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ TMS11R117															     ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function TMS11R117()
Local aRet      := { {}, {}, {}, {}, {}, {}, {}, {} }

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

TMS11R117DES()

aRet[1] := TMS117SX2()
aRet[2] := TMS117SIX()
aRet[3] := TMS117SX3()
aRet[5] := TMS117SX7() 


Tms117Hlp()

Return ( aRet )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ TMS117SX2บ Autor ณ Gabriela Kamimoto  บ Data ณ  27/06/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX2 - Arquivos      ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ TMS117SX2  														        ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function TMS117SX2()
Local aSX2      := {}
Local cPath := Posicione('SX2',1,'DT6','X2_PATH')
Local cNome := SubStr(Posicione('SX2',1,'DT6','X2_ARQUIVO'),4,5)

                                                                                        
SX2->( dbSetOrder( 1 ) )
If !SX2->(DbSeek("DY9"))

	aAdd( aSX2, { ;
		'DY9'																	, ; //X2_CHAVE
		cPath												   				, ; //X2_PATH
		'DY9'+cNome											      	   , ; //X2_ARQUIVO
		'Tab. Frete Por Destinatแrio'									, ; //X2_NOME
		'Tab. Flete por Destinatario'									, ; //X2_NOMESPA
		'Freight per Recipient Table'									, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																	, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																	, ; //X2_PYME
		'DY9_FILIAL+DY9_TABFRE+DY9_TIPTAB'							, ; //X2_UNICO
		'E'																	, ; //X2_MODOEMP
		'E'																	, ; //X2_MODOUN
		43																		} ) //X2_MODULO
	                  
EndIf
	     
If !SX2->(DbSeek("DYA")) 

	aAdd( aSX2, { ;
		'DYA'																	, ; //X2_CHAVE
		cPath													      		, ; //X2_PATH
		'DYA'+cNome															, ; //X2_ARQUIVO
		'Itens Tab. de Frete por Dest.'								, ; //X2_NOME
		'Items Tabl Flete por Dest.'									, ; //X2_NOMESPA
		'Freight per Recip. Table Items'								, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'C'																	, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																	, ; //X2_PYME
		'DYA_FILIAL+DYA_TABFRE+DYA_TIPTAB+DYA_CODPAS+DYA_ITEM', ; //X2_UNICO
		'E'																	, ; //X2_MODOEMP
		'E'																	, ; //X2_MODOUN
		43																		} ) //X2_MODULO
		
EndIf	
	
Return ( aSX2 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ TMS117SX3บ Autor ณGabriela Kamimoto   บ Data ณ  27/06/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX3 - Campos        ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ TMS117SX3 																  ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function TMS117SX3()
Local aSX3      := {}
Local aPropCpos := {}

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
If SX3->( MsSeek( "DT5_FILIAL" ) )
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

aAdd( aSX3, { ;
	'DY9'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DY9_FILIAL'														, ; //X3_CAMPO
	'C'																	, ; //X3_TIPO
	TAMSX3('DTC_FILIAL')[1]																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'															, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial do Sistema'												, ; //X3_DESCRIC
	'Sucursal del Sistema'											, ; //X3_DESCSPA
	'System Branch'													, ; //X3_DESCENG
	'@!'																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	aPropCpos[1][2][1]												, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[1][2][2] 												, ; //X3_RESERV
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
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DY9'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DY9_TABFRE'														, ; //X3_CAMPO
	'C'																	, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tab. Frete'														, ; //X3_TITULO
	'Tab. Flete'														, ; //X3_TITSPA
	'Freight Tab,'														, ; //X3_TITENG
	'Tab. Frete'														, ; //X3_DESCRIC
	'Tab. Flete'														, ; //X3_DESCSPA
	'Freight Table'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("DTL",M->DY9_TABFRE+AllTrim(M->DY9_TIPTAB))', ; //X3_VALID
	aPropCpos[2][2][1]	   										, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[2][2][2]												, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																	, ; //X3_BROWSE
	'V'																	, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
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
	'DY9'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DY9_TIPTAB'														, ; //X3_CAMPO
	'C'																	, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo'																, ; //X3_TITULO
	'Tipo'																, ; //X3_TITSPA
	'Type'																, ; //X3_TITENG
	'Tipo'																, ; //X3_DESCRIC
	'Tipo'																, ; //X3_DESCSPA
	'Type'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("SX5","M5"+M->DY9_TIPTAB) .And. ExistCpo("DTL",M->DY9_TABFRE+M->DY9_TIPTAB)', ; //X3_VALID
	aPropCpos[2][2][1]												, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'M5'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[2][2][2]												, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																	, ; //X3_BROWSE
	'V'																	, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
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
	'DY9'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'DY9_DESTIP'														, ; //X3_CAMPO
	'C'																	, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc. Tipo'														, ; //X3_TITULO
	'Desc. Tipo'														, ; //X3_TITSPA
	'Type Desc.'														, ; //X3_TITENG
	'Descricao Tipo da Tabela'										, ; //X3_DESCRIC
	'Descripcion Tipo Tabla'										, ; //X3_DESCSPA
	'Table Type Description'										, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	aPropCpos[3][2][1] 												, ; //X3_USADO
	'If(Inclui,"",Tabela("M5",DY9->DY9_TIPTAB,.F.))'		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[3][2][2]												, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																	, ; //X3_BROWSE
	'V'																	, ; //X3_VISUAL
	'V'																	, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	'Tabela("M5",DY9->DY9_TIPTAB,.F.)'							, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME
		
aAdd( aSX3, { ;
	'DY9'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'DY9_DATDE'															, ; //X3_CAMPO
	'D'																	, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Ini.Vigencia'														, ; //X3_TITULO
	'Ini.Vigencia'														, ; //X3_TITSPA
	'In. Validity'														, ; //X3_TITENG
	'Inicio Vigencia Contrato'										, ; //X3_DESCRIC
	'Inicio Vigencia Contrato'										, ; //X3_DESCSPA
	'Initial Contract Validity'									, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'If(Empty(M->DY9_DATATE),.T.,M->DY9_DATDE <= M->DY9_DATATE)'			, ; //X3_VALID
	aPropCpos[2][2][1]												, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[2][2][2]												, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																	, ; //X3_BROWSE
	'V'																	, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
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
	'DY9'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'DY9_DATATE'														, ; //X3_CAMPO
	'D'																	, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fin.Vigencia'														, ; //X3_TITULO
	'Fin.Vigencia'														, ; //X3_TITSPA
	'Fin.Validity'														, ; //X3_TITENG
	'Fim Vigencia Contrato'											, ; //X3_DESCRIC
	'Fin Vigencia Contrato'											, ; //X3_DESCSPA
	'Final Contract Validity'										, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'Vazio() .Or. M->DY9_DATATE >= M->DY9_DATDE'				, ; //X3_VALID
	aPropCpos[3][2][1]												, ; //X3_USADO
	'If(Inclui," ",Posicione("DTL",1,xFilial("DTL")+DY9->DY9_TABFRE+DY9->DY9_TIPTAB,"DTL_DATATE"))', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[3][2][2]												, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																	, ; //X3_BROWSE
	'V'																	, ; //X3_VISUAL
	''																	, ; //X3_CONTEXT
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
	'DY9'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'DY9_MOEDA'															, ; //X3_CAMPO
	'N'																	, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Moeda'																, ; //X3_TITULO
	'Moneda'																, ; //X3_TITSPA
	'Currency'															, ; //X3_TITENG
	'Moeda'																, ; //X3_DESCRIC
	'Moneda'																, ; //X3_DESCSPA
	'Currency'															, ; //X3_DESCENG
	'99'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	aPropCpos[3][2][1] 												, ; //X3_USADO
	'Posicione("DTL",1,xFilial("DTL")+DY9->DY9_TABFRE+DY9->DY9_TIPTAB, "DTL_MOEDA")', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[3][2][2]												, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																	, ; //X3_BROWSE
	'V'																	, ; //X3_VISUAL
	'V'																	, ; //X3_CONTEXT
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
	'DYA'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DYA_FILIAL'														, ; //X3_CAMPO
	'C'																	, ; //X3_TIPO
	TAMSX3('DTC_FILIAL')[1]																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'															, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial do Sistema'												, ; //X3_DESCRIC
	'Sucursal del Sistema'											, ; //X3_DESCSPA
	'System Branch'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	aPropCpos[1][2][1]												, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[1][2][2]												, ; //X3_RESERV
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
	'033'																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYA'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DYA_TABFRE'														, ; //X3_CAMPO
	'C'																	, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tab. Frete'														, ; //X3_TITULO
	'Tab. Flete'														, ; //X3_TITSPA
	'Freight Tab.'														, ; //X3_TITENG
	'Tab. Frete'														, ; //X3_DESCRIC
	'Tab. Flete'														, ; //X3_DESCSPA
	'Freight Table'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("DTL",M->DYA_TABFRE+AllTrim(M->DYA_TIPTAB))', ; //X3_VALID
	aPropCpos[4][2][1]												, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[4][2][2]												, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																	, ; //X3_BROWSE
	'V'																	, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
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
	'DYA'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DYA_TIPTAB'														, ; //X3_CAMPO
	'C'																	, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo'																, ; //X3_TITULO
	'Tipo'																, ; //X3_TITSPA
	'Type'																, ; //X3_TITENG
	'Tipo'																, ; //X3_DESCRIC
	'Tipo'																, ; //X3_DESCSPA
	'Type'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("SX5","M5"+M->DYA_TIPTAB) .And. ExistCpo("DTL",M->DYA_TABFRE+M->DYA_TIPTAB)', ; //X3_VALID
	aPropCpos[4][2][1]												, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[4][2][2]												, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																	, ; //X3_BROWSE
	'V'																	, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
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
	'DYA'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'DYA_CODPAS'														, ; //X3_CAMPO
	'C'																	, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Componente'														, ; //X3_TITULO
	'Componente'														, ; //X3_TITSPA
	'Component'															, ; //X3_TITENG
	'Componente'														, ; //X3_DESCRIC
	'Componente'														, ; //X3_DESCSPA
	'Component'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("DT3",M->DYA_CODPAS) .Or. Vazio()'				, ; //X3_VALID
	aPropCpos[4][2][1]												, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[4][2][2]												, ; //X3_RESERV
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYA'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'DYA_ITEM'															, ; //X3_CAMPO
	'C'																	, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Item'																, ; //X3_TITULO
	'Item'																, ; //X3_TITSPA
	'Item'																, ; //X3_TITENG
	'Item'																, ; //X3_DESCRIC
	'Item'																, ; //X3_DESCSPA
	'Item'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	aPropCpos[2][2][1]												, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[2][2][2]												, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	'V'																	, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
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
	'DYA'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'DYA_CLIDES'														, ; //X3_CAMPO
	'C'																	, ; //X3_TIPO
	TAMSX3('DTC_CLIDES')[1]																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cliente'															, ; //X3_TITULO
	'Cliente'															, ; //X3_TITSPA
	'Client'																, ; //X3_TITENG
	'C๓digo do Cliente'												, ; //X3_DESCRIC
	'Codigo del Cliente'												, ; //X3_DESCSPA
	'Client Code'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'TMSA012Vld("DYA_CLIDES")'										, ; //X3_VALID
	aPropCpos[5][2][1]												, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SA1CLI'																, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[5][2][2]												, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																	, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	'A'																	, ; //X3_VISUAL
	'R'																	, ; //X3_CONTEXT
	'S'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'001'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYA'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'DYA_LOJDES'														, ; //X3_CAMPO
	'C'																	, ; //X3_TIPO
	TAMSX3('DTC_LOJDES')[1]																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Loja'																, ; //X3_TITULO
	'Tienda'																, ; //X3_TITSPA
	'Store'																, ; //X3_TITENG
	'Loja do Cliente'													, ; //X3_DESCRIC
	'Tienda del cliente'												, ; //X3_DESCSPA
	'Client Store'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'TMSA012Vld("DYA_LOJDES")'										, ; //X3_VALID
	aPropCpos[5][2][1]												, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[5][2][2]												, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																	, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	'A'																	, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'S'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'TMSA012Whn("DYA_LOJDES")'										, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'002'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYA'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'DYA_NOMDES'														, ; //X3_CAMPO
	'C'																	, ; //X3_TIPO
	TAMSX3('DTC_NOMDES')[1]																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nome Dest.'														, ; //X3_TITULO
	'Nom. Dest'															, ; //X3_TITSPA
	'Recip. Name'														, ; //X3_TITENG
	'Nome Destinatario'												, ; //X3_DESCRIC
	'Nombre Destinatario'											, ; //X3_DESCSPA
	'Recipient Name'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	aPropCpos[3][2][1]												, ; //X3_USADO
	'If(Inclui,"",Posicione("SA1",1,xFilial("SA1")+DYA->DYA_CLIDES+DYA->DYA_LOJDES,"A1_NOME"))', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[3][2][2]            								, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	'V'																	, ; //X3_CONTEXT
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
	'DYA'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'DYA_VALOR'															, ; //X3_CAMPO
	'N'																	, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Valor'																, ; //X3_TITULO
	'Valor'																, ; //X3_TITSPA
	'Value'																, ; //X3_TITENG
	'Valor'																, ; //X3_DESCRIC
	'Valor'																, ; //X3_DESCSPA
	'Value'																, ; //X3_DESCENG
	'@E 99,999,999,999.99'											, ; //X3_PICTURE
	'Positivo()'														, ; //X3_VALID
	aPropCpos[5][2][1]												, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[5][2][2]        										, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	'S'																		, ; //X3_OBRIGAT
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
	'DYA'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'DYA_TIPVAL'														, ; //X3_CAMPO
	'C'																	, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo Valor'														, ; //X3_TITULO
	'Tipo Valor'														, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Tipo do Valor'													, ; //X3_DESCRIC
	'Tipo del Valor'													, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	"Pertence('12')"													, ; //X3_VALID
	aPropCpos[4][2][1]												, ; //X3_USADO
	"'1'"																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	aPropCpos[4][2][2]												, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	'A'																	, ; //X3_VISUAL
	'R'																	, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Valor;2=Percentual s/ Frete'								, ; //X3_CBOX
	'1=Valor;2=Porcentaje s/ Flete'								, ; //X3_CBOXSPA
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
ฑฑบ Programa ณ TMS117SIXบ Autor ณGabriela Kamimoto   บ Data ณ  27/06/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SIX - Indices       ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ TMS117SIX																  ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function TMS117SIX()
Local aSIX      := {}

aAdd( aSIX, { ;
	'DY9'																	, ; //INDICE
	'1'																	, ; //ORDEM
	'DY9_FILIAL+DY9_TABFRE+DY9_TIPTAB'							, ; //CHAVE
	'Tab. Frete + Tipo'												, ; //DESCRICAO
	'Tab. Flete + Tipo'												, ; //DESCSPA
	'Freight Tab, + Type'											, ; //DESCENG
	'S'																	, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'DYA'																	, ; //INDICE
	'1'																	, ; //ORDEM
	'DYA_FILIAL+DYA_TABFRE+DYA_TIPTAB+DYA_CODPAS+DYA_CLIDES+DYA_LOJDES'		, ; //CHAVE
	'Tab. Frete + Tipo + Componente + Cliente + Loja'		, ; //DESCRICAO
	'Tab. Flete + Tipo + Componente + Cliente + Tienda'	, ; //DESCSPA
	'Freight Tab. + Type + Component + Client + Store'		, ; //DESCENG
	'S'																	, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ


Return ( aSIX )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ TMS117SX7บ Autor ณGabriela Kamimoto   บ Data ณ  27/06/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX7 - Gatilhos      ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ TMS117SX7															     ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function TMS117SX7()
Local aSX7      := {}

//
// Campo DYA_CLIDES
//
aAdd( aSX7, { ;
	'DYA_CLIDES'														, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SA1->A1_LOJA'														, ; //X7_REGRA
	'DYA_LOJDES'														, ; //X7_CDOMIN
	'P'																	, ; //X7_TIPO
	'S'																	, ; //X7_SEEK
	'SA1'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("SA1")+FwFldGet("DYA_CLIDES")'					, ; //X7_CHAVE
	'S'																	, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'DYA_CLIDES'														, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'SA1->A1_NOME'														, ; //X7_REGRA
	'DYA_NOMDES'														, ; //X7_CDOMIN
	'P'																	, ; //X7_TIPO
	'N'																	, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																	, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo DYA_LOJDES
//
aAdd( aSX7, { ;
	'DYA_LOJDES'														, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SA1->A1_NOME'														, ; //X7_REGRA
	'DYA_NOMDES'														, ; //X7_CDOMIN
	'P'																	, ; //X7_TIPO
	'S'																	, ; //X7_SEEK
	'SA1'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("SA1")+FwFldGet("DYA_CLIDES")+FwFldGet("DYA_LOJDES")'			, ; //X7_CHAVE
	'S'																	, ; //X7_PROPRI
	''																		} ) //X7_CONDIC


Return ( aSX7 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ R11DES   บ Autor ณGabriela Kamimoto   บ Data ณ  27/06/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Retorna a Descricao do Update                              ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ TMS11R117DES    												        ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function TMS11R117DES()
Local aRet := {}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ ESTRUTURA DO ARRAY aRET:                                             ณ
//รฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
//ณ aRet[01] - (C) Nome da Function                                      ณ
//ณ aRet[02] - (C) Descritivo do Update                                  ณ
//ณ aRet[03] - (L) Situacao para determinar se o Update ja foi executado ณ
//ณ aRet[04] - (C) Projeto L๓gico                                        ณ
//ณ aRet[05] - (C) Boletim T้cnico publicado no FTP(nome do arquivo)     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aAdd( aRet, "TMS11R117")
aAdd( aRet, "Tabela de Frete por Destinatแrio")
aAdd( aRet, AliasInDic("DY9") .Or. AliasInDic("DYA") )
aAdd( aRet, "TFHXDN" ) 
aAdd( aRet, ''        ) 

Return( aRet )          


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณTms117Hlp() บ Autor ณGabriela Kamimoto บ Data ณ  27/06/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Retorna os dados para atualizacao dos Helps                ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ TMS11R117										   				     ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Tms117Hlp()

PutHelp('PDY9_FILIAL',	{'C๓digo que identifica a filial da empre-sa usuแria do sistema.'},;
								{'Sucursal del sistema.'},;
								{'System branch.'},.F.)
                         

								 												
PutHelp('PDY9_TABFRE',	{'Neste campo ้ informado um c๓digo ','alfa-num้rico que passarแ  a identificar ',' a tabela '      ,;
								 'de frete em todo o sistema. Nใo ้ ','permitido incluir a mesma tabela de frete,',' tipo,'        ,;
								 'origem e destino mais de uma vez.',' Nem excluir uma tabela com conhecimento jแ'              ,;
								 'calculado com ela se o parโmetro ','"MV_CONTHIS" estiver com conte๚do igual .T..'}            ,;  
								{'En este campo se informa un codigo',' alfanumerico que pasara a  identificar  ','la tabla'       ,; 
								 'de flete en todo el sistema. No se',' permite incluir la misma tabla de flete,',' tipo, origen'  ,; 
								 'y destino mas de una vez. Ni ','borrar una tabla con conocimiento ','ya calculado con ella si el',;
								 'parametro "MV_CONTHIS" este con ','contenido igual.T..'},;
								{'Enter an alphanumeric code that ','will identify the fleet table in all',' system. It is not'    ,;
								 'allowed to add the same freight ','table, type, origin and destination ','more than once. Not' 	,;
								 'even delete a table with knowledge',' that has already been calculated with',' it if parameter' 	,;
								 'MV_CONTHIS is with',' content equal to.T..'},.F.)
                                         
PutHelp('PDY9_TIPTAB',	{'Tipo da tabela de frete selecionada.'},;
								{'Tipo de tabla de flete seleccionada.'},;
								{'Type of freight table'},.F.)      			
																																	 
PutHelp('PDY9_DESTIP',	{'Descri็ใo do tipo da tabela de ','frete. Serแ preenchido automaticamente',' ap๓s a digita็ใo do tipo da tabela de',' frete.'}			 ,;
								{'Descripcion del tipo de la ','tabla de flete. Se completara ','automaticamente luego de la digitacion',' del tipo de tabla de flete.'},;
								{'Description of type of freight ','table. It is automatically completed ','after entering freight table type.'},.F.)	                             

PutHelp('PDY9_DATDE',	{'Inicio da vigencia do contrato'},;
								{'Inicio de la vigencia del contrato.'},;
								{'Start of contract effective date.'},.F.)

PutHelp('PDY9_DATATE',	{'Final da vigencia do contrato.'},;
								{'Final de la vigencia del contrato.'},;
								{'End of contract effective date.'},.F.)
								 														 													
PutHelp('PDY9_MOEDA',	{'Identifica qual a moeda utilizada pela ','tabela de frete. Poderแ ser uma das 5 ','moedas vแlidas no sistema, conforme o ','cadastro de moedas.'},;
								{'Identifica que moneda es la utilizada ','por la tabla de flete. Podra ser una de',' las 5 monedas validas en el sistema, ','conforme el archivo de monedas.'},;
								{'Identifies which currency used by the ','freight table. It can be one of the 5 ','valid currencies in the system, ','according to currency register.'},.F.)

PutHelp('PDYA_FILIAL',	{'Filial do Sistema.'},;
								{'Sucursal del sistema.'},;
								{'System branch.'},.F.)

PutHelp('PDYA_TABFRE',	{'C๓digo da Tabela de Frete.'},;
								{'Codigo de la Tabla de Flete.'},;
								{'Code of freight table'},.F.)
								
PutHelp('PDYA_TIPTAB',	{'Tipo da tabela de frete selecionada.'},;
								{'Tipo de la Tabla de Flete.'},;
								{'Type of freight table'},.F.)

PutHelp('PDYA_CODPAS',	{'C๓digo do Componente da Tabela de Frete.'},;
   							{'Codigo del Componente',' de la tabla de Flete.'},;
								{'Code of Freight Table Component.'},.F.) 
								
PutHelp('PDYA_ITEM', 	{'Itens que relacionam os componentes de ','frete a uma tabela de frete.'},;
								{'Items que relacionan los componentes de ','flete con una tabla de frete.'},;
								{'Items that related the freight components',' to freight table.'},.F.) 

PutHelp('PDYA_CLIDES',	{'C๓digo do cliente a ter ','o perfil cadastrado.'},;
								{'Codigo del cliente a tener',' registrado el perfil.'},;
								{'Customer code to have the ','registered profile.'},.F.) 

PutHelp('PDYA_LOJDES',	{'Loja do cliente a ter o perfil ','cadastrado.'},;
								{'Tienda del cliente a tener registrado',' el perfil.'},;
								{'Customer store to have the registered',' profile.'},.F.) 

PutHelp('PDYA_NOMDES',	{'Nome do Destinatแrio.'},;
								{'Nombre del destinatario.'},;
								{'Name of recipient.'},.F.) 
							 																										 	
PutHelp('PDYA_VALOR',	{'Valor da faixa. Determina o valor ',',monetแrio a ser cobrado para esta ','faixa do componente do frete, no ','momento do cแlculo de Frete.'},;
								{'Valor del intervalo. Determina el valor','monetario a cobrar para este intervalo',' del componente del flete, en el ','momento del calculo de Flete.'},;
								{'Value range. Establishes monetary value',' to be collected for this range of  ','freight component, when ','calculating freight.'},.F.) 
								 																											  
PutHelp('PDYA_TIPVAL',	{'Indica o formato do cแlculo de frete. ','1 = Valor: O cแlculo de frete ้ feito ','sobre valor integral dos componentes.',;
								 '2 = Percentual s/ Frete O cแlculo de ','frete ้ feito sobre valor do percentual',' definido no campo "Valor" dos'       ,;
								 'componentes de frete at้ aquele ','momento. Ex: Tabela de Frete composta ','pelos componentes 01,02,03,09,04 e 05'  ,; 
								 'configurados nesta ordem e em que o ','componente 09 ้ calculado por ','"Cliente Destinatแrio". O cแlculo ','do percentual',; 
								 'do frete serแ feito nos ','componentes 01, 02 e 03.'},; 							  
								{'Indica el formato del calculo de flete.',' 1 = Valor El calculo de flete se ','realiza sobre valor integral de los ','componentes.' ,;
								 '2 = Porcentaje s/ Flete Ell calculo de ','flete se realiza sobre el valor ','porcentual definido en el campo ','"Valor" de los'	  ,;
								 'componentesd de flete hasta aquel momento.',' Ej: Tabla de Flete compuesta por ','01, 02, 03, 09, 04 y 05 ','configurados en este'  ,;
								 'orden y en el que el componente 09 se ','calcula por "Cliente Destinatario". El ','calculo del porcentaje del ','flete se realizara',;
								 'en los componentes 01, 02 y 03.'},;	
								{'Indicates the format of the calculation','of freight. 1 = Value: The calculation',' of freight is done on the full value ','of the components.',;
								 '2 = Percentage s / Freight. The shipping',' calculation is done on the percentage',' value set in the "Value" of ',;
								 'freight components so far. Ex: Table ','Shipping composed of components ','01, 02, 03, 09, 04 and 05 ',;
								 'and set in this order in which the ','component 09 is calculated by ','"Client Recipient". The calculation',' of the percentage ',;
								 'freight will be done on the ','components 01, 02 and 03.'},.F.)    
								
Return (.T.)

