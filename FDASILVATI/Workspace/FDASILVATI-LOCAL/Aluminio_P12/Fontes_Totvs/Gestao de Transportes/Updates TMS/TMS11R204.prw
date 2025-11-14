#Include 'Protheus.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TMS11R204 ³Autor  ³Felipe M. BArbieri     ³Data  ³ 13.02.16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³  - Criação de Campo Expedidor na Entrada de Doc.    ÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaTMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R204()

	Local aRet := {{},{},{},{},{},{},{},{},{}}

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
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aRet[3] := TMS204SX3()
	aRet[5] := TMS204SX7()
	
Return( aRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao   ³TMS11R204Des ³  Autor ³Felipe M. Barbirei     ³Data³ 13.02.16³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a Descricao do Update                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R204Des()
	Local aRet    := {}
	Local lExitCpo := .F.
//-----------------------------------------------------------------------------------------------	
/*
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ESTRUTURA DO ARRAY aRET:                                             ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ aRet[01] - (C) Nome da Function                                      ³
//³ aRet[02] - (C) Descritivo do Update                                  ³
//³ aRet[03] - (L) Situacao para determinar se o Update ja foi executado ³
//³ aRet[04] - (C) Numero do Chamado / Numero do BOPS                    ³
//³ aRet[05] - (C) Boletim tecnico publicado no FTP (Nome do Arquivo)    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/
	
	lExitCpo := DTC->(FieldPos("DTC_CLIEXP")) > 0

	AAdd( aRet, 'TMS11R204' )
	AAdd( aRet, 'Expedidor no Documento de Entrada')
	AAdd( aRet, lExitCpo) 	
	AAdd( aRet, 'TTHRS7' )
	AAdd( aRet, '' )
	
Return( aRet )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TMS204SX3 ³ Autor ³Felipe M. Barbieri     ³Data³ 13.02.16³   ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna os dados para atualizacao do SX3                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS204SX3()

Local aSX3      		:= {}
Local cReserNObrig	:= ""
Local cUsadoNObrig	:= ""
Local cOrdemOld	:= ""

//** Tabela DTC **
DbSelectArea("SX3")
SX3->(dbSetOrder(2))
If	SX3->(DbSeek("DTC_FILCFS"))
	cReserNObrig	:= SX3->X3_RESERV
	cUsadoNObrig	:= SX3->X3_USADO
EndIf

SX3->(DbSetOrder(1)) 
SX3->(MsSeek("DTC"+"z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DTC"
	cOrdemOld  := SX3->X3_ORDEM
EndIf
cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)

aAdd( aSX3, { ;
	'DTC'																	, ; //X3_ARQUIVO
	cOrdemOld																	, ; //X3_ORDEM
	'DTC_CLIEXP'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DTC_CLIDES')[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Expedidor'																, ; //X3_TITULO
	' '																		, ; //X3_TITSPA
	' '																		, ; //X3_TITENG
	'Expedidor'														, ; //X3_DESCRIC
	' '																		, ; //X3_DESCSPA
	' '																		, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'TMSA050Vld()'														, ; //X3_VALID
	cUsadoNObrig															, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SA1'																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	cReserNObrig															, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'TMSA050Whe()'																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'001'																		, ; //X3_GRPSXG
	'1'																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
aAdd( aSX3, { ;
	'DTC'																	, ; //X3_ARQUIVO
	cOrdemOld																	, ; //X3_ORDEM
	'DTC_LOJEXP'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DTC_LOJDES')[1]																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Loja Exp.'																, ; //X3_TITULO
	' '																		, ; //X3_TITSPA
	' '																		, ; //X3_TITENG
	'Loja Expedidor'														, ; //X3_DESCRIC
	' '																		, ; //X3_DESCSPA
	' '																		, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'TMSA050Vld()'														, ; //X3_VALID
	cUsadoNObrig															, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	cReserNObrig															, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'TMSA050Whe()'														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'002'																	, ; //X3_GRPSXG
	'1'																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

SX3->(dbSetOrder(2))
If	SX3->(DbSeek("DTC_NOMCON"))
	cReserNObrig	:= SX3->X3_RESERV
	cUsadoNObrig	:= SX3->X3_USADO
EndIf

cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
aAdd( aSX3, { ;
	'DTC'																	, ; //X3_ARQUIVO
	cOrdemOld																	, ; //X3_ORDEM
	'DTC_NOMEXP'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nome Exp.'																, ; //X3_TITULO
	' '																		, ; //X3_TITSPA
	' '																		, ; //X3_TITENG
	'Nome Expedidor'														, ; //X3_DESCRIC
	' '																		, ; //X3_DESCSPA
	' '																		, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''														, ; //X3_VALID
	cUsadoNObrig															, ; //X3_USADO
	'Iif(Inclui,"",Posicione("SA1",1,xFilial("SA1")+DTC->DTC_CLIEXP+DTC->DTC_LOJEXP,"A1_NOME"))'																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	cReserNObrig															, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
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
	
	
//** Tabela DT6 **
DbSelectArea("SX3")
SX3->(dbSetOrder(2))
If	SX3->(DbSeek("DT6_CLICON"))
	cReserNObrig	:= SX3->X3_RESERV
	cUsadoNObrig	:= SX3->X3_USADO
EndIf

SX3->(DbSetOrder(1)) 
SX3->(MsSeek("DT6"+"z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DT6"
	cOrdemOld  := SX3->X3_ORDEM
EndIf
cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)

aAdd( aSX3, { ;
	'DT6'																	, ; //X3_ARQUIVO
	cOrdemOld																	, ; //X3_ORDEM
	'DT6_CLIEXP'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DT6_CLIDES')[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Expedidor'																, ; //X3_TITULO
	' '																		, ; //X3_TITSPA
	' '																		, ; //X3_TITENG
	'Expedidor'														, ; //X3_DESCRIC
	' '																		, ; //X3_DESCSPA
	' '																		, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	cUsadoNObrig															, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SA1'																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	cReserNObrig															, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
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
	'001'																		, ; //X3_GRPSXG
	'1'																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
aAdd( aSX3, { ;
	'DT6'																	, ; //X3_ARQUIVO
	cOrdemOld																	, ; //X3_ORDEM
	'DT6_LOJEXP'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DTC_LOJDES')[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Loja Exp.'																, ; //X3_TITULO
	' '																		, ; //X3_TITSPA
	' '																		, ; //X3_TITENG
	'Loja Expedidor'														, ; //X3_DESCRIC
	' '																		, ; //X3_DESCSPA
	' '																		, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	cUsadoNObrig															, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	cReserNObrig															, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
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
	'1'																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

SX3->(dbSetOrder(2))
If	SX3->(DbSeek("DT6_NOMCON"))
	cReserNObrig	:= SX3->X3_RESERV
	cUsadoNObrig	:= SX3->X3_USADO
EndIf

cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
aAdd( aSX3, { ;
	'DT6'																	, ; //X3_ARQUIVO
	cOrdemOld																	, ; //X3_ORDEM
	'DT6_NOMEXP'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nome Exp.'																, ; //X3_TITULO
	' '																		, ; //X3_TITSPA
	' '																		, ; //X3_TITENG
	'Nome Expedidor'														, ; //X3_DESCRIC
	' '																		, ; //X3_DESCSPA
	' '																		, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''														, ; //X3_VALID
	cUsadoNObrig															, ; //X3_USADO
	'Iif(Inclui,"",Posicione("SA1",1,xFilial("SA1")+DT6->DT6_CLIEXP+DT6->DT6_LOJEXP,"A1_NOME"))'																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	cReserNObrig															, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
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

Return(aSX3)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS204SX7 Autor ³ Felipe Barbieri     º Data ³  10.04.2015 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX7 - Gatilhos      ³±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS204SX7()
Local aSX7      := {}

SX7->(DbSetOrder(1))
If SX7->(!dbSeek("DTC_CLIEXP"))
	Aadd(aSX7,{	;
		'DTC_CLIEXP'													, ; //X7_CAMPO
		'001'															, ; //X7_SEQUENC
		'SA1->A1_NOME'												, ; //X7_REGRA
		'DTC_NOMEXP'													, ; //X7_CDOMIN
		'P'																, ; //X7_TIPO
		'S'																, ; //X7_SEEK
		'SA1'															, ; //X7_ALIAS
		1																, ; //X7_ORDEM
		'xFilial()+M->DTC_CLIEXP+M->DTC_LOJEXP'					, ; //X7_CHAVE
		'S'																, ; //X7_PROPRI
		'!EMPTY(M->DTC_CLIEXP)'								} ) //X7_CONDIC
EndIf

If SX7->(!dbSeek("DT6_CLIEXP"))
	Aadd(aSX7,{	;
		'DT6_CLIEXP'													, ; //X7_CAMPO
		'001'															, ; //X7_SEQUENC
		'SA1->A1_NOME'												, ; //X7_REGRA
		'DT6_NOMEXP'													, ; //X7_CDOMIN
		'P'																, ; //X7_TIPO
		'S'																, ; //X7_SEEK
		'SA1'															, ; //X7_ALIAS
		1																, ; //X7_ORDEM
		'xFilial()+M->DT6_CLIEXP+M->DT6_LOJEXP'					, ; //X7_CHAVE
		'S'																, ; //X7_PROPRI
		'!EMPTY(M->DT6_CLIEXP)'								} ) //X7_CONDIC
EndIf

Return aClone( aSX7 )