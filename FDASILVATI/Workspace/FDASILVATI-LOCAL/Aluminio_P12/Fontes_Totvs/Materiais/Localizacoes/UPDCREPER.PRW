#INCLUDE "PROTHEUS.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

#DEFINE CSSBOTAO	"QPushButton { color: #024670; "+;
"    border-image: url(rpo:fwstd_btn_nml.png) 3 3 3 3 stretch; "+;
"    border-top-width: 3px; "+;
"    border-left-width: 3px; "+;
"    border-right-width: 3px; "+;
"    border-bottom-width: 3px }"+;
"QPushButton:pressed {	color: #FFFFFF; "+;
"    border-image: url(rpo:fwstd_btn_prd.png) 3 3 3 3 stretch; "+;
"    border-top-width: 3px; "+;
"    border-left-width: 3px; "+;
"    border-right-width: 3px; "+;
"    border-bottom-width: 3px }"

//--------------------------------------------------------------------
/*/{Protheus.doc} UPDCREPER
Update de diccionario de datos para compatibilidad de Certificados de retención Ecuador

@author TOTVS Protheus
@since  01/06/2015
@obs    Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Function UPDCREPER( cEmpAmb, cFilAmb )
	FSAtuSX3()
	FSAtuSX6()
	FSAtuSXB()
	FSAtuSX1()
Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX3
Função de processamento da gravação do SX3 - Campos

@author TOTVS Protheus
@since  01/06/2015
@obs    Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX3()
	
	// {"X3_ARQUIVO",
	// "X3_ORDEM","X3_CAMPO",
	// "X3_TIPO","X3_TAMANHO","X3_DECIMAL",
	// "X3_TITULO","X3_TITSPA","X3_TITENG","X3_DESCRIC","X3_DESCSPA",
	// "X3_DESCENG","X3_PICTURE","X3_VALID","X3_USADO","X3_RELACAO","X3_F3",
	// "X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE",
	// "X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA",
	// "X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME",
	// "X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"} 
	
	//
	// Campos Tabela SFE
	//

	aAdd( aSX3Cpos, { ;
	'SFE'																, ; //X3_ARQUIVO
	'38'																	, ; //X3_ORDEM
	'FE_STATUS'															, ; //X3_CAMPO
	'C'																	, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Estatus'															, ; //X3_TITULO
	'Estatus'															, ; //X3_TITSPA
	'Estatus'															, ; //X3_TITENG
	'Estatus'															, ; //X3_DESCRIC
	'Estatus'															, ; //X3_DESCSPA
	'Estatus'															, ; //X3_DESCENG
	''																	, ; //X3_PICTURE
	''																	, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	"'0'"																, ; //X3_RELACAO
	''																	, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)												, ; //X3_RESERV
	''																	, ; //X3_CHECK
	''																	, ; //X3_TRIGGER
	'U'																	, ; //X3_PROPRI
	'N'																	, ; //X3_BROWSE
	'A'																	, ; //X3_VISUAL
	'R'																	, ; //X3_CONTEXT
	''																	, ; //X3_OBRIGAT
	''																	, ; //X3_VLDUSER
	'0=No Enviado;1=Enviado a TSS;4=Esperando procesamiento;5=Rechazado;6=Autorizado', ; //X3_CBOX
	'0=No Enviado;1=Enviado a TSS;4=Esperando procesamiento;5=Rechazado;6=Autorizado', ; //X3_CBOXSPA
	'0=No Enviado;1=Enviado a TSS;4=Esperando procesamiento;5=Rechazado;6=Autorizado', ; //X3_CBOXENG
	''																	, ; //X3_PICTVAR
	''																	, ; //X3_WHEN
	''																	, ; //X3_INIBRW
	''																	, ; //X3_GRPSXG
	''																	, ; //X3_FOLDER
	''																	, ; //X3_PYME
	''																	, ; //X3_CONDSQL
	''																	, ; //X3_CHKSQL
	''																	, ; //X3_IDXSRV
	'N'																	, ; //X3_ORTOGRA
	'N'																	, ; //X3_IDXFLD
	''																	})  //X3_TELA	
		
	aAdd( aSX3Cpos, { ;
	'SFE'																, ; //X3_ARQUIVO
	'28'																, ; //X3_ORDEM
	'FE_NUMAUT'														, ; //X3_CAMPO
	'C'																	, ; //X3_TIPO
	37																	, ; //X3_TAMANHO
	0																	, ; //X3_DECIMAL
	'Num.Autoriz.'													, ; //X3_TITULO
	'Num.Autoriz.'													, ; //X3_TITSPA
	'Auth. No.'														, ; //X3_TITENG
	'Numero de Autorizacao'											, ; //X3_DESCRIC
	'Numero de Autorizacion'											, ; //X3_DESCSPA
	'Authorization Number'											, ; //X3_DESCENG
	'@E 999999999'													, ; //X3_PICTURE
	''																	, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
	''																	, ; //X3_RELACAO
	''																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)												, ; //X3_RESERV
	''																	, ; //X3_CHECK
	''																	, ; //X3_TRIGGER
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
	''																	, ; //X3_WHEN
	''																	, ; //X3_INIBRW
	''																	, ; //X3_GRPSXG
	''																	, ; //X3_FOLDER
	'S'																	, ; //X3_PYME
	''																	, ; //X3_CONDSQL
	''																	, ; //X3_CHKSQL
	'N'																	, ; //X3_IDXSRV
	'N'																	, ; //X3_ORTOGRA
	'N'																	, ; //X3_IDXFLD
	''																	} )  //X3_TELA
	
	aAdd( aSX3Cpos, { ;
	'SFE'																, ; //X3_ARQUIVO
	'39'																, ; //X3_ORDEM
	'FE_FECAUT'														, ;//X3_CAMPO
	'D'																	, ; //x3_TIPO
	8																	, ; //X3_TAMANHO
	0																	, ; //X3_DECIMAL
	'Fch Aut'															, ; //X3_TITULO
	'Fch Aut'															, ; //X3_TITSPA
	'Fch Aut'															, ; //X3_TITENG
	'Fecha de Autorizacion'											, ; //X3_DESCRIC
	'Fecha de Autorizacion'											, ; //X3_DESCSPA
	'Fecha de Autorizacion'											, ; //X3_DESCENG
	''																	, ; //X3_PICTURE
	''																	, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)		, ; //X3_USADO
	''																	, ; //X3_RELACAO
	''																	, ; //X3_F3
	0																	, ; //X3_NIVEL
	Chr(254) + Chr(192)												, ; //X3_RESERV
	''																	, ; //X3_CHECK
	''																	, ; //X3_TRIGGER
	'U'																	, ; //X3_PROPRI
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
	''																	, ; //X3_PYME 
	''																	, ; //X3_CONDSQL
	''																	, ; //X3_CHKSQL
	''																	, ; //X3_IDXSRV
	'N'																	, ; //X3_ORTOGRA
	'N'																	, ; //X3_IDXFLD	
	''																	 }  )//X3_TELA

	
	aAdd( aSX3Cpos, { ;
	'SFE'																,; //X3_ARQUIVO
	'40'																,; //X3_ORDEM
	'FE_SERIE2'														,; //X3_CAMPO
	'C'																	,; //X3_TIPO
	4																	,; //X3_TAMANHO
	0																	,; //X3_DECIMAL
	'Serie 2'															,; //X3_TITULO
	'Serie 2'															,; //X3_TITSPA
	'Serie 2'															,; //X3_TITENG
	'Serie SUNAT'														,; //X3_DESCRIC
	'Serie SUNAT'														,; //X3_DESCSPA
	'Invoice Series SUNAT'											,; //X3_DESCENG
	'@!'																,; //X3_PICTURE
	''																	,; //X3_VALID
	Chr(144) + Chr(136) + Chr(132) + Chr(130) + Chr(129) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)		,; //X3_USADO
	''																	,; //X3_RELACAO
	''																	,; //X3_F3
	1																	,; //X3_NIVEL
	Chr(147) + Chr(128)												,; //X3_RESERV
	''																	,; //X3_CHECK
	''																	,; //X3_TRIGGER
	''																	,; //X3_PROPRI
	'S'																	,; //X3_BROWSE
	'A'																	,; //X3_VISUAL
	'R'																	,; //X3_CONTEXT
	''																	,; //X3_OBRIGAT
	''																	,; //X3_VLDUSER
	''																	,; //X3_CBOX
	''																	,; //X3_CBOXSPA
	''																	,; //X3_CBOXENG
	''																	,; //X3_PICTVAR
	''																	,; //X3_WHEN
	''																	,; //X3_INIBRW
	''																	,; //X3_GRPSXG
	''																	,; //X3_FOLDER
	'S'																	,; // X3_PYME
	''																	,; //X3_CONDSQL
	''																	,; //X3_CHKSQL
	'N'																	,; //X3_IDXSRV
	'N'																	,; //X3_ORTOGRA
	'N'																	,; //X3_IDXFLD
	''																	} ) //X3_TELA

	
Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX6
Função de processamento da gravação do SX6 - Parâmetros

@author TOTVS Protheus
@since  01/06/2015
@obs    Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX6()
	Local cFil      := xFilial("SX6")
	
	//{"X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",
	// "X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME","lAtualiza"}
	dbSelectArea("SX6")
	SX6->(dbSetOrder(1))
	
	If !SX6->(dbSeek(cFil+"MV_CRSERIE")) 
	aAdd( aSX6Cpos, { ;
		'  '																	, ; //X6_FIL
		'MV_CRSERIE'															, ; //X6_VAR
		'C'																		, ; //X6_TIPO
		'Serie Comprobantes de Retencion a 4 caracteres que'				, ; //X6_DESCRIC
		'Serie Comprobantes de Retencion a 4 caracteres que'				, ; //X6_DSCSPA
		'Serie Comprobantes de Retencion a 4 caracteres que'				, ; //X6_DSCENG
		' sera reportada a SUNAT.       '									, ; //X6_DESC1
		' sera reportada a SUNAT.       '									, ; //X6_DSCSPA1
		' sera reportada a SUNAT.       '									, ; //X6_DSCENG1
		''																		, ; //X6_DESC2
		''																		, ; //X6_DSCSPA2
		''																		, ; //X6_DSCENG2
		''																		, ; //X6_CONTEUD
		''																		, ; //X6_CONTSPA
		''																		, ; //X6_CONTENG
		'U'																		, ; //X6_PROPRI
		''																		} ) //X6_PYME
	EndIf
	
	// Buscar parámetros Signature
	If !SX6->(dbSeek(cFil+"MV_SIGNADM"))
		aAdd( aSX6Cpos, { ;
			'  '																	, ; //X6_FIL
			'MV_SIGNADM'															, ; //X6_VAR
			'C'																		, ; //X6_TIPO
			'Email del administrador del sistema Signature'					, ; //X6_DESCRIC
			'Email del administrador del sistema Signature'					, ; //X6_DSCSPA
			'Email del administrador del sistema Signature'					, ; //X6_DSCENG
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
	
	If !SX6->(dbSeek(cFil+"MV_SIGNPAS"))
		aAdd( aSX6Cpos, { ;
			'  '																	, ; //X6_FIL
			'MV_SIGNPAS'															, ; //X6_VAR
			'C'																		, ; //X6_TIPO
			'Password del administrador del sistema Signature'				, ; //X6_DESCRIC
			'Password del administrador del sistema Signature'				, ; //X6_DSCSPA
			'Password del administrador del sistema Signature'				, ; //X6_DSCENG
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
	
	If !SX6->(dbSeek(cFil+"MV_SIGNUSR"))
		aAdd( aSX6Cpos, { ;
			'  '																	, ; //X6_FIL
			'MV_SIGNUSR'															, ; //X6_VAR
			'C'																		, ; //X6_TIPO
			'Usuario del sistema signature'										, ; //X6_DESCRIC
			'Usuario del sistema signature'										, ; //X6_DSCSPA
			'Usuario del sistema signature'										, ; //X6_DSCENG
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
	
	If !SX6->(dbSeek(cFil+"MV_SIGNAWS"))
		aAdd( aSX6Cpos, { ;
			'  '																	, ; //X6_FIL
			'MV_SIGNAWS'															, ; //X6_VAR
			'C'																		, ; //X6_TIPO
			'URL de los WebServices del TSS'									, ; //X6_DESCRIC
			'URL de los WebServices del TSS'									, ; //X6_DSCSPA
			'URL de los WebServices del TSS'									, ; //X6_DSCENG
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




//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX1
Função de processamento da gravação do SX1 - Perguntas

@author TOTVS Protheus
@since  01/06/2015
@obs    Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX1()
	
	//
	// Perguntas MATA485E
	//{"X1_GRUPO","X1_ORDEM","X1_PERGUNT","X1_PERSPA","X1_PERENG","X1_VARIAVL","X1_TIPO","X1_TAMANHO","X1_DECIMAL","X1_PRESEL","X1_GSC",
	// "X1_VALID","X1_VAR01","X1_DEF01","X1_DEFSPA1","X1_DEFENG1","X1_CNT01","X1_VAR02","X1_DEF02","X1_DEFSPA2","X1_DEFENG2",
	// "X1_CNT02","X1_VAR03","X1_DEF03","X1_DEFSPA3","X1_DEFENG3","X1_CNT03","X1_VAR04","X1_DEF04","X1_DEFSPA4","X1_DEFENG4",
	// "X1_CNT04","X1_VAR05","X1_DEF05","X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3","X1_PYME","X1_GRPSXG","X1_HELP","X1_PICTURE"}
	aAdd( aSX1Cpos, { ;
		'MATA485E'																, ; //X1_GRUPO
		'01'																	, ; //X1_ORDEM
		'¿Serie de De Comprobante Ret?'										, ; //X1_PERGUNT
		'¿Serie de De Comprobante Ret?'										, ; //X1_PERSPA
		'¿Serie de De Comprobante Ret?'										, ; //X1_PERENG
		'MV_CH0'																, ; //X1_VARIAVL
		'C'																		, ; //X1_TIPO
		4																		, ; //X1_TAMANHO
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
		'MATA485E'																, ; //X1_GRUPO
		'02'																	, ; //X1_ORDEM
		'¿De Comprobante de Retencion?'										, ; //X1_PERGUNT
		'¿De Comprobante de Retencion?'										, ; //X1_PERSPA
		'¿De Comprobante de Retencion?'										, ; //X1_PERENG
		'MV_CH0'																, ; //X1_VARIAVL
		'C'																		, ; //X1_TIPO
		9																		, ; //X1_TAMANHO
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
		''																	, ; //X1_F3
		''																		, ; //X1_PYME
		''																		, ; //X1_GRPSXG
		''																		, ; //X1_HELP
		''																		} ) //X1_PICTURE
	
	aAdd( aSX1Cpos, { ;
		'MATA485E'																, ; //X1_GRUPO
		'03'																	, ; //X1_ORDEM
		'¿A comprobante de Retencion?'										, ; //X1_PERGUNT
		'¿A Comprobante de Retencion?'										, ; //X1_PERSPA
		'¿A Comprobante de Retencion?'										, ; //X1_PERENG
		'MV_CH1'																, ; //X1_VARIAVL
		'C'																		, ; //X1_TIPO
		9																		, ; //X1_TAMANHO
		0																		, ; //X1_DECIMAL
		0																		, ; //X1_PRESEL
		'G'																		, ; //X1_GSC
		''																		, ; //X1_VALID
		'MV_PAR03'																, ; //X1_VAR01
		''																		, ; //X1_DEF01
		''																		, ; //X1_DEFSPA1
		''																		, ; //X1_DEFENG1
		'000000009'															, ; //X1_CNT01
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
		''																		} ) //X1_PICTURE
			
Return NIL

