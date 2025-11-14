#Include 'Protheus.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TMS11R212 ³Autor  ³Marcelo Nunes          ³Data  ³ 21.11.16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Sistema PAMCARD - Integracao com cartoes banco do Brasil   ³±±
±±³Uso       ³ SigaTMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R212()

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
	TMS11R212Des()	
	aRet[3] := TMS212SX3()
	
	TMSAtuHlp()
	
Return( aRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TMS11R212Des³  Autor ³Marcelo Nunes       ³Data  ³ 21.11.16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a Descricao do Update                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R212Des()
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
	SX3->(DbSetOrder(2)) //X3_CAMPO
	lExitCpo := SX3->(MsSeek("DDQ_OPECEL"))

	AAdd( aRet, 'TMS11R212' )
	AAdd( aRet, 'PAMCARD - Cartões Banco do Brasil')
	aAdd( aRet, lExitCpo) 	
	AAdd( aRet, 'MLOG-3' )
	AAdd( aRet, '' )
	
Return( aRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TMS212SX3 ³ Autor ³Marcelo Nunes          ³Data  ³ 21.11.16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna os dados para atualizacao do SX3                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS212SX3()
Local aSX3      := {}

DbSelectArea("SX3")
SX3->(DbSetOrder(2))

If SX3->( !MsSeek( "DDQ_OPECEL" ) )	
	aAdd( aSX3, { ;
		'DDQ'																, ; //X3_ARQUIVO
		'31'																, ; //X3_ORDEM
		'DDQ_OPECEL'														, ; //X3_CAMPO
		'C'																	, ; //X3_TIPO
		2																	, ; //X3_TAMANHO
		0																	, ; //X3_DECIMAL
		'Oper. Cel.'														, ; //X3_TITULO
		'Oper. Cel.'														, ; //X3_TITSPA
		'Oper. Cel.'														, ; //X3_TITENG
		'Operadora do celular'											, ; //X3_DESCRIC
		'Operadora do celular'											, ; //X3_DESCSPA
		'Operadora do celular'											, ; //X3_DESCENG
		'@!'																, ; //X3_PICTURE
		''																	, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)			, ; //X3_USADO
		''																	, ; //X3_RELACAO
		''																	, ; //X3_F3
		1																	, ; //X3_NIVEL
		Chr(150) + Chr(192)												, ; //X3_RESERV
		''																	, ; //X3_CHECK
		''																	, ; //X3_TRIGGER
		''																	, ; //X3_PROPRI
		'N'																	, ; //X3_BROWSE
		'A'																	, ; //X3_VISUAL
		'R'																	, ; //X3_CONTEXT
		''																	, ; //X3_OBRIGAT
		''																	, ; //X3_VLDUSER
		'01=AMAZONIA CELULAR;02=BRASIL TELECOM;03=CERCOMTEL;04=CLARO;05=CTBC;06=OI;07=TELEMIG;08=TIM;09=VIVO;10=NEXTEL', ; //X3_CBOX
		'01=AMAZONIA CELULAR;02=BRASIL TELECOM;03=CERCOMTEL;04=CLARO;05=CTBC;06=OI;07=TELEMIG;08=TIM;09=VIVO;10=NEXTEL', ; //X3_CBOXSPA
		'01=AMAZONIA CELULAR;02=BRASIL TELECOM;03=CERCOMTEL;04=CLARO;05=CTBC;06=OI;07=TELEMIG;08=TIM;09=VIVO;10=NEXTEL', ; //X3_CBOXENG
		''																	, ; //X3_PICTVAR
		''																	, ; //X3_WHEN
		''																	, ; //X3_INIBRW
		''																	, ; //X3_GRPSXG
		''																	, ; //X3_FOLDER
		'N'																	, ; //X3_PYME
		''																	} ) //X3_AGRUP
EndIf

If SX3->( !MsSeek( "DDQ_DDDCEL" ) )		
	aAdd( aSX3, { ;
		'DDQ'																, ; //X3_ARQUIVO
		'32'																, ; //X3_ORDEM
		'DDQ_DDDCEL'														, ; //X3_CAMPO
		'C'																	, ; //X3_TIPO
		3																	, ; //X3_TAMANHO
		0																	, ; //X3_DECIMAL
		'DDD Cel.'															, ; //X3_TITULO
		'DDD Cel.'															, ; //X3_TITSPA
		'DDD Cel.'															, ; //X3_TITENG
		'Código DDD do Celular'											, ; //X3_DESCRIC
		'Código DDD do Celular'											, ; //X3_DESCSPA
		'Código DDD do Celular'															, ; //X3_DESCENG
		'@!'																, ; //X3_PICTURE
		''																	, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)			, ; //X3_USADO
		''																	, ; //X3_RELACAO
		''																	, ; //X3_F3
		1																	, ; //X3_NIVEL
		Chr(150) + Chr(192)												, ; //X3_RESERV
		''																	, ; //X3_CHECK
		''																	, ; //X3_TRIGGER
		''																	, ; //X3_PROPRI
		'N'																	, ; //X3_BROWSE
		'A'																	, ; //X3_VISUAL
		'R'																	, ; //X3_CONTEXT
		''																	, ; //X3_OBRIGAT
		''																	, ; //X3_VLDUSER
		''																	, ; //X3_CBOX
		''																	, ; //X3_CBOXSPA
		''																	, ; //X3_CBOXENG
		''																	, ; //X3_PICTVAR
		''																	, ; //X3_WHEN
		''																	, ; //X3_INIBRW
		''																	, ; //X3_GRPSXG
		''																	, ; //X3_FOLDER
		'N'																	, ; //X3_PYME
		''																	} ) //X3_AGRUP
EndIf

If SX3->( !MsSeek( "DDQ_CEL" ) )
	aAdd( aSX3, { ;
		'DDQ'																, ; //X3_ARQUIVO
		'33'																, ; //X3_ORDEM
		'DDQ_CEL'															, ; //X3_CAMPO
		'C'																	, ; //X3_TIPO
		50																	, ; //X3_TAMANHO
		0																	, ; //X3_DECIMAL
		'Celular'															, ; //X3_TITULO
		'Celular'															, ; //X3_TITSPA
		'Celular'															, ; //X3_TITENG
		'Número Celular'													, ; //X3_DESCRIC
		'Número Celular'													, ; //X3_DESCSPA
		'Número Celular'													, ; //X3_DESCENG
		'@R 99999-9999'													, ; //X3_PICTURE
		''																	, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) 	+ ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)			, ; //X3_USADO
		''																	, ; //X3_RELACAO
		''																	, ; //X3_F3
		1																	, ; //X3_NIVEL
		Chr(150) + Chr(192)												, ; //X3_RESERV
		''																	, ; //X3_CHECK
		''																	, ; //X3_TRIGGER
		''																	, ; //X3_PROPRI
		'N'																	, ; //X3_BROWSE
		'A'																	, ; //X3_VISUAL
		'R'																	, ; //X3_CONTEXT
		''																	, ; //X3_OBRIGAT
		''																	, ; //X3_VLDUSER
		''																	, ; //X3_CBOX
		''																	, ; //X3_CBOXSPA
		''																	, ; //X3_CBOXENG
		''																	, ; //X3_PICTVAR
		''																	, ; //X3_WHEN
		''																	, ; //X3_INIBRW
		''																	, ; //X3_GRPSXG
		''																	, ; //X3_FOLDER
		'N'																	, ; //X3_PYME
		''																	} ) //X3_AGRUP
EndIf

Return(aSX3)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSAtuHlp ³ Autor ³Marcelo Nunes          ³ Data ³ 21.11.16 ³±±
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
PutHelp('PDDQ_DDDCEL',{'Código DDD do celular do responsável ','pelo cartão.'},;
					  	 {'Código DDD do celular do responsável ','pelo cartão.'},;
	  					 {'Código DDD do celular do responsável ','pelo cartão.'},.T.)
	  					 	 
PutHelp('PDDQ_CEL',	 {'Número do celular do responsável ','pelo cartão.'},;
					  	 {'Número do celular do responsável ','pelo cartão.'},;
	  					 {'Número do celular do responsável ','pelo cartão.'},.T.)	  					 	 
  					 	 
	  					 	 
PutHelp('PDDQ_OPECEL',{'Operadora do celular do responsável ','pelo cartão.'},;
					  	 {'Operadora do celular do responsável ','pelo cartão.'},;
	  					 {'Operadora do celular do responsável ','pelo cartão.'},.T.)					 	 	  					 	 	  					 					 	 	  					 	 
		 						 						 						 				
Return NIL
