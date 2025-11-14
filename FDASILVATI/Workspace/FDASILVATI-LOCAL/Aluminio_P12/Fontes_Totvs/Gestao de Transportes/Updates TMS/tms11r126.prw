#INCLUDE "PROTHEUS.CH"
#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

//--------------------------------------------------------------------
/*/{Protheus.doc} TMS11R126
Atualizações referente Atualizações referente as tabelas DT6,DTA,DTC,DYD,DYJ,DYK,DE5

@author TOTVS Protheus - Rafael Souza
@since  16/10/2014
@obs    Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Function TMS11R126()
Local aRet      := { {}, {}, {}, {}, {}, {}, {}, {}, {} }

//Atualiza perguntas
TMSAtuSx1()

//------------------------------------------------------------------------
//  ESTRUTURA DO ARRAY aRET
//------------------------------------------------------------------------
// aRet[01] - Array com os dados SX2
// aRet[02] - Array com os dados SIX
// aRet[03] - Array com os dados SX3
// aRet[04] - Array com os dados SX5
// aRet[05] - Array com os dados SX7
// aRet[06] - Array com os dados SXA
// aRet[07] - Array com os dados SXB
// aRet[08] - Array com os dados SX6
//------------------------------------------------------------------------

aRet[1] := TMSAtuSX2()
aRet[2] := TMSAtuSIX()
aRet[3] := TMSAtuSX3()
aRet[5] := TMSAtuSX7()
aRet[7] := TMSAtuSXB()

// Atualiza Helps
TMSAtuHlp()

Return( aRet )


//--------------------------------------------------------------------
/*/{Protheus.doc} TMSAtuSX2
Função de processamento da gravação do SX2 - Arquivos

@author TOTVS Protheus
@since  16/10/2014
@obs    Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function TMSAtuSX2()
Local aSX2      := {}

dbSelectArea( "SX2" )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

//
// Tabela DYD
//
If !Aliasindic("DYD")
	aAdd( aSX2, {"DYD"													,;	//X2_CHAVE
		cPath																,;	//X2_PATH
		'DYD'+cEmpr														,;	//X2_ARQUIVO
		'Agendamento de Entrega'											,;	//X2_NOME
		'Programacion de Entrega'										,; //X2_NOMESPA
		'Delivery Scheduling'											,; //X2_NOMEENG
		0																	,; //X2_DELET
		'C'																	,; //X2_MODO
		''																	,; //X2_TTS
		''																	,; //X2_ROTINA
		'S'																	,; //X2_PYME
		'DYD_FILIAL+DYD_NUMAGD+DYD_ITEAGD'								,; //X2_UNICO
		'E'																	,; //X2_MODOEMP
		'E'																	,; //X2_MODOUN
		43																	} ) //X2_MODULO
EndIf

//
// Tabela DYK
//
If !Aliasindic("DYK")
	aAdd( aSX2, {'DYK'													,; //X2_CHAVE
		cPath																,; //X2_PATH
		'DYK'+cEmpr														,; //X2_ARQUIVO
		'Prioridade de Entrega'											,; //X2_NOME
		'Prioridad de entrega'											,; //X2_NOMESPA
		'Priority Delivery'												,; //X2_NOMEENG
		0																	,; //X2_DELET
		'C'																	,; //X2_MODO
		''																	,; //X2_TTS
		''																	,; //X2_ROTINA
		'N'																	,; //X2_PYME
		'DYK_FILIAL+DYK_CODPRI'											,; //X2_UNICO
		'E'																	,; //X2_MODOEMP
		'E'																	,; //X2_MODOUN
		43																	}) //X2_MODULO
EndIf

//
// Tabela DYJ
//
If !Aliasindic("DYJ")
	aAdd( aSX2, {'DYJ'													,; //X2_CHAVE
		cPath																,; //X2_PATH
		'DYJ'+cEmpr														,; //X2_ARQUIVO
		'Historico de Agendamentos'										,; //X2_NOME
		'Historial de Programaciones'									,; //X2_NOMESPA
		'Scheduling History'												,; //X2_NOMEENG
		0																	,; //X2_DELET
		'C'																	,; //X2_MODO
		''																	,; //X2_TTS
		''																	,; //X2_ROTINA
		'N'																	,; //X2_PYME
		'DYJ_FILIAL+DYJ_FILDOC+DYJ_DOC+DYJ_SERIE+DYJ_NUMAGD+DYJ_ITEAGD'			, ; //X2_UNICO
		'E'																	,; //X2_MODOEMP
		'E'																	,; //X2_MODOUN
		43																	}) //X2_MODULO
EndIf
	
Return aClone( aSX2 )


//--------------------------------------------------------------------
/*/{Protheus.doc} TMSAtuSX3
Função de processamento da gravação do SX3 - Campos

@author TOTVS Protheus
@since  16/10/2014
@obs    Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function TMSAtuSX3()
Local aSX3      	:= {}
Local cOrdem	  	:= ""
Local cOrdemOld	:= ""


dbSelectArea("SX3")
SX3->(DbSetOrder(1)) 
SX3->(MsSeek("DE5"+"z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DE5"
	cOrdemOld  := SX3->X3_ORDEM
EndIf
cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
cOrdem    := cOrdemOld	//Guarda o Ultima ordem

//
// Campos Tabela DE5
//
aAdd( aSX3, { ;
	'DE5'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DE5_TIPAGD'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo Agend.'															, ; //X3_TITULO
	'Tipo Prog Ag'														, ; //X3_TITSPA
	'Sched Type'															, ; //X3_TITENG
	'Tipo de Agendamento'												, ; //X3_DESCRIC
	'Tipo de Prog Agenda'												, ; //X3_DESCSPA
	'Scheduling Type'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(136)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'0=Prioridade Cliente;1=Prioridade Transportador;2=Cliente;3=Transportador;4=Aguardando Agendamento', ; //X3_CBOX
	'0=Prioridad cliente;1=Prioridad transportista;2=Cliente;3=Transportista;4=Esperando Program Agenda', ; //X3_CBOXSPA
	'0=Customer Priority;1=Carrier Priority;2=Customer;3=Carrier;4=Waiting Scheduling', ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ;//X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)

aAdd( aSX3, { ;
	'DE5'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DE5_DATAGD'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Data Agend.'															, ; //X3_TITULO
	'Fecha Agend.'														, ; //X3_TITSPA
	'Sched. Date'															, ; //X3_TITENG
	'Data de Agendamento'												, ; //X3_DESCRIC
	'Fecha de  Agendamiento'												, ; //X3_DESCSPA
	'Schedule Date'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'TMSAE55Vld()'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(136)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)													, ; //X3_RESERV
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
	'S'																		, ;//X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)
	
aAdd( aSX3, { ;
	'DE5'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DE5_PRDAGD'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Periodo'																, ; //X3_TITULO
	'Periodo'																, ; //X3_TITSPA
	'Period'																, ; //X3_TITENG
	'Periodo para Entrega'												, ; //X3_DESCRIC
	'Periodo para Entrega'												, ; //X3_DESCSPA
	'Period for Delivery'												, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'TMSAE55Vld()'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(136)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=A partir de;2=Ate;3=De / Ate;4=Na hora'						, ; //X3_CBOX
	'1=A partir de;2=A;3=De / A;4=En la hora'							, ; //X3_CBOXSPA
	'1=From;2=To;3=From/To;4=In Time'									, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'TMSAE55Whe("M->DE5_PRDAGD")'										, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)

aAdd( aSX3, { ;
	'DE5'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DE5_INIAGD'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Hr.Ini.Agend'														, ; //X3_TITULO
	'Hr.Ini.Agend'														, ; //X3_TITSPA
	'Sched Ini Tm'														, ; //X3_TITENG
	'Hora Inicial Agd. de Entr'											, ; //X3_DESCRIC
	'Hora Inicial Agd. de Entr'											, ; //X3_DESCSPA
	'Entr Sch Initial Time'												, ; //X3_DESCENG
	'@R 99:99'																, ; //X3_PICTURE
	'ATVLDHORA(M->DE5_INIAGD) .And. TMSAE55Vld() '					, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(136)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)													, ; //X3_RESERV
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
	'TMSAE55Whe("M->DE5_INIAGD")'										, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		,; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)	
aAdd( aSX3, { ;
	'DE5'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DE5_FIMAGD'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Hr.Fim Agend'															, ; //X3_TITULO
	'Hr.Fin Agend'															, ; //X3_TITSPA
	'Sched Fin Tm'															, ; //X3_TITENG
	'Hora Final Agend. de Entr'												, ; //X3_DESCRIC
	'Hora Final Agend. de Entr'												, ; //X3_DESCSPA
	'Entr Sched Final Time'													, ; //X3_DESCENG
	'@R 99:99'																, ; //X3_PICTURE
	'ATVLDHORA(M->DE5_FIMAGD) .And. TMSAE55Vld()'						, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(136)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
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
	'TMSAE55Whe("M->DE5_FIMAGD")'										, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)
	
aAdd( aSX3, { ;
	'DE5'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DE5_MOTAGD'															, ; //X3_CAMPO
	'M'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Motivo Agend'															, ; //X3_TITULO
	'Motivo Agend'															, ; //X3_TITSPA
	'Sched Reason'															, ; //X3_TITENG
	'Motivo do Agendamento'													, ; //X3_DESCRIC
	'Motivo del  Agendamiento'												, ; //X3_DESCSPA
	'Scheduling Reason'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(136)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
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
	'S'																		, ;//X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
	
dbSelectArea("SX3")
SX3->(DbSetOrder(1)) 
SX3->(MsSeek("DT6"+"z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DT6"
	cOrdemOld  := SX3->X3_ORDEM
EndIf
cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
cOrdem    := cOrdemOld	//Guarda o Ultima ordem

//
// Campos Tabela DT6
//
aAdd( aSX3, { ;
	'DT6'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DT6_NUMAGD'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Agendamento'															, ; //X3_TITULO
	'Pr en Agenda'															, ; //X3_TITSPA
	'Scheduling'															, ; //X3_TITENG
	'Agendamento de Entrega'												, ; //X3_DESCRIC
	'Prog en Agenda de Entrega'												, ; //X3_DESCSPA
	'Delivery Scheduling'													, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'N'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD


dbSelectArea("SX3")
SX3->(DbSetOrder(1)) 
SX3->(MsSeek("DTC"+"z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DTC"
	cOrdemOld  := SX3->X3_ORDEM
EndIf
cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
cOrdem    := cOrdemOld	//Guarda o Ultima ordem
	
//
// Campos Tabela DTC
//
aAdd( aSX3, { ;
	'DTC'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DTC_TIPAGD'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo Agend.'															, ; //X3_TITULO
	'Tipo Prog Ag'															, ; //X3_TITSPA
	'Sched. Type'															, ; //X3_TITENG
	'Tipo de Agendamento'													, ; //X3_DESCRIC
	'Tipo de Prog Agenda'													, ; //X3_DESCSPA
	'Scheduling Type'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'TMSA050Vld()'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'"4"'																	, ; //X3_RELACAO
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
	'0=Prioridade Cliente;1=Prioridade Transportador;2=Cliente;3=Transportador;4=Aguardando Agendamento', ; //X3_CBOX
	'0=Prioridad cliente;1=Prioridad transportista;2=Cliente;3=Transportista;4=Esperando Program Agenda', ; //X3_CBOXSPA
	'0=Customer Priority;1=Carrier Priority;2=Customer;3=Carrier;4=Waiting Scheduling', ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	"TMSA050WHE('M->DTC_TIPAGD')"											, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)
	
aAdd( aSX3, { ;
	'DTC'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DTC_DATAGD'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Data Agend.'															, ; //X3_TITULO
	'Fecha Prog'															, ; //X3_TITSPA
	'Sched. Date'															, ; //X3_TITENG
	'Data de Agendamento'													, ; //X3_DESCRIC
	'Fecha de Programacion'													, ; //X3_DESCSPA
	'Scheduling Date'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'TMSA050Vld()'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'CTOD("")'																, ; //X3_RELACAO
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
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	"TMSA050WHE('M->DTC_DATAGD')"											, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)
	
aAdd( aSX3, { ;
	'DTC'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DTC_PRDAGD'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Periodo'																, ; //X3_TITULO
	'Periodo'																, ; //X3_TITSPA
	'Period'																, ; //X3_TITENG
	'Periodo para Entrega'													, ; //X3_DESCRIC
	'Periodo para Entrega'													, ; //X3_DESCSPA
	'Period for Delivery'													, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'TMSA050Vld()'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'""'																	, ; //X3_RELACAO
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
	'1=A partir de;2=Ate;3=De / Ate;4=Na hora'								, ; //X3_CBOX
	'1=A partir de;2=A;3=De / A;4=De inmediato'								, ; //X3_CBOXSPA
	'1=From;2=To;3=From/To;4=On time'										, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	"TMSA050WHE('M->DTC_PRDAGD')"											, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)
	
aAdd( aSX3, { ;
	'DTC'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DTC_INIAGD'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Hr.Ini.Agend'															, ; //X3_TITULO
	'Hr.Ini.P Ag.'															, ; //X3_TITSPA
	'Sch. St. Tm.'															, ; //X3_TITENG
	'Hora Inicial Agd. de Entr'												, ; //X3_DESCRIC
	'Hr Inicial P. Ag. de Entr'												, ; //X3_DESCSPA
	'Del. Sch. Start Time'													, ; //X3_DESCENG
	'@R 99:99'																, ; //X3_PICTURE
	'TMSA050Vld()'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'""'																	, ; //X3_RELACAO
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
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'TMSA050WHE("M->DTC_INIAGD")'											, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)

aAdd( aSX3, { ;
	'DTC'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DTC_FIMAGD'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Hr.Fim Agend'															, ; //X3_TITULO
	'Hr.Fin P Ag.'															, ; //X3_TITSPA
	'Sch. End Tm.'															, ; //X3_TITENG
	'Hora Final Agend. de Entr'												, ; //X3_DESCRIC
	'Hora Final Pr. Ag de Entr'												, ; //X3_DESCSPA
	'Del. Sch. End Time'													, ; //X3_DESCENG
	'@R 99:99'																, ; //X3_PICTURE
	'TMSA050Vld()'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'""'																	, ; //X3_RELACAO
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
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'TMSA050WHE("M->DTC_FIMAGD")'											, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)
	
aAdd( aSX3, { ;
	'DTC'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DTC_MOTAGD'															, ; //X3_CAMPO
	'M'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Motivo Agend'															, ; //X3_TITULO
	'Motivo Progr'															, ; //X3_TITSPA
	'Sched.Reason'															, ; //X3_TITENG
	'Motivo do Agendamento'													, ; //X3_DESCRIC
	'Motivo de Programacion'												, ; //X3_DESCSPA
	'Scheduling Reason'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'TMSA050Vld()'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'""'																	, ; //X3_RELACAO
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
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	"TMSA050WHE('M->DTC_MOTAGD')"											, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)

aAdd( aSX3, { ;
	'DTC'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DTC_USUAGD'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod. Usuario'															, ; //X3_TITULO
	'Cod. Usuario'															, ; //X3_TITSPA
	'User Code'																, ; //X3_TITENG
	'Codigo do Usuario'														, ; //X3_DESCRIC
	'Codigo del Usuario'													, ; //X3_DESCSPA
	'User Code'																, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'RETCODUSR()'															, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'N'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)
	
aAdd( aSX3, { ;
	'DTC'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DTC_NUMAGD'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Agendamento'															, ; //X3_TITULO
	'Pr en Agenda'															, ; //X3_TITSPA
	'Scheduling'															, ; //X3_TITENG
	'Código do Agendamento'													, ; //X3_DESCRIC
	'Codigo de Programacion'												, ; //X3_DESCSPA
	'Scheduling Code'														, ; //X3_DESCENG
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
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

//
// Campos Tabela DYD
//	
aAdd( aSX3, { ;
	'DYD'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DYD_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSx3('DT6_FILIAL')[1]												    , ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial do Sistema'														, ; //X3_DESCRIC
	'Suc. del Sistema'														, ; //X3_DESCSPA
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
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
			
aAdd( aSX3, { ;
	'DYD'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DYD_NUMAGD'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Agendamento'															, ; //X3_TITULO
	'Programacion'														, ; //X3_TITSPA
	'Scheduling'															, ; //X3_TITENG
	'Agendamento de Entrega'												, ; //X3_DESCRIC
	'Programacion de Entrega'											, ; //X3_DESCSPA
	'Delivery Scheduling'												, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'ExistChav("DYD")'													, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
	"GetSX8Num('DYD','DYD_NUMAGD')"										, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)													, ; //X3_RESERV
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
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
	
aAdd( aSX3, { ;
	'DYD'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DYD_ITEAGD'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Item'																	, ; //X3_TITULO
	'Item'																	, ; //X3_TITSPA
	'Item'																	, ; //X3_TITENG
	'Item do Agendamento'													, ; //X3_DESCRIC
	'Item de Prog en Agenda'												, ; //X3_DESCSPA
	'Scheduling Item'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)														, ; //X3_RESERV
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
	'N'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
		
aAdd( aSX3, { ;
	'DYD'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'DYD_TIPAGD'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo Agd.'																, ; //X3_TITULO
	'Tipo Agd.'																, ; //X3_TITSPA
	'Sched. Type'															, ; //X3_TITENG
	'Tipo do Agendamento'													, ; //X3_DESCRIC
	'Tipo de la Prog en Agenda'												, ; //X3_DESCSPA
	'Scheduling Type'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'A018VldTipo()'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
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
	'0=Prioridade Cliente;1=Prioridade Transportador;2=Cliente;3=Transportador;4=Aguardando Agendamento', ; //X3_CBOX
	'0=Prioridad Cliente;1=Prioridad Transportista;2=Cliente;3=Transportista;4=Esperando Programacion', ; //X3_CBOXSPA
	'0=Customer Priority;1=Carrier Priority;2=Customer;3=Carrier;4=Waiting Schedule', ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
		
aAdd( aSX3, { ;
	'DYD'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'DYD_DATAGD'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Data Agend.'															, ; //X3_TITULO
	'Fch. Pr. Ag.'															, ; //X3_TITSPA
	'Sched. Date'															, ; //X3_TITENG
	'Data do Agendamento Entr.'												, ; //X3_DESCRIC
	'Fch de Prog en Agenda Ent'												, ; //X3_DESCSPA
	'Entr. Scheduling Date'													, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'TMSA018Vld()'														, ; //X3_VALID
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
	"M->DYD_TIPAGD != '4'"													, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
			
aAdd( aSX3, { ;
	'DYD'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'DYD_PRDAGD'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Periodo Agd.'															, ; //X3_TITULO
	'Per. Pr. Ag.'															, ; //X3_TITSPA
	'Sch.Period'															, ; //X3_TITENG
	'Periodo de Entr.'														, ; //X3_DESCRIC
	'Periodo de Entr.'														, ; //X3_DESCSPA
	'Entr. Period'															, ; //X3_DESCENG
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
	'1=A partir de;2=Ate;3=De / Ate;4=Na hora'								, ; //X3_CBOX
	'1=A partir de;2=A;3=De / A;4=De inmediato'								, ; //X3_CBOXSPA
	'1=From;2=To;3=From / To;4=On time'										, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	"M->DYD_TIPAGD != '4'"													, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

aAdd( aSX3, { ;
	'DYD'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'DYD_INIAGD'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Hr.Ini. Agd.'															, ; //X3_TITULO
	'Hr.Ini. P Ag'															, ; //X3_TITSPA
	'Sch.St. Tm.'															, ; //X3_TITENG
	'Hora Inicial Agd. de Entr'												, ; //X3_DESCRIC
	'Hr Inicial P. Ag. de Entr'												, ; //X3_DESCSPA
	'Entry Sched. Start Time'												, ; //X3_DESCENG
	'@R 99:99'																, ; //X3_PICTURE
	'ATVLDHORA(M->DYD_INIAGD) .And. TMSA018Vld()'						, ; //X3_VALID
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
	"M->DYD_PRDAGD  $  '134'  .AND. M->DYD_TIPAGD != '4'"					, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
	
aAdd( aSX3, { ;
	'DYD'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'DYD_FIMAGD'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Hr.Fim Agd.'															, ; //X3_TITULO
	'Hr.Fin P Ag.'															, ; //X3_TITSPA
	'Sch.End Tm.'															, ; //X3_TITENG
	'Hora Final Agend. de Entr'												, ; //X3_DESCRIC
	'Hora Final Pr. Ag de Entr'												, ; //X3_DESCSPA
	'Entry Sched. End Time'													, ; //X3_DESCENG
	'@R 99:99'																, ; //X3_PICTURE
	'ATVLDHORA(M->DYD_FIMAGD) .And. TMSA018Vld()'						, ; //X3_VALID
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
	"M->DYD_PRDAGD  $  '23' .AND. M->DYD_TIPAGD != '4'"						, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
	
aAdd( aSX3, { ;
	'DYD'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'DYD_FILDOC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSx3('DT6_FILDOC')[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fil. Docto'															, ; //X3_TITULO
	'Suc. Docto'															, ; //X3_TITSPA
	'Bill Brch'																, ; //X3_TITENG
	'Filial Documento'														, ; //X3_DESCRIC
	'Sucursal  Documento'													, ; //X3_DESCSPA
	'Bill Branch'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(168)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DT61'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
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
	'INCLUI'																, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

aAdd( aSX3, { ;
	'DYD'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'DYD_DOC'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSx3('DT6_DOC')[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'No.Docto.'																, ; //X3_TITULO
	'Num.Docto.'															, ; //X3_TITSPA
	'Bill Nr.'																, ; //X3_TITENG
	'Numero do Documento'													, ; //X3_DESCRIC
	'Numero del Documento'													, ; //X3_DESCSPA
	'Bill Number'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(168)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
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
	'INCLUI'																, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
			
aAdd( aSX3, { ;
	'DYD'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'DYD_SERIE'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSx3('DT6_SERIE')[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Serie Docto.'															, ; //X3_TITULO
	'Serie Docto.'															, ; //X3_TITSPA
	'Bill Serial'															, ; //X3_TITENG
	'Serie do Documento'													, ; //X3_DESCRIC
	'Serie del Documento'													, ; //X3_DESCSPA
	'Bill Serial'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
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
	'INCLUI'																, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

aAdd( aSX3, { ;
	'DYD'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'DYD_CLIREM'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSx3('DT6_CLIREM')[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Remetente'																, ; //X3_TITULO
	'Remitente'																, ; //X3_TITSPA
	'Sender'																, ; //X3_TITENG
	'Remetente'																, ; //X3_DESCRIC
	'Remitente'																, ; //X3_DESCSPA
	'Sender'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(136)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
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
	'001'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

aAdd( aSX3, { ;
	'DYD'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'DYD_LOJREM'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSx3('DT6_LOJREM')[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Loja Remet.'															, ; //X3_TITULO
	'Tienda Remit'															, ; //X3_TITSPA
	'Sender Shop'															, ; //X3_TITENG
	'Loja Remetente'														, ; //X3_DESCRIC
	'Tienda Remitente'														, ; //X3_DESCSPA
	"Sender's Shop"															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(136)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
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
	'002'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
		
aAdd( aSX3, { ;
	'DYD'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'DYD_NOMREM'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nome Remet.'															, ; //X3_TITULO
	'Nombre Remit'															, ; //X3_TITSPA
	'Recip Name'															, ; //X3_TITENG
	'Nome Remetente'														, ; //X3_DESCRIC
	'Nombre Remitente'														, ; //X3_DESCSPA
	"Sender's Name"															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(136)					, ; //X3_USADO
	'Iif(Inclui,"",POSICIONE("SA1",1,XFILIAL("SA1")+DYD->DYD_CLIREM+DYD->DYD_LOJREM,"A1_NOME"))', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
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
	'Posicione("SA1",1,xFilial("SA1")+DYD->DYD_CLIREM+DYD->DYD_LOJREM,"A1_NOME")', ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
		
aAdd( aSX3, { ;
	'DYD'																	, ; //X3_ARQUIVO
	'15'																	, ; //X3_ORDEM
	'DYD_CLIDES'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSx3('DT6_CLIREM')[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Destinatario'															, ; //X3_TITULO
	'Destinatario'															, ; //X3_TITSPA
	'Recipient'																, ; //X3_TITENG
	'Destinatário'															, ; //X3_DESCRIC
	'Destinatario'															, ; //X3_DESCSPA
	'Recipient'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(136)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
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
	'001'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

aAdd( aSX3, { ;
	'DYD'																	, ; //X3_ARQUIVO
	'16'																	, ; //X3_ORDEM
	'DYD_LOJDES'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSx3('DT6_LOJREM')[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Loja Dest.'															, ; //X3_TITULO
	'Tienda Dest.'															, ; //X3_TITSPA
	'Recip Shop'															, ; //X3_TITENG
	'Loja Destinatário'														, ; //X3_DESCRIC
	'Tienda Destinatario'													, ; //X3_DESCSPA
	"Recipient's Shop"														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(65) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(136)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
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
	'002'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} )//X3_IDXFLD
		
aAdd( aSX3, { ;
	'DYD'																	, ; //X3_ARQUIVO
	'17'																	, ; //X3_ORDEM
	'DYD_NOMDES'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nome Dest.'															, ; //X3_TITULO
	'Nombre Dest.'															, ; //X3_TITSPA
	'Recip Name'															, ; //X3_TITENG
	'Nome Destinatário'														, ; //X3_DESCRIC
	'Nombre Destinatario'													, ; //X3_DESCSPA
	"Recipient's Name"														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(136)					, ; //X3_USADO
	'Iif(Inclui,"",POSICIONE("SA1",1,XFILIAL("SA1")+DYD->DYD_CLIDES+DYD->DYD_LOJDES,"A1_NOME"))', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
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
	'Posicione("SA1",1,xFilial("SA1")+DYD->DYD_CLIDES+DYD->DYD_LOJDES,"A1_NOME")', ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

aAdd( aSX3, { ;
	'DYD'																	, ; //X3_ARQUIVO
	'18'																	, ; //X3_ORDEM
	'DYD_CDRORI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod.Reg.Ori.'															, ; //X3_TITULO
	'Cod.Reg.Ori.'															, ; //X3_TITSPA
	'Srce Rec Cod'															, ; //X3_TITENG
	'Cod.Reg.Ori.'															, ; //X3_DESCRIC
	'Cod.Reg.Ori.'															, ; //X3_DESCSPA
	'Srce Reg Code'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(136)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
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
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
	
aAdd( aSX3, { ;
	'DYD'																	, ; //X3_ARQUIVO
	'19'																	, ; //X3_ORDEM
	'DYD_CDRDES'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod.Reg.Des.'															, ; //X3_TITULO
	'Cod.Reg.Des.'															, ; //X3_TITSPA
	'Des Rec Code'															, ; //X3_TITENG
	'Cod.Reg.Des.'															, ; //X3_DESCRIC
	'Cod.Reg.Des.'															, ; //X3_DESCSPA
	'Des Reg Code'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(136)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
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
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
		
aAdd( aSX3, { ;
	'DYD'																	, ; //X3_ARQUIVO
	'20'																	, ; //X3_ORDEM
	'DYD_FILORI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSx3('DT6_FILORI')[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fil Origem'															, ; //X3_TITULO
	'Suc Origen'															, ; //X3_TITSPA
	'Org Branch'															, ; //X3_TITENG
	'Filial de Origem'														, ; //X3_DESCRIC
	'Sucursal de Origen'													, ; //X3_DESCSPA
	'Branch Origin'															, ; //X3_DESCENG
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
	'N'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

aAdd( aSX3, { ;
	'DYD'																	, ; //X3_ARQUIVO
	'21'																	, ; //X3_ORDEM
	'DYD_USUAGD'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod. Usuário'															, ; //X3_TITULO
	'Cod. Usuari'															, ; //X3_TITSPA
	'User Code'																, ; //X3_TITENG
	'Código do Usuário'														, ; //X3_DESCRIC
	'Codigo del usuario'													, ; //X3_DESCSPA
	'User Code'																, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'RETCODUSR()'															, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)														, ; //X3_RESERV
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
	'N'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

aAdd( aSX3, { ;
	'DYD'																	, ; //X3_ARQUIVO
	'22'																	, ; //X3_ORDEM
	'DYD_NOMUSR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nome Usuario'															, ; //X3_TITULO
	'Nomb Usuario'															, ; //X3_TITSPA
	'Username'																, ; //X3_TITENG
	'Nome do usuario'														, ; //X3_DESCRIC
	'Nombre del usuario'													, ; //X3_DESCSPA
	'Username'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'IF(INCLUI,USRRETNAME(__CUSERID),USRRETNAME(DYD->DYD_USUAGD))'			, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)														, ; //X3_RESERV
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
	'USRRETNAME(DYD->DYD_USUAGD)'											, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
		
aAdd( aSX3, { ;
	'DYD'																	, ; //X3_ARQUIVO
	'23'																	, ; //X3_ORDEM
	'DYD_DATEMI'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Data Emissao'															, ; //X3_TITULO
	'Fecha Emisio'															, ; //X3_TITSPA
	'Issue Date'															, ; //X3_TITENG
	'Data Emissao Agend.'													, ; //X3_DESCRIC
	'Fecha Emision Agend.'													, ; //X3_DESCSPA
	'Sched. Issue Date'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(136)					, ; //X3_USADO
	'DDATABASE'																, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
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
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
		
aAdd( aSX3, { ;
	'DYD'																	, ; //X3_ARQUIVO
	'24'																	, ; //X3_ORDEM
	'DYD_MOTAGD'															, ; //X3_CAMPO
	'M'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Motivo Agd.'															, ; //X3_TITULO
	'Motivo  P Ag'															, ; //X3_TITSPA
	'Sch. Reason'															, ; //X3_TITENG
	'Motivo do Agendamento'													, ; //X3_DESCRIC
	'Motivo de la Prog. en Ag.'												, ; //X3_DESCSPA
	'Scheduling Reason'														, ; //X3_DESCENG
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
	'N'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
		
aAdd( aSX3, { ;
	'DYD'																	, ; //X3_ARQUIVO
	'25'																	, ; //X3_ORDEM
	'DYD_DTCAGD'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Data Canc.'															, ; //X3_TITULO
	'Fch. Anulac.'															, ; //X3_TITSPA
	'Canc. Date'															, ; //X3_TITENG
	'Data do Cancelamento'													, ; //X3_DESCRIC
	'Fecha de la Anulacion'													, ; //X3_DESCSPA
	'Cancelation Date'														, ; //X3_DESCENG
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
	'N'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

aAdd( aSX3, { ;
	'DYD'																	, ; //X3_ARQUIVO
	'26'																	, ; //X3_ORDEM
	'DYD_STATUS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Status Agd.'															, ; //X3_TITULO
	'Estatus P Ag'															, ; //X3_TITSPA
	'Sched Status'															, ; //X3_TITENG
	'Status Agd. Entrega'													, ; //X3_DESCRIC
	'Estatus P Agd. Entrega'												, ; //X3_DESCSPA
	'Delivery Sched. Status'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("1234567")'													, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(136)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Em Aberto;2=Realizado;3=Realizado com Atraso;4=Nao Atendido;5=Aguard. Agendamento;6=Cancelado', ; //X3_CBOX
	'1=Pendiente;2=Realizado;3=Realizado con atraso;4=No atendido;5=Esperando P Agend;6=Anulado', ; //X3_CBOXSPA
	'1=Pending;2=Executed;3=Executed Late;4=Not Serviced;5=To Be Scheduled;6=Canceled', ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
		

aAdd( aSX3, { ;
	'DYD'																	, ; //X3_ARQUIVO
	'27'																	, ; //X3_ORDEM
	'DYD_FILDES'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSx3('DT6_FILDES')[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fil Destino'															, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Filial de Destino'														, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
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
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
	
aAdd( aSX3, { ;
	'DYD'																	, ; //X3_ARQUIVO
	'28'																	, ; //X3_ORDEM
	'DYD_DIAATR'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Dias Atraso'															, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Dias de Atraso'														, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'@E 999'																, ; //X3_PICTURE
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
	'N'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
	
aAdd( aSX3, { ;
	'DYD'																	, ; //X3_ARQUIVO
	'29'																	, ; //X3_ORDEM
	'DYD_DATREF'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Data Referen'															, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Data de Referencia'													, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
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
	'N'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

//
// Campos Tabela DYJ
//
aAdd( aSX3, { ;
	'DYJ'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DYJ_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSx3('DT6_FILIAL')[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial'																, ; //X3_DESCRIC
	'Sucursal'																, ; //X3_DESCSPA
	'Branch'																, ; //X3_DESCENG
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
	''																		, ; //X3_BROWSE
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
	'N'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
	
aAdd( aSX3, { ;
	'DYJ'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DYJ_NUMAGD'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Agendamento'															, ; //X3_TITULO
	'Pr en Agenda'															, ; //X3_TITSPA
	'Scheduling'															, ; //X3_TITENG
	'Agendamento de Entrega'												, ; //X3_DESCRIC
	'Prog en Agenda de Entrega'												, ; //X3_DESCSPA
	'Delivery Scheduling'													, ; //X3_DESCENG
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
	''																		, ; //X3_BROWSE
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
	'N'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

aAdd( aSX3, { ;
	'DYJ'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DYJ_ITEAGD'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Item Agd.Ent'															, ; //X3_TITULO
	'Item PAg.Ent'															, ; //X3_TITSPA
	'Del.Sch.Item'															, ; //X3_TITENG
	'Item Agendamento Entr.'												, ; //X3_DESCRIC
	'Item Prog Agenda Entr.'												, ; //X3_DESCSPA
	'Del. Scheduling Item'													, ; //X3_DESCENG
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
	'N'																		, ; //X3_PYME
	'N'																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
	
aAdd( aSX3, { ;
	'DYJ'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'DYJ_FILDOC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSx3('DT6_FILDOC')[1]											    	, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fil.Doc'																, ; //X3_TITULO
	'Suc.Doc'																, ; //X3_TITSPA
	'Doc. Br.'																, ; //X3_TITENG
	'Filial Documento'														, ; //X3_DESCRIC
	'Sucursal Documento'													, ; //X3_DESCSPA
	'Document Branch'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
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
	'N'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
	
aAdd( aSX3, { ;
	'DYJ'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'DYJ_DOC'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSx3('DT6_DOC')[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Documento'																, ; //X3_TITULO
	'Documento'																, ; //X3_TITSPA
	'Document'																, ; //X3_TITENG
	'Documento Reagendado'													, ; //X3_DESCRIC
	'Documento Prog en Agen Nu'												, ; //X3_DESCSPA
	'Rescheduled Document'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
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
	'018'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
	
aAdd( aSX3, { ;
	'DYJ'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'DYJ_SERIE'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSx3('DT6_SERIE')[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Serie'																	, ; //X3_TITULO
	'Serie'																	, ; //X3_TITSPA
	'Series'																, ; //X3_TITENG
	'Serie Doc.Reagendado'													, ; //X3_DESCRIC
	'Serie Doc.Nuevamente Agen'												, ; //X3_DESCSPA
	'Rescheduled Doc. Series'												, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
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
	'N'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
	
aAdd( aSX3, { ;
	'DYJ'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'DYJ_TIPAGD'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo Agd.'																, ; //X3_TITULO
	'Tipo Agd.'																, ; //X3_TITSPA
	'Sch Type'																, ; //X3_TITENG
	'Tipo do Agendamento'													, ; //X3_DESCRIC
	'Tipo del  Agendamiento'												, ; //X3_DESCSPA
	'Schedule Type'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(136)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'0=Prioridade Cliente;1=Prioridade Transportador;2=Cliente;3=Transportador;4=Aguardando Agendamento', ; //X3_CBOX
	'0=Prioridad Cliente;1=Prioridad Transportista;2=Cliente;3=Transportista;4=Esperando Programacion', ; //X3_CBOXSPA
	'0=Customer Priority;1=Carrier Priority;2=Customer;3=Carrier;4=Waiting Schedule', ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
	
aAdd( aSX3, { ;
	'DYJ'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'DYJ_DATAGD'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Data Agend.'															, ; //X3_TITULO
	'Fecha  Agend'															, ; //X3_TITSPA
	'Sched. Date'															, ; //X3_TITENG
	'Data do Agend. Entrega'												, ; //X3_DESCRIC
	'Fecha de Agend. Entrega'												, ; //X3_DESCSPA
	'Delivery Sched. Date'													, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(136)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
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
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
	
aAdd( aSX3, { ;
	'DYJ'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'DYJ_PRDAGD'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Periodo Agd.'															, ; //X3_TITULO
	'Periodo Prog'															, ; //X3_TITSPA
	'Sch Period'															, ; //X3_TITENG
	'Periodo de Entrega Agd.'												, ; //X3_DESCRIC
	'Periodo de Entrega Prog.'												, ; //X3_DESCSPA
	'Sched Delivery Period'													, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(136)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=A partir de;2=Ate;3=De / Ate;4=Na hora'								, ; //X3_CBOX
	'1=A partir de;2=A;3=De / A;4=En la hora'								, ; //X3_CBOXSPA
	'1=From;2=To;3=From / To;4=Immediate'									, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
	
aAdd( aSX3, { ;
	'DYJ'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'DYJ_INIAGD'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Hr.Ini. Agd.'															, ; //X3_TITULO
	'Hr.Ini. Agd.'															, ; //X3_TITSPA
	'Sch Ini Tm'															, ; //X3_TITENG
	'Hora Inicial Agd. de Entr'												, ; //X3_DESCRIC
	'Hora Inicial Agd. de Entr'												, ; //X3_DESCSPA
	'Deliv Sched Initial Time'												, ; //X3_DESCENG
	'@R 99:99'																, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(136)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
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
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
	
aAdd( aSX3, { ;
	'DYJ'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'DYJ_FIMAGD'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Hr.Fim Agd.'															, ; //X3_TITULO
	'Hr.Fin Agd.'															, ; //X3_TITSPA
	'Sch. Fin Tm'															, ; //X3_TITENG
	'Hora Final Agend. de Entr'												, ; //X3_DESCRIC
	'Hora Final Agend. de Entr'												, ; //X3_DESCSPA
	'Deliv. Sched. Final Time'												, ; //X3_DESCENG
	'@R 99:99'																, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(136)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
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
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
	
aAdd( aSX3, { ;
	'DYJ'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'DYJ_MOTAGD'															, ; //X3_CAMPO
	'M'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Motivo Agd.'															, ; //X3_TITULO
	'Motivo Agd.'															, ; //X3_TITSPA
	'Sch Reason'															, ; //X3_TITENG
	'Motivo do Agendamento'													, ; //X3_DESCRIC
	'Motivo del  Agendamiento'												, ; //X3_DESCSPA
	'Schedule Reason'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(136)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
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
	'S'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD
	
aAdd( aSX3, { ;
	'DYJ'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'DYJ_STATUS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Status'																, ; //X3_TITULO
	'Estatus'																, ; //X3_TITSPA
	'Status'																, ; //X3_TITENG
	'Status'																, ; //X3_DESCRIC
	'Estatus'																, ; //X3_DESCSPA
	'Status'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	"'1'"																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Novo Item;2=Agendamento Ativo;3=Historico'							, ; //X3_CBOX
	'1=Nuevo item;2=Prog Agenda activo;3=Historial'							, ; //X3_CBOXSPA
	'1=New Item;2=Active Scheduling;3=History'								, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		, ; //X3_PYME
	''																		, ; //X3_ORTOGRA
	'N'																		} ) //X3_IDXFLD

//
// Tabela DYK
//
aAdd( aSX3, { ;
	'DYK'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DYK_FILIAL'														    , ; //X3_CAMPO
	'C'																	    , ; //X3_TIPO
	TamSx3('DT6_FILIAL')[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial do Sistema'														, ; //X3_DESCRIC
	'Sucursal de Sistema'													, ; //X3_DESCSPA
	'System Branch'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)  + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)  + ;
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
	'N'																	} ) //X3_PYME

aAdd( aSX3, { ;
	'DYK'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DYK_CODPRI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Codigo'																, ; //X3_TITULO
	'Código'																, ; //X3_TITSPA
	'Code'		 															, ; //X3_TITENG
	'Código da Prioridade'													, ; //X3_DESCRIC
	'El código de prioridad'												, ; //X3_DESCSPA
	'Code Priority'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'ExistChav("DYK")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)  + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)  + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'IIF(INCLUI,GETSXENUM("DYK","DYK_CODPRI"),"")'							, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)														, ; //X3_RESERV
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
	'N'																	} ) //X3_PYME

aAdd( aSX3, { ;
	'DYK'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DYK_DESPRI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Prioridade'															, ; //X3_TITULO
	'Prioridad'																, ; //X3_TITSPA
	'Priority'																, ; //X3_TITENG
	'Prioridade de Entrega'													, ; //X3_DESCRIC
	'Prioridad de entrega'													, ; //X3_DESCSPA
	'Priority delivery'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)  + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)  + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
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
	'DYK'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'DYK_TIPPRI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo'																	, ; //X3_TITULO
	'Tipo'																	, ; //X3_TITSPA
	'Type'																	, ; //X3_TITENG
	'Tipo Prioridade de Entr.'												, ; //X3_DESCRIC
	'Tipo de entrega prioritaria'											, ; //X3_DESCSPA
	'Type Priority Delivery'												, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'TMSVALFIELD("M->DYK_TIPPRI",.T.,"DYK_DESCTP")'							, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)  + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)  + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DLCPAE'																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(135) + Chr(128)														, ; //X3_RESERV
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
	'N'																	} ) //X3_PYME

aAdd( aSX3, { ;
	'DYK'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'DYK_DESCTP'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc. Tipo'															, ; //X3_TITULO
	'Descripción'															, ; //X3_TITSPA
	'Type descr.'															, ; //X3_TITENG
	'Descrição Tipo Prioridade'		 										, ; //X3_DESCRIC
	'Descripción de Prioridad de tipo'										, ; //X3_DESCSPA
	'Description of Type Priority'											, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)  + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128)  + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'TMSVALFIELD("M->DYK_TIPPRI",.F.,"DYK_DESCTP")'							, ; //X3_RELACAO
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
	'TMSVALFIELD("DYK->DYK_TIPPRI",.F.,"DYK_DESCTP")'				, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYK'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'DYK_DEPRI'															, ; //X3_CAMPO
	'N'																	, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'De x Dias'															, ; //X3_TITULO
	'De x Día'															, ; //X3_TITSPA
	'Of x Days'															, ; //X3_TITENG
	'De x Dias'															, ; //X3_DESCRIC
	'De x Día'															, ; //X3_DESCSPA
	'Of x Days'															, ; //X3_DESCENG
	'@E 999'																, ; //X3_PICTURE
	'Positivo()'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)  + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128)  + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)	, ; //X3_USADO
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
	''																		, ; //X3_PICTVAR
	'AllTrim(M->DYK_TIPPRI)$"01;03"'								, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DYK'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'DYK_ATEPRI'														, ; //X3_CAMPO
	'N'																	, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Ate x Dias'														, ; //X3_TITULO
	'A x Día'															, ; //X3_TITSPA
	'To x Days'															, ; //X3_TITENG
	'Ate x Dias'														, ; //X3_DESCRIC
	'A x Día'															, ; //X3_DESCSPA
	'To x Days'															, ; //X3_DESCENG
	'@E 999'																, ; //X3_PICTURE
	'Positivo() .And. M->DYK_ATEPRI >= M->DYK_DEPRI'		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)  + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128)  + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)	, ; //X3_USADO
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
	''																		, ; //X3_PICTVAR
	'AllTrim(M->DYK_TIPPRI)$"01;03"'								, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																	} ) //X3_PYME

aAdd( aSX3, { ;
	'DYK'																						  						  , ; //X3_ARQUIVO
	'08'											  																	  , ; //X3_ORDEM
	'DYK_CORPRI'																			  						  , ; //X3_CAMPO
	'C'											  																	  , ; //X3_TIPO
	1																							  						  , ; //X3_TAMANHO
	0												  																	  , ; //X3_DECIMAL
	'Cor'																					  							  , ; //X3_TITULO
	'Color'											  																  , ; //X3_TITSPA
	'Color'									  																		  , ; //X3_TITENG
	'Cor p/Prioridade de Entr.'													  							  , ; //X3_DESCRIC
	'Color de prioridad para la entrega'										  							  , ; //X3_DESCSPA
	'Color for priority delivery'		  																		  , ; //X3_DESCENG
	''																						  							  , ; //X3_PICTURE
	''											  																		  , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)  											  + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128)  											  + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)												  , ; //X3_USADO
	''																						  							  , ; //X3_RELACAO
	''											  																		  , ; //X3_F3
	1											  																		  , ; //X3_NIVEL
	Chr(150) + Chr(128)																	  						  , ; //X3_RESERV
	''																						  							  , ; //X3_CHECK
	''											  																		  , ; //X3_TRIGGER
	''																								  					  , ; //X3_PROPRI
	'S'												  																  , ; //X3_BROWSE
	'A'																						  						  , ; //X3_VISUAL
	'R'											  																	  , ; //X3_CONTEXT
	''																						  							  , ; //X3_OBRIGAT
	''											  																		  , ; //X3_VLDUSER
	'1=Amarelo;2=Azul;3=Branco;4=Cinza;5=Laranja;6=Marrom;7=Preto;8=Rosa;9=Verde;A=Vermelho', ; //X3_CBOX
	'1=Amarillo;2=Azul;3=Blanco;4=Gris;5=Naranja;6=Marrón;7=Negro;8=Rosa;9=Verde;A=Rojo'	  , ; //X3_CBOXSPA
	'1=Yellow;2=Blue;3=White;4=Gray;5=Orange;6=Brown;7=Black;8=Rose;9=Green;A=Red'			  , ; //X3_CBOXENG
	''																													  , ; //X3_PICTVAR
	''																													  , ; //X3_WHEN
	''																													  , ; //X3_INIBRW
	''																												     , ; //X3_GRPSXG
	''																													  , ; //X3_FOLDER
	'N'																												  } ) //X3_PYME

dbSelectArea("SX3")
SX3->(DbSetOrder(1)) 
SX3->(MsSeek("DTA"+"z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DTA"
	cOrdemOld  := SX3->X3_ORDEM
EndIf
cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
cOrdem    := cOrdemOld	//Guarda o Ultima ordem	
// DTA 
aAdd( aSX3, { ;
	'DTA'																		 , ; //X3_ARQUIVO
	cOrdem																		 , ; //X3_ORDEM
	'DTA_TIPAGD'															 , ; //X3_CAMPO
	'C'																		 , ; //X3_TIPO
	1																			 , ; //X3_TAMANHO
	0																			 , ; //X3_DECIMAL
	'Tipo Agend.'															 , ; //X3_TITULO
	'Tipo'																	 , ; //X3_TITSPA
	'Type of Sch.'															 , ; //X3_TITENG
	'Tipo do Agendamento'												 , ; //X3_DESCRIC
	'Tipo de programación'												 , ; //X3_DESCSPA
	'Type of Schedule'													 , ; //X3_DESCENG
	''																			 , ; //X3_PICTURE
	'Pertence("1234")'													 , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)  	 + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)  	 + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)		 , ; //X3_USADO
	'Iif(Inclui,"",TmsA210Agd("DYD_TIPAGD"))'				 		 , ; //X3_RELACAO
	''																			 , ; //X3_F3
	1																			 , ; //X3_NIVEL
	Chr(134) + Chr(128)													 , ; //X3_RESERV
	''																			 , ; //X3_CHECK
	''																			 , ; //X3_TRIGGER
	''																			 , ; //X3_PROPRI
	'N'																		 , ; //X3_BROWSE
	'A'																		 , ; //X3_VISUAL
	'R'																		 , ; //X3_CONTEXT
	''																		    , ; //X3_OBRIGAT
	''																			 , ; //X3_VLDUSER
	'0=Prioridade Cliente;1=Prioridade Transportador;2=Cliente;3=Transportador;4=Aguardando Agendamento', ; //X3_CBOX
	'0=Prioridad Cliente;1=Prioridad Transportista;2=Cliente;3=Transportista;4=Esperando Programacion', ; //X3_CBOXSPA
	'0=Customer Priority;1=Carrier Priority;2=Customer;3=Carrier;4=Waiting Schedule', ; //X3_CBOXENG
	''																			 , ; //X3_PICTVAR
	''																			 , ; //X3_WHEN
	''																	   	 , ; //X3_INIBRW
	''																			 , ; //X3_GRPSXG
	''																			 , ; //X3_FOLDER
	'N'																		 } ) //X3_PYME

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)

aAdd( aSX3, { ;
	'DTA'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DTA_DATAGD'														, ; //X3_CAMPO
	'D'																	, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Data Agend.'														, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	'Date of Sch.'														, ; //X3_TITENG
	'Data de Agendamento'											, ; //X3_DESCRIC
	'Fecha de nombramiento'											, ; //X3_DESCSPA
	'Date of Schedule'												, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''														    			, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)  + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)  + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)	, ; //X3_USADO
	'Iif(Inclui,CTOD("  /  /    "),TmsA210Agd("DYD_DATAGD"))'					, ; //X3_RELACAO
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

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)

aAdd( aSX3, { ;
	'DTA'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DTA_PRDAGD'														, ; //X3_CAMPO
	'C'																	, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Periodo'															, ; //X3_TITULO
	'Período'															, ; //X3_TITSPA
	'Period'																, ; //X3_TITENG
	'Periodo para Entrega'											, ; //X3_DESCRIC
	'Plazo de entrega'												, ; //X3_DESCSPA
	'Time for delivery'												, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'Pertence("1234")'								 				, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)  + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)  + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)	, ; //X3_USADO
	'Iif(Inclui,"",TmsA210Agd("DYD_PRDAGD"))'					, ; //X3_RELACAO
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
	'1=A partir de;2=Ate;3=De / Ate;4=Na hora'				, ; //X3_CBOX
	'1=De;2=A;3=De / A;4=A tiempo'								, ; //X3_CBOXSPA
	'1=From;2=To;3=To / From; 4=On time'						, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																	} ) //X3_PYME

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)

aAdd( aSX3, { ;
	'DTA'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DTA_INIAGD'														, ; //X3_CAMPO
	'C'																	, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Hr.Ini.Agend'														, ; //X3_TITULO
	'Inicie la Prog.'													, ; //X3_TITSPA
	'Start Time'														, ; //X3_TITENG
	'Hora Inicial Agd. Entrega'									, ; //X3_DESCRIC
	'Inicie la programación de entrega'							, ; //X3_DESCSPA
	'Start time delivery schedule'								, ; //X3_DESCENG
	'@R 99:99'															, ; //X3_PICTURE
	''  			 														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)  + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)  + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)	, ; //X3_USADO
	'Iif(Inclui,"",TmsA210Agd("DYD_INIAGD"))'					, ; //X3_RELACAO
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

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)

aAdd( aSX3, { ;
	'DTA'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DTA_FIMAGD'														, ; //X3_CAMPO
	'C'																	, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Hr.Fim Agend'														, ; //X3_TITULO
	'Finalización'														, ; //X3_TITSPA
	'End Time'															, ; //X3_TITENG
	'Hora Final Agd. Entrega'										, ; //X3_DESCRIC
	'Finalización programación de entrega'						, ; //X3_DESCSPA
	'End time delivery schedule'									, ; //X3_DESCENG
	'@R 99:99'															, ; //X3_PICTURE
	'' 			  														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)  + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)  + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)	, ; //X3_USADO
	'Iif(Inclui,"",TmsA210Agd("DYD_FIMAGD"))'					, ; //X3_RELACAO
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

Return aClone( aSX3 )


//--------------------------------------------------------------------
/*/{Protheus.doc} TMSAtuSIX
Função de processamento da gravação do SIX - Indices

@author TOTVS Protheus
@since  16/10/2014
@obs    Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function TMSAtuSIX()
Local aSIX      := {}

//
// Tabela DYD
//
aAdd( aSIX, { ;
	'DYD'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'DYD_FILIAL+DYD_NUMAGD'													, ; //CHAVE
	'Agendamento + Item'													, ; //DESCRICAO
	'Programacion + Item'													, ; //DESCSPA
	'Scheduling + Item'														, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'DYD'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'DYD_FILIAL+DYD_FILDOC+DYD_DOC+DYD_SERIE+DYD_NUMAGD'					, ; //CHAVE
	'Fil. Docto + No.Docto. + Serie Docto. + Agendamento'					, ; //DESCRICAO
	'Suc. Docto + Num.Docto. + Serie Docto. + Programacion'					, ; //DESCSPA
	'Bill Brch + Bill Nr. + Bill Serial + Scheduling'						, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela DYJ
//
aAdd( aSIX, { ;
	'DYJ'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'DYJ_FILIAL+DYJ_FILDOC+DYJ_DOC+DYJ_SERIE+DYJ_NUMAGD+DYJ_ITEAGD'			, ; //CHAVE
	'Fil.Doc + Documento + Serie + Agendamento + Item Agd.Ent'				, ; //DESCRICAO
	'Suc.Doc + Documento + Serie + Pr en Agenda + Item PAg.Ent'				, ; //DESCSPA
	'Doc. Br. + Document + Series + Scheduling + Del.Sch.Item'				, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'DYJ'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'DYJ_FILIAL+DYJ_NUMAGD+DYJ_ITEAGD'										, ; //CHAVE
	'Agendamento + Item Agd.Ent'											, ; //DESCRICAO
	'Pr en Agenda + Item PAg.Ent'											, ; //DESCSPA
	'Scheduling + Del.Sch.Item'												, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela DYK
//
If SIX->(!MsSeek("DYK1"))
	aAdd( aSIX, { ;
		'DYK'																							  , ; //INDICE
		'1'																							  , ; //ORDEM
		'DYK_FILIAL+DYK_CODPRI+DYK_TIPPRI'													  , ; //CHAVE
		'Codigo+Tipo'																				  , ; //DESCRICAO
		'Código+Tipo'																				  , ; //DESCSPA
		'Code+Type'																					  , ; //DESCENG
		'S'																							  , ; //PROPRI
		''																								  , ; //F3
		''																								  , ; //NICKNAME
		'S'																							  } ) //SHOWPESQ
EndIf
	
Return aClone( aSIX )


//--------------------------------------------------------------------
/*/{Protheus.doc} TMSAtuSX7
Função de processamento da gravação do SX7 - Gatilhos

@author TOTVS Protheus
@since  16/10/2014
@obs    Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function TMSAtuSX7()
Local aSX7      := {}

//
// Campo DYD_DOC
//
aAdd( aSX7, { ;
	'DYD_DOC'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'DT6->DT6_CLIREM'														, ; //X7_REGRA
	'DYD_CLIREM'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'DT6'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	"xFilial('DT6')+M->DYD_FILDOC+M->DYD_DOC+M->DYD_SERIE"					, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'DYD_DOC'																, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'DT6->DT6_LOJREM'														, ; //X7_REGRA
	'DYD_LOJREM'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	"xFilial('DT6')+M->DYD_FILDOC+M->DYD_DOC+M->DYD_SERIE"			, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'DYD_DOC'																, ; //X7_CAMPO
	'003'																	, ; //X7_SEQUENC
	'SA1->A1_NOME'															, ; //X7_REGRA
	'DYD_NOMREM'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SA1'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	"xFilial('SA1')+M->DYD_CLIREM+M->DYD_LOJREM"							, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'DYD_DOC'																, ; //X7_CAMPO
	'004'																	, ; //X7_SEQUENC
	'DT6->DT6_CLIDES'														, ; //X7_REGRA
	'DYD_CLIDES'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'DT6'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	"xFilial('DT6')+M->DYD_FILDOC+M->DYD_DOC+M->DYD_SERIE"					, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'DYD_DOC'																, ; //X7_CAMPO
	'005'																	, ; //X7_SEQUENC
	'DT6->DT6_LOJDES'														, ; //X7_REGRA
	'DYD_LOJDES'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'DYD_DOC'																, ; //X7_CAMPO
	'006'																	, ; //X7_SEQUENC
	'SA1->A1_NOME'															, ; //X7_REGRA
	'DYD_NOMDES'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SA1'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	"xFilial('SA1')+M->DYD_CLIDES+M->DYD_LOJDES"							, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'DYD_DOC'																, ; //X7_CAMPO
	'007'																	, ; //X7_SEQUENC
	'SA1->A1_CDRDES'														, ; //X7_REGRA
	'DYD_CDRORI'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SA1'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	"xFilial('SA1')+M->DYD_CLIREM+M->DYD_LOJREM"							, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'DYD_DOC'																, ; //X7_CAMPO
	'008'																	, ; //X7_SEQUENC
	'SA1->A1_CDRDES'														, ; //X7_REGRA
	'DYD_CDRDES'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SA1'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	"xFilial('SA1')+M->DYD_CLIDES+M->DYD_LOJDES"							, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo DYD_FILDOC
//
aAdd( aSX7, { ;
	'DYD_FILDOC'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'DT6->DT6_CLIREM'														, ; //X7_REGRA
	'DYD_CLIREM'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'DT6'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	"xFilial('DT6')+M->DYD_FILDOC+M->DYD_DOC+M->DYD_SERIE"					, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'DYD_FILDOC'															, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'DT6->DT6_LOJREM'														, ; //X7_REGRA
	'DYD_LOJREM'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	"xFilial('DT6')+M->DYD_FILDOC+M->DYD_DOC+M->DYD_SERIE"			, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'DYD_FILDOC'															, ; //X7_CAMPO
	'003'																	, ; //X7_SEQUENC
	'SA1->A1_NOME'															, ; //X7_REGRA
	'DYD_NOMREM'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SA1'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	"xFilial('SA1')+M->DYD_CLIREM+M->DYD_LOJREM"							, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'DYD_FILDOC'															, ; //X7_CAMPO
	'004'																	, ; //X7_SEQUENC
	'DT6->DT6_CLIDES'														, ; //X7_REGRA
	'DYD_CLIDES'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'DT6'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	"xFilial('DT6')+M->DYD_FILDOC+M->DYD_DOC+M->DYD_SERIE"					, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'DYD_FILDOC'															, ; //X7_CAMPO
	'005'																	, ; //X7_SEQUENC
	'DT6->DT6_LOJDES'														, ; //X7_REGRA
	'DYD_LOJDES'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'DYD_FILDOC'															, ; //X7_CAMPO
	'006'																	, ; //X7_SEQUENC
	'SA1->A1_NOME'															, ; //X7_REGRA
	'DYD_NOMDES'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SA1'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	"xFilial('SA1')+M->DYD_CLIDES+M->DYD_LOJDES"							, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'DYD_FILDOC'															, ; //X7_CAMPO
	'007'																	, ; //X7_SEQUENC
	'SA1->A1_CDRDES'														, ; //X7_REGRA
	'DYD_CDRORI'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SA1'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	"xFilial('SA1')+M->DYD_CLIREM+M->DYD_LOJREM"							, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'DYD_FILDOC'															, ; //X7_CAMPO
	'008'																	, ; //X7_SEQUENC
	'SA1->A1_CDRDES'														, ; //X7_REGRA
	'DYD_CDRDES'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SA1'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	"xFilial('SA1')+M->DYD_CLIDES+M->DYD_LOJDES"							, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo DYD_SERIE
//
aAdd( aSX7, { ;
	'DYD_SERIE'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'DT6->DT6_CLIREM'														, ; //X7_REGRA
	'DYD_CLIREM'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'DT6'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	"xFilial('DT6')+M->DYD_FILDOC+M->DYD_DOC+M->DYD_SERIE"					, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'DYD_SERIE'																, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'DT6->DT6_LOJREM'														, ; //X7_REGRA
	'DYD_LOJREM'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'DYD_SERIE'																, ; //X7_CAMPO
	'003'																	, ; //X7_SEQUENC
	'SA1->A1_NOME'															, ; //X7_REGRA
	'DYD_NOMREM'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SA1'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	"xFilial('SA1')+M->DYD_CLIREM+M->DYD_LOJREM"							, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'DYD_SERIE'																, ; //X7_CAMPO
	'004'																	, ; //X7_SEQUENC
	'DT6->DT6_CLIDES'														, ; //X7_REGRA
	'DYD_CLIDES'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'DT6'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	"xFilial('DT6')+M->DYD_FILDOC+M->DYD_DOC+M->DYD_SERIE"					, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'DYD_SERIE'																, ; //X7_CAMPO
	'005'																	, ; //X7_SEQUENC
	'DT6->DT6_LOJDES'														, ; //X7_REGRA
	'DYD_LOJDES'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'DYD_SERIE'																, ; //X7_CAMPO
	'006'																	, ; //X7_SEQUENC
	'SA1->A1_NOME'															, ; //X7_REGRA
	'DYD_NOMDES'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SA1'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	"xFilial('SA1')+M->DYD_CLIDES+M->DYD_LOJDES"							, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'DYD_SERIE'																, ; //X7_CAMPO
	'007'																	, ; //X7_SEQUENC
	'SA1->A1_CDRDES'														, ; //X7_REGRA
	'DYD_CDRORI'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SA1'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	"xFilial('SA1')+M->DYD_CLIREM+M->DYD_LOJREM"							, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'DYD_SERIE'																, ; //X7_CAMPO
	'008'																	, ; //X7_SEQUENC
	'SA1->A1_CDRDES'														, ; //X7_REGRA
	'DYD_CDRDES'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SA1'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	"xFilial('SA1')+M->DYD_CLIDES+M->DYD_LOJDES"							, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC


Return aClone( aSX7 )


//--------------------------------------------------------------------
/*/{Protheus.doc} TMSAtuSXB
Função de processamento da gravação do SXB - Consultas Padrao

@author TOTVS Protheus
@since  16/10/2014
@obs    Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function TMSAtuSXB()
Local aSXB      := {}

//
// Consulta DT61
//
aAdd( aSXB, { ;
	'DT61'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Documentos Transp.'													, ; //XB_DESCRI
	'Documentos Transp.'													, ; //XB_DESCSPA
	'Transp Documents'													, ; //XB_DESCENG
	'DT6'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DT61'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Fil.Doc+Doc+Serie'													, ; //XB_DESCRI
	'Suc.doc+Doc+Serie'													, ; //XB_DESCSPA
	'Branch.Doc+Doc+Serie'												, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DT61'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Fil.Docto.'															, ; //XB_DESCRI
	'Suc.Docto.'															, ; //XB_DESCSPA
	'Branch Doc'															, ; //XB_DESCENG
	'DT6_FILDOC'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DT61'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'No.Docto.'															, ; //XB_DESCRI
	'Num.Docto.'															, ; //XB_DESCSPA
	'Doc No.'																, ; //XB_DESCENG
	'DT6_DOC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DT61'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Serie Docto.'														, ; //XB_DESCRI
	'Serie Docto.'														, ; //XB_DESCSPA
	'Doc Series'															, ; //XB_DESCENG
	'DT6_SERIE'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DT61'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'DT6->DT6_FILDOC'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DT61'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'DT6->DT6_DOC'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DT61'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'DT6->DT6_SERIE'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DT61'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'A018VldDoc()'														} ) //XB_CONTEM

//
// Consulta DYK
//
aAdd( aSXB, { ;
	'DYK'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Prioridade Agend.'													, ; //XB_DESCRI
	'Prioridad de programación'											, ; //XB_DESCSPA
	'Priority Scheduling'												, ; //XB_DESCENG
	'DYK'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DYK'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo+tipo'															, ; //XB_DESCRI
	'Código+tipo'															, ; //XB_DESCSPA
	'Code+Type'															, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DYK'																	, ; //XB_ALIAS
	'3'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cadastra Novo'														, ; //XB_DESCRI
	'Incluye Nuevo'														, ; //XB_DESCSPA
	'Add New'																, ; //XB_DESCENG
	'01'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DYK'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Código'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	'DYK_CODPRI'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DYK'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Prioridade'															, ; //XB_DESCRI
	'Prioridad'															, ; //XB_DESCSPA
	'Priority'																, ; //XB_DESCENG
	'DYK_DESPRI'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DYK'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'De x Dias'															, ; //XB_DESCRI
	'De x Día'																, ; //XB_DESCSPA
	'Of x Days'															, ; //XB_DESCENG
	'DYK_DEPRI'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DYK'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Ate x Dias'															, ; //XB_DESCRI
	'A x Día'																, ; //XB_DESCSPA
	'To x Days'															, ; //XB_DESCENG
	'DYK_ATEPRI'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DYK'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'DYK->DYK_CODPRI'														} ) //XB_CONTEM

//
// Consulta DLCPAE
//
aAdd( aSXB, { ;
	'DLCPAE'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Prioridade Entrega'													, ; //XB_DESCRI
	'Prioridad de entrega'												, ; //XB_DESCSPA
	'Priority Delivery'													, ; //XB_DESCENG
	'DYK'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DLCPAE'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'TmsTipoPAE()'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DLCPAE'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'VAR_IXB'																} ) //XB_CONTEM
	
	
//
// Consulta DYDSTA
//
aAdd( aSXB, { ;
	'DYDSTA'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Status Agendamento'													, ; //XB_DESCRI
	'Estatus Prog Agenda'												, ; //XB_DESCSPA
	'Scheduling Status'													, ; //XB_DESCENG
	'SX5'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DYDSTA'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	' '																		, ; //XB_DESCRI
	' '																		, ; //XB_DESCSPA
	' '																		, ; //XB_DESCENG
	'TMSValField("AGDENT",,,.T.)'										} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DYDSTA'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	' '																		, ; //XB_COLUNA
	' '																		, ; //XB_DESCRI
	' '																		, ; //XB_DESCSPA
	' '																		, ; //XB_DESCENG
	'VAR_IXB'																} ) //XB_CONTEM	

Return aClone( aSXB )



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
Local aArea    := GetArea()
Local aAreaDic := SX1->( GetArea() )
Local aEstrut  := {}
Local aStruDic := SX1->( dbStruct() )
Local aDados   := {}
Local nI       := 0
Local nJ       := 0
Local nTam1    := Len( SX1->X1_GRUPO )
Local nTam2    := Len( SX1->X1_ORDEM )
Local nTamFil	:= TamSX3('DTC_FILIAL')[1]
Local nTamCli := TamSX3('DTC_CLIREM')[1]
Local nTamLoj := TamSX3('DTC_LOJREM')[1]

aEstrut := { "X1_GRUPO"  , "X1_ORDEM"  , "X1_PERGUNT", "X1_PERSPA" , "X1_PERENG" , "X1_VARIAVL", "X1_TIPO"   , ;
             "X1_TAMANHO", "X1_DECIMAL", "X1_PRESEL" , "X1_GSC"    , "X1_VALID"  , "X1_VAR01"  , "X1_DEF01"  , ;
             "X1_DEFSPA1", "X1_DEFENG1", "X1_CNT01"  , "X1_VAR02"  , "X1_DEF02"  , "X1_DEFSPA2", "X1_DEFENG2", ;
             "X1_CNT02"  , "X1_VAR03"  , "X1_DEF03"  , "X1_DEFSPA3", "X1_DEFENG3", "X1_CNT03"  , "X1_VAR04"  , ;
             "X1_DEF04"  , "X1_DEFSPA4", "X1_DEFENG4", "X1_CNT04"  , "X1_VAR05"  , "X1_DEF05"  , "X1_DEFSPA5", ;
             "X1_DEFENG5", "X1_CNT05"  , "X1_F3"     , "X1_PYME"   , "X1_GRPSXG" , "X1_HELP"   , "X1_PICTURE", ;
             "X1_IDFIL"   }

//
// Perguntas TMSA018
//                                                                                                              
aAdd( aDados, {'TMSA018','01','Filial Origem de?'           ,'Sucursal fuente de?'     	,'Branch source?'           ,'MV_CH0','C',nTamFil,0,0,'G','','mv_par01',''             ,'','','','',''               ,'','','','',''             ,'','','','',''               ,'','','','',''            ,'','','','DLB','N','033','','',''} )
aAdd( aDados, {'TMSA018','02','Filial Origem ate?'          ,'Sucursal fuente a?'      	,'Branch origin to?'        ,'MV_CH1','C',nTamFil,0,0,'G','','mv_par02',''             ,'','','','',''               ,'','','','',''             ,'','','','',''               ,'','','','',''            ,'','','','DLB','N','033','','',''} )
aAdd( aDados, {'TMSA018','03','Filial de Destino de?'       ,'De sucursal de destino?' 	,'Destination Branch from?' ,'MV_CH2','C',nTamFil,0,0,'G','','mv_par03',''             ,'','','','',''               ,'','','','',''             ,'','','','',''               ,'','','','',''            ,'','','','DLB','N','033','','',''} )
aAdd( aDados, {'TMSA018','04','Filial de Destino ate?'      ,'A sucursal de destino?'  	,'Destination Branch to?'   ,'MV_CH3','C',nTamFil,0,0,'G','','mv_par04',''             ,'','','','',''               ,'','','','',''             ,'','','','',''               ,'','','','',''            ,'','','','DLB','N','033','','',''} )
aAdd( aDados, {'TMSA018','05','Data Emissao de?'            ,'Fecha de emisión de?'    ,'Date of issuance?'        ,'MV_CH4','D',8		,0,0,'G','','mv_par05',''             ,'','','','',''               ,'','','','',''             ,'','','','',''               ,'','','','',''            ,'','','',''   ,'N','','','',''} )
aAdd( aDados, {'TMSA018','06','Data Emissao ate?'           ,'Fecha de emisión a?'     ,'Date issue until?'        ,'MV_CH5','D',8		,0,0,'G','','mv_par06',''             ,'','','','',''               ,'','','','',''             ,'','','','',''               ,'','','','',''            ,'','','',''   ,'N','','','',''} )
aAdd( aDados, {'TMSA018','07','Status Agendamento de?'      ,'De estatus de programacion?' ,'Scheduling Status from?','MV_CH6','C',1		,0,0,'G','Pertence("123456")','mv_par07',''    			,'','','','',''        		  ,'','','','',''  			 ,'','','','',''					,'','','','',''		      ,'','','','DYDSTA','N','','','',''} )
aAdd( aDados, {'TMSA018','08','Status Agendamento ate?'     ,'A estatus de programacion?' ,'Scheduling Status to?'	,'MV_CH7','C',1		,0,0,'G','Pertence("123456")','mv_par08',''    			,'','','','',''        		  ,'','','','',''  			 ,'','','','',''					,'','','','',''		      ,'','','','DYDSTA','N','','','',''} )
aAdd( aDados, {'TMSA018','09','Cliente Remetente de?'       ,'Cliente remitente de?'   ,'Customer Sender?'          ,'MV_CH8','C',nTamCli,0,0,'G','','mv_par09',''             ,'','','','',''               ,'','','','',''             ,'','','','',''               ,'','','','',''            ,'','','','SA1','N','001','','',''} )
aAdd( aDados, {'TMSA018','10','Loja Remetente de?'          ,'Tienda del remitente de?','Store Sender?'             ,'MV_CH9','C',nTamLoj,0,0,'G','','mv_par10',''             ,'','','','',''               ,'','','','',''             ,'','','','',''               ,'','','','',''            ,'','','',''   ,'N','002','','',''} )
aAdd( aDados, {'TMSA018','11','Cliente Remetente ate?'      ,'Cliente remitente a?'    ,'Client to Sender?'         ,'MV_CHA','C',nTamCli,0,0,'G','','mv_par11',''             ,'','','','',''               ,'','','','',''             ,'','','','',''               ,'','','','',''            ,'','','','SA1','N','001','','',''} )
aAdd( aDados, {'TMSA018','12','Loja Remetente ate?'         ,'Tienda del remitente a?' ,'Store up to Sender?'       ,'MV_CHB','C',nTamLoj,0,0,'G','','mv_par12',''             ,'','','','',''               ,'','','','',''             ,'','','','',''               ,'','','','',''            ,'','','',''   ,'N','002','','',''} )
aAdd( aDados, {'TMSA018','13','Cliente Destinatario de?'    ,'Cliente destinatario de?','Customer recipient?'       ,'MV_CHC','C',nTamCli,0,0,'G','','mv_par13',''             ,'','','','',''               ,'','','','',''             ,'','','','',''               ,'','','','',''            ,'','','','SA1','N','001','','',''} )
aAdd( aDados, {'TMSA018','14','Loja Destinatario de?'       ,'Tienda destinatario de?' ,'Store Recipient?'          ,'MV_CHD','C',nTamLoj,0,0,'G','','mv_par14',''             ,'','','','',''               ,'','','','',''             ,'','','','',''               ,'','','','',''            ,'','','',''   ,'N','002','','',''} )
aAdd( aDados, {'TMSA018','15','Cliente Destinatario ate?'   ,'cliente destinatario de?','Customer recipient until?' ,'MV_CHE','C',nTamCli,0,0,'G','','mv_par15',''             ,'','','','',''               ,'','','','',''             ,'','','','',''               ,'','','','',''            ,'','','','SA1','N','001','','',''} )
aAdd( aDados, {'TMSA018','16','Loja Destinatario ate?'      ,'Tienda destinatario a?'  ,'Store the recipient?'      ,'MV_CHF','C',nTamLoj,0,0,'G','','mv_par16',''             ,'','','','',''               ,'','','','',''             ,'','','','',''               ,'','','','',''            ,'','','',''   ,'N','002','','',''} )


//
// Perguntas TMSA141A
//
aAdd( aDados, {'TMSA141A','07','Tipo Agend. Entrega de?'     ,'Tipo de progr.de la entrega de?','Type scheduling delivery?'    ,'MV_CH7','C',1,0,0,'C','','mv_par07','Prior. Cliente'   ,'','','','','Prior. Transp.'        ,'','','','','Cliente','','','','','Transportador','','','','','Aguard. Agend.'            ,'','','',''   ,'N','','','',''} )
aAdd( aDados, {'TMSA141A','08','Tipo Agend. Entrega ate?'    ,'Tipo de progr.de la entrega a?' ,'Type scheduling delivery?'    ,'MV_CH8','C',1,0,0,'C','','mv_par08','Prior. Cliente'   ,'','','','','Prior. Transp.'        ,'','','','','Cliente','','','','','Transportador','','','','','Aguard. Agend.'            ,'','','',''   ,'N','','','',''} )
aAdd( aDados, {'TMSA141A','09','Prioridade Agd. Entrega de?' ,'Prioridad de entrega progr. de?','Priority scheduling delivery?','MV_CH9','C',3,0,0,'G','','mv_par09',''             ,'','','','',''               ,'','','','',''             ,'','','','',''               ,'','','','',''            ,'','','','DYK','N','','','',''} )
aAdd( aDados, {'TMSA141A','10','Prioridade Agd. Entrega ate?','Prioridad de entrega progr. a?' ,'Priority scheduling delivery?','MV_CHA','C',3,0,0,'G','','mv_par10',''             ,'','','','',''               ,'','','','',''             ,'','','','',''               ,'','','','',''            ,'','','','DYK','N','','','',''} )

//
// Perguntas TMSR630
//
aAdd( aDados, {'TMSR630','01','Dt. Agendamento de?'          ,'Fecha Horario de?'              ,'Date Schedule?'               ,'MV_CH1','D',8,0,0,'G',''					   ,'mv_par01',''             ,'','','','',''               ,'','','','',''             ,'','','','',''               ,'','','','',''            ,'','','',''   ,'N','','','',''} )
aAdd( aDados, {'TMSR630','02','Dt. Agendamento ate?'         ,'Fecha Horario a?'               ,'Date Schedule?'               ,'MV_CH2','D',8,0,0,'G',''					   ,'mv_par02',''             ,'','','','',''               ,'','','','',''             ,'','','','',''               ,'','','','',''            ,'','','',''   ,'N','','','',''} )
aAdd( aDados, {'TMSR630','03','Status de ?'					 ,'Estatus de?'					   ,'Status?'					        ,'MV_CH3','C',1,0,0,'G','Pertence("123456")'	,'mv_par03',''             ,'','','','',''               ,'','','','',''             ,'','','','',''               ,'','','','',''            ,'','','','DYDSTA','N','','','',''} )
aAdd( aDados, {'TMSR630','04','Status ate ?' 				    ,'Estatus a?' 					   ,'Status?'					        ,'MV_CH4','C',1,0,0,'G','Pertence("123456")'	,'mv_par04',''             ,'','','','',''               ,'','','','',''             ,'','','','',''               ,'','','','',''            ,'','','','DYDSTA','N','','','',''} )
aAdd( aDados, {'TMSR630','05','Qtd. Horas de Atraso de?'	 ,'Cant . Horas de Retraso de?'	   ,'Qty . Hours of Delay?'		    ,'MV_CH5','N',2,0,0,'G',''					   ,'mv_par05',''             ,'','','','',''               ,'','','','',''             ,'','','','',''               ,'','','','',''            ,'','','','','N','','','99',''} )
aAdd( aDados, {'TMSR630','06','Qtd. Horas de Atraso Ate?'	 ,'Cant . Horas de Retraso a?'	   ,'Qty . Hours of Delay?'		    ,'MV_CH6','N',2,0,0,'G',''					   ,'mv_par06',''             ,'','','','',''               ,'','','','',''             ,'','','','',''               ,'','','','',''            ,'','','','','N','','','99',''} )


//
// Perguntas TMS200
//
aAdd (aDados, {'TMB200','07','Gera Agendamento ?'      ,'Genera Progr en Agenda ? '  ,'Generate Scheduling ?'    ,'MV_CH7','N',1,0,1,'C','','mv_par07','Sim'          ,'','','','','Nao'            ,'','','','',''             ,'','','','',''               ,'','','','',''            ,'','','',''   ,'','','','',''} )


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
	Else
		If AllTrim( aDados[nI][1] ) == 'TMSA141A' .And. PadR( aDados[nI][2], nTam2 )== '07'
			If SX1->X1_DEF01 <> 'Prior.Cliente' 
				RecLock( "SX1", .F. )
				SX1->X1_DEF01:= 'Prior.Cliente'
				SX1->X1_DEF02:= 'Prior.Transp.'
				SX1->X1_DEF03:= 'Cliente'
				SX1->X1_DEF04:= 'Transportador'
				SX1->X1_DEF05:= 'Aguard.Agend.'
				MsUnLock()
			EndIf
		ElseIf AllTrim( aDados[nI][1] ) == 'TMSA141A' .And. PadR( aDados[nI][2], nTam2 )== '08'
			If SX1->X1_DEF01 <> 'Prior.Cliente' 
				RecLock( "SX1", .F. )
				SX1->X1_DEF01:= 'Prior.Cliente'
				SX1->X1_DEF02:= 'Prior.Transp.'
				SX1->X1_DEF03:= 'Cliente'
				SX1->X1_DEF04:= 'Transportador'
				SX1->X1_DEF05:= 'Aguard.Agend.'
				MsUnLock()
			EndIf
		ElseIf AllTrim( aDados[nI][1] ) == 'TMSR630' .And. Padr( aDados[nI][2], nTam2 )== '03'
			If SX1->X1_TAMANHO <> 1
				RecLock( "SX1", .F. )
				SX1->X1_PERGUNT := 'Status de ?'
				SX1->X1_PERSPA := 'Estatus de ?'
				SX1->X1_PERENG := 'Status?'
				SX1->X1_TAMANHO := 1
				SX1->X1_VALID := 'Pertence("123456")'
				SX1->X1_F3 := 'DYDSTA'
				MsUnLock()				
			EndIf
		ElseIf AllTrim( aDados[nI][1] ) == 'TMSR630' .And. Padr( aDados[nI][2], nTam2 )== '04'
			If SX1->X1_TAMANHO <> 1
				RecLock( "SX1", .F. )
				SX1->X1_PERGUNT := 'Status ate ?'
				SX1->X1_PERSPA := 'Estatus a ?'
				SX1->X1_PERENG := 'Status?'
				SX1->X1_TAMANHO := 1
				SX1->X1_VALID := 'Pertence("123456")'
				SX1->X1_F3 := 'DYDSTA'
				MsUnLock()				
			EndIf
		ElseIf AllTrim( aDados[nI][1] ) == 'TMSR630' .And. PadR( aDados[nI][2], nTam2 )== '05'
			If SX1->X1_GSC <> 'G' 
				RecLock( "SX1", .F. )
				SX1->X1_GSC:= 'G'
				MsUnLock()
			EndIf
		ElseIf AllTrim( aDados[nI][1] ) == 'TMSR630' .And. PadR( aDados[nI][2], nTam2 )== '06'
			If SX1->X1_GSC <> 'G' 
				RecLock( "SX1", .F. )
				SX1->X1_GSC:= 'G'
				MsUnLock()
			EndIf
		EndIf 
	EndIf
Next nI


RestArea( aAreaDic )
RestArea( aArea )



Return Nil





//--------------------------------------------------------------------
/*/{Protheus.doc} TMSAtuHlp
Retorna os dados para atualização dos Helps

@author TOTVS Protheus
@since  16/10/2014
@obs    Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version 1.0
/*/
//--------------------------------------------------------------------

Static Function TMSAtuHlp()

Local aHlpPor := {}
Local aHlpIng := {}
Local aHlpEsp := {}
              
PutHelp('PDYD_FILIAL',{'Filial do Sistema'                               ,''                                                ,''                                           ,''}, {'Sucursal del Sistema.'                               ,''                                                  ,''                                   },{'System Branch '                                    ,''                                                    ,''                 },.F.)
PutHelp('PDYD_NUMAGD',{'Código para controle do Agendamento de '         ,'Entregas.'                                       ,''                                           ,''}, {'Codigo para control de Programacion de '             ,'Entregas.'                                         ,''                                   },{'Code for control of Delivery Schedule.'            ,''                                                    ,''                 },.F.)
PutHelp('PDYD_TIPAGD',{'O campo Tipo de Agendamento de Entrega é'        ,'utilizado para informar a origem do '            ,'agendamento (responsabilidade).'            ,''}, {'El campo tipo de Programacion de Entrega se'         ,'utiliza para informar el origen de la programacion','(responsabilidad).'                 },{'The Delivery Schedule Type field is used to'       ,'indicate the origin of the schedule'                 ,'(responsibility).'},.F.)
PutHelp('PDYD_DATAGD',{'Data definida para o Agendamento de Entrega.'    ,''                                                ,''                                           ,''}, {'Fecha definida para la Programacion de Entrega.'     ,''                                                  ,''                                   },{'Date defined for the Delivery Schedule.'           ,''                                                    ,''                 },.F.)
PutHelp('PDYD_PRDAGD',{'Definir o período para efetivar a entrega'       ,''                                                ,''                                           ,''}, {'Establezca el período para efectuar la entrega.'     ,''                                                  ,''                                   },{'Set the period to effect delivery'                 ,''                                                    ,''                 },.F.)
PutHelp('PDYD_INIAGD',{'Hora definida para o Agendamento de Entrega.'    ,''                                                ,''                                           ,''}, {'Hora definida para la Programacion de Entrega.'      ,''                                                  ,''                                   },{'Time defined for the Delivery Schedule.'           ,''                                                    ,''                 },.F.)
PutHelp('PDYD_FIMAGD',{'Hora definida para o Agendamento de Entrega.'    ,''                                                ,''                                           ,''}, {'Hora definida para la Programacion de Entrega.'      ,''                                                  ,''                                   },{'Time defined for the Delivery Schedule.'           ,''                                                    ,''                 },.F.)
PutHelp('PDYD_MOTAGD',{'Motivo para o Agendamento da Entrega.'           ,'Informar tanto no primeiro Agendamento, '        ,'quanto nas manutenções Agendamento.'        ,''}, {'Motivo para la Programacion de la Entrega.'          ,'Informe tanto en la primera Programacion como'     ,'en los mantenimientos Programacion.'},{'Reason for Delivery Schedule.'                     ,'Enter it both in the first scheduling as in Schedule','maintenance.'     },.F.)
PutHelp('PDYD_FILDOC',{'Filial reponsável pelo Documento que obteve'     ,'Reagendamento de Entrega.'                       ,''                                           ,''}, {'Sucursal responsable del Documento que obtuvo'       ,'Reprogramacion de Entrega.'                        ,''                                   },{'Branch responsible for the Document which'         ,'obtained Delivery Rescheduling.'                     ,''                 },.F.)
PutHelp('PDYD_DOC'   ,{'Documento que obteve Reagendamento de Entrega.'  ,''                                                ,''                                           ,''}, {'Documento que obtuvo Reprogramacion de Entrega.'     ,''                                                  ,''                                   },{'Document which obtained Delivery Rescheduling.'    ,''                                                    ,''                 },.F.)
PutHelp('PDYD_SERIE' ,{'Série do Documento com Reagendamento de'         ,'Entrega'                                         ,''                                           ,''}, {'Serie del Documento con Reprogramacion de'           ,'Entrega'                                           ,''                                   },{'Series of the Document with Delivery Rescheduling.',''                                                    ,''                 },.F.)
PutHelp('PDYD_DTCAGD',{'Data de cancelamento do Agendamento de'          ,'Entrega'                                         ,''                                           ,''}, {'Fecha de cancelación de la orden de entrega'         ,''                                                  ,''                                   },{'Date of cancellation of the delivery schedule.'    ,''                                                    ,''                 },.F.)
PutHelp('PDYD_USUAGD',{'Código Usuário responsável pelo Agendamento'     ,'de Entrega'                                      ,''                                           ,''}, {'Código Usuario responsable de la entrega'            ,'de programación.'                                  ,''                                   },{'User Code responsible for scheduling delivery.'    ,''                                                    ,''                 },.F.)
PutHelp('PDYD_NOMUSR',{'Usuário responsável pelo Agendamento de'         ,'Entrega'                                         ,''                                           ,''}, {'Usuario responsable de la entrega de programación.'  ,''                                                  ,''                                   },{'User responsible for scheduling delivery.'         ,''                                                    ,''                 },.F.)

PutHelp('PDYJ_FILIAL',{'Filial do Sistema'                               ,''                                                ,''                                           ,''}, {'Sucursal del Sistema.'                               ,''                                                  ,''                                   },{'System Branch '                                    ,''                                                    ,''                 },.F.)
PutHelp('PDYJ_NUMAGD',{'Código para controle do Agendamento de '         ,'Entregas.'                                       ,''                                           ,''}, {'Codigo para control de Programacion de Entregas.'    ,''                                                  ,''                                   },{'Code for control of Delivery Schedule.'            ,''                                                    ,''                 },.F.)
PutHelp('PDYJ_FILDOC',{'Filial reponsável pelo Documento que '           ,'obteve Reagendamento de Entrega.'                ,''                                           ,''}, {'Sucursal responsable del Documento que obtuvo'       ,'Reprogramacion de Entrega.'                        ,''                                   },{'Branch responsible for the Document which'         ,'obtained Delivery Rescheduling.'                     ,''                 },.F.)
PutHelp('PDYJ_DOC'   ,{'Documento que obteve Reagendamento de '          ,'Entrega.'                                        ,''                                           ,''}, {'Documento que obtuvo Reprogramacion de Entrega.'     ,''                                                  ,''                                   },{'Document which obtained Delivery Rescheduling.'    ,''                                                    ,''                 },.F.)
PutHelp('PDYJ_SERIE' ,{'Série do Documento com Reagendamento de'         ,'Entrega'                                         ,''                                           ,''}, {'Serie del Documento con Reprogramacion de'           ,'Entrega'                                           ,''                                   },{'Series of the Document with Delivery Rescheduling.',''                                                    ,''                 },.F.)

PutHelp('PDYK_FILIAL',{'Filial do Sistema'                               ,''                                                ,''                                           ,''}, {'Sucursal del Sistema.'                               ,''                                                  ,''                                   },{'System Branch '                                    ,''                                                    ,''                 },.F.)
PutHelp('PDYK_CODPRI',{'Código para Prioridade de Entrega.'              ,''                                                ,''                                           ,''}, {'Código para el envío prioritario.'                   ,''                                                  ,''                                   },{'Code for Priority Shipping.'                       ,''                                                    ,''                 },.F.)
PutHelp('PDYK_DESPRI',{'Descrição da Prioridade de Entrega a ser'        ,'utilizada nos processos de Agendamento,'         ,'como: Programação de Carregamento, Viagens.',''}, {'Descripción del envío prioritario para ser utilizado','en el proceso de programación, tales como la'      ,'programación de carga, Viajes.'     },{'Description of Priority Shipping to be used in the','process of scheduling, such as Load Scheduling,'     ,'Travel.'          },.F.)
PutHelp('PDYK_TIPPRI',{'Informar o Tipo de Prioridade de Entrega:'       ,'Ex: Perda de Agendamento, Data Atual, Data'      ,'futura'                                     ,''}, {'Informe de entrega Prioridad tipo:'                  ,'Ejemplo: Pérdida de programación, la fecha actual,','el futuro de la fecha.'             },{'Report the type Priority Delivery:'                ,'Ex: Loss Scheduling, Current Date, Date future.'     ,''                 },.F.)
PutHelp('PDYK_DESCTP',{'Campo com o conteúdo descritivo do Tipo de'      ,'Prioridade de Entrega.'                          ,''                                           ,''}, {'Campo con el contenido descriptivo del tipo de'      ,'entrega urgente.'                                  ,''                                   },{'Field with the descriptive content of type'        ,'Priority Delivery.'                                  ,''                 },.F.)
PutHelp('PDYK_DEPRI' ,{'Informar a quantidade inicial de dias para'      ,'ordenação da Prioridade de Entrega.'             ,''                                           ,''}, {'Indique el número de días para la clasificación'     ,'inicial de entrega urgente.'                       ,''                                   },{'State the number of days for initial sorting of'   ,'Priority Delivery.'                                  ,''                 },.F.)
PutHelp('PDYK_ATEPRI',{'Informar a quantidade final de dias para'        ,'ordenação da Prioridade de Entrega.'             ,''                                           ,''}, {'Indique el número de días de retraso por haber'      ,'ordenado la entrega urgente.'                      ,''                                   },{'State the number of days late for ordering'        ,'Priority Delivery.'                                  ,''                 },.F.)
PutHelp('PDYK_CORPRI',{'Cor para detalhamento da Prioridade de '         ,'Entrega nas rotinas onde serão apresentados '    ,'os Agendamentos de Entregas.'               ,''}, {'Color para detallar las rutinas de prioridad de'     ,'entrega que establecerán la entrega de las Listas.',''                                   },{'Color for detailing Priority Delivery routines'    ,'which will set the Schedules Delivery.'              ,''                 },.F.)

PutHelp('PDTC_TIPAGD',{'O campo Tipo de Agendamento de Entrega é'        ,' utilizado para informar a origem do agendamento','(responsabilidade).'                        ,''}, {'El campo tipo de Programacion de Entrega se'         ,'utiliza para informar el origen de la programacion','(responsabilidad).'                 },{'The Delivery Schedule Type field is used to'       ,'indicate the origin of the schedule'                 ,'(responsibility).'},.F.)
PutHelp('PDTC_DATAGD',{'Data definida para o Agendamento de Entrega.'    ,''                                                ,''                                           ,''}, {'Fecha definida para la Programacion de Entrega.'     ,''                                                  ,''                                   },{'Date defined for the Delivery Schedule.'           ,''                                                    ,''                 },.F.)
PutHelp('PDTC_PRDAGD',{'Definir o período para efetivar a entrega'       ,''                                                ,''                                           ,''}, {'Establezca el período para efectuar la entrega.'     ,''                                                  ,''                                   },{'Set the period to effect delivery'                 ,''                                                    ,''                 },.F.)
PutHelp('PDTC_INIAGD',{'Hora definida para o Agendamento de Entrega.'    ,''                                                ,''                                           ,''}, {'Hora definida para la Programacion de Entrega.'      ,''                                                  ,''                                   },{'Time defined for the Delivery Schedule.'           ,''                                                    ,''                 },.F.)
PutHelp('PDTC_FIMAGD',{'Hora definida para o Agendamento de Entrega.'    ,''                                                ,''                                           ,''}, {'Hora definida para la Programacion de Entrega.'      ,''                                                  ,''                                   },{'Time defined for the Delivery Schedule.'           ,''                                                    ,''                 },.F.)
PutHelp('PDTC_MOTAGD',{'Motivo para o Agendamento da Entrega.'           ,'Informar tanto no primeiro Agendamento, quanto'  ,'nas manutenções Agendamento.'               ,''}, {'Motivo para la Programacion de la Entrega.'          ,'Informe tanto en la primera Programacion como'     ,'en los mantenimientos Programacion.'},{'Reason for Delivery Schedule.'                     ,'Enter it both in the first scheduling as in Schedule','maintenance.'     },.F.)
PutHelp('PDTC_NUMAGD',{'Código para controle do Agendamento de '         ,'Entregas.'                                       ,''                                           ,''}, {'Codigo para control de Programacion de Entregas.'    ,''                                                  ,''                                   },{'Code for control of Delivery Schedule.'            ,''                                                    ,''                 },.F.)
PutHelp('PDTC_ITEAGD',{'Código utilizado para tratamento de sequência'   ,'histórica das movimentações efetuadas sobre o'   ,'agendamento inicial.'                       ,''}, {'Codigo utilizado para tratamiento de secuencia'      ,'historica de los movimientos efectuados sobre'     ,'la programacion inicial.'           },{'Code used for handling the history sequence of'    ,'transactions performed on the start schedule.'       ,''                 },.F.)
PutHelp('PDTC_USUAGD',{'Código Usuário responsável pelo Agendamento'     ,' de Entrega'                                     ,''                                           ,''}, {'Código Usuario responsable de la entrega'            ,'de programación.'                                  ,''                                   },{'User Code responsible for scheduling delivery.'    ,''                                                    ,''                 },.F.)

PutHelp('PDT6_NUMAGD',{'Código para controle do Agendamento de '         ,'Entregas.'                                       ,''                                           ,''}, {'Codigo para control de Programacion de Entregas.'    ,''                                                  ,''                                   },{'Code for control of Delivery Schedule.'            ,''                                                    ,''                 },.F.)

PutHelp('PDTA_TIPAGD',{'O campo Tipo de Agendamento de Entrega é'        ,' utilizado para informar a origem do '           ,'agendamento (responsabilidade).'            ,''}, {'El campo tipo de Programacion de Entrega se'         ,'utiliza para informar el origen de la programacion','(responsabilidad).'                 },{'The Delivery Schedule Type field is used to'       ,'indicate the origin of the schedule'                 ,'(responsibility).'},.F.)
PutHelp('PDTA_DATAGD',{'Data definida para o Agendamento de Entrega.'    ,''                                                ,''                                           ,''}, {'Fecha definida para la Programacion de Entrega.'     ,''                                                  ,''                                   },{'Date defined for the Delivery Schedule.'           ,''                                                    ,''                 },.F.)
PutHelp('PDTA_PRDAGD',{'Definir o período para efetivar a entrega'       ,''                                                ,''                                           ,''}, {'Establezca el período para efectuar la entrega.'     ,''                                                  ,''                                   },{'Set the period to effect delivery'                 ,''                                                    ,''                 },.F.)
PutHelp('PDTA_INIAGD',{'Hora definida para o Agendamento de Entrega.'    ,''                                                ,''                                           ,''}, {'Hora definida para la Programacion de Entrega.'      ,''                                                  ,''                                   },{'Time defined for the Delivery Schedule.'           ,''                                                    ,''                 },.F.)
PutHelp('PDTA_FIMAGD',{'Hora definida para o Agendamento de Entrega.'    ,''                                                ,''                                           ,''}, {'Hora definida para la Programacion de Entrega.'      ,''                                                  ,''                                   },{'Time defined for the Delivery Schedule.'           ,''                                                    ,''                 },.F.)


PutHelp('PDE5_TIPAGD',{'O campo Tipo de Agendamento de Entrega é'        ,' utilizado para informar a origem do agendamento','(responsabilidade).'                        ,''}, {'El campo tipo de Programacion de Entrega se'         ,'utiliza para informar el origen de la programacion','(responsabilidad).'                 },{'The Delivery Schedule Type field is used to'       ,'indicate the origin of the schedule'                 ,'(responsibility).'},.F.)
PutHelp('PDE5_DATAGD',{'Data definida para o Agendamento de Entrega.'    ,''                                                ,''                                           ,''}, {'Fecha definida para la Programacion de Entrega.'     ,''                                                  ,''                                   },{'Date defined for the Delivery Schedule.'           ,''                                                    ,''                 },.F.)
PutHelp('PDE5_PRDAGD',{'Definir o período para efetivar a entrega'       ,''                                                ,''                                           ,''}, {'Establezca el período para efectuar la entrega.'     ,''                                                  ,''                                   },{'Set the period to effect delivery'                 ,''                                                    ,''                 },.F.)
PutHelp('PDE5_INIAGD',{'Hora definida para o Agendamento de Entrega.'    ,''                                                ,''                                           ,''}, {'Hora definida para la Programacion de Entrega.'      ,''                                                  ,''                                   },{'Time defined for the Delivery Schedule.'           ,''                                                    ,''                 },.F.)
PutHelp('PDE5_FIMAGD',{'Hora definida para o Agendamento de Entrega.'    ,''                                                ,''                                           ,''}, {'Hora definida para la Programacion de Entrega.'      ,''                                                  ,''                                   },{'Time defined for the Delivery Schedule.'           ,''                                                    ,''                 },.F.)
PutHelp('PDE5_MOTAGD',{'Motivo para o Agendamento da Entrega.'           ,'Informar tanto no primeiro Agendamento, quanto'  ,'nas manutenções Agendamento.'               ,''}, {'Motivo para la Programacion de la Entrega.'          ,'Informe tanto en la primera Programacion como'     ,'en los mantenimientos Programacion.'},{'Reason for Delivery Schedule.'                     ,'Enter it both in the first scheduling as in Schedule','maintenance.'     },.F.)
aHlpPor := { "O campo Data do Agendamento de Entrega", "está vazio!"}
aHlpIng := { ""  , ""  , "" }
aHlpEsp := { ""  , ""  , "" }
PutHelp("PTMSA05079"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.T.) 
aHlpPor := { "Para clientes configurados para informar", "agendamento de entrega, é necessário o", "preenchimento do campo Data do Agendamento", "de Entrega."}
aHlpIng := { ""  , ""  , "" }
aHlpEsp := { ""  , ""  , "" }
PutHelp("STMSA05079"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.T.)

aHlpPor := { "Preenchimento obrigatório de campos", " correspondentes a Agendamento de Entrega!"}
aHlpIng := { ""  , ""  , "" }
aHlpEsp := { ""  , ""  , "" }
PutHelp("PTMSA05082"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.T.) 
aHlpPor := { "Para clientes configurados para informar", "agendamento de entrega, é necessário o", "preenchimento dos campos de Agendamento", "de Entrega."}
aHlpIng := { ""  , ""  , "" }
aHlpEsp := { ""  , ""  , "" }
PutHelp("STMSA05082"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.T.)

aHlpPor := { "Para NFs associadas a uma cotação", " não poderá haver dados de agendamento", "de entregas diferentes."}
aHlpIng := { ""  , ""  , "" }
aHlpEsp := { ""  , ""  , "" }
PutHelp("PTMSA05098"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.T.) 
aHlpPor := { "Informe os mesmos dados de agendamento", "de entrega para todas as NFs."}
aHlpIng := { ""  , ""  , "" }
aHlpEsp := { ""  , ""  , "" }
PutHelp("STMSA05098"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.T.)

aHlpPor := { "Não é permitido digitar dados", "de agendamento de entregas diferentes,", "para carga fechada."}
aHlpIng := { ""  , ""  , "" }
aHlpEsp := { ""  , ""  , "" }
PutHelp("PTMSA05099"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.T.) 
aHlpPor := { "Informe os mesmos dados de agendamento", "de entrega para todas as NFs."}
aHlpIng := { ""  , ""  , "" }
aHlpEsp := { ""  , ""  , "" }
PutHelp("STMSA05099"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.T.)
Return(.T.)

//--------------------------------------------------------------------
/*/{Protheus.doc} TMS11R126DES
Retorna a Descrição do Update

@author TOTVS Protheus
@since  16/10/2014
@obs    Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Function TMS11R126DES()
Local aRet := {}

//------------------------------------------------------------------------
//  ESTRUTURA DO ARRAY aRET
//------------------------------------------------------------------------
// aRet[01] - (C) Nome da Function
// aRet[02] - (C) Descritivo do Update
// aRet[03] - (L) Situação para determinar se o Update ja foi executado
// aRet[04] - (C) Projeto Lógico
//------------------------------------------------------------------------
aAdd( aRet, "TMS11R126")
aAdd( aRet, "Agendamento de Entrega")
aAdd( aRet, AliasIndic("DYD") .And. DYD->(FieldPos("DYD_DIAATR")) > 0	)
aAdd( aRet, "M_DEL005 / 003432"                )
aAdd( aRet, "TMS Agendamento de Entrega"  )

Return( aRet )

