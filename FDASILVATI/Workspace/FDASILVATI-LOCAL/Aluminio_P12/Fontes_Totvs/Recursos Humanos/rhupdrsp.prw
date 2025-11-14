#INCLUDE "PROTHEUS.CH"
#INCLUDE "RHUPDRSP.CH"

// data da ¨²ltima atualiza??o realizada
//#DEFINE CMP_LAST_UPDATED "14/04/2008"				 // 01-"Atualiza??o do campo QM_DCURSO"
//#DEFINE CMP_LAST_UPDATED "13/10/2010"				 // 02-"Atualiza??o do campo QG_NATURAL"
//#DEFINE CMP_LAST_UPDATED "27/12/2010"			     // 03-"Atualiza??o do campo QG_CIC"
//#DEFINE CMP_LAST_UPDATED "27/01/2011"			     // 04-"Atualiza??o do campo QG_ESTADO"
//#DEFINE CMP_LAST_UPDATED "27/06/2011"			     // 05-"Atualizacoes na tabela SQG - Curriculo"  
//#DEFINE CMP_LAST_UPDATED "25/01/2014"			     // 06-"Gera??o das tabelas RS0 e RS1 para configura??o de campos do Portal"
//#DEFINE CMP_LAST_UPDATED "23/05/2014"			     // 07-"Atualizacoes na tabela SQG - Curriculo (novo campo Tipo de Curr¨ªculo)"
//#DEFINE CMP_LAST_UPDATED "29/12/2014"			     // 08-"Atualizacoes parametros - MV_RSPREP - Agenda Candidato"
//#DEFINE CMP_LAST_UPDATED "27/03/2015"			     // 09-"Atualizacoes na tabela SQG - Curriculo (novo campo Cargo Pretendido)"
//#DEFINE CMP_LAST_UPDATED "17/09/2015"			     // 10-"Atualização do tamanho do campo QM_ENTIDAD"
#DEFINE CMP_LAST_UPDATED "09/01/2017"			     // 11-"Atualizacoes na tabela SQG - Curriculo"  

/*/
¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À
¡À¡À¨²????????????????????????????????????????????????????????????????????????¡À¡À
¡À¡À3Fun?¡­o    3RHUPDRSP  3 Autor 3 Erika Kanamori        3 Data 3 14.04.08 3¡À¡À
¡À¡À??????????????????????¨¢???????¨¢???????????????????????¨¢??????¨¢??????????¡ä¡À¡À
¡À¡À3Descri??o 3Atualiza SX3 para permitir cadastro de descricao de curso   3¡À¡À
¡À¡À3          3na SQM.                                                     3¡À¡À
¡À¡À????????????????????????????????????????????????????????????????????????¡ä¡À¡À
¡À¡À3Sintaxe   3                                                            3¡À¡À
¡À¡À????????????????????????????????????????????????????????????????????????¡ä¡À¡À
¡À¡À3 Uso      3                                                            3¡À¡À
¡À¡À????????????????????????????????????????????????????????????????????????¡ä¡À¡À
¡À¡À3Parametros3 Nenhum                                                     3¡À¡À
¡À¡À¨¤??????????¨¢????????????????????????????????????????????????????????????¨´¡À¡À
¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À
¡À¡À¨²??????????????????????????????????????????????????????????????????????????????????????¡À¡À
¡À¡À3Programador  3 Data     3 FNC            3  Motivo da Alteracao                      3¡À¡À
¡À¡À??????????????????????????????????????????????????????????????????????????????????????3¡À¡À
¡À¡À3Rogerio R.   329/07/2009300000018274/20093Compatibilizacao dos fontes para aumento do3¡À¡À
¡À¡À3             3          3                3campo filial e gest?o corporativa.         3¡À¡À
¡À¡À3Alceu Pereira327/12/2010300000022839/20103Ajuste tamanho do campo QG_CIC 13. pos.  e 3¡À¡À
¡À¡À3             3          3                3no valid para validar o campo como RFC(MEX)3¡À¡À
¡À¡À3Alceu Pereira327/01/2011300000022839/20103Ajuste tamanho do campo QG_CIC 13. pos.  e 3¡À¡À 
¡À¡À3Emerson Camp 325/01/20143 REQ PROJ 2977013Gera??o das tabelas RS0 e RS1 para 		3¡À¡À 
¡À¡À3             3          3                3configura??o de campos do Portal			3¡À¡À 
¡À¡À3Emerson Camp 323/05/20143TPWQVG          3Atualizacoes na tabela SQG - Curr¨ªculo	    3¡À¡À 
¡À¡À3             3          3                3(novo campo Tipo de Curr¨ªculo) 		    3¡À¡À  
¡À¡À3Caio C. F.   317/09/20153TTIXSQ          3Atualização do tamanho do	             3¡À¡À 
¡À¡À3             3          3                3campo QM_ENTIDAD 		                 3¡À¡À  
¡À¡À¨¤?????????????¨¢??????????¨¢????????????????¨¢???????????????????????????????????????????¨´¡À¡À
¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À
???????????????????????????????????????????????????????????????????????????????????????????*/
Main Function RHUPDRSP()
Local cMsg := ""

Private cTitTop := OemToAnsi(STR0001)	//"Atualiza??o de Dados"

cArqEmp := "SigaMat.Emp"
nModulo	:= 09

__cInterNet := Nil

#IFDEF TOP
	TCInternal(5,'*OFF') //-- Desliga Refresh no Lock do Top
#ENDIF

Set Dele On

//--ABERTURA DO SIGAMAT
OpenSm0()
DbGoTop()

//¨²????????????????????????????????????????????????????????????????????????????????????????????????
//3 Verifica se a Rotina estah sendo executada via Menu                                           3
//¨¤???????????????????????????????????????????????????????????????????????????????????????????????¨´
IF ( Type( "oMainWnd" ) == "O" )
	cMsg := OemToAnsi(STR0002) + CRLF	//"Esta rotina nao Pode ser Executada a Partir do Menu."
	cMsg += CRLF
	cMsg += OemToAnsi(STR0003)	//"Devera ser executada via IDE ou atraves do SIGAADV."
	MsgInfo( OemToAnsi(cMsg) , OemToAnsi(STR0004) )	//"Atencao !"
	Return( NIL )
EndIF

//#¨²????????????????????????????????????????????????????????????????????????????????????????????????
//#3 - Devido o modo de atualizacao RHUPDCSA ter mudado para ser executado via RHUPDMOD, estaremos 3
//#3   descontinuando esta funcao CMPProc() , apresentando uma mensagem de alerta e forcando o uso 3
//#3   da funcao RHUPDMOD.                                                                         3
//#¨¤???????????????????????????????????????????????????????????????????????????????????????????????¨´	
cLanguage := GetSrvProfString("RpoLanguage","")
If Upper(cLanguage) == "PORTUGUESE"
	MsgAlert("Por favor, use a fun??o RHUPDMOD !")
ElseIf Upper(cLanguage) == "SPANISH"
	MsgAlert("Por favor, use la funci¨®n RHUPDMOD !")
ElseIf Upper(cLanguage) == "ENGLISH"
	MsgAlert("Please, use the function RHUPDMOD !")   
EndIf

Return

/*                   
¨²?????????????????????????????????????????????????????????????????????????
3Fun?¡­o    3LoadListRsp3 Autor 3Equipe Desenv. RH - N3 3 Data 313/10/20103
???????????????????????¨¢???????¨¢???????????????????????¨¢??????¨¢??????????¡ä
3Descri?¡­o 3Carrega a lista de atualizacoes do SIGARSP					 3
?????????????????????????????????????????????????????????????????????????¡ä
3Sintaxe   3LoadListRsp													 3
?????????????????????????????????????????????????????????????????????????¡ä
3Parametros3 															 3
?????????????????????????????????????????????????????????????????????????¡ä
3 Uso      3 RHUPDMOD   												 3
¨¤??????????¨¢?????????????????????????????????????????????????????????????¨´*/
Function LoadListRsp()

aAdd(aLista, { .F., "01", OemToAnsi(STR0005), Ctod("14/04/2008"), Ctod("//") }) //"Atualizacao do Dicionario DIRF"

If ( cPaisLoc == "MEX" )
	aAdd(aLista, { .F., "02", OemToAnsi(STR0006), Ctod("13/10/2010"), Ctod("//") }) //"Atualiza??o do campo QG_NATURAL"
	aAdd(aLista, { .F., "03", OemToAnsi(STR0007), Ctod("27/12/2010"), Ctod("//") }) //"Ajuste do tamanho do campo QG_CIC para 13 posi??es" 
	aAdd(aLista, { .F., "04", OemToAnsi(STR0008), Ctod("27/01/2011"), Ctod("//") }) //"Ajuste do tamanho do campo QG_ESTADO para 5 posi??es" 	
	aAdd(aLista, { .F., "05", OemToAnsi(STR0009), Ctod("27/06/2011"), Ctod("//") }) //"Atualizacoes na tabela SQG - Curriculo"
	aAdd(aLista, { .F., "06", OemToAnsi(STR0029), Ctod("25/01/2014"), Ctod("//") }) //"Gera??o das tabelas RS0 e RS1 para configura??o de campos do Portal"
	aAdd(aLista, { .F., "11", OemToAnsi(STR0034), Ctod("09/01/2017"), Ctod("//") }) //""Atualização  QG_SECNOME/ QG_SECSOBR"                                                                                                                                                                                                                                                                                                                                                                                                                                                                               
Else
	aAdd(aLista, { .F., "06", OemToAnsi(STR0029), Ctod("25/01/2014"), Ctod("//") }) //"Gera??o das tabelas RS0 e RS1 para configura??o de campos do Portal"
	aAdd(aLista, { .F., "07", OemToAnsi(STR0030), Ctod("23/05/2014"), Ctod("//") }) //"Atualizacoes na tabela SQG - Curriculo (novo campo Tipo de Curr?-culo)"
	aAdd(aLista, { .F., "08", OemToAnsi(STR0031), Ctod("29/12/2014"), Ctod("//") }) //"Atualizacoes na tabela SQG - Curriculo (novo campo Tipo de Curr?-culo)"
	aAdd(aLista, { .F., "09", OemToAnsi(STR0032), Ctod("27/03/2015"), Ctod("//") }) //"Atualizacoes na tabela SQG - Curriculo (novo campo Cargo Pretendido)"
	aAdd(aLista, { .F., "10", OemToAnsi(STR0033), Ctod("17/09/2015"), Ctod("//") }) //"Atualização do tamanho do campo QM_ENTIDAD"
EndIf
Return (Nil)

/*
¨²?????????????????????????????????????????????????????????????????????????
3Fun?¡­o    3LoadUpdRsp 3 Autor 3Leandro Drumond        3 Data 301/04/20093
???????????????????????¨¢???????¨¢???????????????????????¨¢??????¨¢??????????¡ä
3Descri?¡­o 3Carrega as atualizacoes do SIGACSA							 3
?????????????????????????????????????????????????????????????????????????¡ä
3Sintaxe   3LoadUpdCsa													 3
?????????????????????????????????????????????????????????????????????????¡ä
3Parametros3 															 3
?????????????????????????????????????????????????????????????????????????¡ä
3 Uso      3 RHUPDMOD												 	 3
¨¤??????????¨¢?????????????????????????????????????????????????????????????¨´*/
Function LoadUpdRsp( cAtu )
DEFAULT cAtu 	:= ""

//Preparo para uso enconding CP1252
STATIC X3_nU		:= REPLICATE(CHAR(128),15)				//X3_USADO - Nao usado - Nao obrigatorio - Nao Browse
STATIC X3_nU_R		:= REPLICATE(CHAR(128),2)				//X3_RESERV -Nao usado - Nao obrigatorio - Nao Browse
STATIC X3_iUOB		:= REPLICATE(CHAR(128),14)+ CHAR(176)	//X3_USADO - campo parte indice -Usado - Obrigatorio - Browse
STATIC X3_iUOB_R	:= CHAR(131)+ CHAR(128)					//X3_RESERV -campo parte indice -Usado - Obrigatorio - Browse
STATIC X3_UOB		:= REPLICATE(CHAR(128),14)+ CHAR(160)	//X3_USADO
STATIC X3_UOB_R		:= CHAR(251) + CHAR(128)				//X3_RESERV-Usado - Obrigatorio     - Browse
STATIC X3_UnOnB_R	:= CHAR(254) + CHAR(192) 				//X3_RESERV-Usado - Nao Obrigatorio - Nao Browse
STATIC X3_UnOB_R	:= CHAR(198) + CHAR(128) 				//X3_RESERV-Usado - Nao Obrigatorio - Browse


//"Atualizacao Dicionarios de Dados"
If ( cAtu == "01" )
	aAdd(aSX3Cpos,{"SQM","06","QM_DCURSO"	  ,"C"   ,20    ,0    ,"Descr. Curso"        ,"Descr. Curso"	        ,"Course Des."        ,"Descricao do Curso"	            ,"Descripcion del Curso"	              ,"Course Description"	           ,"@!"	  , ""                   ,"?€??€?€€€€€€€€€",'IF(Inclui,"",FDESC("SQT",SQM->QM_CURSO,"QT_DESCRIC"))'      , "", 1    ,"?€"     ,""    ,""       ,""      ,"N"     ,"A"      ,"R"      ,""      ,""       ,""    ,""       ,""       ,""       ,"QM_CURSOWHEN()"    ,""      ,""     ,""      ,"S"  ,"",""})

//"Atualiza??o do campo QG_NATURAL"
ElseIf ( cAtu == "02" )
	aAdd(aSX3Cpos,{"SQG","28","QG_NATURAL"	  ,"C"   ,5     ,0    ,"Naturalidade"        ,"Naturalidad"	            ,"Origin"             ,"Naturalidade"	                ,"Naturalidad"	                          ,"Origin"	                       ,"@!"	  ,"If(M->QG_NATURAL='EX' ,.T.,ExistCpo('SX5','12'+M->QG_NATURAL))","?€??€?€€€?€€€€€",""                                                           ,"12", 1    ,"¨C€"     ,""    ,""       ,""      ,"N"     ,""       ,""       ,""      ,""       ,""    ,""       ,""       ,""       ,"" ,""      ,""     ,""      ,"S"  ,"","" })	

//"Ajuste do tamanho do campo QG_CIC para 13 posi??es e do Valid"
ElseIf ( cAtu == "03" )
//                 "ARQ","ORD","CAMPO"  ,"TIPO" ,"TAM","DEC","TITULO"  ,"TITSPA"  ,"TITENG"  ,"DESCRIC"            	 ,"DESCSPA"               ,"DESCENG"       ,"PICTURE" ,"VALID"                                                     ,"USADO"		      ,"RELACAO"	,"F3" ,"NIVEL" ,"RESERV" ,"CHECK" ,"TRIGGER"  ,"PROPRI" ,"BROWSE"  ,"VISUAL"  ,"CONTEXT"  ,"OBRIGAT" ,"VLDUSER" ,"CBOX" ,"CBOXSPA" ,"CBOXENG"  ,"PICTVAR" ,"WHEN" ,"INIBRW" ,"GRPSXG" ,"FOLDER" ,"PYME"  ,"CONDSQL" ,"CHKSQL"}
	aAdd(aSX3Cpos,{"SQG","16","QG_CIC"	,"C"    ,13   ,0    ,"RFC" 	   ,"RFC." 	  ,"RFC"	 ,"RFC do Contribuinte"	 ,"RFC del Contribuyente" ,"Taxpayer RFC"  ,"@!"      ,'If(Empty(M->QG_CIC),.T.,ChkCPF(M->QG_CIC)) .AND. FHIST()'  ,"?€?€€€€€€€€€€€€"  ,""        	,""   , 1      ,"?A"     ,""      ,""         ,""       ,"N"       ,""        ,""         ,""        ,""        ,""     ,""        ,""         ,""        ,""     ,""       ,""       ,""       ,"S"     ,""        ,""})

ElseIf ( cAtu == "04" )
	CMPUpdField("SX3" ,2, "QG_ESTADO", "X3_TAMANHO" ,5) //Alteracao do tamanho de 2 para 5 

//"Atualizacoes na tabela SQG - Curriculo"
ElseIf ( cAtu == "05" )
//           	    "ARQ", "ORD", "CAMPO",		"TIPO",	"TAM",	"DEC",	"TITULO",	 "TITSPA",		"TITENG",		"DESCRIC",				"DESCSPA",					"DESCENG",			"PICTURE",	"VALID",													"USADO",			"RELACAO",	"F3",	"NIVEL",	"RESERV",	"CHECK",	"TRIGGER",	"PROPRI",	"BROWSE",	"VISUAL",	"CONTEXT",	"OBRIGAT",	"VLDUSER",	"CBOX",	"CBOXSPA",	"CBOXENG",	"PICTVAR",	"WHEN",	"INIBRW",	"GRPSXG",	"FOLDER",	"PYME",	"CONDSQL",	"CHKSQL"}
	aAdd(aSX3Cpos,{"SQG", "63",	  "QG_PRINOME",	"C",	35,		0,		"Prim.Nome", "Prim.Nombre",	"1st. Name",	"Primeiro Nome",		"Primer Nombre",			"First Name",		"@!",		"fNomeRFC()",	               								"€€€€€€€€€€€€€€?",	"",			"",		1,			"?A",		"",			"",			"",			"N",		"",			"",			"",			"",			"",			"",		"",			"",			"",			"",		"",			"",			"S",		"",			"" })
	aAdd(aSX3Cpos,{"SQG", "64",	  "QG_SECNOME",	"C",	35,		0,		"Seg.Nome",	 "Seg.Nombre",	"Mid. Name",	"Segundo Nome",			"Segundo Nombre",			"Middle Name",		"@!",		"fNomeRFC()",	               								"€€€€€€€€€€€€€€?",	"",			"",		1,			"?A",		"",			"",			"",			"N",		"",			"",			"",			"",			"",			"",		"",			"",			"",			"",		"",			"",			"S",		"",			"" })
	aAdd(aSX3Cpos,{"SQG", "65",	  "QG_PRISOBR",	"C",	35,		0,		"SobreNo1",	 "1o Apellido",	"1st Surname",	"Primeiro Sobrenome",	"Primer Apellido",			"First surname",	"@!",		"fNomeRFC()",	               								"€€€€€€€€€€€€€€?",	"",			"",		1,			"?A",		"",			"",			"",			"N",		"",			"",			"",			"",			"",			"",		"",			"",			"",			"",		"",			"",			"S",		"",			"" })
	aAdd(aSX3Cpos,{"SQG", "66",	  "QG_SECSOBR",	"C",	35,		0,		"SobreNo2",	 "2o Apellido",	"2nd Surname",	"Segundo SobreNome",	"Segundo Apellido",			"Second Surname",	"@!",		"fNomeRFC()",	               								"€€€€€€€€€€€€€€?",	"",			"",		1,			"?A",		"",			"",			"",			"N",		"",			"",			"",			"",			"",			"",		"",			"",			"",			"",		"",			"",			"S",		"",			"" })

	aHelpP:= {	"Informe o Primeiro Nome do candidato."		}
	aHelpE:= {	"Informe el Primero Nombre del candidato."	}
	aHelpI:= {	"Enter the candidate's First Name."			}
	PutSX1Help("P"+"QG_PRINOME",aHelpP,aHelpI,aHelpE)
	                                                          
	aHelpP:= {	"Informe o Segundo Nome do candidato."		}
	aHelpE:= {	"Informe el Segundo Nombre del candidato."	}
	aHelpI:= {	"Enter the candidate's second name."		}
	PutSX1Help("P"+"QG_SECNOME",aHelpP,aHelpI,aHelpE)
	
	aHelpP:= {	"Informe o Primeiro Sobrenome do candidato" }
	aHelpE:= {	"Informe el Prim. Sobrenome del candidato." }
	aHelpI:= {	"Enter the candidate's First Surname."      }
	PutSX1Help("P"+"QG_PRISOBR",aHelpP,aHelpI,aHelpE)
	
	aHelpP:= {	"Informe o Segundo Sobrenome do candidato." }
	aHelpE:= {	"Informe el Seg. Sobrenome del candidato."	}
	aHelpI:= {	"Enter the candidate's second Surname."		}
	PutSX1Help("P"+"QG_SECSOBR",aHelpP,aHelpI,aHelpE)
//"Gera??o das tabelas RS0 e RS1 para configura??o de campos do Portal"	
ElseIf ( cAtu == "06" ) 
	
	//aSX2Cpos		 CHAVE	,PATH		,ARQUIVO			,NOME								,NOMESPA							,NOMEENG			                ,ROTINA	,MODO	    ,DELET	,TTS	,UNICO					    		,PYME	    ,MODOUN	   ,MODOEMP			,SYSOBJ,USROBJ,X2_POSLGT
	aAdd(aSX2Cpos,	{"RS0"	,""	       ,"RS0"+cEmpAnt+"0"	,"Rotinas do Portal"	   			,"Rutinas del Portal"				,"Rotinas do Portal"				,""		,"C"	    ,0		,""		,"RS0_FILIAL+RS0_TABELA"   			,"S"	    ,"C"	   ,"C"				,"RSPA220"})
	aAdd(aSX2Cpos,	{"RS1"	,""	       ,"RS1"+cEmpAnt+"0"	,"Configura??o dos Campos" 			,"Configuracion de los campos"		,"Configura??o dos Campos"			,""		,"C"	    ,0		,""		,"RS1_FILIAL+RS1_TABELA+RS1_CAMPO"	,"S"	    ,"C"	   ,"C"				,"RSPA220"})

	//              "ARQ", "ORD",	"CAMPO",		"TP",	"TAM",			"Dec",	"TITULO",	  		"TITSPA",    		"TITENG",     		"DESCRIC",             		"DESCSPA",           		"DESCENG"         ,		"PIC"  ,	"VALID" ,  					"USADO",	"RELACAO"   "F3",	NL,		RESERV   ,	CHK ,	TRG,	PRP ,	BRW,	VISL ,	CTXT ,	OBR,	VUSER,	CBOX,			"CBOXSPA",		CBOXENG ,		PC,			WHEN,		IBW,	SXG,	Fd,		PYME   ,"CONDSQL"   ,"CHKSQL"}
	aAdd(aSX3Cpos,{"RS0",  "01",	"RS0_FILIAL",	"C" ,	FWSIZEFILIAL(),	0,		"Filial"     	,	"Sucursal",    		"Branch",     		"Filial",                  	"Sucursal",                	"Branch",              	"",        	"",        					X3_nU,		"",         "XM0" ,	1   ,	X3_nU_R   ,	""  ,	"" ,	"S"  ,	""  ,	"V"  ,	"R"   ,	"S" ,	""   ,	"",				"",				"",				"",			"",			"",		"033",	"",		"S",	"",      	"",        	"N",       	"N",        	"N",       	"" 		} )
	aAdd(aSX3Cpos,{"RS0",  "02",	"RS0_TABELA",	"C" ,             	3,	0, 		"Pref.Tabela", 		"Pref. Tabla",    	"Table Pref.",  	"Prefixo da Tabela",       	"Prefijo de la tabla",      "Table Prefix",    		"@!",    	"",    	 					X3_UOB,    	"",         "",   	1,    	X3_UOB_R,   "",    	"",     "S",    "S",    "V",   	"R",   	"",	  	"",     "",  			"",    			"",  			"",      	"",   		"",     "",    	"1",    "S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
	aAdd(aSX3Cpos,{"RS0",  "03",	"RS0_TITULO",	"C" ,            	20,	0, 		"Tit.Tabela",  		"Tit. Tabla",    	"Table Ttle",  		"T¨ªtulo da Tabela",        	"Titulo de la tabla",       "Table Title",  		"@!",    	"",    	   					X3_UOB,    	"",         "",   	1,    	X3_UOB_R,   "",    	"",     "S",    "S",    "V",   	"R",   	"",	  	"",     "",  			"",   			"",  	   		"",      	"",   		"",     "",    	"1",    "S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
	aAdd(aSX3Cpos,{"RS0",  "04",	"RS0_ROTINA",	"C" ,            	50,	0, 		"Rotina", 	   		"Rutina",    	    "Routine",       	"Rotina no Portal",        	"Rutina en el portal",      "Routine in Portal",  	"@!",    	"",    	   					X3_UOB,    	"",         "",   	1,    	X3_UOB_R,   "",    	"",     "S",    "S",    "V",   	"R",   	"",	  	"",     "",  			"",    			"",    	   		"",      	"",   		"",     "",    	"1",    "S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
		
	aAdd(aSX3Cpos,{"RS1",  "01",	"RS1_FILIAL",	"C" ,	FWSIZEFILIAL(),	0,		"Filial",			"Sucursal",			"Branch",			"Filial",                  	"Sucursal",                	"Branch",               "",         "",                         X3_nU,		"",         "XM0",	1,		X3_nU_R,	"",		"",		"S",	"",		"V",	"R",	"S",	"",   	"",         	"",             "",         	"",			"",			"",		"033",	"",		"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
	aAdd(aSX3Cpos,{"RS1",  "02",	"RS1_TABELA",	"C" ,             	3,	0, 		"Pref.Tabela", 		"Pref. Tabla",    	"Table Pref.",  	"Prefixo da Tabela",     	"Prefijo de la tabla",      "Table Prefix",    		"@!",    	"",    						X3_UOB,    	"",         "",   	1,    	X3_UOB_R,   "",  	"",     "S",    "S",    "V",   	"R",    "",	  	"",     "",    			"",   			"",        		"",      	"",   		"",     "",    	"1",    "S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
	aAdd(aSX3Cpos,{"RS1",  "03",	"RS1_CAMPO",	"C" ,            	20,	0, 		"Campo", 			"Campo",       		"Field",   			"Campo",       				"Campo",       				"Field",  				"@!",    	"",    	   					X3_UOB,    	"",         "",   	1,    	X3_UOB_R,   "",  	"",     "S",    "S",    "V",   	"R",    "",	  	"",     "",  			"",   			"",    	   		"",      	"",   		"",     "",    	"1",    "S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
	aAdd(aSX3Cpos,{"RS1",  "04",	"RS1_TITULO",	"C" ,            	50,	0, 		"T¨ªtulo", 			"Titulo",      		"Title",  			"T¨ªtulo do campo",       	"Titulo del campo",       	"Field Title",  		"@!",    	"",    						X3_UOB,    	"",         "",   	1,    	X3_UOB_R,   "",  	"",     "S",    "S",    "V",   	"R",    "",	  	"",     "",  			"",    			"",    	   		"",      	"",   		"",     "",    	"1",    "S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
	aAdd(aSX3Cpos,{"RS1",  "05",	"RS1_OBRIGA",	"C" ,          	  	 1,	0, 		"Obrigat.", 		"Obligat.",    		"Mand.",  			"Obrigat¨®rio no portal",    "Obligatorio en el portal", "Mandatory in Portal",	"@!",    	"PERTENCE('SN')",    		X3_UOB,    	"N",        "",   	1,    	X3_UOB_R,   "",  	"",     "S",    "S",    "A",   	"R",    "",	  	"",     "S=Sim;N=N?o",  "S=Si;N=No",	"S=Yes;N=No",   "",      	"",   		"",     "",    	"1",    "S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
	aAdd(aSX3Cpos,{"RS1",  "06",	"RS1_VISUAL",	"C" ,           	 1,	0, 		"Visual", 			"Visual",      		"Visual",  			"Visual no portal",       	"Visual en el portal",      "Visual in Portal",  	"@!",    	"PERTENCE('SN')",    		X3_UOB,    	"S",        "",   	1,    	X3_UOB_R,   "",  	"",     "S",    "S",    "A",   	"R",    "",	  	"",     "S=Sim;N=N?o",  "S=Si;N=No",	"S=Yes;N=No",   "",      	"",   		"",     "",    	"1",    "S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
	aAdd(aSX3Cpos,{"RS1",  "07",	"RS1_CHAVE",	"C" ,            	 1,	0, 		"Chave",   			"Clave",       		"Key",  			"Chave no sistema",       	"Clave en el sistema",      "Key in system",  		"@!",    	"PERTENCE('SN')",    		X3_UOB,    	"N",        "",   	1,    	X3_UOB_R,   "",  	"",     "S",    "S",    "V",   	"R",    "",	  	"",     "S=Sim;N=N?o",  "S=Si;N=No",	"S=Yes;N=No",   "",      	"",   		"",     "",    	"1",    "S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )

    aAdd(aSiXCpos,{"RS0",	"1",	"RS0_FILIAL+RS0_TABELA",			"Filial+Tabela",		"Sucursal+Tabla",		"Branch+Table",	   		"S",	"",		"",		"S"})
	aAdd(aSiXCpos,{"RS1",	"1",	"RS1_FILIAL+RS1_TABELA+RS1_CAMPO",	"Filial+Tabela+Campo",	"Sucursal+Tabla+Campo",	"Branch+Table+Field",	"S",	"",		"",		"S"})
	    
	aAdd(aSX3Cpos,{"SQG",  "69",	"QG_QTDEFIL",	"N" ,            	 2,	0, 		"Qtd Filhos",		"Ctd. Hijos",      "Qty. Child.",  		"Quantidade de Filhos",     "Cantidade de hijos",     	"Quantity of Children", "99",    	"",    						X3_UOB,    	"",        "",   	1,    	X3_UnOB_R,  "",  	"",     "S",    "S",    "A",   	"R",    "",	  	"",     "",  		"",   			"",   		"",      	"",   		"",     "",    	"1",    "S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
   			   //1.......10........20........30........40
   	aHelpP:= {	"Informe a filial do sistema.            "}
	aHelpE:= {	"Informe la sucursal del sistema.        "}
	aHelpI:= {	"Enter system branch."	}
	PutSX1Help("P"+"RS0_FILIAL",aHelpP,aHelpI,aHelpE) 
	
			  //1.......10........20........30........40
   	aHelpP:= {	"Informe o c¨®digo da tabela o mesmo     ",;
   				"que no SX2.                            "}
	aHelpE:= {	"Informe el codigo de la tabla, el      ",;
   				"mismo del SX2.                         "}
	aHelpI:= {	"Enter the table code, the same as it   ",;
   				"is in SX2. "	}
	PutSX1Help("P"+"RS0_TABELA",aHelpP,aHelpI,aHelpE)
	
			  //1.......10........20........30........40
   	aHelpP:= {	"Informe o t¨ªtulo da tabela o mesmo     ",;
   				"que no SX2.                            "}
	aHelpE:= {	"Informe el titulo de la tabla, el      ",;
   				"mismo del SX2.                         "}
	aHelpI:= {	"Enter table title, the same as it is   ",;
   				"in SX2."	}
	PutSX1Help("P"+"RS0_TITULO",aHelpP,aHelpI,aHelpE)
	
			  //1.......10........20........30........40
   	aHelpP:= {	"Informe a rotina a que pertence esta   ",;
   				"tabela.                                "}
	aHelpE:= {	"Informe la rutina a que pertenece esta ",;
   				"tabla.                                 "}
	aHelpI:= {	"Enter routine belonging to this table. "}
	PutSX1Help("P"+"RS0_ROTINA",aHelpP,aHelpI,aHelpE)
	
			   //1.......10........20........30........40
   	aHelpP:= {	"Informe a filial do sistema             "}
	aHelpE:= {	"Informe la sucursal del sistema.        "}
	aHelpI:= {	"Enter system branch.                    "}
	PutSX1Help("P"+"RS1_FILIAL",aHelpP,aHelpI,aHelpE)
	
			   //1.......10........20........30........40
   	aHelpP:= {	"Informe o nome da tabela a que esse     ",;
   				"campo perten?a.                         "}
	aHelpE:= {	"Informe el nombre de la tabla a que     ",;
   				"pertenece ese campo.                    "}
	aHelpI:= {	"Enter table name to which this field    ",;
   				"belongs.                                "}
	PutSX1Help("P"+"RS1_TABELA",aHelpP,aHelpI,aHelpE)
	
			   //1.......10........20........30........40
   	aHelpP:= {	"Informe o nome do campo o mesmo que     ",;
   				"consta no SX3.                          "}
	aHelpE:= {	"Informe el nombre del campo, el mismo   ",;
   				"que consta en el SX3.                   "}
	aHelpI:= {	"Enter field name, the same as it is in  ",;
   				"SX3                                     "}
	PutSX1Help("P"+"RS1_CAMPO",aHelpP,aHelpI,aHelpE)
	
			   //1.......10........20........30........40
   	aHelpP:= {	"Informe o t¨ªtulo do campo o mesmo que   ",;
   				"¨¦ apresentado no Portal.                "}
	aHelpE:= {	"Informe el titulo del campo, el mismo   ",;
   				"que se muestra en el Portal.            "}
	aHelpI:= {	"Enter field title, the same as it is in ",;
   				"the Portal.                             "}
	PutSX1Help("P"+"RS1_TITULO",aHelpP,aHelpI,aHelpE)
	
			   //1.......10........20........30........40
   	aHelpP:= {	"Selecionando S (Sim) este campo estar¨¢  ",;
   				"vis¨ªvel no Portal, selecionando N (N?o) ",;
   				"este campos n?o est¨¢ vis¨ªvel.           "}
	aHelpE:= {	"Al seleccionar S (Si), este campo estara",;
   				"visible en el Portal; al seleccionar    ",;
   				"N (No), este campo no estara visible.   "}
	aHelpI:= {	"Upon selecting S (Yes), this field is   ",;
   				"displayed in the Portal, selecting      ",;
   				"N (No), these fields are not displayed. "}
	PutSX1Help("P"+"RS1_OBRIGA",aHelpP,aHelpI,aHelpE)
	
			   //1.......10........20........30........40
   	aHelpP:= {	"Selecionando S (Sim) este campo estar¨¢  ",;
   				"vis¨ªvel no Portal, selecionando N (N?o) ",;
   				"este campo n?o estar¨¢ vis¨ªvel.          "}
	aHelpE:= {	"Al seleccionar S (Si), este campo estara",;
   				"visible en el Portal; al seleccionar    ",;
   				"N (No), este campo no estara visible.   "}
	aHelpI:= {	"Upon selecting S (Yes), this field is   ",;
   				"displayed in the Portal, selecting      ",;
   				"N (No), these fields are not displayed. "}
	PutSX1Help("P"+"RS1_VISUAL",aHelpP,aHelpI,aHelpE)
	
			   //1.......10........20........30........40
   	aHelpP:= {	"Informe S (Sim) se este campo for       ",;
   				"chave, ¨ªndice ou obrigat¨®rio no SX3.    ",;
   				"Marcando como Sim este campo nunca      ",;
   				"poder¨¢ ser removido ou n?o ser          ",;
   				"informado no Portal.                    "}
	aHelpE:= {	"Informe S (Si) si este campo es clave,  ",;
   				"indice o obligatorio en el SX3. Al      ",;
   				"marcar como Si, nunca se podra remover  ",;
   				"este campo o no lo informarlo en el     ",;
   				"Portal.                               	 "}
	aHelpI:= {	"Enter S (Yes) if this field is key,     ",;
   				"index or mandatory in SX3, selecting    ",;
   				"Yes, you cannot delete or enter this    ",;
   				"field in the Portal.                    "}
	PutSX1Help("P"+"RS1_CHAVE",aHelpP,aHelpI,aHelpE)
	
			   //1.......10........20........30........40
   	aHelpP:= {	"Informe a quantidade de filhos que o    ",;
   				"candidato possua.                       "}
	aHelpE:= {	"Informe la cantidad de hijos que el     ",;
   				"candidato tiene.                        "}
	aHelpI:= {	"Enter the number of children the        ",;
   				"candidate has.                          "}
	PutSX1Help("P"+"QG_QTDEFIL",aHelpP,aHelpI,aHelpE)
	
	
	
        	//     "X6_FIL",		"X6_VAR",		"TP",	"X6_DESCRIC",                            				"X6_DSCSPA",                          					"X6_DSCENG",                 								"X6_DESC1",                              				"X6_DSCSPA1",                          					"X6_DSCENG1",                             				"X6_DESC2",												"X6_DSCSPA2",											"X6_DSCENG2",											"CONTD",																								"CONTSPA",																							"CONTENG",																							"PROPRI",	"X6_PYME"}
	Aadd(aSX6Cpos,{xFilial("SX6"),	"MV_EXTPER",	"C",	"Inserir as extens?es de arquivos permitidas que   ",	"Insertar las extensiones de archivos permitidas ",		"Add allowed file extensions that are attached to ",		"podem ser anexadas ao cadastro do candidato.     ",	"que se pueden adjuntar al archivo del candidato.    ",	"candidate register.                              ",	"Arquivos execut¨¢veis exemplo .exe nao ¨¦ permitido.",	"Archivos ejecutables, ejemplo .exe, no se permiten.",	"Executable files, example, .exe. are not allowed.",	'".png", ".gif", ".jpg", ".jpeg", ".odt", ".doc", ".docx", ".ods", ".xls", ".xlsx", ".pdf"',			'".png", ".gif", ".jpg", ".jpeg", ".odt", ".doc", ".docx", ".ods", ".xls", ".xlsx", ".pdf"',		'".png", ".gif", ".jpg", ".jpeg", ".odt", ".doc", ".docx", ".ods", ".xls", ".xlsx", ".pdf"',		"S",		"S"      })

//"Atualizacoes na tabela SQG - Curr¨ªculo (novo campo Tipo de Curr¨ªculo)"
ElseIf ( cAtu == "07" ) 
	//              "ARQ", "ORD",	"CAMPO",		"TP",	"TAM",			"Dec",	"TITULO",	  		"TITSPA",    		"TITENG",     		"DESCRIC",             		"DESCSPA",           		"DESCENG"         ,		"PIC"  ,	"VALID" ,  					"USADO",	"RELACAO"   "F3",	NL,		RESERV   ,	CHK ,	TRG,	PRP ,	BRW,	VISL ,	CTXT ,	OBR,	VUSER,	CBOX,												"CBOXSPA",													CBOXENG ,												PC,			WHEN,		IBW,	SXG,	Fd,		PYME   ,"CONDSQL"   ,"CHKSQL"}
	aAdd(aSX3Cpos,{"SQG",  "70",	"QG_TPCURRI",	"C" ,            	 1,	0, 		"Tp Curriculo",	"TpCurriculum",   "Resume Tp",  	"Tipo de Curriculo",     	"Tipo de Curriculum",     	"Resume Type", 		"9",    	"Pertence('1234')",    		X3_UOB,    "",        "",  1,    	X3_UnOB_R,  "",  	"",     "S",  "N",   "A",   "R",   "",	  	"",    "1=Estagi¨¢rio;2=CLT;3=Concursado;4=PJ;",  		"1-Pasante;2-CLT;3-Concursado;4-PJ",   				"1-Trainee;2-Consolid of Labor Laws;3-Civil Servant;4-LE",   		"",      	"",   		"",     "",    	"1",    "S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
	CMPUpdField("SX3" ,2, "QG_QTDEFIL","X3_RELACAO","")
	
   			   //1.......10........20........30........40
   	aHelpP:= {	"Selecione o tipo de curr?-culo conforme  ",;
   				"as op?¡ì?¦Ìes abaixo:  ",;	
   				"1=Estagi??rio;  ",;
   				"2=CLT;  ",;
   				"3=Concursado;  ",;
   				"4=PJ              "}
	aHelpE:= {	"Seleccione el tipo de curriculum de  ",; 
   				"acuerdo con las opciones a continuacion:  ",;
   				"1=Pasante;  ",;
   				"2=CLT;  ",;
   				"3=Concursado;  ",;
   				"4=PJ         "}
	aHelpI:= {	"Select the curriculum type, according to ",;
   				"options below: ",;
   				"1=Trainee; ",;
   				"2=CLT; ",;
   				"3=Competitive recruitment; ",;
   				"4=Legal Entity   "}
	PutSX1Help("P"+"QG_TPCURRI",aHelpP,aHelpI,aHelpE) 
ElseIf ( cAtu == "08" ) 
	aAdd( aSX6Cpos, { xFilial( "SX6" ), "MV_RSPREP", "C", "Define se candidato pode ser admitido caso tenha s", "", "", "ido reprovado em alguma etapa do processo seletivo", "", "", "0=Nao admite;1=permite admissao                   ", "", "", "1", "1", "1", "S", "S" } )
ElseIf ( cAtu == "09" )
	//              "ARQ", "ORD",	"CAMPO",		"TP",	"TAM",			"Dec",	"TITULO",	  		"TITSPA",    		"TITENG",     		"DESCRIC",             		"DESCSPA",           		"DESCENG"         ,		"PIC"  ,	"VALID" ,  					"USADO",	"RELACAO"   "F3",	NL,		RESERV   ,	CHK ,	TRG,	PRP ,	BRW,	VISL ,	CTXT ,	OBR,	VUSER,	CBOX,												"CBOXSPA",													CBOXENG ,												PC,			WHEN,		IBW,	SXG,	Fd,		PYME   ,"CONDSQL"   ,"CHKSQL"}
	aAdd(aSX3Cpos,{"SQG",  "32",	"QG_CODFUN",	"C" ,      	 5,			0, 		"Cod. Cargo",	"Cod.Cargo",   "Position ",  	"Código do Cargo",     	"Codigo del Cargo",     	"Position Code", 						"99999",    	"",    					X3_UOB,    "",        "SQ3",  1,    	X3_UnOB_R,  "",  	"",     "S",  "N",   "A",   "R",   "",	  	"",    "",  		"",   				"",   		"",      	"",   		"",     "",    	"1",    "S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
	CMPUpdField("SX3" ,2, "QG_DESCFUN","X3_WHEN","Empty(M->QG_CODFUN)")
	
   			   //1.......10........20........30........40
   	aHelpP:= {	"Informe o código do cargo pretendido."}
	aHelpE:= {	"Ingrese el codigo del cargo deseado."}
	aHelpI:= {	"Enter de desired position."}
	PutSX1Help("P"+"QG_CODFUN",aHelpP,aHelpI,aHelpE) 	
	
ElseIf ( cAtu == "10" )
	//              "ARQ", "ORD",	"CAMPO",		"TP",	"TAM",			"Dec",	"TITULO",	  		"TITSPA",    		"TITENG",     		"DESCRIC",             		"DESCSPA",           		"DESCENG"         ,		"PIC"  ,	"VALID" ,  					"USADO",	"RELACAO"   "F3",	NL,		RESERV   ,	CHK ,	TRG,	PRP ,	BRW,	VISL ,	CTXT ,	OBR,	VUSER,	CBOX,"CBOXSPA",CBOXENG,PC,WHEN,	IBW,SXG,Fd,PYME,"CONDSQL","CHKSQL"}
	aAdd(aSX3Cpos,{"SQM",  "03",	"QM_ENTIDAD",	"C" ,     40,		0, 		   "Entidade",	   "Entidad",     "Entity",  	 "Nome da Entidade",     	"Nombre de la Entidad",     	    "Entity Name", 					"@!",    	"",    					X3_UOB,    "",        "",  1,    	X3_UnOB_R,  "",  	"",     "S",  "S",   "",       "",   "",	  	"",    "",  	 "",  	"",   		"", "", "","", "1",  "S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
	CMPUpdField("SX3" ,2, "QM_ENTIDAD", "X3_TAMANHO" ,40) //Alteracao do tamanho de 30 para 40 	
ElseIf ( cAtu == "11" )
//           	    "ARQ", "ORD", "CAMPO",		"TIPO",	"TAM",	"DEC",	"TITULO",	 "TITSPA",		"TITENG",		"DESCRIC",				"DESCSPA",					"DESCENG",			"PICTURE",	"VALID",													"USADO",			"RELACAO",	"F3",	"NIVEL",	"RESERV",	"CHECK",	"TRIGGER",	"PROPRI",	"BROWSE",	"VISUAL",	"CONTEXT",	"OBRIGAT",	"VLDUSER",	"CBOX",	"CBOXSPA",	"CBOXENG",	"PICTVAR",	"WHEN",	"INIBRW",	"GRPSXG",	"FOLDER",	"PYME",	"CONDSQL",	"CHKSQL"}
	//MEXICO
	aAdd(aSX3Cpos,{"SQG", "64",	  "QG_SECNOME",	"C",	35,		0,		"Seg.Nome",	 "Seg.Nombre",	"Mid. Name",	"Segundo Nome",			"Segundo Nombre",			"Middle Name",		"@!",		"fNomeRFC()",	               								X3_UOB,	"",			"",		1,			X3_UnOB_R,		"",			"",			"",			"N",		"",			"",			"",			"",			"",			"",		"",			"",			"",			"",		"",			"",			"S",		"",			"" })
	aAdd(aSX3Cpos,{"SQG", "66",	  "QG_SECSOBR",	"C",	35,		0,		"SobreNo2",	 "2o Apellido",	"2nd Surname",	"Segundo SobreNome",	"Segundo Apellido",			"Second Surname",	"@!",		"fNomeRFC()",	               								X3_UOB,	"",			"",		1,			X3_UnOB_R,		"",			"",			"",			"N",		"",			"",			"",			"",			"",			"",		"",			"",			"",			"",		"",			"",			"S",		"",			"" })

EndIf

Return (Nil)

/*/
¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À
¡À¡À¨²????????????????????????????????????????????????????????????????????????¡À¡À
¡À¡À3Fun?¡­o    3CMPSXFIELD3 Autor 3 Generico              3 Data 3  / /     3¡À¡À
¡À¡À??????????????????????¨¢???????¨¢???????????????????????¨¢??????¨¢??????????¡ä¡À¡À
¡À¡À3Descri??o 3 Atualiza um determinado campo de uma tabela                3¡À¡À
¡À¡À????????????????????????????????????????????????????????????????????????¡ä¡À¡À
¡À¡À3Parametros3 cAlias      - alias da tabela a ser atualizada             3¡À¡À
¡À¡À|          3 cIndexKey   - ¨ªndice de pesquisa utilizado                 3¡À¡À
¡À¡À|          3 cField      - campo a ser atualizado                       3¡À¡À
¡À¡À|          3 uNewValue   - novo valor a ser gravado                     3¡À¡À
¡À¡À|          3 uTestValue  - valor de teste                               3¡À¡À
¡À¡À????????????????????????????????????????????????????????????????????????¡ä¡À¡À
¡À¡À3Retorno   3 .T., se a grava??o foi bem sucedida                        3¡À¡À
¡À¡À3          3 .F., caso contr¨¢rio                                        3¡À¡À
¡À¡À¨¤??????????¨¢????????????????????????????????????????????????????????????¨´¡À¡À
¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À
?????????????????????????????????????????????????????????????????????????????
/*/
Static Function CMPSXField(cAlias, cIndexKey, cField, uNewValue, uTestValue)
Return CMPUpdField(cAlias, 1, cIndexKey, cField, uNewValue, uTestValue)

/*/
¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À
¡À¡À¨²?????????????????????????????????????????????????????????????????????????¡À¡À
¡À¡À3Fun?¡­o    3CMPUpdFIELD3 Autor 3 Generico              3 Data 3  / /     3¡À¡À
¡À¡À???????????????????????¨¢???????¨¢???????????????????????¨¢??????¨¢??????????¡ä¡À¡À
¡À¡À3Descri??o 3 Atualiza um determinado campo de uma tabela                 3¡À¡À
¡À¡À?????????????????????????????????????????????????????????????????????????¡ä¡À¡À
¡À¡À3Parametros3 cAlias      - alias da tabela a ser atualizada              3¡À¡À
¡À¡À|          3 cIndexKey   - ¨ªndice de pesquisa utilizado                  3¡À¡À
¡À¡À|          3 cField      - campo a ser atualizado                        3¡À¡À
¡À¡À|          3 uNewValue   - novo valor a ser gravado                      3¡À¡À
¡À¡À|          3 uTestValue  - valor de teste                                3¡À¡À
¡À¡À?????????????????????????????????????????????????????????????????????????¡ä¡À¡À
¡À¡À3Retorno   3 .T., se a grava??o foi bem sucedida                         3¡À¡À
¡À¡À3          3 .F., caso contr¨¢rio                                         3¡À¡À
¡À¡À¨¤??????????¨¢?????????????????????????????????????????????????????????????¨´¡À¡À
¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À¡À
??????????????????????????????????????????????????????????????????????????????
/*/
Static Function CMPUpdField(cAlias, nOrder, cIndexKey, cField, uNewValue, uTestValue)
Local aArea       := (cAlias)->(GetArea())
Local lRet        := .F.
Local nFieldPos   := 0
Local aStruct     := {}
Local nPosField   := 0
Local uValueField := 0

	dbSelectArea(cAlias)
	(cAlias)->(dbSetOrder(nOrder))

	// verifica se o registro existe no alias
	If !(cAlias)->(dbSeek(cIndexKey))
		RestArea(aArea)
		Return lRet	
	EndIf
	
	// verificar se o campo existe no alias
	nFieldPos := (cAlias)->(FieldPos(cField))
	
	If nFieldPos == 0
		RestArea(aArea)
		Return lRet
	EndIf

	// teste por valor
	If uTestValue == Nil
	
		// se o teste nao existe altera o valor
		RecLock(cAlias, .F.)
		(cAlias)->(FieldPut(nFieldPos, uNewValue))
		MsUnlock()
		RestArea(aArea)							
		lRet := .T.
	Else
 
		uValueField := (cAlias)->(FieldGet(nFieldPos))
			
		aStruct := (cAlias)->(dbStruct())
		nPosFIELD := aScan( aStruct ,{|aField|Alltrim(Upper(aField[1])) == Alltrim(Upper(cField)) } )
		If nPosFIELD >0 
			
			// se for caracter deve retirar os brancos e maiusculas antes de comparar.
			If aStruct[nPosFIELD][2] == "C"
				uValueField := AllTrim(Upper(uValueField))
				uTestValue  := AllTrim(Upper(uTestValue))
			EndIf
		EndIf
			
		// se o teste existe, testa e altera o valor  		
		If uTestValue == uValueField
			RecLock(cAlias, .F.)
			(cAlias)->(FieldPut(nFieldPos, uNewValue))
			MsUnlock()

			RestArea(aArea)							
			lRet := .T.
		EndIf
	EndIf
	RestArea(aArea)
Return lRet
