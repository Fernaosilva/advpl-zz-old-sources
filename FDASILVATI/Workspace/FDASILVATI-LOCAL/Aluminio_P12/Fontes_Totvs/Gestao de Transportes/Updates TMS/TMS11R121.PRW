#INCLUDE "PROTHEUS.CH"
#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

/*                                             
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS11R121 ºAutor ³ Caio Murakami      º Data ³  20/08/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Atualizações referente as tabelas DAV,DAW,DAO e DAC        ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMS11R121  - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R121()
Local aRet      := { {}, {}, {}, {}, {}, {}, {} }

//Atualiza helps
TMSAtuHlp()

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
//³ aRet[08] - Array com os dados SX6                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aRet[1] := TMSAtuSX2()
aRet[2] := TMSAtuSIX()
aRet[3] := TMSAtuSX3()
aRet[4] := TMSAtuSX5()
aRet[5] := TMSAtuSX7()
//aRet[6] := TMSAtuSXA()
aRet[7] := TMSAtuSXB()

Return( aRet )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMSAtuSX2 º Autor ³ TOTVS Protheus     º Data ³  20/08/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX2 - Arquivos      ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMSAtuSX2   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMSAtuSX2()
Local aSX2      := {}

dbSelectArea( "SX2" )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

//
// Tabela DAO
//
aAdd( aSX2, { ;
	'DAO'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'DAO'+cEmpr															, ; //X2_ARQUIVO
	'Macros de Rastreador'											, ; //X2_NOME
	'Macros de Rastreador'											, ; //X2_NOMESPA
	'Tracker Macro'													, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																	, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																	, ; //X2_PYME
	'DAO_FILIAL+DAO_CODMAC'											}) //X2_UNICO

//
// Tabela DAQ
//
aAdd( aSX2, { ;
	'DAQ'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'DAQ'+cEmpr															, ; //X2_ARQUIVO
	'Itens de Config. de Macro'									, ; //X2_NOME
	'Items de Config. de Macro'									, ; //X2_NOMESPA
	'Macro Config. Items'											, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																	, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																	, ; //X2_PYME
	'DAQ_FILIAL+DAQ_CODMAC+DAQ_ITEM'								  })//X2_UNICO

//
// Tabela DAV
//
aAdd( aSX2, { ;
	'DAV'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'DAV'+cEmpr															, ; //X2_ARQUIVO
	'Posicionamento'													, ; //X2_NOME
	'Posicionamientos'												, ; //X2_NOMESPA
	'Positioning'														, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																	, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																	, ; //X2_PYME
	'DAV_IDMPOS'														  })//X2_UNICO

//
// Tabela DAW
//
aAdd( aSX2, { ;
	'DAW'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'DAW'+cEmpr															, ; //X2_ARQUIVO
	'Rastreador X Veículo'											, ; //X2_NOME
	'Rastreo vs. Vehiculo'											, ; //X2_NOMESPA
	'Tracker x Vehicle'												, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																	, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																	, ; //X2_PYME
	'DAW_FILIAL+DAW_CODVEI+DAW_ITEM'								  })//X2_UNICO 
	

//
// Tabela DAZ
//
aAdd( aSX2, { ;
	'DAZ'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'DAZ'+cEmpr															, ; //X2_ARQUIVO
	'Macro X Ocorrencias'											, ; //X2_NOME
	'Macro X Ocurrencias'											, ; //X2_NOMESPA
	'Macro X Events'													, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																	, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																	, ; //X2_PYME
	'DAZ_CODMAC+DAZ_CODOCO'											} ) //X2_UNICO



Return aClone( aSX2 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMSAtuSX3 º Autor ³ TOTVS Protheus     º Data ³  20/08/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMSAtuSX3   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMSAtuSX3()
Local aSX3      := {} 
Local cOrdem	 := ""

dbSelectArea("SX3")
SX3->( dbSetOrder(1) )

//Apaga antiga estrutura DAV
If SX3->( dbSeek("DAV") )
	While !SX3->( Eof() ) .And. SX3->X3_ARQUIVO == "DAV"
      RecLock("SX3", .F. )
      DbDelete()
      MsUnlock()   
   	SX3->( dbSkip() )
	EndDo
EndIf 

//
// Tabela DAO
//
aAdd( aSX3, { ;
	'DAO'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DAO_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DTR_FILIAL')[1]     									, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial do Sistema'														, ; //X3_DESCRIC
	'Sucursal de Sistema'													, ; //X3_DESCSPA
	'System Branch'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DAO'																		, ; //X3_ARQUIVO
	'02'																		, ; //X3_ORDEM
	'DAO_CODMAC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																			, ; //X3_TAMANHO
	0																			, ; //X3_DECIMAL
	'Cod. Macro'															, ; //X3_TITULO
	'Cod. Macro'															, ; //X3_TITSPA
	'Macro Code'															, ; //X3_TITENG
	'Codigo da macro'														, ; //X3_DESCRIC
	'Codigo de macro'														, ; //X3_DESCSPA
	'Macro Code'															, ; //X3_DESCENG
	'@!'																		, ; //X3_PICTURE
	'TmsAO05Vld()'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)		, ; //X3_USADO
	''																			, ; //X3_RELACAO
	''																			, ; //X3_F3
	1																			, ; //X3_NIVEL
	Chr(135) + Chr(128)													, ; //X3_RESERV
	''																			, ; //X3_CHECK
	''																			, ; //X3_TRIGGER
	''																			, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																			, ; //X3_OBRIGAT
	''																			, ; //X3_VLDUSER
	''																			, ; //X3_CBOX
	''																			, ; //X3_CBOXSPA
	''																			, ; //X3_CBOXENG
	''																			, ; //X3_PICTVAR
	''																			, ; //X3_WHEN
	''																			, ; //X3_INIBRW
	''																			, ; //X3_GRPSXG
	''																			, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DAO'																		, ; //X3_ARQUIVO
	'03'																		, ; //X3_ORDEM
	'DAO_DESMAC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	50																			, ; //X3_TAMANHO
	0																			, ; //X3_DECIMAL
	'Desc. Macro'															, ; //X3_TITULO
	'Desc. Macro'															, ; //X3_TITSPA
	'Macro Desc.'															, ; //X3_TITENG
	'Descrição da macro'													, ; //X3_DESCRIC
	'Descripcion de macro'												, ; //X3_DESCSPA
	'Macro Description'													, ; //X3_DESCENG
	'@!'																		, ; //X3_PICTURE
	''																			, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)		, ; //X3_USADO
	''																			, ; //X3_RELACAO
	''																			, ; //X3_F3
	1																			, ; //X3_NIVEL
	Chr(150) + Chr(128)													, ; //X3_RESERV
	''																			, ; //X3_CHECK
	''																			, ; //X3_TRIGGER
	''																			, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																			, ; //X3_OBRIGAT
	''																			, ; //X3_VLDUSER
	''																			, ; //X3_CBOX
	''																			, ; //X3_CBOXSPA
	''																			, ; //X3_CBOXENG
	''																			, ; //X3_PICTVAR
	''																			, ; //X3_WHEN
	''																			, ; //X3_INIBRW
	''																			, ; //X3_GRPSXG
	''																  			, ; //X3_FOLDER
	'N'																		} ) //X3_PYME


aAdd( aSX3, { ;
	'DAO'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'DAO_ATIVID'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Atividade'																, ; //X3_TITULO
	'Actividad'																, ; //X3_TITSPA
	'Activity'																, ; //X3_TITENG
	'Código da atividade'													, ; //X3_DESCRIC
	'Codigo de actividad'											, ; //X3_DESCSPA
	'Activity Code'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'TmsAO05Vld()'					 									, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'L3'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(148) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DAO'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'DAO_DESATI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	55																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc.Ativid.'															, ; //X3_TITULO
	'Desc.Activid'															, ; //X3_TITSPA
	'Activ. Desc.'															, ; //X3_TITENG
	'Descrição da atividade'												, ; //X3_DESCRIC
	'Descripcion de actividad'												, ; //X3_DESCSPA
	'Activity Description'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'If(!INCLUI,Posicione("SX5",1,xFilial("SX5")+"L3"+DAO->DAO_ATIVID, "X5DESCRI()" ), "")', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DAO'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'DAO_TIPAPO'														, ; //X3_CAMPO
	'C'																	, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo Apont.'														, ; //X3_TITULO
	'Tipo Apunte'														, ; //X3_TITSPA
	'Annot. Type'														, ; //X3_TITENG
	'Tipo Apontamento Ativid.'							 			, ; //X3_DESCRIC
	'Tipo de Activid. Apunte'										, ; //X3_DESCSPA
	'Type of Activ. Annotation'									, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'TmsAO05Vld()', ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)	, ; //X3_USADO
	'0'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)												, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'U'																	, ; //X3_PROPRI
	'N'																	, ; //X3_BROWSE
	'A'																	, ; //X3_VISUAL
	'R'																	, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'0=Nao utiliza;1=Inicio;2=Fim;3=Inicio/Fim'				, ; //X3_CBOX
	'0=No utilice;1=Inicio;2=Fin;3=Inicio/Fin'				, ; //X3_CBOXSPA
	'0=Do not used;1=Begin;2=End;3=Begin/End'					, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'!Empty(M->DAO_ATIVID)'											, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																	} ) //X3_PYME


//
// Tabela DAQ
//
aAdd( aSX3, { ;
	'DAQ'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DAQ_FILIAL'														, ; //X3_CAMPO
	'C'																	, ; //X3_TIPO
	TamSX3('DTR_FILIAL')[1] 										, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'															, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial do Sistema'												, ; //X3_DESCRIC
	'Sucursal de Sistema'											, ; //X3_DESCSPA
	'System Branch'													, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)	, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)													, ; //X3_RESERV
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
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DAQ'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DAQ_CODMAC'														, ; //X3_CAMPO
	'C'																	, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod. Macro'														, ; //X3_TITULO
	'Cod. Macro'														, ; //X3_TITSPA
	'Macro Code'														, ; //X3_TITENG
	'Código da macro'													, ; //X3_DESCRIC
	'Codigo de macro'													, ; //X3_DESCSPA
	'Macro Code'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(144)	, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)												, ; //X3_RESERV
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
	'N'																	} ) //X3_PYME

aAdd( aSX3, { ;
	'DAQ'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DAQ_ITEM'															, ; //X3_CAMPO
	'C'																	, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Item'																, ; //X3_TITULO
	'Item'																, ; //X3_TITSPA
	'Item'																, ; //X3_TITENG
	'Item Sequencial'													, ; //X3_DESCRIC
	'Item Secuencial'													, ; //X3_DESCSPA
	'Sequential Item'													, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)	, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(135) + Chr(128)												, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																	, ; //X3_BROWSE
	'V'																	, ; //X3_VISUAL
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
	'N'																	} ) //X3_PYME

aAdd( aSX3, { ;
	'DAQ'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'DAQ_CPOMAC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Campo Macro'															, ; //X3_TITULO
	'Campo Macro'															, ; //X3_TITSPA
	'Macro Field'															, ; //X3_TITENG
	'Campo config. de macro'												, ; //X3_DESCRIC
	'Campo config. de macro'												, ; //X3_DESCSPA
	'Macro Config. Field'													, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'TmsAO05Vld()'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DLC'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(135) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DAQ'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'DAQ_DESCPO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc. Campo'															, ; //X3_TITULO
	'Desc. Campo'															, ; //X3_TITSPA
	'Field Desc.'															, ; //X3_TITENG
	'Descrição do campo'													, ; //X3_DESCRIC
	'Descripcion de campo'													, ; //X3_DESCSPA
	'Field Description'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'If(!Inclui, TMSValField("DAQ->DAQ_CPOMAC",.F.,"DAQ_DESCPO")  , "" )'		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'V'																	, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	'TMSValField("DAQ->DAQ_CPOMAC",.F.,"DAQ_DESCPO")'		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DAQ'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'DAQ_TAMCPO'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tam. Campo'															, ; //X3_TITULO
	'Tam. Campo'															, ; //X3_TITSPA
	'Field Size'															, ; //X3_TITENG
	'Tamanho do campo'														, ; //X3_DESCRIC
	'Tamano del campo'														, ; //X3_DESCSPA
	'Field Size'															, ; //X3_DESCENG
	'99'																	, ; //X3_PICTURE
	'Positivo()'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DAQ'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'DAQ_POSINI'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Posic. Ini'															, ; //X3_TITULO
	'Posic. Ini'															, ; //X3_TITSPA
	'Init Posit'															, ; //X3_TITENG
	'Posição inicial do campo'												, ; //X3_DESCRIC
	'Posicion inicial de campo'												, ; //X3_DESCSPA
	'Field Initial Position'												, ; //X3_DESCENG
	'@E 999'																, ; //X3_PICTURE
	'Positivo() .And. TmsAO05Vld()'											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DAQ'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'DAQ_POSFIM'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Posic. Fim'															, ; //X3_TITULO
	'Posic. Fin'															, ; //X3_TITSPA
	'Final Posit'															, ; //X3_TITENG
	'Posição final do campo'												, ; //X3_DESCRIC
	'Posicion final de campo'												, ; //X3_DESCSPA
	'Field Final Position'													, ; //X3_DESCENG
	'@E 999'																, ; //X3_PICTURE
	'Positivo()'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'N'																		} ) //X3_PYME

//
// Tabela DAR
//   

aAdd( aSX3, { ;
	'DAR'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DAR_ENTIDA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Entidade'																, ; //X3_TITULO
	'Entidad'																, ; //X3_TITSPA
	'Entity'																, ; //X3_TITENG
	'Entidade'																, ; //X3_DESCRIC
	'Entidad'																, ; //X3_DESCSPA
	'Entity'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'HSPSX2'																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DAR'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'DAR_CODENT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	50																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod.Entidade'															, ; //X3_TITULO
	'Cod. Entidad'															, ; //X3_TITSPA
	'Entity Code'															, ; //X3_TITENG
	'Codigo da Entidade'													, ; //X3_DESCRIC
	'Codigo de la Entidad'													, ; //X3_DESCSPA
	'Entity Code'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'CC2DAR'																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DAR'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'DAR_PTOREF'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	50																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Pto. Refer'															, ; //X3_TITULO
	'Pto. Refer'															, ; //X3_TITSPA
	'Refer Point'															, ; //X3_TITENG
	'Ponto de referencia'													, ; //X3_DESCRIC
	'Punto de referencia'													, ; //X3_DESCSPA
	'Reference Point'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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

//
// Tabela DAV
//
aAdd( aSX3, { ;
	'DAV'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DAV_FILIAL'														, ; //X3_CAMPO
	'C'																	, ; //X3_TIPO
	TamSX3('DTR_FILIAL')[1] 										, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'															, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial do Sistema'												, ; //X3_DESCRIC
	'Sucursal del Sistema'											, ; //X3_DESCSPA
	'System Branch'													, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)	, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(128) + Chr(128)												, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																	, ; //X3_BROWSE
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
	'S'																	} ) //X3_PYME

aAdd( aSX3, { ;
	'DAV'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DAV_IDMPOS'														, ; //X3_CAMPO
	'C'																	, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'ID Msg Pos'														, ; //X3_TITULO
	'ID Pos Men'														, ; //X3_TITSPA
	'ID Msg Pos'														, ; //X3_TITENG
	'ID da Mensagem de Posici.'									, ; //X3_DESCRIC
	'Mensaje de Posici. ID'											, ; //X3_DESCSPA
	'Message ID Positioning'										, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(152)	, ; //X3_USADO
	'GetSX8Num("DAV","DAV_IDMPOS")'								, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)												, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																	, ; //X3_BROWSE
	'V'																	, ; //X3_VISUAL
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
	'N'																	} ) //X3_PYME

aAdd( aSX3, { ;
	'DAV'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DAV_CODVEI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DA3_COD')[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod.Veiculo'															, ; //X3_TITULO
	'Cod.Vehiculo'															, ; //X3_TITSPA
	'Vehicle Code'															, ; //X3_TITENG
	'Codigo do Veiculo'														, ; //X3_DESCRIC
	'Codigo del Vehiculo'													, ; //X3_DESCSPA
	'Vehicle Code'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio() .Or. ExistCpo("DA3",M->DAV_CODVEI,1)'							, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DA3'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(135) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DAV'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'DAV_FILORI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DTR_FILORI')[1] 																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fil. Origem'															, ; //X3_TITULO
	'Suc. Origen'															, ; //X3_TITSPA
	'Orig. Branch'															, ; //X3_TITENG
	'Filial de Origem'														, ; //X3_DESCRIC
	'Sucursal de Origen'													, ; //X3_DESCSPA
	'Origin Branch'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DAV'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'DAV_VIAGEM'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DTQ_VIAGEM')[1]											, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Viagem'																, ; //X3_TITULO
	'Viaje'																	, ; //X3_TITSPA
	'Trip'																	, ; //X3_TITENG
	'Codigo da Viagem'														, ; //X3_DESCRIC
	'Codigo de Viaje'														, ; //X3_DESCSPA
	'Trip Code'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DAV'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'DAV_PLACA'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DA3_PLACA')[1]																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Placa'																	, ; //X3_TITULO
	'Matricula'																, ; //X3_TITSPA
	'Lic. Plate'															, ; //X3_TITENG
	'Placa do Veiculo'														, ; //X3_DESCRIC
	'Matricula del Vehiculo'												, ; //X3_DESCSPA
	'Vechicle License Plate'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'IF(!INCLUI,POSICIONE("DA3",1,XFILIAL("DA3")+DAV->DAV_CODVEI,"DA3->DA3_PLACA"),"")', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'V'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	'POSICIONE("DA3",1,XFILIAL("DA3")+DAV->DAV_CODVEI,"DA3->DA3_PLACA")'	, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DAV'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'DAV_MODVEI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DA3_DESC')[1]																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Modelo'																, ; //X3_TITULO
	'Modelo'																, ; //X3_TITSPA
	'Model'																	, ; //X3_TITENG
	'Modelo do veículo'														, ; //X3_DESCRIC
	'Modelo del vehiculo'													, ; //X3_DESCSPA
	'Vehicle Model'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'IF(!INCLUI,POSICIONE("DA3",1,XFILIAL("DA3")+DAV->DAV_CODVEI,"DA3->DA3_DESC"),"")', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'V'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	'POSICIONE("DA3",1,XFILIAL("DA3")+DAV->DAV_CODVEI,"DA3->DA3_DESC")'		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DAV'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'DAV_DATPOS'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Dt. Posic.'															, ; //X3_TITULO
	'Fch Posic.'															, ; //X3_TITSPA
	'Posic. Dt'																, ; //X3_TITENG
	'Data do Posicionamento'												, ; //X3_DESCRIC
	'Fecha de Posicion'														, ; //X3_DESCSPA
	'Positioning Date'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DAV'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'DAV_HORPOS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Hora Posic.'															, ; //X3_TITULO
	'Hora Posic.'															, ; //X3_TITSPA
	'Posic. Time'															, ; //X3_TITENG
	'Hora do Posicionamento'												, ; //X3_DESCRIC
	'Hora de la Posicion'													, ; //X3_DESCSPA
	'Positioning Time'														, ; //X3_DESCENG
	'@R 99:99'																, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DAV'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'DAV_LATITU'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	20																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Latitude'																, ; //X3_TITULO
	'Latitud'																, ; //X3_TITSPA
	'Latitude'																, ; //X3_TITENG
	'Latitude'																, ; //X3_DESCRIC
	'Latitud'																, ; //X3_DESCSPA
	'Latitude'																, ; //X3_DESCENG
	'999.99999'																, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'DAV'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'DAV_LONGIT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	20																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Longitude'																, ; //X3_TITULO
	'Longitud'																, ; //X3_TITSPA
	'Longitude'																, ; //X3_TITENG
	'Longitude'																, ; //X3_DESCRIC
	'Longitud'																, ; //X3_DESCSPA
	'Longitude'																, ; //X3_DESCENG
	'999.99999'									  							, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DAV'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'DAV_VELOCI'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	6																			, ; //X3_TAMANHO
	2																			, ; //X3_DECIMAL
	'Velocidade'															, ; //X3_TITULO
	'Velocidad'																, ; //X3_TITSPA
	'Speed'																	, ; //X3_TITENG
	'Velocidade Km/H'														, ; //X3_DESCRIC
	'Velocidad Km/H'														, ; //X3_DESCSPA
	'Speed Km/H'															, ; //X3_DESCENG
	'@E 999.99'															, ; //X3_PICTURE
	'Positivo()'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DAV'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'DAV_IGNICA'														, ; //X3_CAMPO
	'C'																	, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Ignicao'															, ; //X3_TITULO
	'Ignicion'															, ; //X3_TITSPA
	'Ignition'															, ; //X3_TITENG
	'Ignicao'															, ; //X3_DESCRIC
	'Ignicion'															, ; //X3_DESCSPA
	'Ignition'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("012")'													, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)	, ; //X3_USADO
	'"2"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)												, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																	, ; //X3_BROWSE
	'A'																	, ; //X3_VISUAL
	'R'																	, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'0=Desligada;1=Ligada;2=Não identificada'					, ; //X3_CBOX
	'0=De;1=Vinculada;2=No identificado'						, ; //X3_CBOXSPA
	'0=Off;1=On;2=Unidentified'									, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																	} ) //X3_PYME

aAdd( aSX3, { ;
	'DAV'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'DAV_CODMAC'														, ; //X3_CAMPO
	'C'																	, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cód Macro'															, ; //X3_TITULO
	'Cod Macro'															, ; //X3_TITSPA
	'Macro Code'														, ; //X3_TITENG
	'Código da macro'													, ; //X3_DESCRIC
	'Codigo de la macro'												, ; //X3_DESCSPA
	'Macro Code'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)	, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DAO'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)												, ; //X3_RESERV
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DAV'																	, ; //X3_ARQUIVO
	'15'																	, ; //X3_ORDEM
	'DAV_DESMAC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	50																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc Macro'															, ; //X3_TITULO
	'Desc Macro'															, ; //X3_TITSPA
	'Macro Desc'															, ; //X3_TITENG
	'Descrição da macro'													, ; //X3_DESCRIC
	'Descripcion de la macro'												, ; //X3_DESCSPA
	'Macro Description'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'IF(!INCLUI,POSICIONE("DAO",1,XFILIAL("DAO")+DAV->DAV_CODMAC,"DAO->DAO_DESMAC"),"")', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'V'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	'POSICIONE("DAO",1,XFILIAL("DAO")+DAV->DAV_CODMAC,"DAO->DAO_DESMAC")'		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DAV'																	, ; //X3_ARQUIVO
	'16'																	, ; //X3_ORDEM
	'DAV_STATUS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Status Posic'															, ; //X3_TITULO
	'Estatus Posi'															, ; //X3_TITSPA
	'Posit Status'															, ; //X3_TITENG
	'Status do posicionamento'												, ; //X3_DESCRIC
	'Estatus de posicionamient'												, ; //X3_DESCSPA
	'Positioning Status'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("123")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Nao Processado;2=Processado com erro;3=Processado'					, ; //X3_CBOX
	'1=No Procesado;2=Procesado con error;3=Procesado'						, ; //X3_CBOXSPA
	'1=Not processed;2=Processed with error;3=Processed'					, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DAV'																	, ; //X3_ARQUIVO
	'17'																	, ; //X3_ORDEM
	'DAV_DETMSG'															, ; //X3_CAMPO
	'M'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Det. Mensag'															, ; //X3_TITULO
	'Det. Mensaj.'															, ; //X3_TITSPA
	'Msg. Details'															, ; //X3_TITENG
	'Detalhes da Mensagem'													, ; //X3_DESCRIC
	'Detalles del mensaje'													, ; //X3_DESCSPA
	'Message Details'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DAV'																	, ; //X3_ARQUIVO
	'18'																	, ; //X3_ORDEM
	'DAV_MENSAG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	120																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Mensagem'																, ; //X3_TITULO
	'Mensaje'																, ; //X3_TITSPA
	'Message'																, ; //X3_TITENG
	'Mensagem'																, ; //X3_DESCRIC
	'Mensaje'																, ; //X3_DESCSPA
	'Message'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'IF(!INCLUI,DAV->DAV_DETMSG,"")'										, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'DAV->DAV_DETMSG'														, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DAV'																	, ; //X3_ARQUIVO
	'19'																	, ; //X3_ORDEM
	'DAV_DETPOS'															, ; //X3_CAMPO
	'M'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Det. Posici'															, ; //X3_TITULO
	'Det. Posic.'															, ; //X3_TITSPA
	'Pos. Details'															, ; //X3_TITENG
	'Detalhe do posicionamento'												, ; //X3_DESCRIC
	'Detalle de la posicion'												, ; //X3_DESCSPA
	'Positioning Details'													, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(214) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DAV'																	, ; //X3_ARQUIVO
	'20'																	, ; //X3_ORDEM
	'DAV_POSICI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	120																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Localizacao'															, ; //X3_TITULO
	'Ubicacion'																, ; //X3_TITSPA
	'Location'																, ; //X3_TITENG
	'Localizacao'															, ; //X3_DESCRIC
	'Ubicacion'																, ; //X3_DESCSPA
	'Location'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'IF(!INCLUI,DAV->DAV_DETPOS,"")'										, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'DAV->DAV_DETPOS'													, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																	} ) //X3_PYME

aAdd( aSX3, { ;
	'DAV'																	, ; //X3_ARQUIVO
	'21'																	, ; //X3_ORDEM
	'DAV_DETLOG'															, ; //X3_CAMPO
	'M'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Det. Log Err'															, ; //X3_TITULO
	'Det. Log Err'															, ; //X3_TITSPA
	'Err.Log.Det.'															, ; //X3_TITENG
	'Detalhes do log de erro'												, ; //X3_DESCRIC
	'Detalles del log de error'												, ; //X3_DESCSPA
	'Error log details'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DAV'																	, ; //X3_ARQUIVO
	'22'																	, ; //X3_ORDEM
	'DAV_LOGERR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	120																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Log de Erro'															, ; //X3_TITULO
	'Log de Error'															, ; //X3_TITSPA
	'Error Log'																, ; //X3_TITENG
	'Log de Erro'															, ; //X3_DESCRIC
	'Log de Error'															, ; //X3_DESCSPA
	'Error Log'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'IF(!INCLUI,DAV->DAV_DETLOG,"")'										, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'DAV->DAV_DETLOG'														, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DAV'																		, ; //X3_ARQUIVO
	'23'																		, ; //X3_ORDEM
	'DAV_TIPPOS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																			, ; //X3_TAMANHO
	0																			, ; //X3_DECIMAL
	'Tipo Posici'															, ; //X3_TITULO
	'Tipo Posici'															, ; //X3_TITSPA
	'Type Positi'															, ; //X3_TITENG
	'Tipo do Posicionamento'											, ; //X3_DESCRIC
	'Tipo de Posicionamiento'											, ; //X3_DESCSPA
	'Type of Positioning'												, ; //X3_DESCENG
	'@!'																		, ; //X3_PICTURE
	'Pertence("123")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)		, ; //X3_USADO
	''																	 		, ; //X3_RELACAO
	''																			, ; //X3_F3
	1																			, ; //X3_NIVEL
	Chr(134) + Chr(128)													, ; //X3_RESERV
	''																			, ; //X3_CHECK
	''																			, ; //X3_TRIGGER
	''																			, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																			, ; //X3_OBRIGAT
	''																			, ; //X3_VLDUSER
	'1=GPRS Memória;2=GPRS Atual;3=Satelital'						, ; //X3_CBOX
	'1=GPRS Memória;2=GPRS Corriente;3=Satelital'				, ; //X3_CBOXSPA
	'1=Memory GPRS;2=Current GPRS;3=Satelital'					, ; //X3_CBOXENG
	''													  						, ; //X3_PICTVAR
	''																			, ; //X3_WHEN
	''																			, ; //X3_INIBRW
	''																			, ; //X3_GRPSXG
	''																			, ; //X3_FOLDER
	'N'																		} ) //X3_PYME


//
// Tabela DAW
//
aAdd( aSX3, { ;
	'DAW'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DAW_FILIAL'														, ; //X3_CAMPO
	'C'																	, ; //X3_TIPO
	TamSX3('DTR_FILIAL')[1]											, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'															, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial do Sistema'												, ; //X3_DESCRIC
	'Sucursal del Sistema'											, ; //X3_DESCSPA
	'System Branch'													, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)	, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)												, ; //X3_RESERV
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
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																	} ) //X3_PYME

aAdd( aSX3, { ;
	'DAW'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DAW_ITEM'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Item'																	, ; //X3_TITULO
	'Item'																	, ; //X3_TITSPA
	'Item'																	, ; //X3_TITENG
	'Item sequencial'														, ; //X3_DESCRIC
	'Item secuencial'														, ; //X3_DESCSPA
	'Sequential Item'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DAW'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DAW_CODVEI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DA3_COD')[1]																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod. Veiculo'															, ; //X3_TITULO
	'Cod Vehiculo'															, ; //X3_TITSPA
	'Vehicle Code'															, ; //X3_TITENG
	'Código do veículo'														, ; //X3_DESCRIC
	'Codigo de vehiculo'													, ; //X3_DESCSPA
	'Vehicle Code'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("DA3")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DA3'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DAW'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'DAW_IDRAS'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'ID Rastre'																, ; //X3_TITULO
	'ID Rastreo'															, ; //X3_TITSPA
	'Tracker ID'															, ; //X3_TITENG
	'Identificador do rastre'												, ; //X3_DESCRIC
	'Identificador de rastreo'												, ; //X3_DESCSPA
	'Tracker Identifier'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistChav("DAW")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DAW'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'DAW_CODRAS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('A2_COD')[1]																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod. Rastre'															, ; //X3_TITULO
	'Cod. Rastre'															, ; //X3_TITSPA
	'Tracker Cd'															, ; //X3_TITENG
	'Código do fabricante'													, ; //X3_DESCRIC
	'Codigo del fabricante'													, ; //X3_DESCSPA
	'Manufacturer Code'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio() .Or. ExistCpo("SA2")'											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SA2RAS'																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(151) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'001'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DAW'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'DAW_LOJRAS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('A2_LOJA')[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Loja Rastre'															, ; //X3_TITULO
	'Tienda Rast'															, ; //X3_TITSPA
	'Tracker Stor'															, ; //X3_TITENG
	'Loja do fabricante'													, ; //X3_DESCRIC
	'Tienda del fabricante'													, ; //X3_DESCSPA
	'Manufacturer Store'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio() .Or. OMS060Fabr()'												, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(151) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'002'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DAW'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'DAW_NOMRAS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nome Rastre'															, ; //X3_TITULO
	'Nombre Rastr'															, ; //X3_TITSPA
	'Tracker Name'															, ; //X3_TITENG
	'Nome do fabricante'													, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	'Manufacturer Name'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'If(!Inclui,Posicione("SA2",1, xFilial("SA2")+DAW->DAW_CODRAS+DAW->DAW_LOJRAS,"A2_NOME"),"")', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'Posicione("SA2",1,xFilial("SA2")+DAW->DAW_CODRAS+DAW->DAW_LOJRAS,"A2_NOME")', ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DAW'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'DAW_CGCRAS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('A2_CGC')[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'CPF/CNPJ'																, ; //X3_TITULO
	'RFC'																	, ; //X3_TITSPA
	'CPF/CNPJ'																, ; //X3_TITENG
	'CPF/CNPJ do fabricante'												, ; //X3_DESCRIC
	'RFC del fabricante'													, ; //X3_DESCSPA
	'Manufacturer CPF/CNPJ'													, ; //X3_DESCENG
	'@R 99.999.999/9999-99'													, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'If(!Inclui, Posicione("SA2", 1 , xFilial("SA2") + DAW->DAW_CODRAS + DAW->DAW_LOJRAS, "A2_CGC"),"")', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DAW'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'DAW_MSBLQL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Bloqueado'																, ; //X3_TITULO
	'Bloqueado'																, ; //X3_TITSPA
	'Blocked'																, ; //X3_TITENG
	'Rastreador bloqueado'													, ; //X3_DESCRIC
	'Rastreador bloqueado'													, ; //X3_DESCSPA
	'Blocked tracker'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'"2"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Sim;2=Não'															, ; //X3_CBOX
	'1=Si;2=No'																, ; //X3_CBOXSPA
	'1=Yes;2=No'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DAW'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'DAW_MSBLQD'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Dt. Bloqueio'															, ; //X3_TITULO
	'Fch Bloqueo'															, ; //X3_TITSPA
	'Block Date'															, ; //X3_TITENG
	'Data do bloqueio'														, ; //X3_DESCRIC
	'Fecha de bloqueo'														, ; //X3_DESCSPA
	'Block Date'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'N'																		} ) //X3_PYME

//
// Tabela SA2
//
aAdd( aSX3, { ;
	'SA2'																	, ; //X3_ARQUIVO
	'B6'																	, ; //X3_ORDEM
	'A2_SATIV1'															, ; //X3_CAMPO
	'C'																	, ; //X3_TIPO
	TamSX3('A2_SATIV1')[1]											, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Segmento 1'														, ; //X3_TITULO
	'Segmento 1'														, ; //X3_TITSPA
	'Segment 1'															, ; //X3_TITENG
	'Segmentacao de Ativid. 1'										, ; //X3_DESCRIC
	'Segmentacion Actividad 1'										, ; //X3_DESCSPA
	'Segmentation Activity 1'										, ; //X3_DESCENG
	'999999'																, ; //X3_PICTURE
	'ExistCpo("SX5","T3"+M->A2_SATIV1)'							, ; //X3_VALID
	Chr(128) + Chr(137) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(130) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)	, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'T3'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)												, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																	, ; //X3_BROWSE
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


//--Atualiza tabela DUA
DbSelectArea("SX3") 
DbSetOrder(1)
   
SX3->(MsSeek("DUA"+"Z",.T.))
SX3->(DbSkip(-1))
cOrdem  := Soma1(SX3->X3_ORDEM) 

//-- DUA
aAdd( aSX3, { ;
	'DUA'																	, ; //X3_ARQUIVO
	cOrdem																, ; //X3_ORDEM
	'DUA_IDMPOS'														, ; //X3_CAMPO
	'C'																	, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'ID Msg Pos'														, ; //X3_TITULO
	'ID Pos Men'														, ; //X3_TITSPA
	'ID Msg Pos'														, ; //X3_TITENG
	'ID da Mensagem de Posici.'									, ; //X3_DESCRIC
	'Mensaje de Posici. ID'											, ; //X3_DESCSPA
	'Message ID Positioning'										, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)	, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)												, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																	, ; //X3_BROWSE
	'V'																	, ; //X3_VISUAL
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
	'N'																	} ) //X3_PYME

//--Atualiza tabela DTW
DbSelectArea("SX3") 
DbSetOrder(1)
   
SX3->(MsSeek("DTW"+"Z",.T.))
SX3->(DbSkip(-1))
cOrdem  := Soma1(SX3->X3_ORDEM) 

//-- DTW
aAdd( aSX3, { ;
	'DTW'																	, ; //X3_ARQUIVO
	cOrdem																, ; //X3_ORDEM
	'DTW_IDMPOS'														, ; //X3_CAMPO
	'C'																	, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'ID Msg Pos'														, ; //X3_TITULO
	'ID Pos Men'														, ; //X3_TITSPA
	'ID Msg Pos'														, ; //X3_TITENG
	'ID da Mensagem de Posici.'									, ; //X3_DESCRIC
	'Mensaje de Posici. ID'											, ; //X3_DESCSPA
	'Message ID Positioning'										, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)	, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)												, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																	, ; //X3_BROWSE
	'V'																	, ; //X3_VISUAL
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
	'N'																	} ) //X3_PYME



//-- DAZ

aAdd( aSX3, { ;
	'DAZ'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DAZ_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DTR_FILIAL')[1]											, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial do Sistema'														, ; //X3_DESCRIC
	'Sucursal'																, ; //X3_DESCSPA
	'Branch of the System'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																	, ; //X3_BROWSE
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DAZ'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DAZ_CODMAC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod. Macro'														, ; //X3_TITULO
	'Cod. Macro'														, ; //X3_TITSPA
	'Macro Code'														, ; //X3_TITENG
	'Codigo da macro'													, ; //X3_DESCRIC
	'Codigo de macro'													, ; //X3_DESCSPA
	'Macro Code'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(129) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)	, ; //X3_USADO
	''																		, ; //X3_RELACAO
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
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DAZ'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DAZ_CODOCO'														, ; //X3_CAMPO
	'C'																	, ; //X3_TIPO
	TamSX3("DT2_CODOCO")[1]											, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod. Ocorre.'														, ; //X3_TITULO
	'Cod. Ocurre.'														, ; //X3_TITSPA
	'Occur. Code '														, ; //X3_TITENG
	'Codigo da Ocorrencia'											, ; //X3_DESCRIC
	'Codigo de Ocurrencia'											, ; //X3_DESCSPA
	'Occurrence Code '												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'TmsAO05Vld()'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)	, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DT2'																	, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)												, ; //X3_RESERV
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DAZ'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'DAZ_DESOCO'														, ; //X3_CAMPO
	'C'																	, ; //X3_TIPO
	TamSX3("DT2_DESCRI")[1]											, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc. Ocorre'														, ; //X3_TITULO
	'Desc. Ocurre'														, ; //X3_TITSPA
	'Event Desc.'														, ; //X3_TITENG
	'Descricao da Ocorrencia'										, ; //X3_DESCRIC
	'Descripcion de Ocurrencia'									, ; //X3_DESCSPA
	'Occurrence Description '										, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)	, ; //X3_USADO
	'IF(!INCLUI,POSICIONE("DT2",1,XFILIAL("DT2")+DAZ->DAZ_CODOCO,"DT2->DT2_DESCRI"),"")', ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)												, ; //X3_RESERV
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DAZ'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'DAZ_SERTMS'														, ; //X3_CAMPO
	'C'																	, ; //X3_TIPO
	TamSX3("DT2_SERTMS")[1]											, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Serv.Transp'														, ; //X3_TITULO
	'Serv.Transp'														, ; //X3_TITSPA
	'Transp.Serv.'														, ; //X3_TITENG
	'Servico de Transporte'											, ; //X3_DESCRIC
	'Servic. de Transporte'											, ; //X3_DESCSPA
	'Transport Service'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''					  													, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)	, ; //X3_USADO
	'',																	 ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)												, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																	, ; //X3_BROWSE
	'V'																	, ; //X3_VISUAL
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DAZ'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'DAZ_DESSVT'														, ; //X3_CAMPO
	'C'																	, ; //X3_TIPO
	TamSX3("DT2_DESSVT")[1]											, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc.Sv.Tran'														, ; //X3_TITULO
	'Desc.Sv.Tran'														, ; //X3_TITSPA
	'TranSv.Desc'														, ; //X3_TITENG
	'Desc.Servico Transporte'										, ; //X3_DESCRIC
	'Desc.Servicio Transporte'										, ; //X3_DESCSPA
	'Transport Service Desc.'										, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'If(!Inclui,TMSValField("DAZ->DAZ_SERTMS",.F.,"DAZ_DESSVT"),"")'		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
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
	'N'																		} ) //X3_PYME


Return aClone( aSX3 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMSAtuSIX º Autor ³ TOTVS Protheus     º Data ³  20/08/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SIX - Indices       ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMSAtuSIX   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMSAtuSIX()
Local aSIX      := {}

dbSelectArea("SIX")
dbSetOrder(1)

//Apaga índices DAV
If SIX->( dbSeek("DAV") )
	While !SIX->( Eof() ) .And. SIX->INDICE == "DAV"
    	RecLock("SIX",.F.)
    	dbDelete()
    	MsUnlock()
    	SIX->( dbSkip() )
	EndDo
EndIf

//
// Tabela DAO
//
aAdd( aSIX, { ;
	'DAO'																		, ; //INDICE
	'1'																		, ; //ORDEM
	'DAO_FILIAL+DAO_CODMAC'												, ; //CHAVE
	'Cod. Macro'															, ; //DESCRICAO
	'Cod. Macro'															, ; //DESCSPA
	'Macro Code'															, ; //DESCENG
	'S'																		, ; //PROPRI
	''																			, ; //F3
	''																			, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'DAO'																		, ; //INDICE
	'2'																		, ; //ORDEM
	'DAO_FILIAL+DAO_DESMAC'												, ; //CHAVE
	'Desc. Macro'															, ; //DESCRICAO
	'Desc. Macro'															, ; //DESCSPA
	'Macro Desc.'															, ; //DESCENG
	'S'																		, ; //PROPRI
	''																			, ; //F3
	''																			, ; //NICKNAME
	'S'																		} ) //SHOWPESQ


aAdd( aSIX, { ;
	'DAO'																		, ; //INDICE
	'3'																		, ; //ORDEM
	'DAO_FILIAL+DAO_ATIVID'												, ; //CHAVE
	'Atividade'																, ; //DESCRICAO
	'Actividad'																, ; //DESCSPA
	'Activity'																, ; //DESCENG
	'S'																		, ; //PROPRI
	'L3'																		, ; //F3
	''																			, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela DAQ
//
aAdd( aSIX, { ;
	'DAQ'																		, ; //INDICE
	'1'																		, ; //ORDEM
	'DAQ_FILIAL+DAQ_CODMAC+DAQ_ITEM'									, ; //CHAVE
	'Cod. Macro + Item'													, ; //DESCRICAO
	'Cod. Macro + Item'													, ; //DESCSPA
	'Macro Code + Item'													, ; //DESCENG
	'S'																		, ; //PROPRI
	'DAO'																		, ; //F3
	''																			, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'DAQ'																		, ; //INDICE
	'2'																		, ; //ORDEM
	'DAQ_FILIAL+DAQ_CPOMAC+DAQ_ITEM'									, ; //CHAVE
	'Campo Macro + Item'													, ; //DESCRICAO
	'Campo Macro + Item'													, ; //DESCSPA
	'Macro Field + Item'													, ; //DESCENG
	'S'																		, ; //PROPRI
	''																			, ; //F3
	''																			, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela DAV
//
aAdd( aSIX, { ;
	'DAV'																		, ; //INDICE
	'1'																		, ; //ORDEM
	'DAV_FILIAL+DAV_IDMPOS'												, ; //CHAVE
	'Sequencia'																, ; //DESCRICAO
	'Secuencia'																, ; //DESCSPA
	'Sequence'																, ; //DESCENG
	'S'																		, ; //PROPRI
	'XXX'																		, ; //F3
	''																			, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'DAV'																		, ; //INDICE
	'2'																		, ; //ORDEM
	'DAV_FILIAL+DAV_CODVEI+DAV_FILORI+DAV_VIAGEM'				, ; //CHAVE
	'Cod.Veiculo + Fil. Origem + Viagem'							, ; //DESCRICAO
	'Cod.Vehiculo + Suc. Origen + Viaje'							, ; //DESCSPA
	'Vehicle Code + Orig. Branch + Trip'							, ; //DESCENG
	'S'																		, ; //PROPRI
	'DA3+DL5+DTQ'															, ; //F3
	''																			, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'DAV'																		, ; //INDICE
	'3'																		, ; //ORDEM
	'DAV_FILIAL+DAV_FILORI+DAV_VIAGEM+DAV_CODVEI'				, ; //CHAVE
	'Fil. Origem + Viagem + Cod.Veiculo'							, ; //DESCRICAO
	'Suc. Origen + Viaje + Cod.Vehiculo'							, ; //DESCSPA
	'Orig. Branch + Trip + Vehicle Code'							, ; //DESCENG
	'S'																		, ; //PROPRI
	'DL5+DTQ+DA3'															, ; //F3
	''																			, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'DAV'																		, ; //INDICE
	'4'																		, ; //ORDEM
	'DAV_FILIAL+DTOS(DAV_DATPOS)+DAV_HORPOS+DAV_CODVEI'		, ; //CHAVE
	'Dt. Posic. + Hora Posic. + Cod.Veiculo'						, ; //DESCRICAO
	'Fch Posic. + Hora Posic. + Cod.Vehiculo'						, ; //DESCSPA
	'Posic. Dt + Posic. Time + Vehicle Code'						, ; //DESCENG
	'S'																		, ; //PROPRI
	'XXX+XXX+DA3'															, ; //F3
	''																	  		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela DAW
//
aAdd( aSIX, { ;
	'DAW'																		, ; //INDICE
	'1'																		, ; //ORDEM
	'DAW_FILIAL+DAW_CODVEI+DAW_ITEM'									, ; //CHAVE
	'Cod. Veiculo + Item'												, ; //DESCRICAO
	'Cod Vehiculo + Item'												, ; //DESCSPA
	'Vehicle Code + Item'												, ; //DESCENG
	'S'																		, ; //PROPRI
	'DA3'																		, ; //F3
	''																			, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'DAW'																		, ; //INDICE
	'2'																		, ; //ORDEM
	'DAW_FILIAL+DAW_IDRAS+DAW_CODRAS+DAW_LOJRAS'					, ; //CHAVE
	'ID Rastre + Cod. Rastre + Loja Rastre'						, ; //DESCRICAO
	'ID Rastreo + Cod. Rastre + Tienda Rast'						, ; //DESCSPA
	'Tracker ID + Tracker Cd + Tracker Stor'						, ; //DESCENG
	'S'																		, ; //PROPRI
	'XXX+SA2RAS'															, ; //F3
	''																			, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'DAW'																		, ; //INDICE
	'3'																		, ; //ORDEM
	'DAW_FILIAL+DAW_CODRAS+DAW_LOJRAS+DAW_CODVEI'				, ; //CHAVE
	'Cod. Rastre + Loja Rastre + Cod. Veiculo'					, ; //DESCRICAO
	'Cod. Rastre + Tienda Rast + Cod Vehiculo'					, ; //DESCSPA
	'Tracker Cd + Tracker Stor + Vehicle Code'					, ; //DESCENG
	'S'																		, ; //PROPRI
	'SA2RAS+DA3'															, ; //F3
	''																			, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

 
//
// Tabela DAZ
//
aAdd( aSIX, { ;
	'DAZ'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'DAZ_FILIAL+DAZ_CODMAC+DAZ_CODOCO'										, ; //CHAVE
	'Filial+Cod. Macro+Cod. Ocorre.'										, ; //DESCRICAO
	'Sucursal+Cod. Macro+Cod. Ocurr'										, ; //DESCSPA
	'Branch+Macro Code+Event Code'											, ; //DESCENG
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ


Return aClone( aSIX )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMSAtuSX6 º Autor ³ TOTVS Protheus     º Data ³  20/08/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX6 - Parâmetros    ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMSAtuSX6   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMSAtuSX6()
Local aSX6      := {}


Return aClone( aSX6 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMSAtuSX7 º Autor ³ TOTVS Protheus     º Data ³  20/08/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX7 - Gatilhos      ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMSAtuSX7   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMSAtuSX7()
Local aSX7      := {}

//
// Campo DAO_ATIVID
//
aAdd( aSX7, { ;
	'DAO_ATIVID'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'X5DESCRI()'															, ; //X7_REGRA
	'DAO_DESATI'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SX5'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("SX5")+"L3"+M->DAO_ATIVID'										, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC   
	

//
// Campo DAQ_CPOMAC
//
aAdd( aSX7, { ;
	'DAQ_CPOMAC'														, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'TMSValField("DAQ_CPOMAC" , .F. )'							, ; //X7_REGRA
	'DAQ_DESCPO'														, ; //X7_CDOMIN
	'P'																	, ; //X7_TIPO
	'N'																	, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																	, ; //X7_PROPRI
	''																		} ) //X7_CONDIC   
	
aAdd( aSX7, { ;
	'DAQ_CPOMAC'														, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'AO05Trigg()'														, ; //X7_REGRA
	'DAQ_TAMCPO'														, ; //X7_CDOMIN
	'P'																	, ; //X7_TIPO
	'N'																	, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																	, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo DAW_CODRAS
//
aAdd( aSX7, { ;
	'DAW_CODRAS'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SA2->A2_LOJA'															, ; //X7_REGRA
	'DAW_LOJRAS'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SA2'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("SA2")+M->DAW_CODRAS'											, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC                              

//
// Campo DAW_LOJRAS
//
aAdd( aSX7, { ;
	'DAW_LOJRAS'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SA2->A2_NOME'															, ; //X7_REGRA
	'DAW_NOMRAS'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SA2'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("SA2") + FwFldGet("DAW_CODRAS") + FwFldGet("DAW_LOJRAS")'		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'DAW_LOJRAS'															, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'SA2->A2_CGC'															, ; //X7_REGRA
	'DAW_CGCRAS'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SA2'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("SA2") + FwFldGet("DAW_CODRAS") + FwFldGet("DAW_LOJRAS")'		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo DAW_MSBLQD
//
aAdd( aSX7, { ;
	'DAW_MSBLQD'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	"If(Empty(M->DAW_MSBLQD),'2','1')"										, ; //X7_REGRA
	'DAW_MSBLQL'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	''																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo DAW_MSBLQL
//
aAdd( aSX7, { ;
	'DAW_MSBLQL'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	"IF(M->DAW_MSBLQL=='1',dDataBase ,cTod(''))"							, ; //X7_REGRA
	'DAW_MSBLQD'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	''																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC


//
// Campo DAZ_CODOCO
//

aAdd( aSX7, { ;
	'DAZ_CODOCO'														, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'DT2->DT2_DESCRI'													, ; //X7_REGRA
	'DAZ_DESOCO'														, ; //X7_CDOMIN
	'P'																	, ; //X7_TIPO
	'S'																	, ; //X7_SEEK
	'DT2'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("DT2")+M->DAZ_CODOCO'								, ; //X7_CHAVE
	'S'																	, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'DAZ_CODOCO'														, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'DT2->DT2_SERTMS'														, ; //X7_REGRA
	'DAZ_SERTMS'														, ; //X7_CDOMIN
	'P'																	, ; //X7_TIPO
	'S'																	, ; //X7_SEEK
	'DT2'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("DT2")+M->DAZ_CODOCO'								, ; //X7_CHAVE
	'S'																	, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'DAZ_CODOCO'															, ; //X7_CAMPO
	'003'																	, ; //X7_SEQUENC
	'TMSValField("DT2->DT2_SERTMS",.F.,"DAZ_DESSVT")'							, ; //X7_REGRA
	'DAZ_DESSVT'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC


Return aClone( aSX7 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMSAtuSXA º Autor ³ TOTVS Protheus     º Data ³  20/08/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SXA - Pastas        ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMSAtuSXA   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMSAtuSXA()
Local aSXA      := {}


Return aClone( aSXA )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMSAtuSXB º Autor ³ TOTVS Protheus     º Data ³  20/08/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SXB - Consultas Pad ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMSAtuSXB   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMSAtuSXB()
Local aSXB      := {}

//
// Consulta DAO
//
aAdd( aSXB, { ;
	'DAO'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Macros de Viagem'														, ; //XB_DESCRI
	'Macros de Viaje'														, ; //XB_DESCSPA
	'Trip Macros'															, ; //XB_DESCENG
	'DAO'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DAO'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Filial + Código'														, ; //XB_DESCRI
	'Sucursal + Codigo'														, ; //XB_DESCSPA
	'Branch + Code'															, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DAO'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cod. Macro'															, ; //XB_DESCRI
	'Cod. Macro'															, ; //XB_DESCSPA
	'Macro Code'															, ; //XB_DESCENG
	'DAO_CODMAC'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DAO'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Desc. Macro'															, ; //XB_DESCRI
	'Desc. Macro'															, ; //XB_DESCSPA
	'Macro Desc.'															, ; //XB_DESCENG
	'DAO_DESMAC'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DAO'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'DAO->DAO_CODMAC'														} ) //XB_CONTEM

//
// Consulta SA2RAS
//
aAdd( aSXB, { ;
	'SA2RAS'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Fabricante Rastrea'													, ; //XB_DESCRI
	'Fabricante Rastrea'													, ; //XB_DESCSPA
	'Tracker Manufacturer'													, ; //XB_DESCENG
	'SA2'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SA2RAS'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'TmsA320SA2(,,.T.)'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SA2RAS'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'SA2->A2_COD'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SA2RAS'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'SA2->A2_LOJA'															} ) //XB_CONTEM



//
// Consulta CC2DAR
//
aAdd( aSXB, { ;
	'CC2DAR'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Municipios Referenci'													, ; //XB_DESCRI
	'Municipios Referenci'													, ; //XB_DESCSPA
	'Reference Cities'														, ; //XB_DESCENG
	'CC2'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DAR'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'TMSAO15CC2()'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2DAR'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'VAR_IXB'																} ) //XB_CONTEM


Return aClone( aSXB )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMSAtuSX5 º Autor ³ TOTVS Protheus     º Data ³  20/08/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX5 - Indices       ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMSAtuSX5   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMSAtuSX5()
Local aSX5      := {}

//
// Tabela T3
//
aAdd( aSX5, { ;
	'T3'																	, ; //X5_TABELA
	'000099'																, ; //X5_CHAVE
	'Gerenciamento de risco'												, ; //X5_DESCRI
	'Gestión de Riesgos'												, ; //X5_DESCSPA
	'Risk Management'												} ) //X5_DESCENG


Return aClone( aSX5 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMSAtuSX1 º Autor ³ TOTVS Protheus     º Data ³  20/08/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX1 - Perguntas     ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMSAtuSX1   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMSAtuSX1()
Local aSX1      := {}

Return aClone( aSX1 )



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSAtuHlp ³ Autor ³Jefferson Tomaz        ³ Data ³ 08.Abr.09³±±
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

PutHelp('PDAO_ATIVID',{'Se houver atividade vinculada a macro,',' informe aqui seu código. ',;
                       'É importante vincular atividades para ','as viagens serem atualizadas conforme',' o recebimento da macro'},;
			  			 	 {'Si hay actividad vinculada a macro, ','informe aqui su codigo. ',;
			  				  'Es importante vincular actividades para',' que los viajes se actualicen de acuerdo',' con la recepcion de la macro '},;
                      {'If there is event associated to a macro,',' enter its code here. ',;
							  'It is important to associate events to the',' trips so they can be updated according',' to the macro receipt. '},.T.)  

PutHelp('PDAO_CODMAC',{'Informe o código da macro de viagem '},;
			  				 {'Informe el codigo de la macro de viaje '},;
							 {'Enter code of trip macro '},.T.)							
															

PutHelp('PDAZ_FILIAL',{'Informe a filial do sistema'},;
						  	 {'Informe la sucursal del sistema'},;
							 {'Inform system branch'},.T.)  

PutHelp('PDAZ_CODOCO',{'Informe o código da ocorrencia. ',',É permitido apenas uma ocorrencia  ',;
							   'para cada serviço de transporte.'},;
			  				  {'Introduzca el código de la incidencia.','Se permite sólo una ocurrencia para ',;
			  			  	   'cada enlace.'},;
							  {'Enter the code of the occurrence.','It is allowed only one occurrence for',;
							   ' each shuttle.'},.T.)

PutHelp('PDAZ_DESOCO',{'Informe a descrição da ocorrencia'},;
			  				  {'Escriba una descripción de la ocurrencia '},;
							  {'Enter a description of the occurrence '},.T.)

PutHelp('PDAZ_CODMAC',{'Informe o código da macro de viagem.'},;
			  				  {'Introducir el código de la macro de viajes.'},;
							  {'Enter the code of the macro travel.'},.T.) 
							  
PutHelp('PDAZ_SERTMS',{'Informe o serviço de transporte.'},;
			  				  {'Dile a servicio de transporte.'},;
							  {'Tell shuttle service.'},.T.)  
							  
PutHelp('PDAZ_DESSVT',{'Informe a descrição do serviço de ','transporte.'},;
			  				  {'Introduzca la descripción del ','servicio de transporte.'},;
							  {'Enter the description of the ','transport service.'},.T.)


PutHelp('PDAO_TIPAPO',{'Informar se é o início ou fim do ','apontamento de uma atividade. ','Exemplo: Para algumas atividades como',;
                       'Refeição ou Descanso, deve-se indicar ','se a macro vinculada é de Início ou Fim ','de Refeição/Descanso.'},;
			  			 	 {'Indique si es el inicio o fin ','designación de una actividad. ','Ejemplo: Para algunas actividades como',;
			  				  ' Comer o descansar, hay que señalar',' si la macro está obligado a inicio o ','al final Comida / Rest.'},;
                      {'State whether it is the Begin or End',' appointment of an activity.','Example: For some activities like',;
							  ' Meal or rest, it should be pointed','if the macro is bound to Start or End',' Meal / Rest.'},.T.)  

PutHelp('SDAO_TIPAPO',{'Se houver atividade vinculada informar',' 1=Início,2=Fim ou 3=Início/Fim.      ',' Caso não haja atividade informar     ',;
                       ' 0=Não utiliza.                       ','                                      ','                                      '},;
			  			 	 {'Si hay actividad vinculada informar   ',' 1=Inicio,2=Fin o 3=Inicio/Fin.       ','Si no hay ningún informe de actividad ',;
			  				  ' 0=No utilice.                        ','                                      ','                                      '},;
                      {'If there is activity linked inform    ',' 1=Begin,2=End or 3=Begin/End.        ','If there is no activity report        ',;
							  ' 0=Do not used.                       ','                                      ','                                      '},.T.) 

PutHelp('PDAO_DESATI',{'Informar a descrição da atividade ','relacionada '},;
			  				 {'Informar la descripcion de la actividad',' relacionada '},;
							 {'Enter related event description '},.T.)	

   
PutHelp('PDAO_DESOCO',{'Informar a descrição da ocorrencia ','relacionada '},;
			  				 {'Informar la descripcion de la ocurrencia',' relacionada '},;
							 {'Enter related event description '},.T.)

PutHelp('PDAQ_CODMAC',{'Informar o código da macro vinculada    '},;
			  				 {'Informe el codigo de la macro vinculada '},;
							 {'Enter associated macro code '},.T.) 
							
							
PutHelp('PDAQ_CPOMAC',{' Informar qual campo irá ser configurado.','  01=Permite informar a filial do documento ;',' 02=Permite informar o numero do documento;  ',;
							  '03=Permite informar a quantidade de volumes;','  04=Permite informar notas de observações','05=Filial de origem da viagem','06=Numero da viagem','07=Filial atual' },;
			  				 {'Decir qué campo se establecerá.',' 01 = Permite informar a la rama del documento; ','02=Permite indicar el número del documento; ',;
			  				  ' 03=Permite reportar la cantidad de volúmenes,',' 04=Informar a las notas de las observaciones','05=Rama de origen del viaje','06=Número de viaje','07=Branch actual'},;
							 {'Enter associated macro code.',' 01 = Allows inform the branch of the document;',' 02=Lets tell the number of the document; ',;
							  ' 03=Enables report the amount of volumes,',' 04=To inform notes of observations','05=Branch of origin of journey','06=Number of trip','07=Current Branch'},.T.)

PutHelp('PDAQ_DESCPO',{'Informar a descrição do campo de ','configuracao de macro'},;
			  				 {'Informar la descripcion del campo de ','configuracion de macro'},;
			 				 {'Enter description of macro setting field'},.T.)  
				 
PutHelp('PDAQ_FILIAL',{'Informe a filial do sistema'},;
						  	 {'Informe la sucursal del sistema'},;
							 {'Inform system branch'},.T.)  

PutHelp('PDAQ_ITEM',{'Sequencia auto-numerica'},;
                    {'Secuencia autonumerica'},;
						  {'Auto-numeric sequence'},.T.)  
				
PutHelp('PDAQ_POSFIM',{'Posição final do campo da macro. O ','campo será calculado automaticamente,',' com base na posição inicial e no ','tamanho do campo.'},;
			  				 {'Posicion final del campo de la macro.',' El campo se calculara automaticamente,',' en base a la posicion inicial y ','al tamaño del campo'},;
						 	 {'Macro field final position. Field ','will be automatically calculated, based on',' the initial position and size of ','the field. '},.T.)  
				
PutHelp('PDAQ_POSINI',{'Posição inicial do campo da macro'},;
			 			 	 {'Posicion inicial del campo de la macro.'},;
							 {'Macro field initial position.'},.T.)  
				
PutHelp('PDAQ_TAMCPO',{'Tamanho do campo da macro '},;
			  				 {'Tamaño del campo de la macro '},;
			 				 {'Macro field size '},.T.)  
				
PutHelp('PDAR_PTOREF',{'Incluir o ponto de referência para ','a coordenada geográfica.'},;
		  	 			 	 {'Incluir elpunto de referencia para ','la coordenada geografica. '},;
			 				 {'Add the reference point for the ','geographic coordinate. '},.T.)  
				
PutHelp('PDAW_CGCRAS',{'Informar CPF/CNPJ da empresa ','fabricante do rastreador'},;
						  	 {'Informar RPF/RNPJ de la empresa ','fabricante del rastreador'},;
	  						 {'Enter tracker manufacturer CPF/CNPJ '},.T.)  
				
PutHelp('PDAW_CODRAS',{'Informar o código do fornecedor. A ','consulta esta filtrada pelo campo ','A2_FABRICA. Se o conteudo do A2_FABRICA',' for igual a 9 deverá aparecer como ','uma empresa de rastreamento.'},;
						  	 {'Informar el Codigo del proveedor La ','consulta esta filtrada por el campo ','A2_FABRICA. Si el conteido del ','A2_FABRICA es igual a 9 debera aparecer ','como una empresa de rastreamiento'},;
							 {'Enter supplier code. They query is ','filtered by field A2_FABRICA. If content','A2_FABRICA is equal to 9, it must be ','a tracker company. '},.T.)  
				
PutHelp('PDAW_CODVEI',{'Informar o codigo do veiculo'},;
		  				  	 {'Informar el codigo del vehiculo'},;
		 					 {'Enter vehicle code.  '},.T.)  
				
PutHelp('PDAW_FILIAL',{'Informe a filial do sistema '},;
						  	 {'Informe la sucursal del sistema'},;
	  						 {'Inform system branch  '},.T.)  
				
PutHelp('PDAW_IDRAS',{'Informar o codigo identificador do ','rastreador. '},;
						  	{'Informar el codigo identificador del',' rastreador.  '},;
							{'Enter the tracker identification code'},.T.)  
					
PutHelp('PDAW_ITEM',{'Item sequencial para identificar o ','rastreador'},;
		 				  {'Item secuencial para identificar el ','rastreador'},;
		 				  {'Sequence item to identify the tracker'},.T.)  
				
PutHelp('PDAW_LOJRAS',{'Informar a loja do fornecedor do ','rastreador. '},;
		 				  	 {'Informar la tienda del proveedor del',' rastreador '},;
		 		  			 {'Enter tracker supplier store. '},.T.)  
				
PutHelp('PDAW_MSBLQL',{'O campo informa se o rastreador esta',' bloqueado'},;
			 			 	 {'El campo indica si el rastreador se bloquea'},;
							 {'The field reports whether the tracker ','is locked'},.T.)  
				
PutHelp('PDAW_MSBLQD',{'Data do bloqueio'},;
			 			 	 {'Fecha del bloqueo.'},;
			 				 {'Block date'},.T.)  
				
PutHelp('PDAW_NOMRAS',{'Informar o nome do fabricante do ','rastreador'},;
			  				 {'Informar el nombre del fabricante del',' rastreador'},;
			  				 {'Enter tracker manufacturer name'},.T.)       
				
PutHelp('PDAV_CODMAC',{'Se houver macro vinculada, deve-se',' informar o código'},;
					   	 {'Si hay macro vinculado, se debe ','informar el codigo'},;
						 	 {'If a macro is attached, enter code'},.T.)  
						 	
PutHelp('PDAV_CODVEI',{'Informar o codigo do veiculo'},;
			 			    {'Informar el codigo del vehiculo'},;
			 			 	 {'Enter vehicle code'},.T.)    
			 			 	
PutHelp('PDAV_DATPOS',{'Informar a data da posicionamento',' do veículo'},;
			 				 {'Informe la fecha del posicionamiento',' del vehiculo.'},;
			 				 {'Enter vehicle positioning date'},.T.)   
			 				 
PutHelp('PDAV_DESMAC',{'Informar a descricao da macro ','vinculada'},;
 		     		 		 {'Informe la descripcion de la macro',' vinculada'},;
					  		 {'Enter attached macro description'},.T.)    
					  		 
PutHelp('PDAV_DETLOG',{'Se durante a atualizacao de viagem ','ocorrer algum erro, o mesmo deve ','ser gravado nesse campo'},;
					  		 {'Si durante la actualizacion de viaje ','ocurre algun error, el mismo debe ','ser grabado en ese campo'},;
					  		 {'If an error occurs while updating trip,',' save it in this field'},.T.)  
					  		 
PutHelp('PDAV_FILORI',{'Informar a filial de origem da viagem'},;
					  		 {'Informe la sucursal de origen del viaje'},;
					  		 {'Enter the trip origin branch'},.T.)    
					  		 
PutHelp('PDAV_FILIAL',{'Filial do Sistema'},;
					  		 {'Sucursal del Sistema.'},;
					  		 {'System Branch'},.T.)  
					  		 
PutHelp('PDAV_HORPOS',{'Informe o horario do posicionamento'},;
					   	 {'Informe el horario del posicionamiento'},;
					 		 {'Enter positioning time   '},.T.)   
					 		 
PutHelp('PDAV_IGNICA',{'Informa se a ignicao do veiculo esta ','ligada ou desligada '},;
					 		 {'Informa si el arranque del vehiculo esta',' prendido o apagado'},;
					  		 {'Enter whether vehicle ignition is on or ','off'},.T.)   
					  		 
PutHelp('PDAV_LATITU',{'Latitude da posicao atual do veiculo'},;
					  		 {'Latitud de la posicion actual del vehiculo'},;
    						 {'Current vehicle position latitude'},.T.)   
    						 
PutHelp('PDAV_LOGERR',{'Se durante a atualizacao de viagem ','ocorrer algum erro, o mesmo deve ser',' gravado nesse campo'},;
					 		 {'Si durante la actualizacion de viaje ','ocurre algun error, el mismo debe ser',' grabado en ese campo'},;
							 {'If an error occurs while updating trip,',' save it in this field'},.T.) 	  
							 					
PutHelp('PDAV_LONGIT',{'Longitude da posicao atual do veiculo'},;
							 {'Longitud la posicion actual del vehiculo'},;
					 		 {'Current vehicle position longitude'},.T.)  
					 		 			
PutHelp('PDAV_MENSAG',{'Mensagem recebida pelo rastreador, ','pode ser tanto um texto livre como uma',' mensagem de macro'},;
							 {'Mensaje recibido por el rastreador, ','puede ser tanto un texto libre como un ','mensaje de macro.'},;
						 	{'Message received by the tracker.',' It can be either a free text or ','a macro message'},.T.) 
						 	
PutHelp('PDAV_PLACA', {'Informar a placa do veículo'},;
							 {'Informe la matricula del vehiculo   '},;
							 {'Enter vehicle license plate     '},.T.) 
							 
PutHelp('PDAV_POSICI',{'O campo exibe o conteudo do campo ','"Detalhes do posicionamento"'},;
							 {'El campo muestra el contenido del campo',' "Detalles del posicionamiento"'},;
							 {'The field displays the content of ','Positioning Details field'},.T.)  
							 
PutHelp('PDAV_IDMPOS',{'Sequencia do posicionamento do ','veiculo e viagem'},;
				 			 {'Secuencia del posicionamiento del ','vehiculo y viaje'},;
							 {'Position sequence of vehicle and trip'},.T.) 
							 
PutHelp('PDAV_STATUS',{'Exibe status da mensagem de ','posicionamento. 1=Nao Processado;',' 2=Processado com erro; 3=Processado.'},;
							 {'Muestra el estatus del mensaje de ','posicionamiento. 1=No Procesado; ','2=Procesado con error; 3=Procesado.'},;
							 {'Displays positioning message status.',' 1=Not Processed; 2=Processed with error','; 3=Processed.'},.T.) 
							 
PutHelp('PDAV_VELOCI',{'Informar a velocidade do veículo'},;
							 {'Informe la velocidad del vehiculo'},;
							 {'Enter vehicle speed'},.T.) 
							                                        
							 
PutHelp('PDAV_VIAGEM',{'Viagem associada ao veiculo'},;
							 {'Viaje asociado al vehiculo'},;
							 {'Trip associated to vehicle'},.T.)    
							 
							 
PutHelp('PDAV_TIPPOS',{'Deve-se informar a o tipo de tecnologia que o',' rastreador utiliza para emitir o ','posicionamento'},;
							 {'Usted debe informar el tipo de tecnología que',' rastreador usa para emitir ','posicionamiento'},;
							 {'You should inform the type of technology that',' crawler uses to issue ','positioning'},.T.)							 


PutHelp('PDUA_IDMPOS',{'Quando a origem do apontamento for do','  posicionamento recebido pelo  ',' rastreador de veículos, deve constar ',' nesse campo o identificador da ',' mensagem de posicionamento. '},;
							 {'Cuando la fuente de la nota es ',' recibida posicionamiento por los ',' vehículos de orugas, este campo debe ',' contener el identificador de ',' mensaje de posicionamiento.'},;
							 {' When the source of the note is ',' received positioning by crawler  ',' vehicles, this field should contain ',' the message identifier positioning.'},.T.)	
     
 
PutHelp('PDTW_IDMPOS',{'Quando a origem do apontamento for do','  posicionamento recebido pelo  ',' rastreador de veículos, deve constar ',' nesse campo o identificador da ',' mensagem de posicionamento. '},;
							 {'Cuando la fuente de la nota es ',' recibida posicionamiento por los ',' vehículos de orugas, este campo debe ',' contener el identificador de ',' mensaje de posicionamiento.'},;
							 {' When the source of the note is ',' received positioning by crawler  ',' vehicles, this field should contain ',' the message identifier positioning.'},.T.)	
   


PutHelp('PTMSAO0501',{'A posição inicial deve ser maior',' que a posição final do campo ','de macro anterior'},;
		  				  	{'A posição inicial deve ser maior ','que a posição final do campo ','de macro anterior'},;
		 					{'Start position must be greater ','than end position of the previous',' macro field'},.T.)   				
				
PutHelp('PTMSAO0502',{'Para se utilizar o configurador ','de macro deve-se haver no minimo ','um campo configurado'},;
		  				  	{'Para utilizarse el configurador ','de macro debe haber como minimo ','un campo configurado  '},;
							{'To use the macro configurator, ','at least one field must be configured '},.T.) 
			 
PutHelp('PTMSAO0503',{'Para utilizar a configuracao de macro,',' deve haver uma ocorrencia vinculada'},;
			  				{'Para utilizar la configuracion de macro,',' debe haber una ocurrencia vinculada'},;
			 				{'To use the macro configuration, an event',' must be attached'},.T.)  
				
PutHelp('PTMSAO0504',{'Registro não pode ser excluído, pois ','existem mensagens de posicionamento ','vinculadas a esse código de macro'},;
		  				  	{'Registro no puede excluirse, pues existen',' mensajes de posicionamiento vinculadas',' a este codigo de macro'},;
		 					{'Record cannot be deleted, because there ','are positioning messages attached to ','this macro code'},.T.)  
				
PutHelp('PTMSAO1001',{'Mensagens de posicionamento nao podem ','ser alteradas  '},;
						  	{'Mensajes de posicionamiento no pueden ','modificarse  '},;
		  					{'Positioning messages cannot be edited '},.T.)  
				
PutHelp('PTMSAO1002',{'Mensagens de posicionamento nao podem ','ser excluidas '},;
		  				  	{'Mensajes de posicionamiento no pueden ','borrarse'},;
							{'Positioning messages cannot be deleted '},.T.)  
																
PutHelp('PTMSAO1501',{'O primeiro dígito deve ser ','obrigatoriamente "0"  ( Zero ) ','ou "-"  ( Sinal Negativo ).'},;
		  				  	{'El primer digito debe ser ','obligatoriamente "0"  ( Cero ) ','o "-"  ( Senal Negativo ). '},;
		  					{'The first digit must necessarily be ','"0" (Zero) or "-"  (Negative Sign). '},.T.)  

PutHelp('STMSAO0501',{'Informe um valor maior que a posição ','final do campo de macro acima'},;
						  	{'Informe un valor superior a la posicion',' final del campo de macro anterior'},;
		  					{'Enter a value greater than the end ','position of the above macro field'},.T.) 

PutHelp('STMSAO0502',{'Escolha um item para o "Campo Macro"'},;
			 			 	{'Escolha um item para o "Campo Macro" '},;
							{'Chose an item for the Macro Field '},.T.)  
				
PutHelp('STMSAO0503',{'Preencha o campo Cod. Ocorren ','(DAZ_CODOCO) com uma ocorrência válida'},;
		  				  	{'Preencha o campo Cod. Ocorren ','(DAZ_CODOCO) com uma ocorrência válida '},;
			 				{'Fill out field Event Code ','(DAZ_CODOCO) with a valid event '},.T.)  
				       
PutHelp('STMSAO1501',{'Altere o primeiro dígito, ','respeitando o padrão definido. '},;
						  	{'Modifique el primer digito, ','respetando el estandar definido. '},;
							{'Change the first digit, respecting',' the established standard. '},.T.)  
				
				
Return NIL



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS11R121DES º Autor ³ TOTVS Protheus     º Data ³  20/08/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Retorna a Descricao do Update                              ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMS11R121DES   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R121DES()
Local aRet := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ESTRUTURA DO ARRAY aRET:                                             ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ aRet[01] - (C) Nome da Function                                      ³
//³ aRet[02] - (C) Descritivo do Update                                  ³
//³ aRet[03] - (L) Situacao para determinar se o Update ja foi executado ³
//³ aRet[04] - (C) Numero do Chamado / Numero do BOPS                    ³
//³ aRet[05] - (C) Boletim tecnico publicado no FTP (Nome do Arquivo)                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd( aRet, "TMS11R121")
aAdd( aRet, "Integração com Rastreadores - Open Tech")
aAdd( aRet, AliasInDic("DAZ") )
aAdd( aRet, "TGLV65 / 000000010802013" )
aAdd( aRet, "TMS_BT_Integração com Rastreadores(Open Tech)_DEL135" )

Return( aRet )

