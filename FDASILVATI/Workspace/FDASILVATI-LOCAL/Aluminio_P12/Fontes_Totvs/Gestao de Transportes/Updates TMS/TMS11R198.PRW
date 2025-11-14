#INCLUDE "PROTHEUS.CH"
#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS11R198º Autor ³ TOTVS Protheus     º Data ³  23/11/2015 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Performance Programaca de Carregamento (Tela nova)         ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMS11R198											      ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R198()
Local aRet      := { {}, {}, {}, {}, {}, {}, {}, {}, {} }

//Atualiza helps
TMS198SX1()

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

TMS11R198DES()
aRet[2] := TMS198SIX()
TMSAtuHlp()

Return( aRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS198SX1 ³ Autor ³Katia                  ³ Data ³ 23.11.15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao do sx1                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS198SX1()
Local aArea    := GetArea()
Local aAreaDic := SX1->( GetArea() )
Local aEstrut  := {}
Local aStruDic := SX1->( dbStruct() )
Local aSX1     := {}
Local nI       := 0
Local nJ       := 0
Local nTam1    := Len( SX1->X1_GRUPO )
Local nTam2    := Len( SX1->X1_ORDEM )
Local aPerg    := {}
Local nX       := 0


aEstrut := { "X1_GRUPO"  , "X1_ORDEM"  , "X1_PERGUNT", "X1_PERSPA" , "X1_PERENG" , "X1_VARIAVL", "X1_TIPO"   , ;
             "X1_TAMANHO", "X1_DECIMAL", "X1_PRESEL" , "X1_GSC"    , "X1_VALID"  , "X1_VAR01"  , "X1_DEF01"  , ;
             "X1_DEFSPA1", "X1_DEFENG1", "X1_CNT01"  , "X1_VAR02"  , "X1_DEF02"  , "X1_DEFSPA2", "X1_DEFENG2", ;
             "X1_CNT02"  , "X1_VAR03"  , "X1_DEF03"  , "X1_DEFSPA3", "X1_DEFENG3", "X1_CNT03"  , "X1_VAR04"  , ;
             "X1_DEF04"  , "X1_DEFSPA4", "X1_DEFENG4", "X1_CNT04"  , "X1_VAR05"  , "X1_DEF05"  , "X1_DEFSPA5", ;
             "X1_DEFENG5", "X1_CNT05"  , "X1_F3"     , "X1_PYME"   , "X1_GRPSXG" , "X1_HELP"   , "X1_PICTURE", ;
             "X1_IDFIL"   }

SX1->(dbSetOrder(1))
If !SX1->(dbSeek(Padr('TMSA146',Len(SX1->X1_GRUPO))+"29"))
	aAdd( aSX1, { ;
		'TMSA146'																, ; //X1_GRUPO
		'29'																	, ; //X1_ORDEM
		'Placa do Veiculo'													, ; //X1_PERGUNT
		'¿ ?'																	, ; //X1_PERSPA
		'?'																		, ; //X1_PERENG
		'MV_CHT'																, ; //X1_VARIAVL
		'R'																		, ; //X1_TIPO
		99																		, ; //X1_TAMANHO
		0																		, ; //X1_DECIMAL
		0																		, ; //X1_PRESEL
		'R'																		, ; //X1_GSC
		''																		, ; //X1_VALID
		'MV_PAR29'																, ; //X1_VAR01
		''																		, ; //X1_DEF01
		''																		, ; //X1_DEFSPA1
		''																		, ; //X1_DEFENG1
		'DA3_PLACA'															, ; //X1_CNT01
		''																		, ; //X1_VAR02
		''																		, ; //X1_DEF02
		''																		, ; //X1_DEFSPA2
		''																		, ; //X1_DEFENG2
		''																		, ; //X1_CNT02
		''																		, ; //X1_VAR03
		''																		, ; //X1_DEF03
		''																		, ; //X1_DEFSPA3
		''																		, ; //X1_DEFENG3
		''																		, ; //X1_CNT03
		''																		, ; //X1_VAR04
		''																		, ; //X1_DEF04
		''																		, ; //X1_DEFSPA4
		''																		, ; //X1_DEFENG4
		''																		, ; //X1_CNT04
		''																		, ; //X1_VAR05
		''																		, ; //X1_DEF05
		''																		, ; //X1_DEFSPA5
		''																		, ; //X1_DEFENG5
		''																		, ; //X1_CNT05
		'DA302'																	, ; //X1_F3
		''																		, ; //X1_PYME
		''																		, ; //X1_GRPSXG
		''																		, ; //X1_HELP
		''																		, ; //X1_PICTURE
		''																		} ) //X1_IDFIL
EndIf

If !SX1->(dbSeek(Padr('TMSA146',Len(SX1->X1_GRUPO))+"30"))
	aAdd( aSX1, { ;
		'TMSA146'																, ; //X1_GRUPO
		'30'																	, ; //X1_ORDEM
		'Tipo de Veiculo'													, ; //X1_PERGUNT
		'¿ ?'																	, ; //X1_PERSPA
		'?'																		, ; //X1_PERENG
		'MV_CHU'																, ; //X1_VARIAVL
		'R'																		, ; //X1_TIPO
		99																		, ; //X1_TAMANHO
		0																		, ; //X1_DECIMAL
		0																		, ; //X1_PRESEL
		'R'																		, ; //X1_GSC
		''																		, ; //X1_VALID
		'MV_PAR30'																, ; //X1_VAR01
		''																		, ; //X1_DEF01
		''																		, ; //X1_DEFSPA1
		''																		, ; //X1_DEFENG1
		'DUT_TIPVEI'															, ; //X1_CNT01
		''																		, ; //X1_VAR02
		''																		, ; //X1_DEF02
		''																		, ; //X1_DEFSPA2
		''																		, ; //X1_DEFENG2
		''																		, ; //X1_CNT02
		''																		, ; //X1_VAR03
		''																		, ; //X1_DEF03
		''																		, ; //X1_DEFSPA3
		''																		, ; //X1_DEFENG3
		''																		, ; //X1_CNT03
		''																		, ; //X1_VAR04
		''																		, ; //X1_DEF04
		''																		, ; //X1_DEFSPA4
		''																		, ; //X1_DEFENG4
		''																		, ; //X1_CNT04
		''																		, ; //X1_VAR05
		''																		, ; //X1_DEF05
		''																		, ; //X1_DEFSPA5
		''																		, ; //X1_DEFENG5
		''																		, ; //X1_CNT05
		'DUT'																	, ; //X1_F3
		''																		, ; //X1_PYME
		''																		, ; //X1_GRPSXG
		''																		, ; //X1_HELP
		''																		, ; //X1_PICTURE
		''																		} ) //X1_IDFIL
EndIf

If !SX1->(dbSeek(Padr('TMSA146',Len(SX1->X1_GRUPO))+"31"))
	aAdd( aSX1, { ;
		'TMSA146'																, ; //X1_GRUPO
		'31'																	, ; //X1_ORDEM
		'Tipo de Frota'													, ; //X1_PERGUNT
		'¿ ?'																	, ; //X1_PERSPA
		'?'																		, ; //X1_PERENG
		'MV_CHV'																, ; //X1_VARIAVL
		'C'																		, ; //X1_TIPO
		1																		, ; //X1_TAMANHO
		0																		, ; //X1_DECIMAL
		0																		, ; //X1_PRESEL
		'C'																		, ; //X1_GSC
		''																		, ; //X1_VALID
		'MV_PAR31'																, ; //X1_VAR01
		'Propria'																, ; //X1_DEF01
		''																		, ; //X1_DEFSPA1
		''																		, ; //X1_DEFENG1
		''																		, ; //X1_CNT01
		''																		, ; //X1_VAR02
		'Terceiro'																, ; //X1_DEF02
		''																		, ; //X1_DEFSPA2
		''																		, ; //X1_DEFENG2
		''																		, ; //X1_CNT02
		''																		, ; //X1_VAR03
		'Agregado'																, ; //X1_DEF03
		''																		, ; //X1_DEFSPA3
		''																		, ; //X1_DEFENG3
		''																		, ; //X1_CNT03
		''																		, ; //X1_VAR04
		'Todos'																, ; //X1_DEF04
		''																		, ; //X1_DEFSPA4
		''																		, ; //X1_DEFENG4
		''																		, ; //X1_CNT04
		''																		, ; //X1_VAR05
		''																		, ; //X1_DEF05
		''																		, ; //X1_DEFSPA5
		''																		, ; //X1_DEFENG5
		''																		, ; //X1_CNT05
		''																		, ; //X1_F3
		''																		, ; //X1_PYME
		''																		, ; //X1_GRPSXG
		''																		, ; //X1_HELP
		''																		, ; //X1_PICTURE
		''																		} ) //X1_IDFIL
EndIf

If !SX1->(dbSeek(Padr('TMSA146',Len(SX1->X1_GRUPO))+"32"))
	aAdd( aSX1, { ;
		'TMSA146'																, ; //X1_GRUPO
		'32'																	, ; //X1_ORDEM
		'Valida Restrição'													, ; //X1_PERGUNT
		'¿ ?'																	, ; //X1_PERSPA
		'?'																		, ; //X1_PERENG
		'MV_CHX'																, ; //X1_VARIAVL
		'C'																		, ; //X1_TIPO
		1																		, ; //X1_TAMANHO
		0																		, ; //X1_DECIMAL
		0																		, ; //X1_PRESEL
		'C'																		, ; //X1_GSC
		''																		, ; //X1_VALID
		'MV_PAR32'																, ; //X1_VAR01
		'Sim'																	, ; //X1_DEF01
		''																		, ; //X1_DEFSPA1
		''																		, ; //X1_DEFENG1
		'Não'																	, ; //X1_CNT01
		''																		, ; //X1_VAR02
		'Não'																	, ; //X1_DEF02
		''																		, ; //X1_DEFSPA2
		''																		, ; //X1_DEFENG2
		''																		, ; //X1_CNT02
		''																		, ; //X1_VAR03
		''																		, ; //X1_DEF03
		''																		, ; //X1_DEFSPA3
		''																		, ; //X1_DEFENG3
		''																		, ; //X1_CNT03
		''																		, ; //X1_VAR04
		''																		, ; //X1_DEF04
		''																		, ; //X1_DEFSPA4
		''																		, ; //X1_DEFENG4
		''																		, ; //X1_CNT04
		''																		, ; //X1_VAR05
		''																		, ; //X1_DEF05
		''																		, ; //X1_DEFSPA5
		''																		, ; //X1_DEFENG5
		''																		, ; //X1_CNT05
		''																		, ; //X1_F3
		''																		, ; //X1_PYME
		''																		, ; //X1_GRPSXG
		''																		, ; //X1_HELP
		''																		, ; //X1_PICTURE
		''																		} ) //X1_IDFIL
EndIf

// Atualizando dicionário
dbSelectArea( "SX1" )
SX1->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSX1 )
	If !SX1->( dbSeek( PadR( aSX1[nI][1], nTam1 ) + PadR( aSX1[nI][2], nTam2 ) ) )
		RecLock( "SX1", .T. )
		For nJ := 1 To Len( aSX1[nI] )
			If aScan( aStruDic, { |aX| PadR( aX[1], 10 ) == PadR( aEstrut[nJ], 10 ) } ) > 0
				SX1->( FieldPut( FieldPos( aEstrut[nJ] ), aSX1[nI][nJ] ) )
			EndIf
		Next nJ
		MsUnLock()
	EndIf
Next nI


RestArea( aAreaDic )
RestArea( aArea )

Return Nil            
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS198SIX ³ Autor ³Katia                  ³ Data ³ 23.11.15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao do  SIX                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS198SIX()
Local aSIX      := {}
Local lExec  := .F.

DbSelectArea("SIX")
DbSetOrder(1)
	
aAdd( aSIX, { ;
	'DUD'																		, ; //INDICE
	'A'																			, ; //ORDEM
	'DUD_FILIAL+DUD_CEPENT'														, ; //CHAVE
	'CEP'																		, ; //DESCRICAO
	'CP'																		, ; //DESCSPA
	'Pos. Code'																	, ; //DESCENG
	'S'																			, ; //PROPRI
	''																			, ; //F3
	''																			, ; //NICKNAME
	'S'																			} ) //SHOWPESQ

aAdd( aSIX, { ;
	'DUD'																		, ; //INDICE
	'B'																			, ; //ORDEM
	'DUD_FILIAL+DUD_STATUS+DUD_FILORI+DUD_VIAGEM+DUD_SERTMS+DUD_FILDCA'		, ; //CHAVE
	'Status+Fil.Origem+Viagem+Serv.Transp+Fil.Descarga'							, ; //DESCRICAO
	'Estatus+Suc.Origen+Viaje+Serv.Transp+Suc.Descarga'							, ; //DESCSPA
	'Status+Orig.Branch+Trip+Transp.Serv+Unload Branc'							, ; //DESCENG
	'S'																			, ; //PROPRI
	''																			, ; //F3
	''																			, ; //NICKNAME
	'S'																			} ) //SHOWPESQ

lExec:= TmsVldSIX("DD9","3")
If lExec
	aAdd( aSIX, { ;
		'DD9'																	, ; //INDICE
		'3'																		, ; //ORDEM
		'DD9_FILIAL+DD9_FILDOC+DD9_DOC+DD9_SERIE+DD9_CLIREM+DD9_LOJREM'			, ; //CHAVE
		'Fil.Docto. + No.Docto. + Serie Docto. + Remetente + Loja'				, ; //DESCRICAO
		'Fil.Docto. + No.Docto. + Serie Docto. + Remitente + Tienda'			, ; //DESCSPA
		'Doc. Branch + Doc. Number + Doc. Serial + Sender + Store'				, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'N'																		} ) //SHOWPESQ
EndIf	
Return ( aSIX )	


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSAtuHlp ³ Autor ³Katia                  ³ Data ³ 31.10.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao dos Helps                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMSAtuHlp()

PutSx1Help("P.TMSA14605.",{'Prioridade inicial de atendimento','do cliente.'},{},{})
PutSx1Help("P.TMSA14606.",{'Prioridade final de atendimento','do cliente.'},{},{})

PutSx1Help("P.TMSA14629.",{'Informe a Placa do Veiculo.'},{},{})
PutSx1Help("P.TMSA14630.",{'Informe o Tipo de Veiculo.'},{},{})
PutSx1Help("P.TMSA14631.",{'Informe o Tipo de Frota.'},{},{})
PutSx1Help("P.TMSA14632.",{'Informe se utiliza a Restrição.','Se SIM, o sistema irá validar as','Restrições de Cliente/Transporte,','desde que o parametro da Restrição','(MV_TMSRLC) esteja habilitado'},{},{})

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS11R198DES  º Autor ³ TOTVS Protheusº Data ³  23/11/2015 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Retorna a Descricao do Update                              ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMS11R198DES                                               ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R198DES()
Local aRet   := {}  
Local lExec  := .F.

lExec:= TmsVldSIX("DUD","B")
If lExec
	SX1->(DbSetOrder(1))
	If SX1->(!MsSeek(Padr("TMSA146",Len(SX1->X1_GRUPO))+"30")) 
		lExec:= .F.
	EndIf
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ESTRUTURA DO ARRAY aRET:                                             ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ aRet[01] - (C) Nome da Function                                      ³
//³ aRet[02] - (C) Descritivo do Update                                  ³
//³ aRet[03] - (L) Situacao para determinar se o Update ja foi executado ³
//³ aRet[04] - (C) Projeto Lógico                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd( aRet, "TMS11R198")
aAdd( aRet, "Performance - Programacao de Carregamento")
aAdd( aRet, lExec )  
AAdd( aRet, 'TTVNR8')
AAdd( aRet, '')        

Return( aRet )
