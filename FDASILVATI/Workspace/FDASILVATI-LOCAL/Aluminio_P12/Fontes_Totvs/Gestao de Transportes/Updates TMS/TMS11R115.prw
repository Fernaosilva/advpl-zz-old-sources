#INCLUDE "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ                                                          
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS11R115 ³Autor  ³ Jefferson Tomaz      ³ Data ³ 06.Jun.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Criacao de campos para Romaneio de Entrega                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³BOPS      ³ 									                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaTMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function TMS11R115()     

Local aRet       := {{},{},{},{},{},{},{},{},{}}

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
//³ aRet[08] - Funcao especifica para ser executada durante o Update     ³
//³ aRet[09] - Array com os dados SX6                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ     

TMS11R115Des()

TMS115SX1()

aRet[1] := TMS115SX2()
aRet[2] := TMS115SIX()
aRet[3] := TMS115SX3()    
aRet[5] := TMS115SX7()
aRet[6] := TMS115SXA()
aRet[7] := TMS115SXB()

TMS115Hlp()

Return( aRet )          

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS115SX1 ³ Autor ³Jefferson Tomaz        ³ Data ³ 06.Jun.12³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza a tabela de perguntas SX1                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function TMS115SX1()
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
// Perguntas TMSR147
//
aAdd( aDados, {'TMSR147','01','Romaneio De ?','¿De Lista de Embarque ?','Packing List From ?','MV_CH1','C',6,0,0,'G','','mv_par01','','','','','','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aDados, {'TMSR147','02','Romaneio Ate ?','¿A Lista de Embarque ?','Packing List To ?','MV_CH2','C',6,0,0,'G','','mv_par02','','','','ZZZZZZ','','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aDados, {'TMSR147','03','Data De ?','¿De Fecha ?','Date From ?','MV_CH3','D',8,0,0,'G','','mv_par03','','','','20120101','','','','','','','','','','','','','','','','','','','','','','S','','','',''} )
aAdd( aDados, {'TMSR147','04','Data Ate ?','¿A Fecha ?','Date To ?','MV_CH4','D',8,0,0,'G','','mv_par04','','','','20120531','','','','','','','','','','','','','','','','','','','','','','S','','','',''} )


//
// Atualizando dicionário
//
dbSelectArea( "SX1" )
SX1->( dbSetOrder( 1 ) )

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
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS115SX2 ³ Autor ³Jefferson Tomaz        ³ Data ³ 06.Jun.12³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao do SX2                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS115SX2()
Local aSX2 := {}
Local cEmpr     := ""
Local cPath     := ""

dbSelectArea( "SX2" )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cPath := IIf( Right( AllTrim( cPath ), 1 ) <> "\", PadR( AllTrim( cPath ) + "\", Len( cPath ) ), cPath )
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

//
// Tabela DYB
//
If SX2->( !DbSeek("DYB") )
	aAdd( aSX2, { ;
		'DYB'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'DYB'+cEmpr															, ; //X2_ARQUIVO
		'Romaneio de Entrega'												, ; //X2_NOME
		'Lista de embarque de Entrega'										, ; //X2_NOMESPA
		'Packing List'														, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'E'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'DYB_FILIAL+DYB_NUMROM'												, ; //X2_UNICO
		'E'																		, ; //X2_MODOEMP
		'E'																		, ; //X2_MODOUN
		43																		} ) //X2_MODULO
EndIf

//
// Tabela DYC
//
If SX2->( !DbSeek("DYC") )
	aAdd( aSX2, { ;
		'DYC'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'DYC'+cEmpr															, ; //X2_ARQUIVO
		'Itens do Romaneio de Entrega'										, ; //X2_NOME
		'Items lista embarque Entrega'										, ; //X2_NOMESPA
		'Delivery Packing List Items'										, ; //X2_NOMEENG
		0																		, ; //X2_DELET
		'E'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'DYC_FILIAL+DYC_NUMROM+DYC_ITEM'									, ; //X2_UNICO
		'E'																		, ; //X2_MODOEMP
		'E'																		, ; //X2_MODOUN
		43																		} ) //X2_MODULO
EndIf

Return( aSX2 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS115SIX ³ Autor ³Jefferson Tomaz        ³ Data ³ 06.Jun.12³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza a chave do indice.                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS115SIX()
Local aSIX := {}

SIX->( DbSetOrder(1) )

//
// Tabela DUA
//
If SIX->( !DbSeek("DUAB") )
	aAdd( aSIX, { ;
		'DUA'																	, ; //INDICE
		'B'																		, ; //ORDEM
		'DUA_FILIAL+DUA_NUMROM'												, ; //CHAVE
		'Romaneio'																, ; //DESCRICAO
		'Lista Embaqu'														, ; //DESCSPA
		'Packing List'														, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ

EndIf

//
// Tabela DUD
//
If SIX->( !DbSeek("DUD7") )
	aAdd( aSIX, { ;
		'DUD'																	, ; //INDICE
		'7'																		, ; //ORDEM
		'DUD_FILIAL+DUD_FILDOC+DUD_DOC+DUD_SERIE+DUD_NUMROM'				, ; //CHAVE
		'Fil.Docto. + No.Docto. + Serie Docto. + Romaneio'				, ; //DESCRICAO
		'Suc.Docto. + No.Docto. + Serie Docto. +'							, ; //DESCSPA
		'Doc Branch + Doc.No. + Doc. Series +'								, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
EndIf

If SIX->( !DbSeek("DUD8") )
	aAdd( aSIX, { ;
		'DUD'																	, ; //INDICE
		'8'																		, ; //ORDEM
		'DUD_FILIAL+DUD_NUMROM'												, ; //CHAVE
		'Romaneio'																, ; //DESCRICAO
		'Lista Embaqu'														, ; //DESCSPA
		'Packing List'														, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
EndIf

If SIX->( !DbSeek("DUD9") )
	aAdd( aSIX, { ;
		'DUD'																	, ; //INDICE
		'9'																		, ; //ORDEM
		'DUD_FILIAL+DUD_FILORI+DUD_STATUS+DUD_NUMROM'						, ; //CHAVE
		'Fil.Origem + Status + Romaneio'									, ; //DESCRICAO
		'Suc.Origen + Estatus +'												, ; //DESCSPA
		'Orig.Branch + Status +'												, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
EndIf

//
// Tabela DYB
//
If SIX->( !DbSeek("DYB1") )
	aAdd( aSIX, { ;
		'DYB'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'DYB_FILIAL+DYB_NUMROM'												, ; //CHAVE
		'Romaneio'																, ; //DESCRICAO
		'Lista Embaqu'														, ; //DESCSPA
		'Packing List'														, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
EndIf
		
//
// Tabela DYC
//
If SIX->( !DbSeek("DYC1") )
	aAdd( aSIX, { ;
		'DYC'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'DYC_FILIAL+DYC_NUMROM+DYC_FILDOC+DYC_DOC+DYC_SERIE'				, ; //CHAVE
		'Romaneio + Fil.Docto. + No.Docto. + Serie Docto.'				, ; //DESCRICAO
		'Lista Embarq + Suc.Docto + No.Docto. + Serie Docto.'			, ; //DESCSPA
		'Packing List + Doc. Branch + Doc No. + Doc Series'				, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
EndIf

Return(aSIX)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS115SX3 ³ Autor ³Jefferson Tomaz       ³ Data ³ 06.Jun.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao do SX3                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS115SX3()

Local aSX3      := {}                                             
Local nTamFil	 := TamSX3("DT6_FILIAL")[1]

SX3->(DbSetOrder(2))

//
// Tabela DUA
//
If SX3->( !DbSeek("DUA_NUMROM") )
	aAdd( aSX3, { ;
		'DUA'																	, ; //X3_ARQUIVO
		'38'																	, ; //X3_ORDEM
		'DUA_NUMROM'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Romaneio'																, ; //X3_TITULO
		'Lista Embaqu'														, ; //X3_TITSPA
		'Packing List'														, ; //X3_TITENG
		'Numero do Romaneio'													, ; //X3_DESCRIC
		''																		, ; //X3_DESCSPA
		''																		, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'TMSA360Vld()'															, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'DYB'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(192)													, ; //X3_RESERV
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
EndIf
//
// Tabela DUD
//
If SX3->( !DbSeek("DUD_NUMROM") )
	aAdd( aSX3, { ;
		'DUD'																	, ; //X3_ARQUIVO
		'39'																	, ; //X3_ORDEM
		'DUD_NUMROM'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Romaneio'																, ; //X3_TITULO
		'Lista Embaqu'														, ; //X3_TITSPA
		'Packing List'														, ; //X3_TITENG
		'Numero do Romaneio'													, ; //X3_DESCRIC
		''																		, ; //X3_DESCSPA
		''																		, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)													, ; //X3_RESERV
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
EndIf
//
// Tabela DYB
//
If SX3->( !DbSeek("DYB_FILIAL") )
	aAdd( aSX3, { ;
		'DYB'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'DYB_FILIAL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		nTamFil																, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Filial'																, ; //X3_TITULO
		'Sucursal'																, ; //X3_TITSPA
		'Branch'																, ; //X3_TITENG
		'Filial do Sistema'													, ; //X3_DESCRIC
		'Sucursal del Sistema'												, ; //X3_DESCSPA
		'System Branch'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(192)													, ; //X3_RESERV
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
EndIf

If SX3->( !DbSeek("DYB_NUMROM") )
	aAdd( aSX3, { ;
		'DYB'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'DYB_NUMROM'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Romaneio'																, ; //X3_TITULO
		'Lista Embaqu'														, ; //X3_TITSPA
		'Packing List'														, ; //X3_TITENG
		'Numero do Romaneio'													, ; //X3_DESCRIC
		''																		, ; //X3_DESCSPA
		'Packing List Number'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
		'GetSX8Num("DYB","DYB_NUMROM")'										, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)													, ; //X3_RESERV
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
		'1'																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
EndIf

If SX3->( !DbSeek("DYB_DATGER") )
	aAdd( aSX3, { ;
		'DYB'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'DYB_DATGER'															, ; //X3_CAMPO
		'D'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Data Geracao'														, ; //X3_TITULO
		'Fch Generac.'														, ; //X3_TITSPA
		'Gener. Date'															, ; //X3_TITENG
		'Data da Geracao'														, ; //X3_DESCRIC
		'Fecha de Generacion'												, ; //X3_DESCSPA
		'Generation Date'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
		'dDataBase'															, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)													, ; //X3_RESERV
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
		'1'																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
EndIf

If SX3->( !DbSeek("DYB_HORGER") )
	aAdd( aSX3, { ;
		'DYB'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'DYB_HORGER'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		4																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Hora Geracao'														, ; //X3_TITULO
		'Hora Generac'														, ; //X3_TITSPA
		'Gener. Time'															, ; //X3_TITENG
		'Hora da Geracao'														, ; //X3_DESCRIC
		'Hora de Generacion'													, ; //X3_DESCSPA
		'Generation Time'														, ; //X3_DESCENG
		'@R 99:99'																, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
		'StrTran( Time(), ":" )'												, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)													, ; //X3_RESERV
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
		'1'																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
EndIf

If SX3->( !DbSeek("DYB_CODMOT") )
	aAdd( aSX3, { ;
		'DYB'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'DYB_CODMOT'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cd.Motorista'														, ; //X3_TITULO
		'Cd.Conductor'														, ; //X3_TITSPA
		'Driver Code'															, ; //X3_TITENG
		'Codigo do Motorista'												, ; //X3_DESCRIC
		'Codigo de Conductor'												, ; //X3_DESCSPA
		'Driver Code'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistCpo("DA4")'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'DA4'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)													, ; //X3_RESERV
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
		'1'																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
EndIf

If SX3->( !DbSeek("DYB_NOMMOT") )
	aAdd( aSX3, { ;
		'DYB'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'DYB_NOMMOT'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Motorista'															, ; //X3_TITULO
		'Conductor'															, ; //X3_TITSPA
		'Driver'																, ; //X3_TITENG
		'Nome do Motorista'													, ; //X3_DESCRIC
		'Nombre de Conductor'												, ; //X3_DESCSPA
		'Driver Name'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'If(Inclui,"",Posicione("DA4",1,xFilial("DA4")+DYB->DYB_CODMOT,"DA4_NOME"))', ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)													, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'S'																		, ; //X3_PROPRI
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
		'1'																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
EndIf

If SX3->( !DbSeek("DYB_TIPMOT") )
	aAdd( aSX3, { ;
		'DYB'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'DYB_TIPMOT'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tp.Motorista'														, ; //X3_TITULO
		'Tp.Conductor'														, ; //X3_TITSPA
		'Driver Type'															, ; //X3_TITENG
		'Tipo do Motorista'													, ; //X3_DESCRIC
		'Tipo de Conductor'													, ; //X3_DESCSPA
		'Driver Type'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'If(Inclui,"",Posicione("DA4",1,xFilial("DA4")+DYB->DYB_CODMOT,"DA4_TIPMOT"))', ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)													, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'S'																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'V'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		'1=Proprio;2=Terceiro;3=Agregado'									, ; //X3_CBOX
		'1=Propio;2=Tercero;3=Agregado'										, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		'1'																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
EndIf

If SX3->( !DbSeek("DYB_CODVEI") )
	aAdd( aSX3, { ;
		'DYB'																	, ; //X3_ARQUIVO
		'08'																	, ; //X3_ORDEM
		'DYB_CODVEI'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cod.Veiculo'															, ; //X3_TITULO
		'Cod.Vehiculo'														, ; //X3_TITSPA
		'Vehicle Code'														, ; //X3_TITENG
		'Codigo do Veiculo'													, ; //X3_DESCRIC
		'Codigo de Vehiculo'													, ; //X3_DESCSPA
		'Vehicle Code'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistCpo("DA3")'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'DA3'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)													, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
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
		'1'																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
EndIf

If SX3->( !DbSeek("DYB_MODVEI") )
	aAdd( aSX3, { ;
		'DYB'																	, ; //X3_ARQUIVO
		'09'																	, ; //X3_ORDEM
		'DYB_MODVEI'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		30																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Modelo'																, ; //X3_TITULO
		'Modelo'																, ; //X3_TITSPA
		'Model'																, ; //X3_TITENG
		'Modelo do Veiculo'													, ; //X3_DESCRIC
		'Modelo de Vehiculo'													, ; //X3_DESCSPA
		'Vehicle Model'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		"Iif(Inclui,'',Posicione('DA3',1,xFilial('DA3')+DYB->DYB_CODVEI,'DA3_DESC'))", ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)													, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'S'																		, ; //X3_PROPRI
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
		'1'																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
EndIf

If SX3->( !DbSeek("DYB_CODRB1") )
	aAdd( aSX3, { ;
		'DYB'																	, ; //X3_ARQUIVO
		'10'																	, ; //X3_ORDEM
		'DYB_CODRB1'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cod.1o.Reboq'														, ; //X3_TITULO
		'Cod.1o.Remol'														, ; //X3_TITSPA
		'Cd 1 TowTr'															, ; //X3_TITENG
		'Codigo do 1o.Reboque'												, ; //X3_DESCRIC
		'Codigo de 1o.Remolque'												, ; //X3_DESCSPA
		'Code of 1st Tow Truck'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Vazio() .Or. ExistCpo("DA3")'										, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'DA3'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)													, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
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
		'1'																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
EndIf

If SX3->( !DbSeek("DYB_MODRB1") )
	aAdd( aSX3, { ;
		'DYB'																	, ; //X3_ARQUIVO
		'11'																	, ; //X3_ORDEM
		'DYB_MODRB1'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		30																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Mod.1o.Reboq'														, ; //X3_TITULO
		'Mod.1o.Remol'														, ; //X3_TITSPA
		'Mod 1 TowTr'															, ; //X3_TITENG
		'Modelo do 1o.Reboque'												, ; //X3_DESCRIC
		'Modelo de 1o.Remolque'												, ; //X3_DESCSPA
		'Model of 1st Tow Truck'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		"If(Inclui,'',Posicione('DA3',1,xFilial('DA3')+DYB->DYB_CODRB1,'DA3_DESC'))", ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)													, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'S'																		, ; //X3_PROPRI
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
		'1'																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
EndIf

If SX3->( !DbSeek("DYB_CODRB2") )
	aAdd( aSX3, { ;
		'DYB'																	, ; //X3_ARQUIVO
		'12'																	, ; //X3_ORDEM
		'DYB_CODRB2'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cod.2o.Reboq'														, ; //X3_TITULO
		'Cod.2o.Remol'														, ; //X3_TITSPA
		'Cd 2 TowTr'															, ; //X3_TITENG
		'Codigo do 2o.Reboque'												, ; //X3_DESCRIC
		'Codigo de 2o.Remolque'												, ; //X3_DESCSPA
		'Code of 2nd Tow Truck'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Vazio() .Or. ExistCpo("DA3")'											, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'DA3'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)													, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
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
		'1'																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
EndIf

If SX3->( !DbSeek("DYB_MODRB2") )
	aAdd( aSX3, { ;
		'DYB'																	, ; //X3_ARQUIVO
		'13'																	, ; //X3_ORDEM
		'DYB_MODRB2'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		30																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Mod.2o.Reboq'														, ; //X3_TITULO
		'Mod.2o.Remol'														, ; //X3_TITSPA
		'Mod 2 TowTr'															, ; //X3_TITENG
		'Modelo do 2o.Reboque'												, ; //X3_DESCRIC
		'Modelo de 2o.Remolque'												, ; //X3_DESCSPA
		'Model of 2nd Tow Truck'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		"If(Inclui,'',Posicione('DA3',1,xFilial('DA3')+DYB->DYB_CODRB2,'DA3_DESC'))", ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)													, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'S'																		, ; //X3_PROPRI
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
		'1'																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
EndIf

If SX3->( !DbSeek("DYB_CODAJU") )
	aAdd( aSX3, { ;
		'DYB'																	, ; //X3_ARQUIVO
		'14'																	, ; //X3_ORDEM
		'DYB_CODAJU'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cd.Ajudante'															, ; //X3_TITULO
		'Cd.Ayudante'															, ; //X3_TITSPA
		'Assistant Cd'														, ; //X3_TITENG
		'Codigo do Ajudante'													, ; //X3_DESCRIC
		'Codigo de Ayudante'													, ; //X3_DESCSPA
		'Assistant Code'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistCpo("DAU")'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'DAU'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)													, ; //X3_RESERV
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
		'1'																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
EndIf

If SX3->( !DbSeek("DYB_NOMAJU") )
	aAdd( aSX3, { ;
		'DYB'																	, ; //X3_ARQUIVO
		'15'																	, ; //X3_ORDEM
		'DYB_NOMAJU'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		40																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Ajudante'																, ; //X3_TITULO
		'Ayudante'																, ; //X3_TITSPA
		'Assistant'															, ; //X3_TITENG
		'Nome do Ajudante'													, ; //X3_DESCRIC
		'Nombre de Ayudante'													, ; //X3_DESCSPA
		'Assistant Name'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'If(Inclui,"",Posicione("DAU",1,xFilial("DAU")+DYB->DYB_CODAJU,"DAU_NOME"))', ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)													, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'S'																		, ; //X3_PROPRI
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
		'1'																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
EndIf

If SX3->( !DbSeek("DYB_DATSAI") )
	aAdd( aSX3, { ;
		'DYB'																	, ; //X3_ARQUIVO
		'16'																	, ; //X3_ORDEM
		'DYB_DATSAI'															, ; //X3_CAMPO
		'D'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Data Saida'															, ; //X3_TITULO
		'Fech Salida'															, ; //X3_TITSPA
		'Output Date'															, ; //X3_TITENG
		'Data de Saida do Romaneio'											, ; //X3_DESCRIC
		'Fecha de Salida lista Emb'											, ; //X3_DESCSPA
		'Date of Pack.List Output'											, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)													, ; //X3_RESERV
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
		'2'																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
EndIf

If SX3->( !DbSeek("DYB_HORSAI") )
	aAdd( aSX3, { ;
		'DYB'																	, ; //X3_ARQUIVO
		'17'																	, ; //X3_ORDEM
		'DYB_HORSAI'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		4																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Hora Saida'															, ; //X3_TITULO
		'Hora Salida'															, ; //X3_TITSPA
		'Output Time'															, ; //X3_TITENG
		'Hora de Saida do Romaneio'											, ; //X3_DESCRIC
		'Hora de Salida lista Emba'											, ; //X3_DESCSPA
		'Time of Pack.List Output'											, ; //X3_DESCENG
		'@R 99:99'																, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)													, ; //X3_RESERV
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
		'2'																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
EndIf

If SX3->( !DbSeek("DYB_DATCHG") )
	aAdd( aSX3, { ;
		'DYB'																	, ; //X3_ARQUIVO
		'18'																	, ; //X3_ORDEM
		'DYB_DATCHG'															, ; //X3_CAMPO
		'D'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Data Chegada'														, ; //X3_TITULO
		'Fech Llegada'														, ; //X3_TITSPA
		'Arrival Date'														, ; //X3_TITENG
		'Data de Chegada do Romane'											, ; //X3_DESCRIC
		'Fecha Llegada lista embar'											, ; //X3_DESCSPA
		'Date of Pack.List Arrival'											, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)													, ; //X3_RESERV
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
		'2'																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
EndIf

If SX3->( !DbSeek("DYB_HORCHG") )
	aAdd( aSX3, { ;
		'DYB'																	, ; //X3_ARQUIVO
		'19'																	, ; //X3_ORDEM
		'DYB_HORCHG'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		4																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Hora Chegada'														, ; //X3_TITULO
		'Hora Llegada'														, ; //X3_TITSPA
		'Arrival Time'														, ; //X3_TITENG
		'Hora da Chegada do Romane'											, ; //X3_DESCRIC
		'Hora Llegada lista Embarq'											, ; //X3_DESCSPA
		'Time of Pack.List Arrival'											, ; //X3_DESCENG
		'@R 99:99'																, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)													, ; //X3_RESERV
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
		'2'																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
EndIf

If SX3->( !DbSeek("DYB_STATUS") )
	aAdd( aSX3, { ;
		'DYB'																	, ; //X3_ARQUIVO
		'20'																	, ; //X3_ORDEM
		'DYB_STATUS'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Status'																, ; //X3_TITULO
		'Estatus'																, ; //X3_TITSPA
		'Status'																, ; //X3_TITENG
		'Status do Romaneio'													, ; //X3_DESCRIC
		'Estatus Lista Embarque'												, ; //X3_DESCSPA
		'Packing List Status'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Pertence("123")'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
		'"1"'																	, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)													, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'S'																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		'1=Em Aberto;2=Em Transito;3=Encerrada'							, ; //X3_CBOX
		'1=En Abierto;2=En Transito;3=Encerrada'							, ; //X3_CBOXSPA
		'1=Pending;2=In Transit;3=Closed'									, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		'2'																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
EndIf
//
// Tabela DYC
//
If SX3->( !DbSeek("DYC_FILIAL") )
	aAdd( aSX3, { ;
		'DYC'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'DYC_FILIAL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		nTamFil																, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Filial'																, ; //X3_TITULO
		'Sucursal'																, ; //X3_TITSPA
		'Branch'																, ; //X3_TITENG
		'Filial do Sistema'													, ; //X3_DESCRIC
		'sucursal de Sistema'												, ; //X3_DESCSPA
		'System Branch'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(192)													, ; //X3_RESERV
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
		'033'																	, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
EndIf

If SX3->( !DbSeek("DYC_NUMROM") )
	aAdd( aSX3, { ;
		'DYC'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'DYC_NUMROM'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Romaneio'																, ; //X3_TITULO
		'Lista Embarq'														, ; //X3_TITSPA
		'Packing List'														, ; //X3_TITENG
		'Numero do Romaneio'													, ; //X3_DESCRIC
		'Numero Lista Embarque'												, ; //X3_DESCSPA
		'Packing List Number'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)													, ; //X3_RESERV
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
EndIf

If SX3->( !DbSeek("DYC_ITEM") )
	aAdd( aSX3, { ;
		'DYC'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'DYC_ITEM'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Item'																	, ; //X3_TITULO
		'Item'																	, ; //X3_TITSPA
		'Item'																	, ; //X3_TITENG
		'Item do Romaneio'													, ; //X3_DESCRIC
		'Item Lista Embarque'												, ; //X3_DESCSPA
		'Packing List Item'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(192)													, ; //X3_RESERV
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
EndIf

If SX3->( !DbSeek("DYC_FILDOC") )
	aAdd( aSX3, { ;
		'DYC'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'DYC_FILDOC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		nTamFil																, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Fil.Docto.'															, ; //X3_TITULO
		'Suc.Docto'															, ; //X3_TITSPA
		'Doc. Branch'															, ; //X3_TITENG
		'Filial do Documento'												, ; //X3_DESCRIC
		'Sucursal del Documento'												, ; //X3_DESCSPA
		'Document Branch'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		'TMSA147VCP("DYC_FILDOC")'											, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'DL6'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)													, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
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
		'033'																	, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
EndIf

If SX3->( !DbSeek("DYC_DOC") )
	aAdd( aSX3, { ;
		'DYC'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'DYC_DOC'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		TamSX3("DT6_DOC")[1]													, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'No.Docto.'															, ; //X3_TITULO
		'No.Docto.'															, ; //X3_TITSPA
		'Doc No.'																, ; //X3_TITENG
		'Numero do Documento'												, ; //X3_DESCRIC
		'Numero del Documento'												, ; //X3_DESCSPA
		'Document Number'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'TMSA147VCP("DYC_DOC")'												, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)													, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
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
		'018'																	, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
EndIf

If SX3->( !DbSeek("DYC_SERIE") )
	aAdd( aSX3, { ;
		'DYC'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'DYC_SERIE'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		TamSX3("DT6_SERIE")[1]												, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Serie Docto.'														, ; //X3_TITULO
		'Serie Docto.'														, ; //X3_TITSPA
		'Doc Series'															, ; //X3_TITENG
		'Serie do Documento'													, ; //X3_DESCRIC
		'Serie del Documento'												, ; //X3_DESCSPA
		'Document Series'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'TMSA147VCP("DYC_SERIE")'											, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)													, ; //X3_RESERV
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
EndIf

If SX3->( !DbSeek("DYC_NOMREM") )
	aAdd( aSX3, { ;
		'DYC'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'DYC_NOMREM'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		30																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Nome Remet.'															, ; //X3_TITULO
		'Nom Remit.'															, ; //X3_TITSPA
		'Sender Name'															, ; //X3_TITENG
		'Nome Remetente'														, ; //X3_DESCRIC
		'Nombre Remitente'													, ; //X3_DESCSPA
		'Sender Name'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
		'If(Inclui,"",Tmsa147RCp("DYC_NOMREM"))'							, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)													, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'S'																		, ; //X3_PROPRI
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
		'S'																		} ) //X3_PYME
EndIf

If SX3->( !DbSeek("DYC_NOMDES") )
	aAdd( aSX3, { ;
		'DYC'																	, ; //X3_ARQUIVO
		'08'																	, ; //X3_ORDEM
		'DYC_NOMDES'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		30																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Nome Dest.'															, ; //X3_TITULO
		'Nom Dest.'															, ; //X3_TITSPA
		'Dest Name'															, ; //X3_TITENG
		'Nome Destinatario'													, ; //X3_DESCRIC
		'Nombre Destinatario'												, ; //X3_DESCSPA
		'Recipient Name'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
		'If(Inclui,"",Tmsa147RCp("DYC_NOMDES"))'							, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)													, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'S'																		, ; //X3_PROPRI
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
		'S'																		} ) //X3_PYME
EndIf

If SX3->( !DbSeek("DYC_QTDVOL") )
	aAdd( aSX3, { ;
		'DYC'																	, ; //X3_ARQUIVO
		'09'																	, ; //X3_ORDEM
		'DYC_QTDVOL'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		5																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Qtde. Volume'														, ; //X3_TITULO
		'Ctd. Volumen'														, ; //X3_TITSPA
		'Vol Amt'																, ; //X3_TITENG
		'Qtde.de Volumes'														, ; //X3_DESCRIC
		'Ctd.de Volumenes'													, ; //X3_DESCSPA
		'Amt. Volumes'														, ; //X3_DESCENG
		'99999'																, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'If(Inclui,"",Posicione("DT6",1,xFilial("DT6")+DYC->DYC_FILDOC+DYC->DYC_DOC+DYC->DYC_SERIE,"DT6_QTDVOL"))', ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)													, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'S'																		, ; //X3_PROPRI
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
		'S'																		} ) //X3_PYME
EndIf

If SX3->( !DbSeek("DYC_PESO") )
	aAdd( aSX3, { ;
		'DYC'																	, ; //X3_ARQUIVO
		'10'																	, ; //X3_ORDEM
		'DYC_PESO'																, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		11																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Peso Real'															, ; //X3_TITULO
		'Peso Real'															, ; //X3_TITSPA
		'ActualWeight'														, ; //X3_TITENG
		'Peso Real'															, ; //X3_DESCRIC
		'Peso Real'															, ; //X3_DESCSPA
		'Actual Weight'														, ; //X3_DESCENG
		'@E 999,999.9999'														, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'If(Inclui,"",Posicione("DT6",1,xFilial("DT6")+DYC->DYC_FILDOC+DYC->DYC_DOC+DYC->DYC_SERIE,"DT6_PESO"))', ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)													, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'S'																		, ; //X3_PROPRI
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
		'S'																		} ) //X3_PYME
EndIf

If SX3->( !DbSeek("DYC_PESOM3") )
	aAdd( aSX3, { ;
		'DYC'																	, ; //X3_ARQUIVO
		'11'																	, ; //X3_ORDEM
		'DYC_PESOM3'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		11																		, ; //X3_TAMANHO
		4																		, ; //X3_DECIMAL
		'Peso Cubado'															, ; //X3_TITULO
		'Peso Cubicad'														, ; //X3_TITSPA
		'Cubic Weight'														, ; //X3_TITENG
		'Peso Cubado'															, ; //X3_DESCRIC
		'Peso Cubicado'														, ; //X3_DESCSPA
		'Cubic Weight'														, ; //X3_DESCENG
		'@E 999,999.9999'														, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'If(Inclui,"",Posicione("DT6",1,xFilial("DT6")+DYC->DYC_FILDOC+DYC->DYC_DOC+DYC->DYC_SERIE,"DT6_PESOM3"))', ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)													, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'S'																		, ; //X3_PROPRI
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
		'S'																		} ) //X3_PYME
EndIf

If SX3->( !DbSeek("DYC_VALMER") )
	aAdd( aSX3, { ;
		'DYC'																	, ; //X3_ARQUIVO
		'12'																	, ; //X3_ORDEM
		'DYC_VALMER'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		14																		, ; //X3_TAMANHO
		2																		, ; //X3_DECIMAL
		'Vlr.Mercad.'															, ; //X3_TITULO
		'Vlr.Mercad.'															, ; //X3_TITSPA
		'Goods Value'															, ; //X3_TITENG
		'Valor da Mercadoria'												, ; //X3_DESCRIC
		'Valor de Mercaderia'												, ; //X3_DESCSPA
		'Goods Value'															, ; //X3_DESCENG
		'@E 99,999,999,999.99'												, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'IF(INCLUI,"",POSICIONE("DT6",1,XFILIAL("DT6")+DYC->DYC_FILDOC+DYC->DYC_DOC+DYC->DYC_SERIE,"DT6_VALMER"))', ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)													, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'S'																		, ; //X3_PROPRI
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
		'S'																		} ) //X3_PYME
EndIf

If SX3->( !DbSeek("DYC_OBS") )
	aAdd( aSX3, { ;
		'DYC'																	, ; //X3_ARQUIVO
		'13'																	, ; //X3_ORDEM
		'DYC_OBS'																, ; //X3_CAMPO
		'M'																		, ; //X3_TIPO
		80																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Observacao'															, ; //X3_TITULO
		''																		, ; //X3_TITSPA
		''																		, ; //X3_TITENG
		'Observacao'															, ; //X3_DESCRIC
		''																		, ; //X3_DESCSPA
		''																		, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)													, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'S'																		, ; //X3_PROPRI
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
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
EndIf
                                                    
Return(aSX3)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS115SX7 ³ Autor ³Jefferson Tomaz        ³ Data ³ 06.Jun.12³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao do SX7                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS115SX7()
Local aSX7 := {}

SX7->( DbSetOrder(1) )

//
// Campo DYB_CODAJU
//
If SX7->( !DbSeek("DYB_CODAJU001") )
	aAdd( aSX7, { ;
		'DYB_CODAJU'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'DAU->DAU_NOME'														, ; //X7_REGRA
		'DYB_NOMAJU'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'S'																		, ; //X7_SEEK
		'DAU'																	, ; //X7_ALIAS
		1																		, ; //X7_ORDEM
		'xFilial()+M->DYB_CODAJU'											, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
EndIf

//
// Campo DYB_CODMOT
//
If SX7->( !DbSeek("DYB_CODMOT001") )
	aAdd( aSX7, { ;
		'DYB_CODMOT'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'DA4->DA4_NOME'														, ; //X7_REGRA
		'DYB_NOMMOT'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'S'																		, ; //X7_SEEK
		'DA4'																	, ; //X7_ALIAS
		1																		, ; //X7_ORDEM
		'xFilial("DA4")+M->DYB_CODMOT'										, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
EndIf

If SX7->( !DbSeek("DYB_CODMOT002") )
	aAdd( aSX7, { ;
		'DYB_CODMOT'															, ; //X7_CAMPO
		'002'																	, ; //X7_SEQUENC
		'DA4->DA4_TIPMOT'														, ; //X7_REGRA
		'DYB_TIPMOT'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
EndIf
//
// Campo DYB_CODRB1
//
If SX7->( !DbSeek("DYB_CODRB1001") )
	aAdd( aSX7, { ;
		'DYB_CODRB1'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'DA3->DA3_DESC'														, ; //X7_REGRA
		'DYB_MODRB1'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'S'																		, ; //X7_SEEK
		'DA3'																	, ; //X7_ALIAS
		1																		, ; //X7_ORDEM
		'xFilial()+M->DYB_CODRB1'											, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
EndIf
//
// Campo DYB_CODRB2
//
If SX7->( !DbSeek("DYB_CODRB2001") )
	aAdd( aSX7, { ;
		'DYB_CODRB2'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'DA3->DA3_DESC'														, ; //X7_REGRA
		'DYB_MODRB2'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'S'																		, ; //X7_SEEK
		'DA3'																	, ; //X7_ALIAS
		1																		, ; //X7_ORDEM
		'xFilial()+M->DYB_CODRB2'											, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
EndIf
//
// Campo DYB_CODVEI
//
If SX7->( !DbSeek("DYB_CODVEI001") )
	aAdd( aSX7, { ;
		'DYB_CODVEI'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'DA3->DA3_DESC'														, ; //X7_REGRA
		'DYB_MODVEI'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'S'																		, ; //X7_SEEK
		'DA3'																	, ; //X7_ALIAS
		1																		, ; //X7_ORDEM
		'xFilial()+M->DYB_CODVEI'											, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
EndIf
//
// Campo DYC_SERIE
//
If SX7->( !DbSeek("DYC_SERIE 001") )
	aAdd( aSX7, { ;
		'DYC_SERIE'															, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'DT6->DT6_QTDVOL'														, ; //X7_REGRA
		'DYC_QTDVOL'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'S'																		, ; //X7_SEEK
		'DT6'																	, ; //X7_ALIAS
		1																		, ; //X7_ORDEM
		'xFilial("DT6")+FwFldGet("DYC_FILDOC")+FwFldGet("DYC_DOC")+M->DYC_SERIE'	, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
EndIf

If SX7->( !DbSeek("DYC_SERIE 002") )
	aAdd( aSX7, { ;
		'DYC_SERIE'															, ; //X7_CAMPO
		'002'																	, ; //X7_SEQUENC
		'DT6->DT6_PESO'														, ; //X7_REGRA
		'DYC_PESO'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
EndIf

If SX7->( !DbSeek("DYC_SERIE 003") )
	aAdd( aSX7, { ;
		'DYC_SERIE'															, ; //X7_CAMPO
		'003'																	, ; //X7_SEQUENC
		'DT6->DT6_PESOM3'														, ; //X7_REGRA
		'DYC_PESOM3'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
EndIf

If SX7->( !DbSeek("DYC_SERIE 004") )
	aAdd( aSX7, { ;
		'DYC_SERIE'															, ; //X7_CAMPO
		'004'																	, ; //X7_SEQUENC
		'DT6->DT6_VALMER'														, ; //X7_REGRA
		'DYC_VALMER'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
EndIf

If SX7->( !DbSeek("DYC_SERIE 005") )
	aAdd( aSX7, { ;
		'DYC_SERIE'															, ; //X7_CAMPO
		'005'																	, ; //X7_SEQUENC
		'Posicione("SA1",1,xFilial("SA1")+DT6->DT6_CLIREM+DT6->DT6_LOJREM,"A1_NOME")', ; //X7_REGRA
		'DYC_NOMREM'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
EndIf

If SX7->( !DbSeek("DYC_SERIE 006") )
	aAdd( aSX7, { ;
		'DYC_SERIE'															, ; //X7_CAMPO
		'006'																	, ; //X7_SEQUENC
		'Posicione("SA1",1,xFilial("SA1")+DT6->DT6_CLIDES+DT6->DT6_LOJDES,"A1_NOME")', ; //X7_REGRA
		'DYC_NOMDES'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
EndIf

Return( aSX7)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS115SXA ³ Autor ³Jefferson Tomaz        ³ Data ³ 06.Jun.12³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao do SXA                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS115SXA()
Local aSXA := {}

SXA->( DbSetOrder(1) )

If SXA->( !DbSeek("DYB1") )

	aAdd( aSXA, { ;
		'DYB'																	, ; //XA_ALIAS
		'1'																		, ; //XA_ORDEM
		'Cadastrais'															, ; //XA_DESCRIC
		'De Registros'														, ; //XA_DESCSPA
		'Registration'														, ; //XA_DESCENG
		'S'																		} ) //XA_PROPRI
EndIf

If SXA->( !DbSeek("DYB2") )
	aAdd( aSXA, { ;
		'DYB'																	, ; //XA_ALIAS
		'2'																		, ; //XA_ORDEM
		'Operacoes'															, ; //XA_DESCRIC
		'Operaciones'															, ; //XA_DESCSPA
		'Operations'															, ; //XA_DESCENG
		'S'																		} ) //XA_PROPRI
EndIf
		
Return( aSXA )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS115SXB ³ Autor ³Jefferson Tomaz        ³ Data ³ 06.Jun.12³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao do SXB                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS115SXB()
Local aSXB := {}

SXB->( DbSetOrder(1) )                                                                                                                                
//
// Consulta DYB
//
If SXB->( !DbSeek("DYB   101DB") )
	aAdd( aSXB, { ;
		'DYB'																	, ; //XB_ALIAS
		'1'																		, ; //XB_TIPO
		'01'																	, ; //XB_SEQ
		'DB'																	, ; //XB_COLUNA
		'Romaneio de Entrega'												, ; //XB_DESCRI
		'List emb. de Entrega'												, ; //XB_DESCSPA
		'Delivery Pack. List'												, ; //XB_DESCENG
		'DYB'																	} ) //XB_CONTEM
EndIf

If SXB->( !DbSeek("DYB   20101") )
	aAdd( aSXB, { ;
		'DYB'																	, ; //XB_ALIAS
		'2'																		, ; //XB_TIPO
		'01'																	, ; //XB_SEQ
		'01'																	, ; //XB_COLUNA
		'Romaneio'																, ; //XB_DESCRI
		'Lista Embaqu'														, ; //XB_DESCSPA
		'Packing List'														, ; //XB_DESCENG
		''																		} ) //XB_CONTEM
EndIf

If SXB->( !DbSeek("DYB   40101") )
	aAdd( aSXB, { ;
		'DYB'																	, ; //XB_ALIAS
		'4'																		, ; //XB_TIPO
		'01'																	, ; //XB_SEQ
		'01'																	, ; //XB_COLUNA
		'Romaneio'																, ; //XB_DESCRI
		'Lista Embaqu'														, ; //XB_DESCSPA
		'Packing List'														, ; //XB_DESCENG
		'DYB_NUMROM'															} ) //XB_CONTEM
EndIf

If SXB->( !DbSeek("DYB   40102") )
	aAdd( aSXB, { ;
		'DYB'																	, ; //XB_ALIAS
		'4'																		, ; //XB_TIPO
		'01'																	, ; //XB_SEQ
		'02'																	, ; //XB_COLUNA
		'Data Geracao'														, ; //XB_DESCRI
		'Fch Generac.'														, ; //XB_DESCSPA
		'Generation Date'														, ; //XB_DESCENG
		'DYB_DATGER'															} ) //XB_CONTEM
EndIf

If SXB->( !DbSeek("DYB   40103") )
	aAdd( aSXB, { ;
		'DYB'																	, ; //XB_ALIAS
		'4'																		, ; //XB_TIPO
		'01'																	, ; //XB_SEQ
		'03'																	, ; //XB_COLUNA
		'Hora Geracao'														, ; //XB_DESCRI
		'Hora Generac'														, ; //XB_DESCSPA
		'Generation Time'														, ; //XB_DESCENG
		'DYB_HORGER'															} ) //XB_CONTEM
EndIf

If SXB->( !DbSeek("DYB   501  ") )
	aAdd( aSXB, { ;
		'DYB'																	, ; //XB_ALIAS
		'5'																		, ; //XB_TIPO
		'01'																	, ; //XB_SEQ
		''																		, ; //XB_COLUNA
		''																		, ; //XB_DESCRI
		''																		, ; //XB_DESCSPA
		''																		, ; //XB_DESCENG
		'DYB_NUMROM'															} ) //XB_CONTEM
EndIf

If SXB->( !DbSeek("DYB   601  ") )
	aAdd( aSXB, { ;
		'DYB'																	, ; //XB_ALIAS
		'6'																		, ; //XB_TIPO
		'01'																	, ; //XB_SEQ
		''																		, ; //XB_COLUNA
		''																		, ; //XB_DESCRI
		''																		, ; //XB_DESCSPA
		''																		, ; //XB_DESCENG
		'DYB->DYB_STATUS <> "1"'												} ) //XB_CONTEM
EndIf

Return(aSXB)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS115Hlp ³ Autor ³Jefferson Tomaz        ³ Data ³ 06.Jun.12³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza arquivo de Help                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS115Hlp()

Local aHelpPor := {}
Local aHelpSpa := {}
Local aHelpEng := {}

// ======================================================================
// TMSA147001
// ======================================================================
Aadd(aHelpPor,"Esta funcionalidade esta disponivel   ")
Aadd(aHelpPor,"somente para o Protheus Serie 3       ")

Aadd(aHelpSpa,"Esta funcionalidad esta a disposicion ")
Aadd(aHelpSpa,"unicamente para el Protheus Serie 3   ")

Aadd(aHelpEng,"This feature is available only on     ")
Aadd(aHelpEng,"Protheus Series 3                     ")

PutHelp("PTMSA147001",aHelpPor,aHelpEng,aHelpSpa,.T.)

// ======================================================================
// TMSA147002
// ======================================================================
aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}

Aadd(aHelpPor,"O registro nao pode ser deletado,     ")
Aadd(aHelpPor,"pois o mesmo nao se encotra em aberto.")

Aadd(aHelpSpa,"Este registro no puede borrarse, pues ")
Aadd(aHelpSpa,"no se encuentra abierto.              ")

Aadd(aHelpEng,"The record cannot be deleted, for it  ")
Aadd(aHelpEng,"is not pending.                       ")

PutHelp("PTMSA147002",aHelpPor,aHelpEng,aHelpSpa,.T.)

// ======================================================================
// TMSA147003
// ======================================================================
aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}

Aadd(aHelpPor,"Nao e possivel estornar o apontamento ")
Aadd(aHelpPor,"de saida do romaneio, pois existe     ")
Aadd(aHelpPor,"ocorrencia lacanda para o mesmo.      ")

Aadd(aHelpSpa,"No es posible revertir el apunte de   ")
Aadd(aHelpSpa,"salida de la lista de embarque, pues  ")
Aadd(aHelpSpa,"existe ocurrencia registrada para este") 

Aadd(aHelpEng,"You cannot reverse the packing list   ")
Aadd(aHelpEng,"departure annotation, because there   ")
Aadd(aHelpEng,"is an event entry for it.             ")

PutHelp("PTMSA147003",aHelpPor,aHelpEng,aHelpSpa,.T.)

// ======================================================================
// TMSA147004
// ======================================================================
aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}

Aadd(aHelpPor,"Nao e possivel registrar uma          ")
Aadd(aHelpPor,"ocorrencia para o romaneio em aberto. ")    

Aadd(aHelpSpa,"No es posible registrar una ocurrencia")
Aadd(aHelpSpa," para la lista de embarque pendiente. ")     

Aadd(aHelpEng,"You cannot record an event for a      ")
Aadd(aHelpEng,"pending packing list.                 ")

PutHelp("PTMSA147004",aHelpPor,aHelpEng,aHelpSpa,.T.)

// ======================================================================
// DYB_FILIAL
// ======================================================================
aHlpPor := {}
aAdd( aHlpPor, 'Filial do sistema' )

aHlpEng := {}
aAdd( aHlpEng, 'System Branch' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Sucursal del sistema' )

PutHelp( "PDYB_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )

// ======================================================================
// DYB_NUMROM
// ======================================================================
aHlpPor := {}
aAdd( aHlpPor, 'Código que indica o numero do Romaneio' )
aAdd( aHlpPor, 'de Carga' )

aHlpEng := {}
aAdd( aHlpEng, 'Code that indicates the Load Packing ' )
aAdd( aHlpEng, 'List number' )  

aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que indica el numero de lista ' )
aAdd( aHlpSpa, 'de embarque de carga ' )

PutHelp( "PDYB_NUMROM", aHlpPor, aHlpEng, aHlpSpa, .T. )

// ======================================================================
// DYB_DATGER
// ======================================================================
aHlpPor := {}
aAdd( aHlpPor, 'Data da criacao do Romaneio de Entrega' )
aHlpEng := {}
aAdd( aHlpEng, 'Date of Delivery Packing List' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de la creacion de la lista de ' )
aAdd( aHlpSpa, 'embarque de Entrega' )

PutHelp( "PDYB_DATGER", aHlpPor, aHlpEng, aHlpSpa, .T. )

// ======================================================================
// DYB_HORGER
// ======================================================================
aHlpPor := {}
aAdd( aHlpPor, 'Hora da geracao do Romaneio de Entrega' )

aHlpEng := {}
aAdd( aHlpEng, 'Delivery Packing List generation time' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Hora de la creacion de la lista de ' )
aAdd( aHlpSpa, 'embarque de Entrega' )

PutHelp( "PDYB_HORGER", aHlpPor, aHlpEng, aHlpSpa, .T. )

// ======================================================================
// DYB_CODMOT
// ======================================================================
aHlpPor := {}
aAdd( aHlpPor, 'Codigo do motorista relacionado ao' )
aAdd( aHlpPor, 'romaneio de entrega' )

aHlpEng := {}
aAdd( aHlpEng, 'Code of the driver associated with the ' )
aAdd( aHlpEng, 'delivery packing list' )  

aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del chofer relacionado con la ' )
aAdd( aHlpSpa, 'lista de embarque de entrega' )

PutHelp( "PDYB_CODMOT", aHlpPor, aHlpEng, aHlpSpa, .T. )

// ======================================================================
// DYB_NOMMOT
// ======================================================================
aHlpPor := {}
aAdd( aHlpPor, 'Nome do motorista vinculado ao Romaneio' )
aAdd( aHlpPor, 'de Entrega' )

aHlpEng := {}
aAdd( aHlpEng, 'Name of the driver associated with ' )
aAdd( aHlpEng, 'the delivery packing list' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del chofer vinculado a la lista ' )
aAdd( aHlpSpa, 'de embarque de entrega' )

PutHelp( "PDYB_NOMMOT", aHlpPor, aHlpEng, aHlpSpa, .T. )

// ======================================================================
// DYB_TIPMOT
// ======================================================================
aHlpPor := {}
aAdd( aHlpPor, 'Tipo do motorista vinculado ao Romaneio' )
aAdd( aHlpPor, 'de Entrega' )

aHlpEng := {}
aAdd( aHlpEng, 'Type of the driver associated with the ' )
aAdd( aHlpEng, 'delivery packing list' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Tipo del chofer vinculado a la lista ' )
aAdd( aHlpSpa, 'de embarque de entrega' )

PutHelp( "PDYB_TIPMOT", aHlpPor, aHlpEng, aHlpSpa, .T. )

// ======================================================================
// DYB_CODVEI
// ======================================================================
aHlpPor := {}
aAdd( aHlpPor, 'Codigo do veiculo principal vinculado ao' )
aAdd( aHlpPor, 'romaneio de entrega' )

aHlpEng := {}
aAdd( aHlpEng, 'Code of the vehicle associated with ' )
aAdd( aHlpEng, 'the delivery packing list' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del vehiculo principal ' )
aAdd( aHlpSpa, 'relacionado con la lista de embarque ' )
aAdd( aHlpSpa, 'de entrega' ) 

PutHelp( "PDYB_CODVEI", aHlpPor, aHlpEng, aHlpSpa, .T. )

// ======================================================================
// DYB_MODVEI
// ======================================================================
aHlpPor := {}
aAdd( aHlpPor, 'Descricacao do veiculo principal' )
aAdd( aHlpPor, 'vinculado ao romaneio de entrega' )

aHlpEng := {}
aAdd( aHlpEng, 'Description of the vehicle associated ' )
aAdd( aHlpEng, 'with the delivery packing list' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion del vehiculo principal ' )
aAdd( aHlpSpa, 'relacionado con la lista de embarque ' )
aAdd( aHlpSpa, 'de entrega' ) 

PutHelp( "PDYB_MODVEI", aHlpPor, aHlpEng, aHlpSpa, .T. )

// ======================================================================
// DYB_CODRB1
// ======================================================================
aHlpPor := {}
aAdd( aHlpPor, 'Codigo do 1º reboque vinculado ao' )
aAdd( aHlpPor, 'romaneio de entrega' )

aHlpEng := {}
aAdd( aHlpEng, 'Code of the first tow associated with ' )
aAdd( aHlpEng, 'the delivery packing list' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del 1º remolque vinculado a la ' )
aAdd( aHlpSpa, 'lista de embarque de entrega' )

PutHelp( "PDYB_CODRB1", aHlpPor, aHlpEng, aHlpSpa, .T. )

// ======================================================================
// DYB_MODRB1
// ======================================================================
aHlpPor := {}
aAdd( aHlpPor, 'Descricao do 1º reboque vinculado ao' )
aAdd( aHlpPor, 'romaneio de entrega' )

aHlpEng := {}
aAdd( aHlpEng, 'Description of the first tow ' )
aAdd( aHlpEng, 'associated with the delivery packing ' )
aAdd( aHlpEng, 'list' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion del 1º remolque vinculado ' )
aAdd( aHlpSpa, 'a la lista de embarque de entrega' )

PutHelp( "PDYB_MODRB1", aHlpPor, aHlpEng, aHlpSpa, .T. )

// ======================================================================
// DYB_CODRB2
// ======================================================================
aHlpPor := {}
aAdd( aHlpPor, 'Codigo do 2º reboque vinculado ao' )
aAdd( aHlpPor, 'romaneio de entrega' )

aHlpEng := {}
aAdd( aHlpEng, 'Code of the second tow associated to ' )
aAdd( aHlpEng, 'the delivery packing list' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del 2º remolque vinculado a la ' )
aAdd( aHlpSpa, 'lista de embarque de entrega' )

PutHelp( "PDYB_CODRB2", aHlpPor, aHlpEng, aHlpSpa, .T. )

// ======================================================================
// DYB_MODRB2
// ======================================================================
aHlpPor := {}
aAdd( aHlpPor, 'Descricao do 2º reboque vinculado ao' )
aAdd( aHlpPor, 'romaneio de entrega' )

aHlpEng := {}
aAdd( aHlpEng, 'Description of the second tow ' )
aAdd( aHlpEng, 'associated to the delivery packing list' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Descripciondel 2º remolque vinculado a ' )
aAdd( aHlpSpa, 'la lista de embarque de entrega' )

PutHelp( "PDYB_MODRB2", aHlpPor, aHlpEng, aHlpSpa, .T. )

// ======================================================================
// DYB_CODAJU
// ======================================================================
aHlpPor := {}
aAdd( aHlpPor, 'Codigo do ajudante vinculado ao romaneio' )
aAdd( aHlpPor, 'de entrega' )

aHlpEng := {}
aAdd( aHlpEng, 'Code of the assistant associated to ' )
aAdd( aHlpEng, 'the delivery packing list' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del ayudante vinculado a la ' )
aAdd( aHlpSpa, 'lista de embarque de entrega' )

PutHelp( "PDYB_CODAJU", aHlpPor, aHlpEng, aHlpSpa, .T. )

// ======================================================================
// DYB_NOMAJU
// ======================================================================
aHlpPor := {}
aAdd( aHlpPor, 'Nome do ajudante vinculado ao romaneio' )
aAdd( aHlpPor, 'de entrega' )

aHlpEng := {}
aAdd( aHlpEng, 'Name of the assistant associated to ' )
aAdd( aHlpEng, 'the delivery packing list' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del ayudante vinculado a la ' )
aAdd( aHlpSpa, 'lista de embarque de entrega' )

PutHelp( "PDYB_NOMAJU", aHlpPor, aHlpEng, aHlpSpa, .T. )

// ======================================================================
// DYB_DATSAI
// ======================================================================
aHlpPor := {}
aAdd( aHlpPor, 'Data da saida do romaneio de entrega' )

aHlpEng := {}
aAdd( aHlpEng, 'Delivery Packing End Date' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de la salida de la lista de ' )
aAdd( aHlpSpa, 'embarque de entrega' )

PutHelp( "PDYB_DATSAI", aHlpPor, aHlpEng, aHlpSpa, .T. )

// ======================================================================
// DYB_HORSAI
// ======================================================================
aHlpPor := {}
aAdd( aHlpPor, 'Hora da saida do romaneio de entrega' )

aHlpEng := {}
aAdd( aHlpEng, 'Delivery Packing Exit Time' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Hora de la salida de la lista de ' )
aAdd( aHlpSpa, 'embarque de entrega' )

PutHelp( "PDYB_HORSAI", aHlpPor, aHlpEng, aHlpSpa, .T. )

// ======================================================================
// DYB_DATCHG
// ======================================================================
aHlpPor := {}
aAdd( aHlpPor, 'Data da chegada do romaneio de entrega' )

aHlpEng := {}
aAdd( aHlpEng, 'Delivery Packing Arrival Date' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de llegada de la lista de ' )
aAdd( aHlpSpa, 'embarque de entrega' )

PutHelp( "PDYB_DATCHG", aHlpPor, aHlpEng, aHlpSpa, .T. )

// ======================================================================
// DYB_HORCHG
// ======================================================================
aHlpPor := {}
aAdd( aHlpPor, 'Hora da chegada do romaneio de entrega' )

aHlpEng := {}
aAdd( aHlpEng, 'Delivery Packing Arrival Time' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Hora de llegada de la lista de ' )
aAdd( aHlpSpa, 'embarque de entrega' )

PutHelp( "PDYB_HORCHG", aHlpPor, aHlpEng, aHlpSpa, .T. )

// ======================================================================
// DYB_STATUS
// ======================================================================
aHlpPor := {}
aAdd( aHlpPor, 'Indica qual a situacao do romaneio de' )
aAdd( aHlpPor, 'entrega:' )
aAdd( aHlpPor, '1 - Em aberto' )
aAdd( aHlpPor, '2 - Em transito' )
aAdd( aHlpPor, '3 - Encerrado' )

aHlpEng := {}
aAdd( aHlpEng, 'Indicates the delivery packing list status.' )
aAdd( aHlpEng, '1 - Open' )
aAdd( aHlpEng, '2 - In transit' )
aAdd( aHlpEng, '3 - Closed' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Indica cual es la situacion de la ' )
aAdd( aHlpSpa, 'lista de embarque de entrega:' )
aAdd( aHlpSpa, '1 - Pendiente' )
aAdd( aHlpSpa, '2 - En transito' )
aAdd( aHlpSpa, '3 - Finalizado' )

PutHelp( "PDYB_STATUS", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
// Helps Tabela DYC
//
// ======================================================================
// DYC_FILIAL
// ======================================================================
aHlpPor := {}
aAdd( aHlpPor, 'Filial do sistema' )

aHlpEng := {}
aAdd( aHlpEng, 'System Branch' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Sucursal del sistema' )

PutHelp( "PDYC_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )

// ======================================================================
// DYC_NUMROM
// ======================================================================
aHlpPor := {}
aAdd( aHlpPor, 'Código que indica o numero do Romaneio' )
aAdd( aHlpPor, 'de Carga' )

aHlpEng := {}
aAdd( aHlpEng, 'Code that indicates the Load Packing ' )
aAdd( aHlpEng, 'List number' )  

aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que indica el numero de lista ' )
aAdd( aHlpSpa, 'de embarque de carga ' )

PutHelp( "PDYC_NUMROM", aHlpPor, aHlpEng, aHlpSpa, .T. )

// ======================================================================
// DYC_ITEM 
// ======================================================================
aHlpPor := {}
aAdd( aHlpPor, 'Sequencia do item do romaneio' )

aHlpEng := {}
aAdd( aHlpEng, 'Packing list item sequence.' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Secuencia del item de la lista de ' )
aAdd( aHlpSpa, 'embarque' )

PutHelp( "PDYC_ITEM  ", aHlpPor, aHlpEng, aHlpSpa, .T. )

// ======================================================================
// DYC_FILDOC
// ======================================================================
aHlpPor := {}
aAdd( aHlpPor, 'Filial do documento vinculado ao' )
aAdd( aHlpPor, 'romaneio' )

aHlpEng := {}
aAdd( aHlpEng, 'Document branch associated to packing list' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Sucursal del documento vinculado a ' )
aAdd( aHlpSpa, 'la lista de embarque' )

PutHelp( "PDYC_FILDOC", aHlpPor, aHlpEng, aHlpSpa, .T. )

// ======================================================================
// DYC_DOC
// ======================================================================
aHlpPor := {}
aAdd( aHlpPor, 'Numero do documento vinculado ao' )
aAdd( aHlpPor, 'romaneio de entrega' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PDYC_DOC   ", aHlpPor, aHlpEng, aHlpSpa, .T. )


aHlpPor := {}
aAdd( aHlpPor, 'Serie do documento vinculado ao romaneio' )
aAdd( aHlpPor, 'de entrega' )

aHlpEng := {}
aAdd( aHlpEng, 'Name of the document associated to ' )
aAdd( aHlpEng, 'the delivery packing list' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Numero del documento vinculado a la ' )
aAdd( aHlpSpa, 'lista de embarque de entrega' )

PutHelp( "PDYC_SERIE ", aHlpPor, aHlpEng, aHlpSpa, .T. )

// ======================================================================
// DYC_NOMREM
// ======================================================================
aHlpPor := {}
aAdd( aHlpPor, 'Nome do remetente vinculado ao romaneio' )
aAdd( aHlpPor, 'de entrega' )

aHlpEng := {}
aAdd( aHlpEng, 'Name of the sender associated to the ' )
aAdd( aHlpEng, 'delivery packing list' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del remitente vinculado a la ' )
aAdd( aHlpSpa, 'lista de embarque de entrega' )

PutHelp( "PDYC_NOMREM", aHlpPor, aHlpEng, aHlpSpa, .T. )

// ======================================================================
// DYC_NOMDES
// ======================================================================
aHlpPor := {}
aAdd( aHlpPor, 'Nome do destinatario vinculado ao' )
aAdd( aHlpPor, 'romaneio de entrega' )

aHlpEng := {}
aAdd( aHlpEng, 'Name of the recipient associated to ' )
aAdd( aHlpEng, 'the delivery packing list' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del destinatario vinculado a la ' )
aAdd( aHlpSpa, 'lista de embarque de entrega' )

PutHelp( "PDYC_NOMDES", aHlpPor, aHlpEng, aHlpSpa, .T. )

// ======================================================================
// DYC_QTDVOL
// ======================================================================
aHlpPor := {}
aAdd( aHlpPor, 'Quantidade de volumes do documento' )
aAdd( aHlpPor, 'vinculado ao romaneio de entrega' )

aHlpEng := {}
aAdd( aHlpEng, 'Amount of volumes of the document ' )
aAdd( aHlpEng, 'associated to the delivery packing list' ) 

aHlpSpa := {}
aAdd( aHlpSpa, 'Cantidad de volumenes del documento ' )
aAdd( aHlpSpa, 'vinculado a la lista de embarque de ' )
aAdd( aHlpSpa, 'entrega' )

PutHelp( "PDYC_QTDVOL", aHlpPor, aHlpEng, aHlpSpa, .T. )

// ======================================================================
// DYC_PESO
// ======================================================================
aHlpPor := {}
aAdd( aHlpPor, 'Peso do documento vinculado ao romaneio' )
aAdd( aHlpPor, 'de entrega' )

aHlpEng := {}
aAdd( aHlpEng, 'Weight of the document associated to ' )
aAdd( aHlpEng, 'the delivery packing list' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Peso del documento vinculado a la ' )
aAdd( aHlpSpa, 'lista de embarque de entrega' )

PutHelp( "PDYC_PESO  ", aHlpPor, aHlpEng, aHlpSpa, .T. )

// ======================================================================
// DYC_PESOM3
// ======================================================================
aHlpPor := {}
aAdd( aHlpPor, 'Peso cubado do documento vinculado ao' )
aAdd( aHlpPor, 'romaneio de entrega' )

aHlpEng := {}
aAdd( aHlpEng, 'Cubed weight of the document ' )
aAdd( aHlpEng, 'associated to the delivery packing list' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Peso cubado del documento vinculado a ' )
aAdd( aHlpSpa, 'la lista de embarque de entrega' )

PutHelp( "PDYC_PESOM3", aHlpPor, aHlpEng, aHlpSpa, .T. )

// ======================================================================
// DYC_VALMER
// ======================================================================
aHlpPor := {}
aAdd( aHlpPor, 'Valor da mercadoria do documento' )
aAdd( aHlpPor, 'vinculado ao romaneio de entrega' )

aHlpEng := {}
aAdd( aHlpEng, 'Goods value of the document associated ' )
aAdd( aHlpEng, 'to the delivery packing list' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Valor de la mercaderia del documento ' )
aAdd( aHlpSpa, 'vinculado a la lista de embarque de ' )
aAdd( aHlpSpa, 'entrega' )

PutHelp( "PDYC_VALMER", aHlpPor, aHlpEng, aHlpSpa, .T. )

// ======================================================================
// DYC_OBS
// ======================================================================
aHlpPor := {}
aAdd( aHlpPor, 'As observaçoes inseridas neste campo' )
aAdd( aHlpPor, 'serao gravadas no registro de ocorrencia' )

aHlpEng := {}
aAdd( aHlpEng, 'The notes in this field are saved in ' )
aAdd( aHlpEng, 'the event record' )

aHlpSpa := {}
aAdd( aHlpSpa, 'Las observaciones ingresadas en este ' )
aAdd( aHlpSpa, 'campo se grabaran en el regitro de ' )
aAdd( aHlpSpa, 'ocurrencia' )

PutHelp( "PDYC_OBS   ", aHlpPor, aHlpEng, aHlpSpa, .T. )


// ======================================================================
// DUD_NUMROM
// ======================================================================
aHlpPor := {}
aAdd( aHlpPor, 'Codigo do romaneio relacionado ao ' )
aAdd( aHlpPor, 'movimento de viagem' )

aHlpEng := {}
aAdd( aHlpEng, 'Code of packing list related to trip ' )
aAdd( aHlpEng, 'movement ' )  

aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo de la lista de embarque ' )
aAdd( aHlpSpa, 'vinculado al movimiento del viaje' ) 

PutHelp( "PDUD_NUMROM", aHlpPor, aHlpEng, aHlpSpa, .T. )

// ======================================================================
// DUA_NUMROM
// ======================================================================
aHlpPor := {}
aAdd( aHlpPor, 'Codigo do romaneio de entrega' )

aHlpEng := {}
aAdd( aHlpEng, 'Code of delivery packing list' )
  
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo de la lista de embarque de ' ) 
aAdd( aHlpSpa, 'entrega' )

PutHelp( "PDUD_NUMROM", aHlpPor, aHlpEng, aHlpSpa, .T. )
   
Return()


/*            
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS11R115Des³Autor  ³Jefferson Tomaz      ³ Data ³ 06.Jun.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a Descricao do Update                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                 

Function TMS11R115Des()

Local aRet 	:= {}                                                                       

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ESTRUTURA DO ARRAY aRET:                                             ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ aRet[01] - (C) Nome da Function                                      ³
//³ aRet[02] - (C) Descritivo do Update                                  ³
//³ aRet[03] - (L) Situacao para determinar se o Update ja foi executado ³
//³ aRet[04] - (C) Numero do Chamado / Numero do BOPS                    ³                                              
//³ aRet[05] - (C) Boletim tecnico publicado no FTP (Nome do Arquivo)    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

AAdd( aRet, 'TMS11R115')
AAdd( aRet, 'Romaneio de Entrega - Serie 3')
AAdd( aRet, AliasInDic("DYB") ) 
AAdd( aRet, 'YEXAKZ' )
AAdd( aRet, '' )  
Return( aRet )          
