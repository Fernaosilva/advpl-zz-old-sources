#INCLUDE "PROTHEUS.CH"

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥UpdNFPER  ≥ Autor ≥ M.Camargo             ≥ Data ≥09.03.2015≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Update para  NF NCA Y NCC electronica PERU                 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ UPDNFPER                                                   ≥±±   
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥ Ninguno                                                    ≥±±
±±≥          ≥                                                            ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Retorno   ≥                                                            ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ UPDFATMI                                                   ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥         ATUALIZACOES SOFRIDAS DESDE A CONSTRUÄAO INICIAL.             ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Programador   ≥ Data   ≥ BOPS/FNC  ≥  Motivo da Alteracao              ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥              ≥        ≥           |                                   ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function UPDNFPER

	FSAtuSX3()
	FSAtuSX6()
	FSAtuSX1()
	FSAtuHlp()
	
Return 


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥FSAtuSX3  ≥ Autor ≥ Gpe Santacruz         ≥ Data ≥09.03.2015≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Generacion de los campos en SX3                            ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ FSAtuSX3()                                                 ≥±±   
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥                                                            ≥±±
±±≥          ≥                                                            ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Retorno   ≥                                                            ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ updnfecu                                                   ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function FSAtuSX3()


aAdd( aSX3Cpos, { 'SF1',; //X3_ARQUIVO
	 'C6'																	,; //X3_ORDEM
	 'F1_FLFTEX'															,; //X3_CAMPO
	 'C'																	,; //X3_TIPO
	 1																		,; //X3_TAMANHO
	 0																		,; //X3_DECIMAL
	 'Status Trans'														,; //X3_TITULO
	 'Status Trans'														,; //X3_TITSPA
	 'Status Trans'														,; //X3_TITENG
	 'Estatus transmission Elec'											,; //X3_DESCRIC
	 'Estatus transmission Elec'											,; //X3_DESCSPA
	 'Estatus transmission Elec'											,; //X3_DESCENG
	 ''																	,; //X3_PICTURE
	 ''																	,; //X3_VALID
	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)	,; //X3_USADO
	 '0'																	,; //X3_RELACAO
	 ''																	,; //X3_F3
	 0																		,; //X3_NIVEL
	 Chr(254) + Chr(192)													,; //X3_RESERV
	 ''																	,; //X3_CHECK
	 ''																	,; //X3_TRIGGER
	 'U'																	,; //X3_PROPRI
	 'N'																	,; //X3_BROWSE
	 'A'																	,; //X3_VISUAL
	 'R'																	,; //X3_CONTEXT
	 ''																	,; //X3_OBRIGAT
	 ''																	,; //X3_VLDUSER
	 '0=No Enviado;1=Enviado a TSS;4=Esperando procesamiento;5=Rechazado;6=Autorizado',; //X3_CBOX
	 '0=No Enviado;1=Enviado a TSS;4=Esperando procesamiento;5=Rechazado;6=Autorizado',; //X3_CBOXSPA
	 '0=No Enviado;1=Enviado a TSS;4=Esperando procesamiento;5=Rechazado;6=Autorizado',; //X3_CBOXENG
	 ''																	,; //X3_PICTVAR
	 ''																	,; //X3_WHEN
	 '0'																	,; //X3_INIBRW
	 ''																	,; //X3_GRPSXG
	 ''																	,; //X3_FOLDER
	 ''																	,; //X3_PYME
	 ''																	} ) //X3_AGRUP

aAdd( aSX3Cpos, { ;
	 'SF1'																	,  ; //X3_ARQUIVO
	 'C7'																	,  ; //X3_ORDEM
	 'F1_FECAUT'															,  ; //X3_CAMPO
	 'D'																	,  ; //X3_TIPO
	 8																		,  ; //X3_TAMANHO
	 0																		,  ; //X3_DECIMAL
	 'Fch Aut'																,  ; //X3_TITULO
	 'Fch Aut'																,  ; //X3_TITSPA
	 'Fch Aut'																,  ; //X3_TITENG
	 'Fecha de autorizacion'												,  ; //X3_DESCRIC
	 'Fecha de autorizacion'												,  ; //X3_DESCSPA
	 'Fecha de autorizacion'												,  ; //X3_DESCENG
	 ''																	,  ; //X3_PICTURE
	 ''																	,  ; //X3_VALID
	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,  ; //X3_USADO
	 ''																	,  ; //X3_RELACAO
	 ''																	,  ; //X3_F3
	 0																		,  ; //X3_NIVEL
	 Chr(254) + Chr(192)													,  ; //X3_RESERV
	 ''																	,  ; //X3_CHECK
	 ''																	,  ; //X3_TRIGGER
	 'U'																	,  ; //X3_PROPRI
	 'N'																	,  ; //X3_BROWSE
	 'A'																	,  ; //X3_VISUAL
	 'R'																	,  ; //X3_CONTEXT
	 ''																	,  ; //X3_OBRIGAT
	 ''																	,  ; //X3_VLDUSER
	 ''																	,  ; //X3_CBOX
	 ''																	,  ; //X3_CBOXSPA
	 ''																	,  ; //X3_CBOXENG
	 ''																	,  ; //X3_PICTVAR
	 ''																	,  ; //X3_WHEN
	 ''																	,  ; //X3_INIBRW
	 ''																	,  ; //X3_GRPSXG
	 ''																	,  ; //X3_FOLDER
	 ''																	,  ; //X3_PYME
	 ''																	} ) //X3_AGRUP

aAdd( aSX3Cpos, { ;
	 'SF1'																	,  ; //X3_ARQUIVO
	 '95'																	,  ; //X3_ORDEM
	 'F1_NUMAUT'															,  ; //X3_CAMPO
	 'C'																	,  ; //X3_TIPO
	 37																		,  ; //X3_TAMANHO
	 0																		,  ; //X3_DECIMAL
	 'Num. Autoriz'														,  ; //X3_TITULO
	 'N∫ Autoriz'															,  ; //X3_TITSPA
	 'Author. Nmb.'														,  ; //X3_TITENG
	 'N˙ymero de AutorizaÁ„o'											,  ; //X3_DESCRIC
	 'Numero de Autorizacion'											,  ; //X3_DESCSPA
	 'Authorization Nmb'													,  ; //X3_DESCENG
	 '@!'																,  ; //X3_PICTURE
	 ''																	,  ; //X3_VALID
	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,  ; //X3_USADO
	 ''																	,  ; //X3_RELACAO
	 ''																	,  ; //X3_F3
	 1																		,  ; //X3_NIVEL
	 Chr(134) + Chr(192)													,  ; //X3_RESERV
	 ''																	,  ; //X3_CHECK
	 ''																	,  ; //X3_TRIGGER
	 ''																	,  ; //X3_PROPRI
	 ''																	,  ; //X3_BROWSE
	 'V'																	,  ; //X3_VISUAL
	 ''																	,  ; //X3_CONTEXT
	 ''																	,  ; //X3_OBRIGAT
	 ''																	,  ; //X3_VLDUSER
	 ''																	,  ; //X3_CBOX
	 ''																	,  ; //X3_CBOXSPA
	 ''																	,  ; //X3_CBOXENG
	 ''																	,  ; //X3_PICTVAR
	 ''																	,  ; //X3_WHEN
	 ''																	,  ; //X3_INIBRW
	 ''																	,  ; //X3_GRPSXG
	 ''																	,  ; //X3_FOLDER
	 ''																	,  ; //X3_PYME
	 ''																	}) //X3_AGRUP


aAdd( aSX3Cpos, { ;
	 'SF1'																	, ; //X3_ARQUIVO
	 'D0'																	, ; //X3_ORDEM
	 'F1_MOTIVO'															, ; //X3_CAMPO
	 'C'																	, ; //X3_TIPO
	 30																		, ; //X3_TAMANHO
	 0																		, ; //X3_DECIMAL
	 'Motivo'														, ; //X3_TITULO
	 'Motivo'														, ; //X3_TITSPA
	 'Motivo'														, ; //X3_TITENG
	 'Motivo'											, ; //X3_DESCRIC
	 'Motivo'											, ; //X3_DESCSPA
	 'Motivo'											, ; //X3_DESCENG
	 '@!'																	, ; //X3_PICTURE
	 ''																	, ; //X3_VALID
	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	 ''																	, ; //X3_RELACAO
	 ''																	, ; //X3_F3
	 0																		, ; //X3_NIVEL
	 Chr(254) + Chr(192)													, ; //X3_RESERV
	 ''																	, ; //X3_CHECK
	 ''																	, ; //X3_TRIGGER
	 'U'																	, ; //X3_PROPRI
	 'N'																	, ; //X3_BROWSE
	 'A'																	, ; //X3_VISUAL
	 'R'																	, ; //X3_CONTEXT
	 'Ä'																	,  ; //X3_OBRIGAT
	 ''																	,  ; //X3_VLDUSER
	 ''																	, ; //X3_CBOX
	 ''																	, ; //X3_CBOXSPA
	 ''																	, ; //X3_CBOXENG
	 ''																	, ; //X3_PICTVAR
	 ''																	,  ; //X3_WHEN
	 ''																	, ; //X3_INIBRW
	 ''																	, ; //X3_GRPSXG
	 ''																	, ; //X3_FOLDER
	 ''																	, ; //X3_PYME
	 ''																	} ) //X3_AGRUP

aAdd( aSX3Cpos,{  ;
	 'SF1'																	, ; //X3_ARQUIVO
	 'D1'																	, ; //X3_ORDEM
	 'F1_TIPREF'															, ; //X3_CAMPO
	 'C'																	, ; //X3_TIPO
	 2																		,  ; //X3_TAMANHO
	 0																		,  ; //X3_DECIMAL
	 'Tipo Nota C'														,  ; //X3_TITULO
	 'Tipo Nota C'														,   ; //X3_TITSPA
	 'Tipo Nota C'														,   ; //X3_TITENG
	 'Tipo de Nota de Credito'											,   ; //X3_DESCRIC
	 'Tipo de Nota de Credito'											,   ; //X3_DESCSPA
	 'Tipo de Nota de Credito'											,   ; //X3_DESCENG
	 '@!'																	,   ; //X3_PICTURE
	 'ExistCpo("SX5","XE"+M->F1_TIPREF)'								,   ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,   ; //X3_USADO
	 ""																	,   ; //X3_RELACAO
	 'XE'																	,   ; //X3_F3
	 0																		,   ; //X3_NIVEL
	 Chr(254) + Chr(192)													,   ; //X3_RESERV
	 ''																	,   ; //X3_CHECK
	 ''																	,   ; //X3_TRIGGER
	 'U'																	,   ; //X3_PROPRI
	 'N'																	,   ; //X3_BROWSE
	 'A'																	,   ; //X3_VISUAL
	 'R'																	,   ; //X3_CONTEXT
	 'Ä'																	,   ; //X3_OBRIGAT
	 ''																	,   ; //X3_VLDUSER
	 '',   ; //X3_CBOX
	 '',   ; //X3_CBOXSPA
	 '',   ; //X3_CBOXENG
	 ''																	,   ; //X3_PICTVAR
	 ''																	,   ; //X3_WHEN
	 ''																	,   ; //X3_INIBRW
	 ''																	,   ; //X3_GRPSXG
	 ''																	,   ; //X3_FOLDER
	 ''																	,   ; //X3_AGRUP
	 ''																	} )  //X3_PYME

	
aAdd( aSX3Cpos, { ;
	'SF1'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'F1_SERIE'															, ; //X3_CAMPO
	'C'																	, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Serie'																, ; //X3_TITULO
	'Serie'																, ; //X3_TITSPA
	'Series'																, ; //X3_TITENG
	'Serie do Documento'													, ; //X3_DESCRIC
	'Serie del Documento'													, ; //X3_DESCSPA
	'Document Series'														, ; //X3_DESCENG
	'NNN'																	, ; //X3_PICTURE
	'MAFISREF("NF_SERIENF","MT100",M->F1_SERIE) .AND. LxExSer2()'			, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	 ''																	, ; //X3_RELACAO
	 ''																	, ; //X3_F3
	 1																		, ; //X3_NIVEL
	 Chr(130) + Chr(192)													, ; //X3_RESERV
	 ''																	, ; //X3_CHECK
	 ''																	, ; //X3_TRIGGER
	 ''																	, ; //X3_PROPRI
	 'N'																	, ; //X3_BROWSE
	 ''																	, ; //X3_VISUAL
	 ''																	, ; //X3_CONTEXT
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
	 ''																	, ; //X3_AGRUP
	'S'																	} ) //X3_PYME

aAdd( aSX3Cpos, { ;
	'SF1'																	, ; //X3_ARQUIVO
	'B1'																	, ; //X3_ORDEM
	'F1_SERIE2'															, ; //X3_CAMPO
	'C'																	, ; //X3_TIPO
	 4																		, ; //X3_TAMANHO
	 0																		, ; //X3_DECIMAL
	'SÈrie-2 Doc'															, ; //X3_TITULO
	'Serie-2 Doc'															, ; //X3_TITSPA
	'Series-2 Doc'														, ; //X3_TITENG
	'SÈrie-2 Doc'															, ; //X3_DESCRIC
	'Serie-2 Doc'															, ; //X3_DESCSPA
	'Series-2 Doc'														, ; //X3_DESCENG
	 '@!'																	, ; //X3_PICTURE
	 ''																	, ; //X3_VALID
	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	 ''																	, ; //X3_RELACAO
	''																	, ; //X3_F3
	 1																		, ; //X3_NIVEL
	 Chr(128) + Chr(128)													, ; //X3_RESERV
	 ''																	, ; //X3_CHECK
	'S'																	, ; //X3_TRIGGER
	 ''																	, ; //X3_PROPRI
	 ''																	, ; //X3_BROWSE
	 ''																	, ; //X3_VISUAL
	 ''																	, ; //X3_CONTEXT
	 ''																	, ; //X3_OBRIGAT
	 ''																	, ; //X3_VLDUSER
	 ''																	, ; //X3_CBOX
	 ''																	, ; //X3_CBOXSPA
	 ''																	, ; //X3_CBOXENG
	 ''																	, ; //X3_PICTVAR
	 "!(funname() $ 'MATA467N/MATA462N/MATA465N')"				, ; //X3_WHEN
	 ''																	, ; //X3_INIBRW
	 ''																	, ; //X3_GRPSXG
	 ''																	, ; //X3_FOLDER
	''																	, ; //X3_AGRUP
	'S'																	}) //X3_PYME

aAdd( aSX3Cpos, { ;
	'SF1'																	,; //X3_ARQUIVO
	'02'																	,; //X3_ORDEM
	'F1_DOC'																,; //X3_CAMPO
	'C'																		,; //X3_TIPO
	13																		,; //X3_TAMANHO
	0																		,; //X3_DECIMAL
	'Nro. de Doc.'															,; //X3_TITULO
	'Num. de Doc.'															,; //X3_TITSPA
	'Invoice'																,; //X3_TITENG
	'Numero de Documento'													,; //X3_DESCRIC
	'Numero de Documento'													,; //X3_DESCSPA
	'Invoice Number'														,; //X3_DESCENG
	'@!'																	,; //X3_PICTURE
	'CtrFolios(xFilial("SF1"),M->F1_SERIE,M->F1_ESPECIE,M->F1_DOC) .AND. LXEXSER2()', ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,; //X3_USADO
	''																	,; //X3_RELACAO
	''																	,; //X3_F3
	1																		,; //X3_NIVEL
	Chr(131) + Chr(128)													,; //X3_RESERV
	''																	,; //X3_CHECK
	''																	,; //X3_TRIGGER
	''																	,; //X3_PROPRI
	'S'																	,; //X3_BROWSE
	''																	,; //X3_VISUAL
	''																	,; //X3_CONTEXT	
	''																	,; //X3_OBRIGAT
	''																	,; //X3_VLDUSER
	''																	,; //X3_CBOX
	''																	,; //X3_CBOXSPA
	''																	,; //X3_CBOXENG
	''																	,; //X3_PICTVAR
	''																	,; //X3_WHEN
	''																	,; //X3_INIBRW
	'018'																	,; //X3_GRPSXG
	''																	,; //X3_FOLDER
	'S'																	,; //X3_PYME
	' '																	} ) //X3_AGRUP
//SF2

aAdd( aSX3Cpos, { ;
	 'SF2'																	,  ; //X3_ARQUIVO
	 'E9'																	,  ; //X3_ORDEM
	 'F2_FLFTEX'															,  ; //X3_CAMPO
	 'C'																	,  ; //X3_TIPO
	 1																		,  ; //X3_TAMANHO
	 0																		,  ; //X3_DECIMAL
	 'Status Trans'														,  ; //X3_TITULO
	 'Status Trans'														,  ; //X3_TITSPA
	 'Status Trans'														,  ; //X3_TITENG
	 'Estatus transmission Elec'										,  ; //X3_DESCRIC
	 'Estatus transmission Elec'										,  ; //X3_DESCSPA
	 'Estatus transmission Elec'										,  ; //X3_DESCENG
	 ''																		,  ; //X3_PICTURE
	 ''																		,  ; //X3_VALID
	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 			;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 			;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			,  ; //X3_USADO
	 '0'																	,  ; //X3_RELACAO
	 ''																		,  ; //X3_F3
	 0																		,  ; //X3_NIVEL
	 Chr(254) + Chr(192)												,  ; //X3_RESERV
	 ''																		,  ; //X3_CHECK
	 ''																		,  ; //X3_TRIGGER
	 'U'																	,  ; //X3_PROPRI
	 'N'																	,  ; //X3_BROWSE
	 'A'																	,  ; //X3_VISUAL
	 'R'																	,  ; //X3_CONTEXT
	 ''																		,  ; //X3_OBRIGAT
	 ''																		, ; //X3_VLDUSER
	 '0=No Enviado;1=Enviado a TSS;4=Esperando procesamiento;5=Rechazado;6=Autorizado',  ; //X3_CBOX
	 '0=No Enviado;1=Enviado a TSS;4=Esperando procesamiento;5=Rechazado;6=Autorizado',  ; //X3_CBOXSPA
	 '0=No Enviado;1=Enviado a TSS;4=Esperando procesamiento;5=Rechazado;6=Autorizado',  ; //X3_CBOXENG
	 ''																		,  ; //X3_PICTVAR
	 ''																		,  ; //X3_WHEN
	 '0'																	,  ; //X3_INIBRW
	 ''																		,  ; //X3_GRPSXG
	 ''																		,  ; //X3_FOLDER
	 ''																		,  ; //X3_PYME
	 ''																		} ) //X3_AGRUP

aAdd( aSX3Cpos, { ;
	 'SF2'																	,  ; //X3_ARQUIVO
	 'F0'																	,  ; //X3_ORDEM
	 'F2_FECAUT'															,  ; //X3_CAMPO
	 'D'																	,  ; //X3_TIPO
	 8																		,  ; //X3_TAMANHO
	 0																		,  ; //X3_DECIMAL
	 'Fch Aut'																,  ; //X3_TITULO
	 'Fch Aut'																,  ; //X3_TITSPA
	 'Fch Aut'																,  ; //X3_TITENG
	 'Fecha de autorizacion'												,  ; //X3_DESCRIC
	 'Fecha de autorizacion'												,  ; //X3_DESCSPA
	 'Fecha de autorizacion'												,  ; //X3_DESCENG
	 ''																		,  ; //X3_PICTURE
	 ''																		,  ; //X3_VALID
	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 			;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 			;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			,  ; //X3_USADO
	 ''																		,  ; //X3_RELACAO
	 ''																		,  ; //X3_F3
	 0																		,  ; //X3_NIVEL
	 Chr(254) + Chr(192)												,  ; //X3_RESERV
	 ''																		,  ; //X3_CHECK
	 ''																		,  ; //X3_TRIGGER
	 'U'																	,  ; //X3_PROPRI
	 'N'																	,  ; //X3_BROWSE
	 'A'																	,  ; //X3_VISUAL
	 'R'																	,  ; //X3_CONTEXT
	 ''																		,  ; //X3_OBRIGAT
	 ''																		,  ; //X3_VLDUSER
	 ''																		,  ; //X3_CBOX
	 ''																		,  ; //X3_CBOXSPA
	 ''																		,  ; //X3_CBOXENG
	 ''																		,  ; //X3_PICTVAR
	 ''																		,  ; //X3_WHEN
	 ''																		,  ; //X3_INIBRW
	 ''																		,  ; //X3_GRPSXG
	 ''																		,  ; //X3_FOLDER
	 ''																		,  ; //X3_PYME
	 ''																	 	} ) //X3_AGRUP

aAdd( aSX3Cpos, { ;
	 'SF2'																	,  ; //X3_ARQUIVO
	 'C9'																	,  ; //X3_ORDEM
	 'F2_NUMAUT'															,  ; //X3_CAMPO
	 'C'																	,  ; //X3_TIPO
	 37																		,  ; //X3_TAMANHO
	 0																		,  ; //X3_DECIMAL
	 'Num. Autoriz'														,  ; //X3_TITULO
	 'N∫ Autoriz'															,  ; //X3_TITSPA
	 'Author. Nmb.'														,  ; //X3_TITENG
	 'N˙mero de AutorizaÁ„o'												,  ; //X3_DESCRIC
	 'Numero de Autorizacion'											,  ; //X3_DESCSPA
	 'Authorization Nmb'													,  ; //X3_DESCENG
	 '@!'																	,  ; //X3_PICTURE
	 ''																		,  ; //X3_VALID
	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 			;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 			;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			,  ; //X3_USADO
	 ''																		,  ; //X3_RELACAO
	 ''																		,  ; //X3_F3
	 1																		,  ; //X3_NIVEL
	 Chr(134) + Chr(192)												,  ; //X3_RESERV
	 ''																		,  ; //X3_CHECK
	 ''																		,  ; //X3_TRIGGER
	 ''																		,  ; //X3_PROPRI
	 'N'																	,  ; //X3_BROWSE
	 'V'																	,  ; //X3_VISUAL
	 'R'																	,  ; //X3_CONTEXT
	 ''																		,  ; //X3_OBRIGAT
	 ''																	, ; //X3_VLDUSER
	 ''																	,  ; //X3_CBOX
	 ''																	,  ; //X3_CBOXSPA
	 ''																	,  ; //X3_CBOXENG
	 ''																	,  ; //X3_PICTVAR
	 ''																	, ; //X3_WHEN
	 ''																	,  ; //X3_INIBRW
	 ''																	,  ; //X3_GRPSXG
	 ''																	,  ; //X3_FOLDER
	 ''																	,  ; //X3_PYME
	 ''																	 } ) //X3_AGRUP


aAdd( aSX3Cpos, { ;
	 'SF2'																	, ; //X3_ARQUIVO
	 'F3'																	, ; //X3_ORDEM
	 'F2_MOTIVO'															, ; //X3_CAMPO
	 'C'																	, ; //X3_TIPO
	 30																		, ; //X3_TAMANHO
	 0																		, ; //X3_DECIMAL
	 'Motivo'														, ; //X3_TITULO
	 'Motivo'														, ; //X3_TITSPA
	 'Motivo'														, ; //X3_TITENG
	 'Motivo'											, ; //X3_DESCRIC
	 'Motivo'											, ; //X3_DESCSPA
	 'Motivo'											, ; //X3_DESCENG
	 '@!'																	, ; //X3_PICTURE
	 ''																	, ; //X3_VALID
	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	 ''																	, ; //X3_RELACAO
	 ''																	, ; //X3_F3
	 0																		, ; //X3_NIVEL
	 Chr(254) + Chr(192)													, ; //X3_RESERV
	 ''																	, ; //X3_CHECK
	 ''																	, ; //X3_TRIGGER
	 'U'																	, ; //X3_PROPRI
	 'N'																	, ; //X3_BROWSE
	 'A'																	, ; //X3_VISUAL
	 'R'																	, ; //X3_CONTEXT
	 'Ä'																	,  ; //X3_OBRIGAT
	 ''																	,  ; //X3_VLDUSER
	 ''																	, ; //X3_CBOX
	 ''																	, ; //X3_CBOXSPA
	 ''																	, ; //X3_CBOXENG
	 ''																	, ; //X3_PICTVAR
	 ''																	,  ; //X3_WHEN
	 ''																	, ; //X3_INIBRW
	 ''																	, ; //X3_GRPSXG
	 ''																	, ; //X3_FOLDER
	 ''																	, ; //X3_PYME
	 ''																	} ) //X3_AGRUP

aAdd( aSX3Cpos, { ;
	'SF2'																	, ; //X3_ARQUIVO
	'F5'																	, ; //X3_ORDEM
	'F2_SERREF'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	 0																		, ; //X3_DECIMAL
	'Serie Ref'															, ; //X3_TITULO
	'Serie Ref'															, ; //X3_TITSPA
	'Serie Ref'															, ; //X3_TITENG
	'Serie Referencia'													, ; //X3_DESCRIC
	'Serie Referencia'													, ; //X3_DESCSPA
	'Serie Referencia'													, ; //X3_DESCENG
	 '@!'																	, ; //X3_PICTURE
	'IIF(!EMPTY(M->F2_SERREF),MT485VLDNF(M->F2_NFREF,M->F2_SERREF,M->F2_CLIENTE,M->F2_LOJA),.T.)', ; //X3_VALID
	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'U'																		, ; //X3_PROPRI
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
	''																		, ; //X3_PYME
	''																 	}) //X3_AGRUP

aAdd( aSX3Cpos, { ;
	'SF2'																	, ; //X3_ARQUIVO
	'F4'																	, ; //X3_ORDEM
	'F2_NFREF'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	13																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Documento Refe'														, ; //X3_TITULO
	'Documento Refe'														, ; //X3_TITSPA
	'Documento Refe'														, ; //X3_TITENG
	'Documento Refencia'													, ; //X3_DESCRIC
	'Documento Referencia'													, ; //X3_DESCSPA
	'Documento Referencia'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SF2'																	, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	'U'																		, ; //X3_PROPRI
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
	'018'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP


aAdd( aSX3Cpos,{  ;
	 'SF2'																	, ; //X3_ARQUIVO
	 'D1'																	, ; //X3_ORDEM
	 'F2_TIPREF'															, ; //X3_CAMPO
	 'C'																	, ; //X3_TIPO
	 2																		,  ; //X3_TAMANHO
	 0																		,  ; //X3_DECIMAL
	 'Tipo Nota D'														,  ; //X3_TITULO
	 'Tipo Nota D'														,   ; //X3_TITSPA
	 'Tipo Nota D'														,   ; //X3_TITENG
	 'Tipo de Nota de Debito'											,   ; //X3_DESCRIC
	 'Tipo de Nota de Debito'											,   ; //X3_DESCSPA
	 'Tipo de Nota de Debito'											,   ; //X3_DESCENG
	 '@!'																		,   ; //X3_PICTURE
	 'ExistCpo("SX5","XG"+M->F2_TIPREF)'									,   ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,   ; //X3_USADO
	 ""																	,   ; //X3_RELACAO
	 'XG'																	,   ; //X3_F3
	 0																		,   ; //X3_NIVEL
	 Chr(254) + Chr(192)													,   ; //X3_RESERV
	 ''																	,   ; //X3_CHECK
	 ''																	,   ; //X3_TRIGGER
	 'U'																	,   ; //X3_PROPRI
	 'N'																	,   ; //X3_BROWSE
	 'A'																	,   ; //X3_VISUAL
	 'R'																	,   ; //X3_CONTEXT
	 'Ä'																	,   ; //X3_OBRIGAT
	 ''																	,   ; //X3_VLDUSER
	 '',   ; //X3_CBOX
	 '',   ; //X3_CBOXSPA
	 '',   ; //X3_CBOXENG
	 ''																	,   ; //X3_PICTVAR
	 ''																	,   ; //X3_WHEN
	 ''																	,   ; //X3_INIBRW
	 ''																	,   ; //X3_GRPSXG
	 ''																	,   ; //X3_FOLDER
	 ''																	,   ; //X3_AGRUP
	 ''																	} )  //X3_PYME
aAdd( aSX3Cpos, { ;
	'SF2'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'F2_SERIE'															, ; //X3_CAMPO
	'C'																	, ; //X3_TIPO
	 3																		, ; //X3_TAMANHO
	 0																		, ; //X3_DECIMAL
	'Serie Docto.'														, ; //X3_TITULO
	'Serie Doc.'															, ; //X3_TITSPA
	'Series'																, ; //X3_TITENG
	'Serie do Documento'													, ; //X3_DESCRIC
	'Serie del Documento'													, ; //X3_DESCSPA
	'Document Series'														, ; //X3_DESCENG
	 '@!'																	, ; //X3_PICTURE
	'LxExSer2()'															, ; //X3_VALID
	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	 ''																	, ; //X3_RELACAO
	 ''																	, ; //X3_F3
	 1																		, ; //X3_NIVEL
	 Chr(130) + Chr(192)													, ; //X3_RESERV
	 ''																	, ; //X3_CHECK
	 ''																	, ; //X3_TRIGGER
	 ''																	, ; //X3_PROPRI
	'S'																	, ; //X3_BROWSE
	 ''																	, ; //X3_VISUAL
	 ''																	, ; //X3_CONTEXT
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
	 ''																	, ; //X3_AGRUP
	'S'																	}) //X3_PYME

aAdd( aSX3Cpos, { ;
	'SF2'																	, ; //X3_ARQUIVO
	'C3'																	, ; //X3_ORDEM
	'F2_SERIE2'															, ; //X3_CAMPO
	'C'																	, ; //X3_TIPO
	 4																		, ; //X3_TAMANHO
	 0																		, ; //X3_DECIMAL
	'Serie-2 Doc.'														, ; //X3_TITULO
	'Serie-2 Doc.'														, ; //X3_TITSPA
	'Series-2 Doc'														, ; //X3_TITENG
	'Serie-2 Doc.'														, ; //X3_DESCRIC
	'Serie-2 Doc.'														, ; //X3_DESCSPA
	'Series-2 Doc'														, ; //X3_DESCENG
	 '@!'																	, ; //X3_PICTURE
	 ''																	, ; //X3_VALID
	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	 ''																	, ; //X3_RELACAO
	 ''																	, ; //X3_F3
	 1																		, ; //X3_NIVEL
	 Chr(134) + Chr(128)													, ; //X3_RESERV
	 ''																	, ; //X3_CHECK
	'S'																	, ; //X3_TRIGGER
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
	 "!(funname() $ 'MATA467N/MATA462N/MATA465N')"							, ; //X3_WHEN
	 ''																	, ; //X3_INIBRW
	 ''																	, ; //X3_GRPSXG
	 ''																	, ; //X3_FOLDER
	 ''																	, ; //X3_AGRUP
	'S'																	}) //X3_PYME

aAdd( aSX3Cpos, { ;
	'SF2'																,; //X3_ARQUIVO
	'01'																,; //X3_ORDEM
	'F2_DOC'															,; //X3_CAMPO
	'C'																	,; //X3_TIPO
	13																	,; //X3_TAMANHO
	0																	,; //X3_DECIMAL
	'Nro Doc'															,; //X3_TITULO
	'Num. Doc.'															,; //X3_TITSPA
	'Document'															,; //X3_TITENG
	'Numero de Documento'												,; //X3_DESCRIC
	'Numero de Documento'												,; //X3_DESCSPA
	'Invoice Number'													,; //X3_DESCENG
	'@!'																,; //X3_PICTURE
	'CtrFolios(xFilial("SF2"),M->F2_SERIE,M->F2_ESPECIE,M->F2_DOC) .AND. LXEXSER2()', ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				,; //X3_USADO
	''																	,; //X3_RELACAO
	''																	,; //X3_F3
	1																	,; //X3_NIVEL
	Chr(131) + Chr(128)													,; //X3_RESERV
	''																	,; //X3_CHECK
	''																	,; //X3_TRIGGER
	''																	,; //X3_PROPRI
	'S'																	,; //X3_BROWSE
	''																	,; //X3_VISUAL
	''																	,; //X3_CONTEXT
	''																	,; //X3_OBRIGAT
	''																	,; //X3_VLDUSER
	''																	,; //X3_CBOX
	''																	,; //X3_CBOXSPA
	''																	,; //X3_CBOXENG
	''																	,; //X3_PICTVAR
	''																	,; //X3_WHEN
	''																	,; //X3_INIBRW
	'018'																,; //X3_GRPSXG
	''																	,; //X3_FOLDER
	'S'																	,; //X3_PYME
	''																	} ) //X3_AGRUP
	 
// sfb	 
aAdd( aSX3Cpos, { ;
	 'SFB'																	, ; //X3_ARQUIVO
	 '35'																	, ; //X3_ORDEM
	 'FB_CODTAR'															, ; //X3_CAMPO
	 'C'																	, ; //X3_TIPO
	 5																		, ; //X3_TAMANHO
	 0																		, ; //X3_DECIMAL
	 'Cod. Tasa'															, ; //X3_TITULO
	 'Cod. Tasa'															, ; //X3_TITSPA
	 'Cod. Tasa'															, ; //X3_TITENG
	 'Codigo de Tasa'														, ; //X3_DESCRIC
	 'Codigo de Tasa'														, ; //X3_DESCSPA
	 'Codigo de Tasa'														, ; //X3_DESCENG
	 ''																	, ; //X3_PICTURE
	 ''																	, ; //X3_VALID
	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	 ''																	, ; //X3_RELACAO
	 ''																	, ; //X3_F3
	 0																		, ; //X3_NIVEL
	 Chr(254) + Chr(192)													, ; //X3_RESERV
	 ''																	, ; //X3_CHECK
	 ''																	, ; //X3_TRIGGER
	 'U'																	, ; //X3_PROPRI
	 'N'																	, ; //X3_BROWSE
	 'A'																	, ; //X3_VISUAL
	 'R'																	, ; //X3_CONTEXT
	 ''																	,  ; //X3_OBRIGAT
	 ''																	,  ; //X3_VLDUSER
	 ''																	, ; //X3_CBOX
	 ''																	, ; //X3_CBOXSPA
	 ''																	, ; //X3_CBOXENG
	 ''																	, ; //X3_PICTVAR
	 ''																	, ; //X3_WHEN
	 ''																	, ; //X3_INIBRW
	 ''																	, ; //X3_GRPSXG
	 ''																	, ; //X3_FOLDER
	 ''																	, ; //X3_PYME
	 ''																	} ) //X3_AGRUP

aAdd( aSX3Cpos, { ;
	 'SFB'																	, ; //X3_ARQUIVO
	 '36'																	, ; //X3_ORDEM
	 'FB_CODIMP'															, ; //X3_CAMPO
	 'C'																	, ; //X3_TIPO
	 4																		, ; //X3_TAMANHO
	 0																		, ; //X3_DECIMAL
	 'Cod. Impuest'														, ; //X3_TITULO
	 'Cod. Impuest'														, ; //X3_TITSPA
	 'Cod. Impuest'														, ; //X3_TITENG
	 'Codigo de Impuesto'													, ; //X3_DESCRIC
	 'Codigo de Impuesto'													, ; //X3_DESCSPA
	 'Codigo de Impuesto'													, ; //X3_DESCENG
	 '@!'																	, ; //X3_PICTURE
	 ''																	, ; //X3_VALID
	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	 ''																	, ; //X3_RELACAO
	 ''																	, ; //X3_F3
	 0																		, ; //X3_NIVEL
	 Chr(254) + Chr(192)													, ; //X3_RESERV
	 ''																	, ; //X3_CHECK
	 ''																	, ; //X3_TRIGGER
	 'U'																	, ; //X3_PROPRI
	 'N'																	, ; //X3_BROWSE
	 'A'																	, ; //X3_VISUAL
	 'R'																	, ; //X3_CONTEXT
	 ''																	,  ; //X3_OBRIGAT
	 ''																	,  ; //X3_VLDUSER
	 ''																	, ; //X3_CBOX
	 ''																	, ; //X3_CBOXSPA
	 ''																	, ; //X3_CBOXENG
	 ''																	, ; //X3_PICTVAR
	 ''																	, ; //X3_WHEN
	 ''																	, ; //X3_INIBRW
	 ''																	,; //X3_GRPSXG
	 ''																	, ; //X3_FOLDER
	 ''																	, ; //X3_PYME
	 ''																	} ) //X3_AGRUP


// sa1

aAdd( aSX3Cpos, { ;
	'SA1'																, ; //X3_ARQUIVO
	'32'																, ; //X3_ORDEM
	'A1_TIPDOC'														, ; //X3_CAMPO
	'C'																, ; //X3_TIPO
	 2																	, ; //X3_TAMANHO
	 0																	, ; //X3_DECIMAL
	'Tipo Doc.'														, ; //X3_TITULO
	'Tipo Doc.'														, ; //X3_TITSPA
	'Doc. Type'														, ; //X3_TITENG
	'Tipo Documento Identidade'									, ; //X3_DESCRIC
	'Tipo Documento Identidad'										, ; //X3_DESCSPA
	'ID Type'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	' ExistCpo("SX5","TB"+M->A1_TIPDOC)'							, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)		, ; //X3_USADO
	''																	, ; //X3_RELACAO
	'TB'																, ; //X3_F3
	 1																	, ; //X3_NIVEL
	Chr(134) + Chr(192)												, ; //X3_RESERV
	''																	, ; //X3_CHECK
	''																	, ; //X3_TRIGGER
	''																	, ; //X3_PROPRI
	'N'																, ; //X3_BROWSE
	'A'																, ; //X3_VISUAL
	'R'																, ; //X3_CONTEXT
	'Ä'																, ; //X3_OBRIGAT
	''																	, ; //X3_VLDUSER
	''																	, ; //X3_CBOX
	''																	, ; //X3_CBOXSPA
	''																	, ; //X3_CBOXENG
	''																	, ; //X3_PICTVAR
	''																	, ; //X3_WHEN
	''																	, ; //X3_INIBRW
	''																	, ; //X3_GRPSXG
	'1'																, ; //X3_FOLDER
	'S'																, ; //X3_PYME
	''																	} ) //X3_AGRUP

//
// Campos Tabela SFP
//
aAdd( aSX3Cpos, { ;
	'SFP'																	, ; //X3_ARQUIVO
	'16'																	, ; //X3_ORDEM
	'FP_SERIE2'															, ; //X3_CAMPO
	'C'																	, ; //X3_TIPO
	 4																		, ; //X3_TAMANHO
	 0																		, ; //X3_DECIMAL
	'Serie 2'																, ; //X3_TITULO
	'Serie 2'																, ; //X3_TITSPA
	'Serie 2'																, ; //X3_TITENG
	'Serie 2'																, ; //X3_DESCRIC
	'Serie 2'																, ; //X3_DESCSPA
	'Serie 2'																, ; //X3_DESCENG
	 '@!'																	, ; //X3_PICTURE
	 'NaoVazio()'																	, ; //X3_VALID
	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	 ''																	, ; //X3_RELACAO
	 ''																	, ; //X3_F3
	 1																		, ; //X3_NIVEL
	 Chr(132) + Chr(128)													, ; //X3_RESERV
	 ''																	, ; //X3_CHECK
	 ''																	, ; //X3_TRIGGER
	 ''																	, ; //X3_PROPRI
	'S'																	, ; //X3_BROWSE
	'A'																	, ; //X3_VISUAL
	'R'																	, ; //X3_CONTEXT
	 'S'																	, ; //X3_OBRIGAT
	 ''																	, ; //X3_VLDUSER
	 ''																	, ; //X3_CBOX
	 ''																	, ; //X3_CBOXSPA
	 ''																	, ; //X3_CBOXENG
	 ''																	, ; //X3_PICTVAR
	 ''																	, ; //X3_WHEN
	 ''																	, ; //X3_INIBRW
	 ''																	, ; //X3_GRPSXG
	 ''																	, ; //X3_FOLDER
	 ''																	, ; //X3_AGRUP
	'S'																	}) //X3_PYME
Return NIL

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥FSAtuSX6  ≥ Autor ≥ Gpe Santacruz         ≥ Data ≥10.03.2015≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Generacion de los parametros en SX6                        ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ FSAtuSX6()                                                 ≥±±   
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥                                                            ≥±±
±±≥          ≥                                                            ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Retorno   ≥                                                            ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ updnfecu                                                   ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function FSAtuSX6()
Local cFil      := xFilial("SX6")

dbSelectArea("SX6")
SX6->(dbSetOrder(1))
If !SX6->(dbSeek(cFil+"MV_SIGNADM"))
	aAdd( aSX6Cpos, { ;
		'  '																	, ; //X6_FIL
		'MV_SIGNADM'															, ; //X6_VAR
		'C'																		, ; //X6_TIPO
		'Email del administrador del sistema Signature'							, ; //X6_DESCRIC
		'Email del administrador del sistema Signature'							, ; //X6_DSCSPA
		'Email del administrador del sistema Signature'							, ; //X6_DSCENG
		''																		, ; //X6_DESC1
		''																		, ; //X6_DSCSPA1
		''																		, ; //X6_DSCENG1
		''																		, ; //X6_DESC2
		''																		, ; //X6_DSCSPA2
		''																		, ; //X6_DSCENG2
		''														, ; //X6_CONTEUD
		''														, ; //X6_CONTSPA
		''														, ; //X6_CONTENG
		'U'																		, ; //X6_PROPRI
		''																		} ) //X6_PYME
EndIf

If !SX6->(dbSeek(cFil+"MV_SIGNPAS"))
	aAdd( aSX6Cpos, { ;
		'  '																	, ; //X6_FIL
		'MV_SIGNPAS'															, ; //X6_VAR
		'C'																		, ; //X6_TIPO
		'Password del administrador del sistema Signature'						, ; //X6_DESCRIC
		'Password del administrador del sistema Signature'						, ; //X6_DSCSPA
		'Password del administrador del sistema Signature'						, ; //X6_DSCENG
		''																		, ; //X6_DESC1
		''																		, ; //X6_DSCSPA1
		''																		, ; //X6_DSCENG1
		''																		, ; //X6_DESC2
		''																		, ; //X6_DSCSPA2
		''																		, ; //X6_DSCENG2
		''																	, ; //X6_CONTEUD
		''																	, ; //X6_CONTSPA
		''																	, ; //X6_CONTENG
		'U'																		, ; //X6_PROPRI
		''																		} ) //X6_PYME
EndIf

If !SX6->(dbSeek(cFil+"MV_SIGNUSR"))
	aAdd( aSX6Cpos, { ;
		'  '																	, ; //X6_FIL
		'MV_SIGNUSR'															, ; //X6_VAR
		'C'																		, ; //X6_TIPO
		'Usuario del sistema signature'											, ; //X6_DESCRIC
		'Usuario del sistema signature'											, ; //X6_DSCSPA
		'Usuario del sistema signature'											, ; //X6_DSCENG
		''																		, ; //X6_DESC1
		''																		, ; //X6_DSCSPA1
		''																		, ; //X6_DSCENG1
		''																		, ; //X6_DESC2
		''																		, ; //X6_DSCSPA2
		''																		, ; //X6_DSCENG2
		''																	, ; //X6_CONTEUD
		''																	, ; //X6_CONTSPA
		''																	, ; //X6_CONTENG
		'U'																		, ; //X6_PROPRI
		''																		} ) //X6_PYME
EndIf

If !SX6->(dbSeek(cFil+"MV_SIGNAWS"))
	aAdd( aSX6Cpos, { ;
		'  '																	, ; //X6_FIL
		'MV_SIGNAWS'															, ; //X6_VAR
		'C'																		, ; //X6_TIPO
		'URL de los WebServices del TSS'																, ; //X6_DESCRIC
		'URL de los WebServices del TSS'																, ; //X6_DSCSPA
		'URL de los WebServices del TSS'																, ; //X6_DSCENG
		''																		, ; //X6_DESC1
		''																		, ; //X6_DSCSPA1
		''																		, ; //X6_DSCENG1
		''																		, ; //X6_DESC2
		''																		, ; //X6_DSCSPA2
		''																		, ; //X6_DSCENG2
		''																		, ; //X6_CONTEUD
		''																		, ; //X6_CONTSPA
		''																		, ; //X6_CONTENG
		'U'																		, ; //X6_PROPRI
		''																		} ) //X6_PYME
EndIf

If !SX6->(dbSeek(cFil+"MV_CFDDOCS"))
	aAdd( aSX6Cpos, { ;
		'  '																	, ; //X6_FIL
		'MV_CFDDOCS'															, ; //X6_VAR
		'C'																		, ; //X6_TIPO
		'URL de los WebServices del TSS'																, ; //X6_DESCRIC
		'URL de los WebServices del TSS'																, ; //X6_DSCSPA
		'URL de los WebServices del TSS'																, ; //X6_DSCENG
		'Directorio donde se grabaran las'								, ; //X6_DESC1
		'Directorio donde se grabaran las'									, ; //X6_DSCSPA1
		'Directorio donde se grabaran las'								, ; //X6_DSCENG1
		'facturas electronicas' 												, ; //X6_DESC2
		'facturas electronicas'												, ; //X6_DSCSPA2
		'facturas electronicas' 												, ; //X6_DSCENG2
		"GetSrvProfString('startpath','')+'\cfd\facturas\' "	         , ; //X6_CONTEUD
		"GetSrvProfString('startpath','')+'\cfd\facturas\' "	       	, ; //X6_CONTSPA
		"GetSrvProfString('startpath','')+'\cfd\facturas\' "	         , ; //X6_CONTENG
		'U'																		, ; //X6_PROPRI
		''																		} ) //X6_PYME
EndIf


Return NIL

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥FSAtuSX1  ≥ Autor ≥ Gpe Santacruz         ≥ Data ≥10.03.2015≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Generacion de preguntas en SX1                             ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ FSAtuSX1()                                                 ≥±±   
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥                                                            ≥±±
±±≥          ≥                                                            ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Retorno   ≥                                                            ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ updnfecu                                                   ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function FSAtuSX1()
//
// Perguntas MATA485
//
aAdd( aSX1Cpos, { ;
	'MATA485'																, ; //X1_GRUPO
	'01'																	, ; //X1_ORDEM
	'øTipo de Documento?'												, ; //X1_PERGUNT
	'øTipo de Documento?'												, ; //X1_PERSPA
	'øTipo de Documento?'												, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	1																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR01'																, ; //X1_VAR01
	'Factura'																, ; //X1_DEF01
	'Factura'																, ; //X1_DEFSPA1
	'Factura'																, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	'Nota de Debit'														, ; //X1_DEF02
	'Nota de Debit'														, ; //X1_DEFSPA2
	'Nota de Debit'														, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	'Nota de Credito'														, ; //X1_DEF03
	'Nota de Credito'														, ; //X1_DEFSPA3
	'Nota de Credito'														, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	'Boleta de Venta'														, ; //X1_DEFSPA4
	'Boleta de Venta'														, ; //X1_DEFENG4
	'Boleta de Venta'  													, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		 }) //X1_PICTURE
	

aAdd( aSX1Cpos, { ;
	'MATA485'																, ; //X1_GRUPO
	'02'																	, ; //X1_ORDEM
	'øSerie?'																, ; //X1_PERGUNT
	'øSerie?'																, ; //X1_PERSPA
	'øSerie?'																, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	3																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR02'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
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
	'SERNF'																, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		}) //X1_PICTURE
	


//
// Perguntas MATA485A
//
aAdd( aSX1Cpos, { ;
	'MATA485A'																, ; //X1_GRUPO
	'01'																	, ; //X1_ORDEM
	'øSerie de la Factura?'												, ; //X1_PERGUNT
	'øSerie de la Factura?'												, ; //X1_PERSPA
	'øSerie de la Factura?'												, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	3																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR01'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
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
	'SERNF'																, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		}) //X1_PICTURE
	

aAdd( aSX1Cpos, { ;
	'MATA485A'																, ; //X1_GRUPO
	'02'																	, ; //X1_ORDEM
	'øFactura Inicial?'													, ; //X1_PERGUNT
	'øFactura Inicial?'													, ; //X1_PERSPA
	'øFactura Inicial?'													, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	13																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR02'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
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
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		}) //X1_PICTURE
	

aAdd( aSX1Cpos, { ;
	'MATA485A'																, ; //X1_GRUPO
	'03'																	, ; //X1_ORDEM
	'øFactura Final?'														, ; //X1_PERGUNT
	'øFactura Final?'														, ; //X1_PERSPA
	'øFactura Final?'														, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	13																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'!Empty(MV_PAR03)'													, ; //X1_VALID
	'MV_PAR03'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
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
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		}) //X1_PICTURE
	
//
// Perguntas MATA485B
//
aAdd( aSX1Cpos, { ;
	'MATA485B'																, ; //X1_GRUPO
	'01'																	, ; //X1_ORDEM
	'øSerie de Nota de Debito?'											, ; //X1_PERGUNT
	'øSerie de Nota de Debito?'											, ; //X1_PERSPA
	'øSerie de Nota de Debito?'											, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	3																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR01'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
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
	'SERNF'																, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		}) //X1_PICTURE
	

aAdd( aSX1Cpos, { ;
	'MATA485B'																, ; //X1_GRUPO
	'02'																	, ; //X1_ORDEM
	'øNota de Debito Inicial?'											, ; //X1_PERGUNT
	'øNota de Debito Inicial?'											, ; //X1_PERSPA
	'øNota de Debito Inicial?'											, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	13																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR02'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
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
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		}) //X1_PICTURE
	

aAdd( aSX1Cpos, { ;
	'MATA485B'																, ; //X1_GRUPO
	'03'																	, ; //X1_ORDEM
	'øNota de Debito Final?'												, ; //X1_PERGUNT
	'øNota de Debito Final?'												, ; //X1_PERSPA
	'øNota de Debito Final?'												, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	13																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'!Empty(MV_PAR03)'													, ; //X1_VALID
	'MV_PAR03'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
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
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		}) //X1_PICTURE

//
// Perguntas MATA485C
//
aAdd( aSX1Cpos, { ;
	'MATA485C'																, ; //X1_GRUPO
	'01'																	, ; //X1_ORDEM
	'øSerie de Nota de Credito?'										, ; //X1_PERGUNT
	'øSerie de Nota de Credito?'										, ; //X1_PERSPA
	'øSerie de Nota de Credito?'										, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	3																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR01'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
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
	'SERNF'																, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		}) //X1_PICTURE
	

aAdd( aSX1Cpos, { ;
	'MATA485C'																, ; //X1_GRUPO
	'02'																	, ; //X1_ORDEM
	'øNota de Credito Inicial?'											, ; //X1_PERGUNT
	'øNota de Credito Inicial?'											, ; //X1_PERSPA
	'øNota de Credito Inicial?'											, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	13																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR02'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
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
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		}) //X1_PICTURE
	

aAdd( aSX1Cpos, { ;
	'MATA485C'																, ; //X1_GRUPO
	'03'																	, ; //X1_ORDEM
	'øNota de Credito Final?'											, ; //X1_PERGUNT
	'øNota de Credito Final?'											, ; //X1_PERSPA
	'øNota de Credito Final?'											, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	13																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'!Empty(MV_PAR03)'													, ; //X1_VALID
	'MV_PAR03'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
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
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		}) //X1_PICTURE

aAdd( aSX1Cpos, { ;
	'MATA485D'																, ; //X1_GRUPO
	'01'																	, ; //X1_ORDEM
	'øSerie de la Boleta de Venta?'									, ; //X1_PERGUNT
	'øSerie de la Boleta de Venta?'									, ; //X1_PERSPA
	'øSerie de la Boleta de Venta?'									, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	3																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR01'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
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
	'SERNF'																, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		}) //X1_PICTURE
	

aAdd( aSX1Cpos, { ;
	'MATA485D'																, ; //X1_GRUPO
	'02'																	, ; //X1_ORDEM
	'øBoleta de Venta Inicial?'											, ; //X1_PERGUNT
	'øBoleta de Venta Inicial?'											, ; //X1_PERSPA
	'øBoleta de Venta Inicial?'											, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	13																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR02'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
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
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		}) //X1_PICTURE
	

aAdd( aSX1Cpos, { ;
	'MATA485D'																, ; //X1_GRUPO
	'03'																	, ; //X1_ORDEM
	'øBoleta de Venta Final?'														, ; //X1_PERGUNT
	'øBoleta de Venta Final?'														, ; //X1_PERSPA
	'øBoleta de Venta Final?'														, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	13																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'!Empty(MV_PAR03)'													, ; //X1_VALID
	'MV_PAR03'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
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
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		}) //X1_PICTURE
	
Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuHlp
FunÁ„o de processamento da gravaÁ„o dos Helps de Campos

@author TOTVS Protheus
@since  27/07/2016
@obs    Gerado por EXPORDIC - V.5.2.1.0 EFS / Upd. V.4.20.15 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuHlp()
	Local aHlpPor   := {}
	Local aHlpEng   := {}
	Local aHlpSpa   := {}
	
		
		
	//
	// Helps Tabela SF1
	//
	aHlpPor := {}
	aHlpEng := {}
	aHlpSpa := {}
	aAdd( aHlpSpa, 'Indica el estatus del documento una vez' )
	aAdd( aHlpSpa, 'que ha sido enviado al TSS' )
	
	PutHelp( "PF1_FLFTEX ", aHlpPor, aHlpEng, aHlpSpa, .T. )
	
	aHlpPor := {}
	aHlpEng := {}
	aHlpSpa := {}
	aAdd( aHlpSpa, 'Fecha de AutorizaciÛn Digital' )
	
	PutHelp( "PF1_FECAUT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
	
	aHlpPor := {}
	aHlpEng := {}
	aHlpSpa := {}
	aAdd( aHlpSpa, 'Motivo por el cu·l se emite el' )
	aAdd( aHlpSpa, 'documento.' )
	
	PutHelp( "PF1_MOTIVO ", aHlpPor, aHlpEng, aHlpSpa, .T. )
	
	aHlpPor := {}
	aHlpEng := {}
	aHlpSpa := {}
	aAdd( aHlpSpa, 'Tipo de Nota de CrÈdito ElectrÛnica ' ) // 
	aAdd( aHlpSpa, 'conforme a cat·logo 09 de la SUNAT' )
	PutHelp( "PF1_TIPREF ", aHlpPor, aHlpEng, aHlpSpa, .T. )	
	
		
	//
	// Helps Tabela SF2
	//
	aHlpPor := {}
	aHlpEng := {}
	aHlpSpa := {}
	aAdd( aHlpSpa, 'Tipo de Nota de Debito ElectrÛnica' )
	aAdd( aHlpSpa, 'conforme a cat·logo 10 de la SUNAT' )
	
	PutHelp( "PF2_TIPREF ", aHlpPor, aHlpEng, aHlpSpa, .T. )
	
	aHlpPor := {}
	aHlpEng := {}
	aHlpSpa := {}
	aAdd( aHlpSpa, 'Indica el estatus del documento una vez' )
	aAdd( aHlpSpa, 'que ha sido enviado al TSS' )
	
	PutHelp( "PF2_FLFTEX ", aHlpPor, aHlpEng, aHlpSpa, .T. )
		
	aHlpPor := {}
	aHlpEng := {}
	aHlpSpa := {}
	aAdd( aHlpSpa, 'Fecha de AutorizaciÛn Digital' )
	
	PutHelp( "PF2_FECAUT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
	
	aHlpPor := {}
	aHlpEng := {}
	aHlpSpa := {}
	aAdd( aHlpSpa, 'Motivo por el cu·l se emite el documento' )
	
	PutHelp( "PF2_MOTIVO ", aHlpPor, aHlpEng, aHlpSpa, .T. )
		
	aHlpPor := {}
	aHlpEng := {}
	aHlpSpa := {}
	aAdd( aHlpSpa, 'Factura ligada a la Nota de DÈbito.' )
	
	PutHelp( "PF2_NFREF  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
	
	aHlpPor := {}
	aHlpEng := {}
	aHlpSpa := {}
	aAdd( aHlpSpa, 'Serie del Documento de Referencia' )
	
	PutHelp( "PF2_SERREF ", aHlpPor, aHlpEng, aHlpSpa, .T. )
	
	//
	// Helps Tabela SFP
	//
	aHlpPor := {}
	aHlpEng := {}
	aHlpSpa := {}
	aAdd( aHlpSpa, 'Serie a 4 digitos que ser· ' )
	aAdd( aHlpSpa, 'informada al SUNAT.' )
	
	PutHelp( "PFP_SERIE2 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
	
	//
	// Helps Tabela SFB
	//
	aHlpPor := {}
	aHlpEng := {}
	aHlpSpa := {}
	aAdd( aHlpSpa, 'CÛdigos de AfectaciÛn de IGV y/o ISC,' )
	aAdd( aHlpSpa, 'definidos en los cat·logos 07 y 08 de' )
	aAdd( aHlpSpa, 'la SUNAT' )
	
	PutHelp( "PFB_CODTAR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
	
	aHlpPor := {}
	aHlpEng := {}
	aHlpSpa := {}
	aAdd( aHlpSpa, 'CÛdigo del del impuesto seg˙n' )
	aAdd( aHlpSpa, 'Cat·logo 05  de la SUNAT' )
	
	PutHelp( "PFB_CODIMP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
	
	aHlpPor := {}
	aHlpEng := {}
	aHlpSpa := {}
	aAdd( aHlpSpa, 'Clase de Impuesto' )
	
	PutHelp( "PFB_CLASSE ", aHlpPor, aHlpEng, aHlpSpa, .T. )

	
	
Return {}


