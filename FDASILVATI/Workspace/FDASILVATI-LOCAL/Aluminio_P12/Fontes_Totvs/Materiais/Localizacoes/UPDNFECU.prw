#INCLUDE "PROTHEUS.CH"

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥UpdNFecu  ≥ Autor ≥ Gpe Santacruz         ≥ Data ≥09.03.2015≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Update para  NF NCA Y NCC electronica Ecuador              ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ UPDNFECU                                                   ≥±±   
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
±±≥M.Camargo     ≥20/07/15≥PCDEF-49719|Campos SFP                         ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥M.Camargo     ≥28/08/15≥TTDVWI     |Se agrega F2_NFREF a grupo de cam- ≥±±
±±≥              ≥        ≥           |por 018                            ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
*/
Function UPDNFECU

	FSAtuSX3()
	FSAtuSX6()
	FSAtuSX1()
	//FSAtuSX5()
	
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
	 'C8'																	, ; //X3_ORDEM
	 'F1_PTOEMIS'															, ; //X3_CAMPO
	 'C'																	, ; //X3_TIPO
	 3																		, ; //X3_TAMANHO
	 0																		, ; //X3_DECIMAL
	 'Cod. Pto Emi'														, ; //X3_TITULO
	 'Cod. Pto Emi'														, ; //X3_TITSPA
	 'Cod. Pto Emi'														, ; //X3_TITENG
	 'Codigo de Punto Emisor'												, ; //X3_DESCRIC
	 'Codigo de Punto Emisor'												, ; //X3_DESCSPA
	 'Codigo de Punto Emisor'												, ; //X3_DESCENG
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
	 'SF1'																	, ; //X3_ARQUIVO
	 'C9'																	, ; //X3_ORDEM
	 'F1_ESTABL'															, ; //X3_CAMPO
	 'C'																	, ; //X3_TIPO
	 3																		, ; //X3_TAMANHO
	 0																		, ; //X3_DECIMAL
	 'Cod. Estable'														, ; //X3_TITULO
	 'Cod. Estable'														, ; //X3_TITSPA
	 'Cod. Estable'														, ; //X3_TITENG
	 'Codigo de Establecimiento'											, ; //X3_DESCRIC
	 'Codigo de Establecimiento'											, ; //X3_DESCSPA
	 'Codigo de Establecimiento'											, ; //X3_DESCENG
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
	'MT485VLDNF(M->F2_NFREF,M->F2_SERREF,M->F2_CLIENTE,M->F2_LOJA)', ; //X3_VALID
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
	'Factura Refe'														, ; //X3_TITULO
	'Factura Refe'														, ; //X3_TITSPA
	'Factura Refe'														, ; //X3_TITENG
	'Factura Refencia'													, ; //X3_DESCRIC
	'Factura Referencia'													, ; //X3_DESCSPA
	'Factura Referencia'													, ; //X3_DESCENG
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
	'018'																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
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
	 3																		, ; //X3_TAMANHO
	 0																		, ; //X3_DECIMAL
	 'Cod. Impuest'														, ; //X3_TITULO
	 'Cod. Impuest'														, ; //X3_TITSPA
	 'Cod. Impuest'														, ; //X3_TITENG
	 'Codigo de Impuesto'													, ; //X3_DESCRIC
	 'Codigo de Impuesto'													, ; //X3_DESCSPA
	 'Codigo de Impuesto'													, ; //X3_DESCENG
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
	 ''																	,; //X3_GRPSXG
	 ''																	, ; //X3_FOLDER
	 ''																	, ; //X3_PYME
	 ''																	} ) //X3_AGRUP


// SFP

aAdd( aSX3Cpos, { ;
	'SFP'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'FP_PTOEMIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Puerto Emiso'														, ; //X3_TITULO
	'Puerto Emiso'														, ; //X3_TITSPA
	'Puerto Emiso'														, ; //X3_TITENG
	'Puerto Emisor'														, ; //X3_DESCRIC
	'Puerto Emisor'														, ; //X3_DESCSPA
	'Puerto Emisor'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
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
	'Ä'																		, ; //X3_OBRIGAT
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
	''																		} ) //X3_AGRUP

aAdd( aSX3Cpos, { ;
	'SFP'																	, ; //X3_ARQUIVO
	'15'																	, ; //X3_ORDEM
	'FP_ESTABL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Establec.'															, ; //X3_TITULO
	'Establec.'															, ; //X3_TITSPA
	'Establecimie'														, ; //X3_TITENG
	'Establecimiento'														, ; //X3_DESCRIC
	'Establecimiento'														, ; //X3_DESCSPA
	'Establecimiento'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
		''																	, ; //X3_VALID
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
	'Ä'																		, ; //X3_OBRIGAT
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
	''																		} ) //X3_AGRUP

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
	''																	, ; //X3_PICTURE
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

If !SX6->(dbSeek(cFil+"MV_SIGNTCO"))
	aAdd( aSX6Cpos, { ;
	'  '																	, ; //X6_FIL
	'MV_SIGNTCO'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Si el Contribuyente es contribuyente especial,'					, ; //X6_DESCRIC
	'Si el Contribuyente es contribuyente especial,'					, ; //X6_DSCSPA
	'Si el Contribuyente es contribuyente especial,'					, ; //X6_DSCENG
	'indique su numero de identificacion.'								, ; //X6_DESC1
	'indique su numero de identificacion.'								, ; //X6_DSCSPA1
	'indique su numero de identificacion.'								, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	''																		, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG	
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
	'Factura'															, ; //X1_DEF01
	'Factura'															, ; //X1_DEFSPA1
	'Factura'															, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	'Nota de Debit'														, ; //X1_DEF02
	'Nota de Debit'														, ; //X1_DEFSPA2
	'Nota de Debit'														, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	'Nota de Credito'													, ; //X1_DEF03
	'Nota de Credito'													, ; //X1_DEFSPA3
	'Nota de Credito'													, ; //X1_DEFENG3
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


Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX5
FunÁ„o de processamento da gravaÁ„o do SX5 - Indices

@author TOTVS Protheus
@since  20/07/2015
@obs    Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX5()

//
// Tabela 00
//
aAdd( aSX5Cpos, { ;
	'  '																	, ; //X5_FILIAL
	'00'																	, ; //X5_TABELA
	'XD'																	, ; //X5_CHAVE
	'TIPO DE DOCUMENTO SRI'													, ; //X5_DESCRI
	'TIPO DE DOCUMENTO SRI'													, ; //X5_DESCSPA
	'TIPO DE DOCUMENTO SRI'													} ) //X5_DESCENG

//
// Tabela XD
//
aAdd( aSX5Cpos, { ;
	'  '																	, ; //X5_FILIAL
	'XD'																	, ; //X5_TABELA
	'01'																	, ; //X5_CHAVE
	'04'																	, ; //X5_DESCRI
	'04'																	, ; //X5_DESCSPA
	'04'																	} ) //X5_DESCENG

aAdd( aSX5Cpos, { ;
	'  '																	, ; //X5_FILIAL
	'XD'																	, ; //X5_TABELA
	'02'																	, ; //X5_CHAVE
	'05'																	, ; //X5_DESCRI
	'05'																	, ; //X5_DESCSPA
	'05'																	} ) //X5_DESCENG

aAdd( aSX5Cpos, { ;
	'  '																	, ; //X5_FILIAL
	'XD'																	, ; //X5_TABELA
	'03'																	, ; //X5_CHAVE
	'06'																	, ; //X5_DESCRI
	'06'																	, ; //X5_DESCSPA
	'06'																	} ) //X5_DESCENG

aAdd( aSX5Cpos, { ;
	'  '																	, ; //X5_FILIAL
	'XD'																	, ; //X5_TABELA
	'04'																	, ; //X5_CHAVE
	'07'																	, ; //X5_DESCRI
	'07'																	, ; //X5_DESCSPA
	'07'																	} ) //X5_DESCENG

aAdd( aSX5Cpos, { ;
	'  '																	, ; //X5_FILIAL
	'XD'																	, ; //X5_TABELA
	'05'																	, ; //X5_CHAVE
	'08'																	, ; //X5_DESCRI
	'08'																	, ; //X5_DESCSPA
	'08'																	} ) //X5_DESCENG

aAdd( aSX5Cpos, { ;
	'  '																	, ; //X5_FILIAL
	'XD'																	, ; //X5_TABELA
	'06'																	, ; //X5_CHAVE
	'09'																	, ; //X5_DESCRI
	'09'																	, ; //X5_DESCSPA
	'09'																	} ) //X5_DESCENG

lUpdSx5 := .T.	
Return