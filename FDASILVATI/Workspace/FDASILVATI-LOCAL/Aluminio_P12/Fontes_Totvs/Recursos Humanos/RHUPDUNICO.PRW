#INCLUDE "PROTHEUS.CH"
#INCLUDE "RHUPDUNICO.CH"
  
Static aEfd := If( cPaisLoc == 'BRA', If(Findfunction("fEFDSocial"), fEFDSocial(), {.F.,.F.,.F.,.F.}), {.F.,.F.,.F.,.F.} )	//Statics com carga devido ao acesso via outros modulos destas variaveis
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao        ³RhUpdESocUni³ Autor ³ Marcia Moura                             ³ Data ³ 20/10/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao   ³ Rotina unificada de compatibilizadores eSocial                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe     ³ RhUpdESocial()                                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                  ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista      ³ Data     ³ FNC/Requisito  ³ Chamado ³  Motivo da Alteracao                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marcia Moura  |26/05/2015³                ³   TRVNM7³Compatibilizado unico - esocial  2.0         ³±±
±±³Marcia Moura  |21/07/2015³                ³   TSVXUV³Correcao para apresentar a pergunta -> pastas³±±
±±³Christiane V. |24/08/2015³                ³   TSV574³Adaptações para versão 2.1 eSocial           ³±±
±±³Gabriel A.    |04/02/2016³                ³   TUDZEV³Alteração do tamanho do campo RA_TPREINT     ³±± 
±±³Marcia Moura  |30/03/2016³                ³   TUNGSZ³Correcao no campo RA_CLASEST  e data efetiva ³±±  
±±³Marcia Moura  |11/05/2016³                ³   TUYNYQ³Adaptacoes´para carga inicial - 1005 a 1080  ³±±  
±±³Marcia Moura  ³12/09/2016³                ³   TVXAE2³Inclusao tratamento para a Lei de Anistia    ³±±
±±³              ³          ³                ³         ³ anteriormente o campo era um combo e na     ³±±
±±³              ³          ³                ³         ³ultima versao esocial (2.2) o campo passa a  ³±±
±±³              ³          ³                ³         ³ser um campo de 13 caracteres livre digitacao³±± 
±±³Eduardo Vicent.³03/04/2017³               ³ MRH-8170³ Saneamento eSocial para versao 2.2		     ³±±
±±³Claudinei S.  ³07/06/2017³ DRHESOCP-369   ³         ³ Ajustado o Valid do campo CTT_CNAE	         ³±±
±±³Claudinei S.  ³08/06/2017³ DRHESOCP-112   ³         ³ Incluído o Param. MV_EFDMSG na P11.	     ³±±
±±³Eduardo Vic 	 ³22/06/2017³                ³DRHESOCP-56³Inclusão de Funções para Envio de Evento   ³±±
±±               ³          ³                ³         ³ S-3000 e S-2230  do eSocial                 ³±±
±±³Marcia Moura  ³23/06/2017³ DRHESOCP-386   ³         ³Criacao do campo RAZ_CATEG para digitacao de ³±±
±±³              ³          ³                ³         ³multiplos vinculos                           ³±±
±±³Oswaldo L     ³04/07/2017³ DRHESOCP-551   ³         ³Remoção de tratativas de campos que passaram ³±±
±±³              ³          ³                ³         ³a estar como 'nao utilizados' no SX3         ³±±
±±³              ³          ³                ³         ³ajustar para utilizar X3_nU_R                ³±±
±±³Eduardo Vic 	³05/07/2017³                ³DRHESOCP-55³Inclusão de parâmetro novo para controle Sal.³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function RhUpdUnico()
Local aArea			:= GetArea()                            
Local i	:= 0
//Variaveis para tratamento agente estagio x empresa - "218"
Local cRFRMunRel	:= ''
Local cRFRCNPJv		:= ''
Local cRFRCMunv		:= ''
Local cPastaDoc		:="3"
Local cPastaRes		:="C"
Local cPastaEstr 	:="D"
Local cPastaFun		:="2"
Local cPastaBene	:="4"
Local cPastaPont    :="5"
Local cPastaOInf	:="6"
Local cPastaSoci	:="E"
Local cBoxRAW		:="1=Desc. empregador declarante;2=Outra emp/prop trab inf. lim. máx.;3=Sobre lim. máx. outra emp."
Local cBoxRBW		:= "1=Necessidade transitória de substituição de seu pessoal regular;2=Acréscimo extraordinário de serviços"
Local nOrdemSra		:= 0
Local nOrdemCTT		:= 0
Local nOrdemSR6     := 0
Local nSave			:= 0
Local cCadastro		:= "1"
Local cTomador		:= "2"
Local aRet			:= {.T.,9}
Local lTpCtaNew		:= .F.
Local lTpCtaOld		:= .F.
Local lResProp		:= .F.
Local lResFGTS		:= .F.
Local lAfstOBS		:= .F.
Local cDTEFRTN		:= ""
Local lPasta		:= .F.
Local lMVEFD		:= .F.

/****************
 ATENCAO
*****************
Antes de liberar a 2. fase ao mercado
REMOVER DO GPEA010 a funcoes fX7LOGR e  fX7LOGcond,
pois as mesmas foram substituidas por funcoes no GPEM017*/

STATIC lPeSocial
STATIC aeSocial

//Preparo para uso enconding CP1252
STATIC X3_nU		:= REPLICATE(CHAR(128),15)				//X3_USADO - Nao usado - Nao obrigatorio - Nao Browse
STATIC X3_nU_R		:= REPLICATE(CHAR(128),2)				//X3_RESERV -Nao usado - Nao obrigatorio - Nao Browse
STATIC X3_iUOB		:= REPLICATE(CHAR(128),14)+ CHAR(176)	//X3_USADO - campo parte indice -Usado - Obrigatorio - Browse
STATIC X3_iUOB_R	:= CHAR(131)+ CHAR(128)					//X3_RESERV -campo parte indice -Usado - Obrigatorio - Browse
STATIC X3_UOB		:= REPLICATE(CHAR(128),14)+ CHAR(160)	//X3_USADO
STATIC X3_UOB_R		:= CHAR(251) + CHAR(128)				//X3_RESERV-Usado - Obrigatorio     - Browse
STATIC X3_UnOnB_R	:= CHAR(254) + CHAR(192) 				//X3_RESERV-Usado - Nao Obrigatorio - Nao Browse
STATIC X3_UnOB_R	:= CHAR(198) + CHAR(128) 				//X3_RESERV-Usado - Nao Obrigatorio - Browse

//Uso Exclusivo eSocial:
//---Verifica a existencia de parametro de upadate para Equipe SQA
lMVEFD := SUPERGETMV("MV_EFD",.F.,.F.)

If VALTYPE(lPeSocial) == "U" 
	If !aEfd[1]  			//Nunca executou eSocial 
		aeSocial	:= 	fGPM17Opt()
		lPeSocial	:=	aeSocial[2]
	Else   
		aeSocial := {1,.T.}
						//Ja executou somente Fase 1 e liberado para 1.1
		lPeSocial := .F. // esta em diversas pastas
		dbSelectArea("SX3")                                           
		DbSetorder(2)
		If SX3->(dbSeek("RA_CATEFD")) 
		  	IF (SX3->X3_FOLDER == "E")
						lPeSocial := .T. // esta na pasta eSocial
						 ( lPasta := MsgYesNo(	OemToAnsi(	STR0001 + ;	//"O Sistema Agora Ira efetuar a Verificacao para ver se a bASE Selecionada para" 
									CRLF	+ ;	
									STR0002	+ ;	//"Exclus„o esta sendo utilizado. A verifica‡„o pode ser demorada !!"
									CRLF	+ ;
									CRLF	+ ;
									STR0003   ;	//"Confirma a exclus„o da Base Legal?"
			   				   ),;
  				 				 OemToAnsi( STR0004 ) ;	//"Aten‡„o"
    							);
							)

						If lPasta 
					        lPeSocial := .F. // Quer distribuir
			 			endif
			Endif
		Endif
	EndIF
EndIf

//Opcao Fechar
If aeSocial[1] == 9 
	aRet := {.F.,9}
Else
	dbSelectArea("SX3")
	DbSetorder(2)
	//Existe o campo para uso de conta bancaria 11.8
	If (SX3->(dbSeek("RA_TPCTSAL")).AND. X3USO(SX3->X3_USADO))
		lTpCtaNew:=.T.
	Endif

EndIf              

dbSelectArea("SX3")
DbSetorder(2)
//Existe o campo para uso de conta bancaria 11.8
If (SX3->(dbSeek("RA_TPCTSAL")).AND. X3USO(SX3->X3_USADO))
	lTpCtaNew:=.T.
Endif

aRet := {.T.,2}

//####################################################
// CONSULTA PADRAO EVENTOS DO ESOCIAL
//####################################################	


	//Consulta: "EVESOC" - Consulta padrão especifica "Eventos eSocial"
				 //XB_ALIAS	,	  XB_TIPO	, XB_SEQ	, XB_COLUNA			, XB_DESCRI			, XB_DESCSPA       	, XB_DESCENG, XB_CONTEM
	Aadd(aSXBCpos,{"EVESOC"	,"1", "01"		, "RE"   	, "Eventos eSocial"	, "Eventos eSocial" , "Eventos eSocial"	, "SRB"   		})
	Aadd(aSXBCpos,{"EVESOC"	,"2", "01"    	, "01"    	, ""             	, ""        		, ""             	, "fGp929Eve()"	})
	Aadd(aSXBCpos,{"EVESOC"	,"5", "01"    	, ""      	, ""              , ""         		, ""             	, "VAR_IXB"  	})


	IF lMVEFD	
				  //{"XB_ALIAS"	,XB_TIPO,XB_SEQ	,XB_COLUNA	,XB_DESCRI"				,"XB_DESCSPA",			"XB_DESCENG",			"XB_CONTEM"}
		aAdd( aSXBCpos, {"S119"		,"1"	,"01"	,"RE"		,"TAB DADOS ESOCIAL   "	,"TAB DADOS ESOCIAL   "	,"TAB DADOS ESOCIAL   "	,"RCC"} )
		aAdd( aSXBCpos, {"S119"		,"2"	,"01"	,"01"		,""						,""						,""						,"fTpIdPCD()"} )
		aAdd( aSXBCpos, {"S119"		,"5"	,"01"	,""			,""						,""						,""						,"VAR_IXB"} )

		aAdd( aSXBCpos, {"S1191"		,"1"	,"01"	,"RE"		,"Tipo Cont. Aprendiz    "	,"Tipo Cont. Aprendiz "	,"Tipo Cont. Aprendiz    "	,"RCC"} )
		aAdd( aSXBCpos, {"S1191"		,"2"	,"01"	,"01"		,""						,""						,""						,"fTpIdAPD()"} )
		aAdd( aSXBCpos, {"S1191"		,"5"	,"01"	,""			,""						,""						,""						,"VAR_IXB"} )


		aAdd( aSXBCpos, {"S1192"		,"1"	,"01"	,"RE"		,"Tp Enti.Educativa      "	,"Tp 9Enti.Educativa  "	,"Tp Enti.Educativa      "	,"RCC"} )
		aAdd( aSXBCpos, {"S1192"		,"2"	,"01"	,"01"		,""						,""						,""						,"fTpIdIE()"} )
		aAdd( aSXBCpos, {"S1192"		,"5"	,"01"	,""			,""						,""						,""						,"VAR_IXB"} )

	ENDIF

//####################################################
// PARAMETROS - SX6
//####################################################	

    //     			"X6_FIL"  		,"X6_VAR"  	,"TP" 	,"X6_DESCRIC"                            					,"X6_DSCSPA"                          					,"X6_DSCENG"                 						,"X6_DESC1"                              					,"X6_DSCSPA1"                          		,"X6_DSCENG1"                             		,"X6_DESC2"         		,"X6_DSCSPA2"      		,"X6_DSCENG2"             	,"CONTD"	,"CONTSPA"	,"CONTENG","PROPRI","X6_PYME"}
	Aadd(aSX6Cpos,{xFilial("SX6")	,"MV_EFDAVIS"	,"C" 	,"Na ocorrência de inconsistência na eSocial"  			,"Al ocurrir inconsistência en La eSocial" 			,"In case of mismatch in eSocial"					,"0-Emite aviso;  1-Avisa e impede processo;"  			,"0-Emite aviso; 1-Avisa e impede proceso;"	,"0-Generate warning; 1-Warn and stop process;"	,"2-Não emite aviso." 	,"2-No emite aviso."  	,"2-No warning generation."	,"0"    	,"0"     	,"0"      ,"S"      ,"S"      })
	Aadd(aSX6Cpos,{xFilial("SX6")	,"MV_EFDMSG"	,"L" 	,"Apresenta aviso informando que o evento foi enviad"	,"Presenta aviso informando que el evento se envió"	,"Display warning indicating the event was sent"	,"o com sucesso para o TAF. Válido apenas para event"	,"con éxito al TAF. Válido únicamente para"	,"to TAF with success. Valid only for" 			,"os não periódicos."	,"los no periódicos."	,"non-periodical events."	,".T." 	,".T."   	,".T."    ,"S"      ,"S"      })	
	Aadd(aSX6Cpos,{xFilial("SX6")	,"MV_DTCGINI"	,"D" 	,"Parametro eSocial que determina a data que a carga"	,"Parametro eSocial que determina la fecha que la carga"	,"ESocial parameter that determines the date the load"	,"inicial foi enviada para o governo e concluida."	,"Fue enviada al gobierno y concluida."	,"was sent to the government and concluded." 			,""	,""	,""	,"" 	,""   	,""    ,"S"      ,"S"      })
	//Quando o parâmetro MV_EFDAVIS foi criado sem descrição, atualizar a descrição
	fEncCMPUpdField("SX6",1,Space(FWGETTAMFILIAL)+"MV_EFDAVIS"   ,"X6_DESCRIC"  , 'Na ocorrência de inconsistencia na eSocial')
	fEncCMPUpdField("SX6",1,Space(FWGETTAMFILIAL)+"MV_EFDAVIS"   ,"X6_DESC1"    , '0-Emite aviso;  1-Avisa e impede processo;')
	fEncCMPUpdField("SX6",1,Space(FWGETTAMFILIAL)+"MV_EFDAVIS"   ,"X6_DESC2"	, '2-Não emite aviso.')
	fEncCMPUpdField("SX6",1,Space(FWGETTAMFILIAL)+"MV_EFDAVIS"   ,"X6_DSCSPA"   , 'Al ocurrir inconsistencia en La eSocial')
	fEncCMPUpdField("SX6",1,Space(FWGETTAMFILIAL)+"MV_EFDAVIS"   ,"X6_DSCSPA1"  , '0-Emite aviso; 1-Avisa e impede proceso;')
	fEncCMPUpdField("SX6",1,Space(FWGETTAMFILIAL)+"MV_EFDAVIS"   ,"X6_DSCSPA2"  , '2-No emite aviso.')
	fEncCMPUpdField("SX6",1,Space(FWGETTAMFILIAL)+"MV_EFDAVIS"   ,"X6_DSCENG"   , 'In case of mismatch in eSocial')
	fEncCMPUpdField("SX6",1,Space(FWGETTAMFILIAL)+"MV_EFDAVIS"   ,"X6_DSCENG1"  , '0-Generate warning; 1-Warn and stop process;')
	fEncCMPUpdField("SX6",1,Space(FWGETTAMFILIAL)+"MV_EFDAVIS"   ,"X6_DSCENG2"  , '2-No warning generation.')
		
	If lMVEFD // SOMENTE IRA CRIAR TABELA DE LOGS SE FOR DISAL
		Aadd(aSX6Cpos, {xFilial("SX6"),"MV_INTTAF","C" 	, "Integracao do SIGAGPE com o SIGATAF."	, "Integracion del SIGAGPE con el SIGATAF"	, "Integration of SIGAGPE with SIGATAF"	, "Informar S=Sim ou N=Nao"	, "Informar S=Si o N=No"	, "Enter S=Yes or N=No"	, "" 		, ""  		, ""  		, "N"  	, "N"   	, "N"   	, "S"  	, "S"})

		//	 aSiXCpos  IND 	, ORD, CHAVE          												, DESCRICAO     								, DESCSPA       								, DESCENG										, PROPRI, F3, NICKNAME, SHOWPESQ
		aAdd(aSiXCpos,{"RHM", "3", "RHM_FILIAL+RHM_MAT+RHM_CODIGO+RHM_PERFIM"				, "Filial + Matricula + Dependente+Periodo Final"				, "Filial + Matricula + Dependente+Periodo Final"				, "Filial + Matricula + Dependente+Periodo Final"				, ""	, "", "S"})
		aAdd(aSiXCpos,{"RHL", "2", "RHL_FILIAL+RHL_MAT+RHL_CODIGO+RHL_PERFIM"				, "Filial + Matricula + Dependente+Periodo Final"				, "Filial + Matricula + Dependente+Periodo Final"				, "Filial + Matricula + Dependente+Periodo Final"				, ""	, "", "S"})

	Endif


//###############################################
// BENEFICIARIOS - Tab SRQ -  FASE 1
//###############################################

	//aSiXCpos    IND  ,ORD,"CHAVE"                     , "DESCRICAO"  			,"DESCSPA"     		  	,"DESCENG" 		  		,"PROPRI","F3"		,"NICKNAME","SHOWPESQ
	aAdd(aSiXCpos,{"SRQ","2","RQ_FILIAL+RQ_MAT+RQ_CIC"	,"Filial + Matr. + CPF"	,"Filial + Matr. + CPF"	,"Filial + Matr. + CPF"	,"S"     ,"" 		,""     ,"N"})

	//              "ARQ","ORD","CAMPO" ,"TP","TAM","Dec","TITULO"  ,"TITSPA"    ,"TITENG"     ,"DESCRIC"             ,"DESCSPA"           ,"DESCENG"         ,"PIC"  ,"VALID" ,"USADO","RELACAO"      ,"F3",NL,RESERV   ,CHK ,TRG,PRP ,BRW,VISL ,CTXT ,OBR,VUSER,CBOX                                               ,"CBOXSPA"                                          ,CBOXENG                                          ,PC,WHEN,IBW,SXG,Fd,PYME   ,"CONDSQL"   ,"CHKSQL"}
	aAdd(aSX3Cpos,{"SRQ","05"  ,"RQ_NASC" ,"D" ,8    ,0    ,"Data Nasc.","Fecha Nacim."  ,"Dt. Birth"  ,"Data de Nascimento"    ,"Fecha de nacimiento"  ,"Date of birth"     ,""     ,""       ,X3_UOB  ,"CTOD('/ /')"    ,""  ,1 ,X3_UnOB_R ,""  ,"" ,"S"  ,"S" ,"A"  ,"R"   ,"N" ,""   ,""                                                ,""                                                  ,""                                                ,"" ,""  ,"" ,""  ,"","S"})


//###############################################
// FATOS RELEVANTES - FASE 1
//###############################################

	//	 aSiXCpos   IND , ORD ,"CHAVE"                                           ,"DESCRICAO"                    ,"DESCSPA"  							,"DESCENG"                          ,"PROPRI" ,"F3" ,NICKNAME ,SHOWPESQ
	aAdd(aSiXCpos,{"RAE", "1", "RAE_FILIAL+RAE_MAT+DTOS(RAE_DATA)+RAE_COD+RAE_SEQ", "Filial + Matricula + Seq + Data Fato + Cod.Fato Rel", "Matricula+Data Fato+Cod.Fato Rel"	,"Matricula+Data Fato+Cod.Fato Rel", "S"      ,""   ,""       ,"S"})

	//              {"X9_DOM"	,"X9_IDENT"	,"X9_CDOM"	,"X9_EXPDOM","X9_EXPCDOM"	,"X9_PROPRI","X9_LIGDOM","X9_LIGCDOM","X9_CONDSQL","X9_USEFIL","X9_ENABLE"	,"X9_VINFIL"	,"X9_CHVFOR"}
	aAdd( aSX9Cpos ,{"SRA"   	,"001"		,"RAE"		,"RA_MAT"	,"RAE_MAT"		,"S"		,"1"		,"N"		 ,""		  ,"S"		  ,"S"			,"1"    		,"1"})

	//   aSX2Cpos CHAVE   ,PATH	 	,ARQUIVO		  	,NOME				,NOMESPA		     ,NOMEENG			,ROTINA     ,MODO                   	,DELET 	,TTS   ,UNICO							        		,PYME  	,MODOUN	               		,MODOEMP
	aAdd(aSX2Cpos,{"RAE"  ,""      	,"RAE"+cEmpAnt+"0" 	,"Fatos Relevantes" ,"Hechos relevante"  ,"Relevant Fact"	,""      	,FwModeAccess("SRA",3)   	,0     	,""    ,"RAE_FILIAL+RAE_MAT+DTOS(RAE_DATA)+RAE_COD+RAE_SEQ" 	,"S"   	,FwModeAccess("SRA",2)	   	,FwModeAccess("SRA",1)		})

				  //{"X7_CAMPO" ,"SEQ","X7_REGRA"	 								,"X7_CDOMIN","TP","SK","ALIAS","ORD"	,"X7_CHAVE"	,"COND","PROP"}
	aAdd( aSX7cPos ,{"RAE_COD" ,"001", "fDescRCC('S051',M->RAE_COD,1,2,3,20)" 		,"RAE_CDESCR","P"	 ,""  ,""  ,0     	,'' 		,""    ,"S"})
	aAdd( aSX7cPos ,{"RAE_DATA","001", "fGP922PosL()" 								,"RAE_SEQ"	,"P"	 ,""  ,""  ,0     	,'' 		,""    ,"S"})
	aAdd( aSX7cPos ,{"RAE_COD" ,"002", "fGP922PosL()" 								,"RAE_SEQ"	,"P"	 ,""  ,""  ,0     	,'' 		,""    ,"S"})

	//				ARQUIVO|ORDEM  |CAMPO       	|TIPO   |TAMANHO    	|DEC  |TITULO        |TITSPA          |TITENG        |DESCRIC                     |DESCSPA                    |DESCENG                       |PICTURE   |VALID                                                    						|USADO     	|RELACAO  													|F3   	|NIVEL	|RESERV 		|CHECK |TRIGGER 	|PROPRI 	|BROWSE 	|VISUAL 	|CONTEXT	|OBRIGAT	|VLDUSER	|X3_CBOX 	|X3_CBOXSPA |X3_CBOXENG   	|PICTVAR    |WHEN          		|INIBRW |GRPSXG |FOLDER |PYME |CONDSQL |X3_CHKSQL |X3_IDXSRV |X3_ORTOGRA |X3_IDXFLD |X3_TELA
	//--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
	aAdd(aSX3Cpos,{"RAE",  "01",   "RAE_FILIAL",	"C",	 FWGETTAMFILIAL,	0,  "Filial      ","Sucursal    ","Branch      ",  "Filial                     ","                         ","Branch                   ",  "@!"		, "",	  																		X3_nU, 		"SRA->RA_FILIAL",       									"",   	1,    	X3_nU_R,	  	"",		"",       	"S",	  	"S",	  	"V",	  	"R",	  	"" ,	  	"",     	"",			"",			"",				"",			""   				,""     ,"033"  ,""    ,"S"  ,""      ,""        ,"N"       ,"N"        ,"N"       ,"" } )
    aAdd(aSX3Cpos,{"RAE",  "02",   "RAE_MAT",		"C",	 		 	  6,	0,  "Matricula   ","Matricula   ","Registration",  "Matrícula do Funcionário   ","                         ","Employee Registration    ",  "999999"	, "",	  																		X3_iUOB,	"SRA->RA_MAT"	,      										"",   	1,    	X3_iUOB_R,	  	"",		"",       	"S",	  	"S",	  	"V",	  	"R",	  	"S",	  	"",     	"",			"",	    	"",				"",			"SRA->RA_FILIAL"   	,""     ,""     ,""    ,"S"  ,""      ,""        ,"N"       ,"N"        ,"N"       ,"" } )
    aAdd(aSX3Cpos,{"RAE",  "03",   "RAE_SEQ",		"C",	 		 	  2,	0,  "Sequencia   ","Sequencia   ","Sequencia   ",  "Sequencia Fato Relevante   ","                         ","Sequencia Fato Relevante ",  "99"		, 'NAOVAZIO()',																	X3_iUOB,	"",					   										"",   	1,    	X3_UOB_R,	  	"",		"",       	"S",	  	"S",	  	"V",	  	"R",	  	"S",	  	"",     	"",			"",			"",				"",			""   				,""     ,""     ,""    ,"S"  ,""      ,""        ,"N"       ,"N"        ,"N"       ,"" } )
    aAdd(aSX3Cpos,{"RAE",  "04",   "RAE_DATA",		"D",	 		 	  8,	0,  "Data Fato   ","Data Fato   ","Fact Date   ",  "Data do Fato Relevante     ","                         ","Relevant Fact Date       ",  ""		, 'NAOVAZIO() .AND. fGP922FaVl()',												X3_iUOB,	"",       													"",   	1,    	X3_iUOB_R,	  	"",		"S",       	"S",	  	"S",	  	"A",	  	"R",	  	"S",	  	"",     	"",			"",			"",				"",			""   				,""     ,""     ,""    ,"S"  ,""      ,""        ,"N"       ,"N"        ,"N"       ,"" } )
    aAdd(aSX3Cpos,{"RAE",  "05",   "RAE_COD",		"C",	 		 	  2,	0,  "Cod.Fato Rel","Cod.Fato Rel","Rel.Fact Cd ",  "Código Fato Relevante      ","                         ","Relevant Fact Code       ",  "99"		, "NAOVAZIO() .AND. ValidRCC('S051',M->RAE_COD,1,2)",	   						X3_iUOB,	"",    														"S51",  1,    	X3_iUOB_R,	  	"",		"S",       	"S",	  	"S",	  	"A",	  	"R",	  	"S",	  	"",     	"",  		"",			"",				"",			""   				,""     ,""     ,""    ,"S"  ,""      ,""        ,"N"       ,"N"        ,"N"       ,"" } )
    aAdd(aSX3Cpos,{"RAE",  "06",   "RAE_CDESCR",	"C",	 		 	 20,	0,  "Desc Cod"	  ,"Desc Cod    ","Desc Cod "	,  "Desc Cód Fato Relevante   ","                         ","Desc  Cód Fato Relevante ",  "@!"		, "",													   						X3_UOB,		"fDescRCC('S051',RAE->RAE_COD,1,2,3,20)",  					"",	  	1,    	X3_UnOnB_R,	  	"",		"",       	"S",	  	"N",	  	"V",	  	"V",	  	"N",	  	"",     	"",  		"",			"",				"",			""   				,""     ,""     ,""    ,"S"  ,""      ,""        ,"N"       ,"N"        ,"N"       ,"" } )
    aAdd(aSX3Cpos,{"RAE",  "07",   "RAE_DESC",		"M",			 	 80,	0,  "Descr.Fato  ","Descr.Fato  ","Fact Descr. ",  "Descrição do Fato Relevante","                         ","Relevant Fact Description",  ""		, 'NAOVAZIO() .AND. If (LEN(M->RAE_DESC)<10,(Help(" ",1,"RAE_DESC"),.F.),.T.)',	X3_UOB,		"",															"",   	1,    	X3_UOB_R,	  	"",		"",       	"S",	  	"S",	  	"A",	  	"R",	  	"S",	  	"",     	"",  		"",			"",			    "",			""   				,""     ,""     ,""    ,"S"  ,""      ,""        ,"N"       ,"N"        ,"N"       ,"" } )

				 //"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"                      ,"XB_DESCSPA"                     ,"XB_DESCENG"                     ,"XB_CONTEM"
	Aadd(aSXBCpos,{"S51"     ,"1"     ,"01"    ,"DB"       ,"Tipos de Fatos Relev"           ,""           ,""           ,"RCC"                          })
	Aadd(aSXBCpos,{"S51"     ,"2"     ,"01"    ,"01"       ,"Codigo + Descrição"             ,"Codigo + Descripc."             ,"Code + Description"             ,""                             })
	Aadd(aSXBCpos,{"S51"     ,"4"     ,"01"    ,"01"       ,"Codigo"                         ,"Codigo"                         ,"Code"                           ,"SUBSTR(RCC->RCC_CONTEU,1,2)"  })
	Aadd(aSXBCpos,{"S51"     ,"4"     ,"01"    ,"02"       ,"Descricao"                      ,"Descripcion"                    ,"Description"                    ,"SUBSTR(RCC->RCC_CONTEU,3,200)"})
	Aadd(aSXBCpos,{"S51"     ,"5"     ,"01"    ,""         ,""                               ,""                               ,""                               ,"SUBSTR(RCC->RCC_CONTEU,1,2) " })
	Aadd(aSXBCpos,{"S51"     ,"5"     ,"02"    ,""         ,""                               ,""                               ,""                               ,"SUBSTR(RCC->RCC_CONTEU,3,200)"})
	Aadd(aSXBCpos,{"S51"     ,"6"     ,"01"    ,""         ,""                               ,""                               ,""                               ,'RCC->RCC_CODIGO = "S051"'     })



//####################################################
// Entidade - Instituicao de Ensino - Tab RA0 - FASE 1
//####################################################
	fEncCMPUpdField("SX3",2,"RA0_ESTADO"   ,"X3_ORDEM"  , '08')
	fEncCMPUpdField("SX3",2,"RA0_CIDADE"   ,"X3_ORDEM"  , '10')
	fEncCMPUpdField("SX3",2,"RA0_CEP"      ,"X3_ORDEM"  , '11')

	//             "ARQ","ORD" ,"CAMPO"  ,"TP"    ,"TAM"         ,"Dec","TITULO"	,"TITSPA"    	,"TITENG"		,"DESCRIC"                	,"DESCSPA"                 		,"DESCENG"               	,"PIC"         ,"VALID"                                     					,"USADO","RELACAO" 	,"F3" 	,NivL	,RESERV   ,CHK ,TRG,PRP ,BRW,VISL ,CTXT ,OBR,VUSER,CBOX                          ,"CBOXSPA"                     ,CBOXENG                        ,PC,WHEN ,INIBRW  ,SXG,Fd,PYME   ,"CONDSQL"   ,"CHKSQL"}
	aAdd(aSX3Cpos,{"RA0","09" ,"RA0_CODMUN" ,"C" ,9             ,0 ,"Cod IBGE Mun"	,"Cod IBGE Mun" ,"IBGE C Cd" 	,"Codigo IBGE Município"    ,"City IBGE Code"    	,"Codigo IBGE Município"    		,"@9"         ,'VAZIO() .OR. ExistCpo("CC2",M->RA0_ESTADO+M->RA0_CODMUN)'   ,X3_UOB  ,""        ,"CC2RA0",1   	,X3_UnOB_R  ,""  ,"S" ,"S"  ,"S"  ,"A"  ,"R"  ,"S" ,""   ,""                           ,""                             ,""                             ,"" ,""  ,""      ,""   ,"","S"} )

		// {"X9_DOM","X9_IDENT","X9_CDOM"	,"X9_EXPDOM","X9_EXPCDOM"	,"X9_PROPRI","X9_LIGDOM","X9_LIGCDOM","X9_CONDSQL","X9_USEFIL","X9_ENABLE"}
	aAdd( aSX9Cpos ,{"CC2","001","RA0"  ,"CC2_CODMUN"   ,"RA0_CODMUN"    ,"S"   ,"1"   ,"N"    ,""    ,"S"   ,"S"    ,"2"    ,"2"})

		//            {"X7_CAMPO","X7_SEQUENC","X7_REGRA"  ,"X7_CDOMIN"			,"X7_TIPO","X7_SEEK","X7_ALIAS"	,"X7_ORDEM","X7_CHAVE"                           ,"X7_CONDIC"      ,"X7_PROPRI"}
	aAdd( aSX7cPos ,{"RA0_CODMUN","001"       ,"CC2->CC2_MUN","RA0_CIDADE"   ,"P"	     ,"S"       ,"CC2"       ,1         ,"XFILIAL('CC2')+M->RA0_ESTADO+M->RA0_CODMUN"  ,"" ,"S" })

				//"XB_ALIAS","XB_TIPO"	,"XB_SEQ"	,"XB_COLUNA","XB_DESCRI"			,"XB_DESCSPA"				,"XB_DESCENG"			,"XB_CONTEM"
	Aadd(aSXBCpos,{"CC2RA0"		,"1"   		,"01"		,"DB"	,"Município Entidade"	,"Municipio Entidad"		,"Entity City"       	,"CC2"})
	Aadd(aSXBCpos,{"CC2RA0"		,"2"   		,"01"		,"01"	,"Estado + Codigo IBGE"	,"Es/Pr/Reg + Codigo IBGE"	,"State + IBGE Code"    ," "})
	Aadd(aSXBCpos,{"CC2RA0"		,"2"   		,"02"		,"02"	,"Município"			,"Municipio"				,"City"				    ," "})
	Aadd(aSXBCpos,{"CC2RA0"		,"4"   		,"01"		,"01"	,"Estado"            	,"Est/Prov/Reg"            	,"State"              	,"CC2_EST"})
	Aadd(aSXBCpos,{"CC2RA0"		,"4"   		,"01"		,"02"	,"Codigo IBGE"	    	,"Codigo IBGE"				,"IBGE Code"			,"CC2_CODMUN"})
	Aadd(aSXBCpos,{"CC2RA0"		,"4"   		,"01"		,"03"	,"Município"	     	,"Municipio"				,"City"				    ,"CC2_MUN"})
	Aadd(aSXBCpos,{"CC2RA0"		,"4"   		,"02"		,"01"	,"Estado"            	,"Estado"            		,"State"              	,"CC2_EST"})
	Aadd(aSXBCpos,{"CC2RA0"		,"4"   		,"02"		,"02"	,"Codigo IBGE"	    	,"Codigo IBGE"				,"IBGE Code"			,"CC2_CODMUN"})
	Aadd(aSXBCpos,{"CC2RA0"		,"4"   		,"02"		,"03"	,"Município"	     	,"Municipio"				,"City"				    ,"CC2_MUN"})
	Aadd(aSXBCpos,{"CC2RA0"		,"5"   		,"01"		,"  "	,"	                 "	,"                   "		,"                    "	,"CC2_CODMUN" })
	Aadd(aSXBCpos,{"CC2RA0"		,"6"   		,"01"		,"  "	,"	                 "	,"                   "		,"                    "	,"CC2->CC2_EST==M->RA0_ESTADO" })

				//"XB_ALIAS","XB_TIPO"	,"XB_SEQ"	,"XB_COLUNA","XB_DESCRI"			,"XB_DESCSPA"				,"XB_DESCENG"			,"XB_CONTEM"
	Aadd(aSXBCpos,{"RA0RFS"		,"1"   		,"01"		,"DB"	,"Entidade"				,"Entidad"					,"Entity"       		,"RA0"})
	Aadd(aSXBCpos,{"RA0RFS"		,"2"   		,"01"		,"01"	,"Codigo"				,"Codigo"					,"Code"    				," "})
	Aadd(aSXBCpos,{"RA0RFS"		,"2"   		,"02"		,"02"	,"Descricao"			,"Descripcion"				,"Description"    		," "})
	Aadd(aSXBCpos,{"RA0RFS"		,"3"   		,"01"		,"01"	,"Cadastra Nova"		,"Registra Nuevo"			,"Add New"			    ,"01"})
	Aadd(aSXBCpos,{"RA0RFS"		,"4"   		,"01"		,"01"	,"Cod.Entidade"    		,"Codigo"					,"Code"					,"RA0->RA0_ENTIDA"})
	Aadd(aSXBCpos,{"RA0RFS"		,"4"   		,"01"		,"02"	,"Descricao"	     	,"Descripcion"				,"Description"		    ,"RA0->RA0_DESC"})
	Aadd(aSXBCpos,{"RA0RFS"		,"4"   		,"02"		,"01"	,"Descricao"           	,"Descripcion"         		,"Description"         	,"RA0->RA0_DESC"})
	Aadd(aSXBCpos,{"RA0RFS"		,"4"   		,"02"		,"02"	,"Cod.Entidade"	    	,"Codigo"					,"Code"					,"RA0->RA0_ENTIDA"})
	Aadd(aSXBCpos,{"RA0RFS"		,"5"   		,"01"		,"  "	,"	                 "	,"                   "		,"                    "	,"RA0->RA0_ENTIDA" })


//#################################################
// AGENTE INTEGRACAO ESTAGIARIO - Tab RFR - FASE 1
//#################################################
	cRFRMunRel	:= 'fDesc("CC2",RFR->RFR_UF+M->RFR_CODMUN,"CC2_MUN",,M->RFR_FILIAL)'
	cRFRCNPJv	:= "NAOVAZIO() .AND. M->RFR_CNPJ<>'00000000000000' .AND. CGC(M->RFR_CNPJ)"
	cRFRCMunv	:= 'VAZIO() .OR. ExistCpo("CC2",M->RFR_UF+M->RFR_CODMUN)'

	//aSX2Cpos		 CHAVE	,PATH		,ARQUIVO			,NOME								,NOMESPA							,NOMEENG			                ,ROTINA	,MODO	    				,DELET	,TTS	,UNICO					    ,PYME	    ,MODOUN	   					,MODOEMP				,SYSOBJ,USROBJ,X2_POSLGT
	aAdd(aSX2Cpos,	{"RFR"	,""	       ,"RFR"+cEmpAnt+"0"	,"Agente Integração"	   			,"Agente integracion"				,"Integration Agent"				,""		,FwModeAccess("RD0",3)	    ,0		,""		,"RFR_FILIAL+RFR_AGENTE"	,"S"	    ,FwModeAccess("RD0",2)	   ,FwModeAccess("RD0",1)	,"GPEA921"})

				// {"X9_DOM","X9_IDENT","X9_CDOM"				,"X9_EXPDOM"			,"X9_EXPCDOM","X9_PROPRI","X9_LIGDOM"	,"X9_LIGCDOM","X9_CONDSQL","X9_USEFIL","X9_ENABLE","VINC FILIAL","CHAVE FORTE"}
	aAdd( aSX9Cpos ,{"CC2","001"		,"RFR"  				,"CC2_CODMUN"			,"RFR_CODMUN"	,"S"   		,"1"   		,"N"    		,""    		,"S"   			,"S"   	,"2"    	,"2"})
	aAdd( aSX9Cpos ,{"SX5","001"		,"RFR" 					,"X5_TABELA+X5_CHAVE" 	,"'12'+RFR_UF"  ,"S"   		,"1"	 	,"N"    		,""    		,"S"   			,"S"   	,"2"    	,"2"})


	//             "ARQ","ORD" ,"CAMPO"  ,"TP"    ,"TAM"         ,"Dec","TITULO"	,"TITSPA"    	,"TITENG"		,"DESCRIC"                	,"DESCSPA"                 		,"DESCENG"               	,"PIC"         ,"VALID"                                     ,"USADO","RELACAO" ,"F3" ,NivL,RESERV   ,CHK ,TRG,PRP ,BRW,VISL ,CTXT ,OBR,VUSER,CBOX                          ,"CBOXSPA"                     ,CBOXENG                        ,PC,WHEN ,INIBRW  ,SXG,Fd,PYME   ,"CONDSQL"   ,"CHKSQL"}
	aAdd(aSX3Cpos,{"RFR","01" ,"RFR_FILIAL" ,"C" ,FWSIZEFILIAL(),0 ,"Filial"     	,"Sucursal"    	,"Branch"     	,"Filial"                  	,"Sucursal"                		,"Branch"                	,""            ,""                                          ,X3_nU   ,""         ,"XM0" ,1   ,X3_nU_R   ,""  ,"" ,"S"  ,""  ,"V"  ,"R"   ,"S" ,""   ,""                            ,""                             ,""                             ,"" ,""  ,""      ,"033","","S"} )
	aAdd(aSX3Cpos,{"RFR","02" ,"RFR_AGENTE" ,"C" ,4             ,0 ,"Ag. Integr." 	,"Ag. Integr." 	,"Integr. Ag."	,"Codigo Agente Integracao" ,"Codigo Agente Integracion"	,"Integration Agent Code"  	,"@!"          ,"NAOVAZIO() .AND. EXISTCHAV('RFR',M->RFR_AGENTE)" ,X3_iUOB ,""         ,""    ,1   ,X3_iUOB_R ,""  ,"" ,"S"  ,"S" ,"A"  ,"R"   ,"S" ,""   ,""                            ,""                             ,""                             ,"" ,""  ,""      ,""   ,"","S"} )
	aAdd(aSX3Cpos,{"RFR","03" ,"RFR_NOME"   ,"C" ,115            ,0 ,"Nom/Raz Soc" 	,"Nom/Raz Soc" 	,"Name/C. Name" ,"Nome/Raz Social Ag Integr","Nom/Raz Social Ag Integ"  	,"Name/C.Name Integr Ag" 	,"@!"          ,"NAOVAZIO()"                                  ,X3_UOB  ,""         ,""    ,1   ,X3_UOB_R  ,""  ,"" ,"S"  ,"S" ,"A"  ,"R"   ,"S" ,""   ,""                            ,""                             ,""                             ,"" ,""  ,""      ,""   ,"","S"} )
	aAdd(aSX3Cpos,{"RFR","04" ,"RFR_CNPJ"   ,"C" ,14            ,0 ,"CNPJ Ag."  	,"CNPJ Ag."  	,"CNPJ Ag."   	,"CNPJ Ag. Integracao"  	,"CNPJ Ag. Integracion"			,"CNPJ Integration Ag."		,"@!"          ,cRFRCNPJv                                    ,X3_UOB ,""         ,""  ,1   ,X3_UOB_R  ,""  ,"" ,"S"  ,"S" ,"A"  ,"R"   ,"S" ,""   ,""                            ,""                             ,""                             ,"" ,""  ,""      ,""   ,"","S"} )
	aAdd(aSX3Cpos,{"RFR","05" ,"RFR_END"    ,"C" ,80            ,0 ,"Endereço"  	,"Direccion"  	,"Address"   	,"Endereço Ag. Integrador"	,"Direccion Ag. Integrador"  	,"Integrator Ag. Address" 	,"@!"         ,"NAOVAZIO()"                                  ,X3_UOB  ,""         ,""    ,1   ,X3_UOB_R  ,""  ,"" ,"S"  ,"N"  ,"A"  ,"R"  ,"S" ,""   ,""                            ,""                             ,""                             ,"" ,""  ,""      ,""   ,"","S"} )
	aAdd(aSX3Cpos,{"RFR","06" ,"RFR_NREND"  ,"C" ,8             ,0 ,"Número"     	,"Numero"      	,"Number"      	,"Número do Endereço"     	,"Numero de la direccion"      	,"Address Number"      		,"@!"         ,""                                           ,X3_UOB ,""         ,""    ,1   ,X3_UnOnB_R,""  ,""  ,"S"  ,"S" ,"A"  ,"R"   ,"N" ,""   ,""                            ,""                             ,""                             ,"" ,""  ,""      ,""   ,"","S"} )
	aAdd(aSX3Cpos,{"RFR","07" ,"RFR_COMPL"  ,"C" ,20            ,0 ,"Compl.End." 	,"Compl.End." 	,"Compl.End."  	,"Complemento do Endereço" 	,"Complemento do Endereço" 		,"Complemento do Endereço"  ,"@!"         ,""                                           ,X3_UOB ,""         ,""    ,1   ,X3_UnOnB_R,""  ,""  ,"S"  ,"N" ,"A"  ,"R"   ,"N" ,""   ,""                            ,""                             ,""                             ,"" ,""  ,""      ,""   ,"","S"} )
	aAdd(aSX3Cpos,{"RFR","08" ,"RFR_BAIRRO" ,"C" ,30            ,0 ,"Bairro"      	,"Barrio"     	,"District"     ,"Nome do Bairro"           ,"Nombre del Barrio"          	,"District Name"  	        ,"@!"         ,""                                           ,X3_UOB  ,""         ,""     ,1   ,X3_UnOnB_R,""  ,""  ,"S"  ,"N" ,"A"  ,"N"   ,"S" ,""   ,""                            ,""                             ,""                             ,"" ,""  ,""      ,""   ,"","S"} )
	aAdd(aSX3Cpos,{"RFR","09" ,"RFR_CEP"    ,"C" ,8             ,0 ,"CEP"        	,"CEP"        	,"CEP"         	,"CEP"                    	,"CEP"                    		,"CEP"                    	,"@R 99999-999" ,"NAOVAZIO()"                                  ,X3_UOB  ,""         ,""     ,1   ,X3_UOB_R  ,""  ,"" ,"S"  ,"S"  ,"A"  ,"R"   ,"S" ,""   ,""                           ,""                             ,""                             ,"" ,""  ,""      ,""   ,"","S"} )
	aAdd(aSX3Cpos,{"RFR","10" ,"RFR_UF"     ,"C" ,2             ,0 ,"Estado"     	,"Est/Prov/Reg"	,"State"      	,"Estado"                  	,"Est/Prov/Reg"            		,"State"                 	,"@!"          ,'NAOVAZIO() .AND. ExistCpo("SX5","12"+M-> RFR_UF)',X3_UOB   ,""         ,"12"    ,1   ,X3_UOB_R  ,""  ,""  ,"S"  ,"S"  ,"A"  ,"R"  ,"S" ,""   ,""                           ,""                             ,""                             ,"" ,""  ,""      ,"010","","S"} )
	aAdd(aSX3Cpos,{"RFR","11" ,"RFR_CODMUN" ,"C" ,9             ,0 ,"Cod IBGE Mun"	,"Cod IBGE Mun" ,"IBGE C Cd" 	,"Codigo IBGE Município"    ,"Codigo IBGE Município"    	,"City IBGE Code"    		,"@9"         ,cRFRCMunv                                     ,X3_UOB  ,""         ,"CC2RFR",1   ,X3_UnOB_R  ,""  ,"S" ,"S"  ,"S"  ,"A"  ,"R"  ,"S" ,""   ,""                           ,""                             ,""                             ,"" ,""  ,""      ,""   ,"","S"} )
	aAdd(aSX3Cpos,{"RFR","12" ,"RFR_MUN"    ,"C" ,60            ,0 ,"Município"  	,"Municipio"    ,"City"    		,"Município"               	,"Municipio"               		,"City"			            ,"@!"         ,""                                           ,X3_UOB  ,cRFRMunRel  ,""     ,1   ,X3_UnOnB_R,""  ,""  ,"S"  ,"N"  ,"V"  ,"V"  ,"N" ,""   ,""                          ,""                             ,""                             ,"" ,""  ,""      ,""   ,"","S"} )



	//aSiXCpos    	IND,ORD,"CHAVE"              		,"DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ
	aAdd(aSiXCpos,{"RFR","1","RFR_FILIAL+RFR_AGENTE"	,"Agente"    ,"Agente"   ,"Agent","S"     ,"RFR",""        ,"S"})
	aAdd(aSiXCpos,{"RFR","2","RFR_NOME+RFR_AGENTE"	,"Nome"      ,""         ,""     ,"S"     ,"RFR",""        ,"S"})

	//            {"X7_CAMPO"	,"X7_SEQUENC"	,"X7_REGRA"  ,"X7_CDOMIN","X7_TIPO","X7_SEEK"	,"X7_ALIAS"	,"X7_ORDEM","X7_CHAVE"                           		,"X7_CONDIC"      ,"X7_PROPRI"}
	aAdd( aSX7cPos ,{"RFR_CODMUN","001"       ,"CC2->CC2_MUN","RFR_MUN"   ,"P"	     ,"S"       ,"CC2"       ,1         ,"XFILIAL('CC2')+M->RFR_UF+M->RFR_CODMUN"  ,"" 					,"S" })

				//"XB_ALIAS","XB_TIPO"	,"XB_SEQ"	,"XB_COLUNA","XB_DESCRI"			,"XB_DESCSPA"				,"XB_DESCENG"			,"XB_CONTEM"
	Aadd(aSXBCpos,{"CC2RFR"		,"1"   		,"01"		,"DB"	,"Município Agente"		,"Municipio Agente"			,"Agent City"       	,"CC2"})
	Aadd(aSXBCpos,{"CC2RFR"		,"2"   		,"01"		,"01"	,"Estado + Codigo IBGE"	,"Es/Pr/Reg + Codigo IBGE"	,"State + IBGE Code"    ," "})
	Aadd(aSXBCpos,{"CC2RFR"		,"2"   		,"02"		,"02"	,"Município"			,"Municipio"				,"City"				    ," "})
	Aadd(aSXBCpos,{"CC2RFR"		,"4"   		,"01"		,"01"	,"Estado"            	,"Est/Prov/Reg"            	,"State"              	,"CC2_EST"})
	Aadd(aSXBCpos,{"CC2RFR"		,"4"   		,"01"		,"02"	,"Codigo IBGE"	    	,"Codigo IBGE"				,"IBGE Code"			,"CC2_CODMUN"})
	Aadd(aSXBCpos,{"CC2RFR"		,"4"   		,"01"		,"03"	,"Município"	     	,"Municipio"				,"City"				    ,"CC2_MUN"})
	Aadd(aSXBCpos,{"CC2RFR"		,"4"   		,"02"		,"01"	,"Estado"            	,"Estado"            		,"State"              	,"CC2_EST"})
	Aadd(aSXBCpos,{"CC2RFR"		,"4"   		,"02"		,"02"	,"Codigo IBGE"	    	,"Codigo IBGE"				,"IBGE Code"			,"CC2_CODMUN"})
	Aadd(aSXBCpos,{"CC2RFR"		,"4"   		,"02"		,"03"	,"Município"	     	,"Municipio"				,"City"				    ,"CC2_MUN"})
	Aadd(aSXBCpos,{"CC2RFR"		,"5"   		,"01"		,"  "	,"	                 "	,"                   "		,"                    "	,"CC2_CODMUN" })
	Aadd(aSXBCpos,{"CC2RFR"		,"6"   		,"01"		,"  "	,"	                 "	,"                   "		,"                    "	,"CC2->CC2_EST==M->RFR_UF" })

				//"XB_ALIAS","XB_TIPO"	,"XB_SEQ"	,"XB_COLUNA","XB_DESCRI"				,"XB_DESCSPA"			,"XB_DESCENG"				,"XB_CONTEM"
	Aadd(aSXBCpos,{"RFR"		,"1"   		,"01"		,"DB"		,"Agente Integração"	,"Agente Integracion"	,"Integration Agent"    	,"RFR"})
	Aadd(aSXBCpos,{"RFR"		,"2"   		,"01"		,"01"		,"Agente"            	,"Agente"            	,"Agent"                	," "})
	Aadd(aSXBCpos,{"RFR"		,"2"   		,"02"		,"02"		,"Nom/Raz Soc"         	,"Nom/Raz Soc"         	,"Name/C.Name"             	," "})
	Aadd(aSXBCpos,{"RFR"		,"3"   		,"01"		,"01"		,"Cadastra Novo"        ,"Incluye Nuevo"     	,"Add New"                 	,"01"})
	Aadd(aSXBCpos,{"RFR"		,"4"   		,"01"		,"01"		,"Ag. Integr."        	,"Ag. Integr."        	,"Integr. Ag."           	,"RFR_AGENTE"})
	Aadd(aSXBCpos,{"RFR"		,"4"   		,"01"		,"02"		,"Nom/Raz Soc"	    	,"Nom/Raz Soc"			,"Name/C.Name"				,"RFR_NOME"})
	Aadd(aSXBCpos,{"RFR"		,"4"   		,"01"		,"03"		,"CNPJ"	     			,"CNPJ"					,"CNPJ"			    		,"RFR_CNPJ"})
	Aadd(aSXBCpos,{"RFR"		,"4"   		,"02"		,"01"		,"Nom/Raz Soc"	    	,"Nom/Raz Soc"			,"Name/C.Name"				,"RFR_NOME"})
	Aadd(aSXBCpos,{"RFR"		,"4"   		,"02"		,"02"		,"Ag. Integr."        	,"Ag. Integr."        	,"Integr. Ag."           	,"RFR_AGENTE"})
	Aadd(aSXBCpos,{"RFR"		,"4"   		,"02"		,"03"		,"CNPJ"	     			,"CNPJ"					,"CNPJ"			    		,"RFR_CNPJ"})
	Aadd(aSXBCpos,{"RFR"		,"5"   		,"01"		,"  "		,""                 	,""                 	,""                      	,"RFR->RFR_AGENTE" })
	Aadd(aSXBCpos,{"RFR"		,"9"   		,"01"		,"AC"		,""                 	,""                 	,""                      	,"GPEA921" })


//######################################################
// INFORMACOES EXCLUSIVAS ESTAGIARIOS - Tab RFS - FASE 1
//######################################################

	//aSX2Cpos		 CHAVE	,PATH		,ARQUIVO			,NOME								,NOMESPA							,NOMEENG			                ,ROTINA	   ,MODO	    				,DELET	,TTS	,UNICO					    ,PYME	    ,MODOUN	   					,MODOEMP				,SYSOBJ,USROBJ,X2_POSLGT
	aAdd(aSX2Cpos,	{"RFS"	,""	       ,"RFS"+cEmpAnt+"0"	,"Info Exclusivas Estagiarios"	,"Inf. Exclusivas Pasantes"	,"Trainee Exclusive Info"              			,"" 		,FwModeAccess("SRA",3)	    ,0		,""		,"RFS_FILIAL+RFS_MAT"	 	,"S"	    ,FwModeAccess("SRA",2)	   ,FwModeAccess("SRA",1)	,"GPEA920"	})

	//           "ARQ","ORD" ,"CAMPO"  ,"TP","TAM"              ,"Dec","TITULO"   ,"TITSPA"    		,"TITENG"     	,"DESCRIC"                     	,"DESCSPA"                 	,"DESCENG"              	,"PIC"  	,"VALID"                        	,"USADO","RELACAO"                                              										,"F3"		,NL,RESERV   ,CHK ,TRG,PRP ,BRW,VISL ,CTXT ,OBR,VUSER		,CBOX"                                               				,"CBOXSPA"                                          			,CBOXENG                                          							,PC,WHEN,IBW,SXG,Fd,PYME   ,"CONDSQL"   ,"CHKSQL"}
	aAdd(aSX3Cpos,{"RFS","01" ,"RFS_FILIAL" ,"C" ,FWSIZEFILIAL(),0 ,"Filial"     ,"Sucursal"    	,"Branch"     	,"Filial"      					,"Sucursal"    				,"Branch"                	,""     	,""                              					,X3_nU   ,"SRA->RA_FILIAL"                                         						,"XM0"		,1 ,X3_nU_R   ,""  ,"" ,"S"  ,""  ,"V"  ,"R"   ,"S" ,""   ,""                                                					,""                                                  			,""                                                							,"" ,""  ,"" ,"033","","S"})
	aAdd(aSX3Cpos,{"RFS","02" ,"RFS_MAT"    ,"C" ,6             ,0 ,"Matrícula"  ,"Matrícula"   	,"Registration"	,"Matrícula do Funcionário"  	,"Matricula del Empleado"	,"Employee Registration"	,"999999"	,"NAOVAZIO()"                    					,X3_iUOB ,"SRA->RA_MAT"                                             					,"SRA"		,1 ,X3_iUOB_R ,""  ,"" ,"S"  ,"S" ,"V"  ,"R"   ,"S" ,""   ,""                                                 				,""                                                   			,""                                               							,"" ,"" ,"" ,""   ,"","S"})
	aAdd(aSX3Cpos,{"RFS","03" ,"RFS_NATUR"  ,"C" ,1           	,0 ,"Natureza Est","Modal. Pas."	,"Tr. Type" 	,"Natureza do Estágio"      	,"Modalidad de la Pasantia"	,"Training Type"    		,"@!"   	,"PERTENCE('12')"  									,X3_UOB  ,""                                                      						,""  		,1 ,X3_UnOB_R  ,""  ,"" ,"S"  ,"S" ,"A"  ,"R"   ,"S" ,""   	,"1=Obrigatório;2=Não Obrigatório"                 					,"1=Obligatorio;2=No obligatorio"                      			,"1=Mandatory;2=No Mandatory"                       						,"" ,"" ,""  ,""   ,"","S"})
	aAdd(aSX3Cpos,{"RFS","04" ,"RFS_NIVEL"  ,"C" ,1           	,0 ,"Nív Estágio" ,"Niv.Pasantia" 	,"Train. Lev." 	,"Nível do Estágio"         	,"Nível do Estágio"        	,"Nível do Estágio"      	,"@!"   	,"PERTENCE('1234')"									,X3_UOB   ,""                                                       					,""  		,1 ,X3_UnOB_R ,""  ,"" ,"S"  ,"S" ,"A"  ,"R"   ,"S" ,""   	,"1=Fundamental;2=Médio;3=Formação Profissional;4=Superior;9=Especial"			,"1=Fundamental;2=Mediana;3=Formacion Profesional;4=Superior;9=Especial"	,"1=Elementary;2=High School;3=Professional Education;4=Higher Education;9=Especial"	,"" ,"" ,"" ,""   ,"","S"})
	aAdd(aSX3Cpos,{"RFS","05" ,"RFS_ATUA"   ,"C" ,50          	,0 ,"Área Atuação","Area activ." 	,"Segment"		,"Área atuação Estagiário"   	,"Area actividad pasante" 	,"Trainee Segment"			,"@!"   	,""                            						,X3_UOB  ,""                                                       						,""  		,1 ,X3_UnOB_R ,""  ,"" ,"S"  ,"N" ,"A"  ,"R"   ,"N" ,""   ,""                                                 		,""                                                  		,""                                                ,"" ,"" ,"" ,""   ,"","S"})
	aAdd(aSX3Cpos,{"RFS","06" ,"RFS_APOLIC" ,"C" ,30          	,0 ,"N. Apól. Seg","N.Pol.Seg." 	,"Ins.Pol.N."	,"Nr.Apólice Seguro"        	,"No.Poliza Seguro"       	,"Insurance Policy Nr."    	,"@!"   	,""                             					,X3_UOB  ,""                                                       						,""  		,1 ,X3_UnOB_R ,""  ,"" ,"S"  ,"S" ,"A"  ,"R"   ,"N" ,""   ,""                                                 		,""                                                  		,""                                                ,"" ,"" ,"" ,""   ,"","S"})
	aAdd(aSX3Cpos,{"RFS","07" ,"RFS_DTFIM"  ,"D" ,8           	,0 ,"Dt Fim Estág","Fin Pasantia" 	,"Tr. End Dt"	,"Dt Previsão Fim Estágio"  	,"Fc.Prevision Fin Pasantia","Training Planned End Dt" 	,""     	,"VAZIO() .OR. fGP920DtFm()"        				,X3_UOB  ,""                                                       						,""  		,1 ,X3_UnOB_R  ,""  ,"" ,"S"  ,"S" ,"A"  ,"R"   ,"S" ,""   ,""                                                 		,""                                                  		,""                                                ,"" ,"" ,"" ,""   ,"","S"})
	aAdd(aSX3Cpos,{"RFS","08" ,"RFS_ENTIDA" ,"C" ,4           	,0 ,"Cód.Entidade","Cod. Entidad" 	,"Entity Code"	,"Código Entidade Ensino"   	,"Codigo Entidad Ensenanza" ,"Education Entity Code"  	,"@!"   	,"VAZIO() .OR. (ExistCpo('RA0') .AND. fGP920Ent())"	,X3_UOB  ,""                                                       						,"RA0RFS"	,1,X3_UnOB_R  ,""  ,"S","S"  ,"S" ,"A"  ,"R"   ,"S" ,""   ,""                                                 	,""                                                  		,""                                                ,"" ,"" ,"" ,""   ,"","S"})
	aAdd(aSX3Cpos,{"RFS","09" ,"RFS_NENTID" ,"C" ,80          	,0 ,"Entidade Ens","Entidad Ens" 	,"Ed Entity"	,"Nome Entidade de Ensino"  	,"Nombre Entidad Ensenanza" ,"Education Entity Name"  	,"@!"   	,""                             					,X3_UOB  ,"IF(!INCLUI,Posicione('RA0',1,xFilial('RA0')+RFS->RFS_ENTIDA,'RA0_DESC'),'')"	,""   		,1,X3_UnOnB_R	,""  ,"" ,"S"  ,"N" ,"V"  ,"V"   ,"N" ,""   ,""                                                 	,""                                                  		,""                                                ,"" ,"" ,"" ,""   ,"","S"})
	aAdd(aSX3Cpos,{"RFS","10" ,"RFS_AGENTE" ,"C" ,4           	,0 ,"Cód. Ag.Int.","Cod. Ag.Int." 	,"Int.Ag.Code"	,"Cód. Agente de Integração"	,"Cod Agente de Integracion","Integration Agent Code"	,"@!"    	,"VAZIO() .OR. ExistCpo('RFR')"	    				,X3_UOB  ,""                                                      						,"RFR"		,1 ,X3_UnOB_R ,"","S" ,"S"  ,"S" ,"A"  ,"R"   ,"N" ,""   ,""   ,""    ,""  ,""   ,"" 								,"" 														,""   												,"","S"})
	aAdd(aSX3Cpos,{"RFS","11" ,"RFS_NAGENT" ,"C" ,115          	,0 ,"Nome Ag.Int.","Nome Ag.Int." 	,"Nome Ag.Int."	,"Nome Agente de Integração"	,"Nombre Agente Integracion","Integration Agent Name"	,"@!"    	,""                            						,X3_UOB  ,"IF(!INCLUI,Posicione('RFR',1,xFilial('RFR')+RFS->RFS_AGENTE,'RFR_NOME'),'')"	,""  		,1 ,X3_UnOnB_R ,""  ,"" ,"S"  ,"N"  ,"V"  ,"V"   ,"N" ,""   ,""                                                		,""                                                  		,""                                                ,"" ,"" ,""  ,""   ,"","S"})
	aAdd(aSX3Cpos,{"RFS","12" ,"RFS_COORD"  ,"C" ,6           	,0 ,"Cód. Superv.","Cód. Superv."  	,"Cód. Superv." ,"Cód. Supervisor Estágio" 	  	,"Cod. Supervisor Pasantia","Training Supervisor Code","@!"    	,"VAZIO() .OR. (ExistCpo('RD0') .AND. fGP920Coor())",X3_UOB  ,""                                                       						,"RD0"		,1,X3_UnOB_R  ,""  ,"S" ,"S"  ,"S"  ,"A" ,"R"  ,"S" ,""   ,""      ,""  ,""   ,"" 								,"" 														,""  												,""   ,"","S"})
	aAdd(aSX3Cpos,{"RFS","13" ,"RFS_NCOORD" ,"C" ,60          	,0 ,"Nome Superv." ,"Nome Superv." 	,"Nome Superv." ,"Nome Supervisor Estágio" 		,"Nom. Supervisor Pasantia","Training Supervisor Name" ,"@!"    	,""                            						,X3_UOB  ,"IF(!INCLUI,Posicione('RD0',1,xFilial('RD0')+RFS->RFS_COORD,'RD0_NOME'),'')" 	,""   		,1,X3_UnOnB_R ,""  ,""  ,"S"  ,"N"  ,"V"  ,"V"  ,"N" ,""   ,""                                                		,""                                                  		,""                                                ,"" ,"" ,""  ,""   ,"","S"})


			//aSiXCpos    IND,ORD,"CHAVE"          ,"DESCRICAO"       ,"DESCSPA"            	,"DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ
	aAdd(aSiXCpos,{"RFS","1","RFS_FILIAL+RFS_MAT","Filial + Matricula","Sucursal + Matricula"	,"Branch + Reg.Nr.","RFS",""         ,"S"})

 			// {"X9_DOM","X9_IDENT","X9_CDOM"	,"X9_EXPDOM","X9_EXPCDOM"	,"X9_PROPRI","X9_LIGDOM","X9_LIGCDOM","X9_CONDSQL","X9_USEFIL","X9_ENABLE"}
	aAdd( aSX9Cpos ,{"SRA","001","RFS"  ,"RA_MAT"	    ,"RFS_MAT"     ,"S"   ,"1"   ,"1"    ,""    ,"S"   ,"S"    ,"1"    ,"1"})
	aAdd( aSX9Cpos ,{"RD0","002","RFS" 	,"RD0_CODIGO" 	,"RFS_COORD"   ,"S"   ,"1"	 ,"N"    ,""    ,"S"   ,"S"    ,"2"    ,"2"})
	aAdd( aSX9Cpos ,{"RA0","003","RFS"  ,"RA0_ENTIDA" 	,"RFS_ENTIDA"  ,"S"   ,"1"   ,"N"    ,""    ,"S"   ,"S"    ,"2"    ,"2"})
	aAdd( aSX9Cpos ,{"RFR","004","RFS"  ,"RFR_AGENTE"	,"RFS_AGENTE"  ,"S"   ,"1"   ,"N"    ,""    ,"S"   ,"S"    ,"2"    ,"2"})

				  //{"X7_CAMPO" ,"SEQ","X7_REGRA"	 ,"X7_CDOMIN","TP","SK","ALIAS","ORD","X7_CHAVE"             ,"COND","PROP"}
	aAdd( aSX7cPos ,{"RFS_ENTIDA", "001", "RA0->RA0_DESC" ,"RFS_NENTID","P"	 ,"S"  ,"RA0"  ,1     ,'xFilial("RA0")+M->RFS_ENTIDA' ,""    ,"S"})
	aAdd( aSX7cPos ,{"RFS_AGENTE", "001", "RFR->RFR_NOME" ,"RFS_NAGENT","P"	 ,"S"  ,"RFR"  ,1     ,'xFilial("RFR")+M->RFS_AGENTE' ,""    ,"S"})
	aAdd( aSX7cPos ,{"RFS_COORD" , "001", "RD0->RD0_NOME" ,"RFS_NCOORD","P"	 ,"S"  ,"RD0"  ,1     ,'xFilial("RD0")+M->RFS_COORD'  ,""    ,"S"})

//######################################################
// CADASTRO DE DEPENDENTE  - Tab SRB - FASE 1
//######################################################
	//				ARQUIVO	|ORDEM  	|CAMPO       |TIPO   |TAMANHO	|DEC	|TITULO         	|TITSPA           	|TITENG           	|DESCRIC                    |DESCSPA                    |DESCENG                       |PICTURE 	|VALID             	|USADO    	|RELACAO	|F3   	|NIVEL	|RESERV 	|CHECK 		|TRIGGER 	|PROPRI 	|BROWSE 	|VISUAL 	|CONTEXT	|OBRIGAT	|VLDUSER	|X3_CBOX        	|X3_CBOXSPA       	|X3_CBOXENG     	|PICTVAR 	|WHEN      |INIBRW 	|GRPSXG 	|FOLDER 	|PYME 	|CONDSQL 	|X3_CHKSQL 	|X3_IDXSRV 	|X3_ORTOGRA 	|X3_IDXFLD 	|X3_TELA

	//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
	aAdd(aSX3Cpos,{"SRB",  	"06",   	"RB_TPDEP",  "C",     2,		0, 		"Tp Dep.eSocial", 	"Tp Dep.eSocial",    	"Unif.Dep.eSocial",  	"Tipo de dependente",       "Tipo de dependiente",       "Dependent Type",  "99",    	"fTpDepVld()",    		X3_UOB,    	"",         "SRBTBD",   	1,    	X3_UnOB_R,   "",    		"",     	"S",    	"S",    	"A",   		"R",    	"",	  		"",     	"           ",  	"           ",   	"           ",  	"",      	"",   		"",     "",    		"1",    	"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )

 	//Consulta: "SRBTBD" - Consulta padrão especifica "Tipos de Dependentes"
				 //"XB_ALIAS",	"XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"                    ,"XB_DESCSPA"       ,"XB_DESCENG"   ,"XB_CONTEM"
	Aadd(aSXBCpos,{"SRBTBD"     ,"1"     ,"01"    ,"RE"       ,"Tipos Dependentes"        	,""           		,""           	,"SRB"   			})
	Aadd(aSXBCpos,{"SRBTBD"     ,"2"     ,"01"    ,"01"       ,""             				,""             	,""             ,"fTpDepBox()"   	})
	Aadd(aSXBCpos,{"SRBTBD"     ,"5"     ,"01"    ,""         ,""                           ,""                 ,""             ,"VAR_IXB"  		})


//###############################################
// ESTABILIDADE - RFX
//###############################################         
	// Criacao de tabelas utilizadas no RFX
	//   aSX2Cpos CHAVE   ,PATH	 	,ARQUIVO		  	,NOME				        ,NOMESPA		         ,NOMEENG			     ,ROTINA     ,MODO                   	,DELET 	,TTS   ,UNICO							        			,PYME  	,MODOUN	               		,MODOEMP
	aAdd(aSX2Cpos,{"RFX"  ,""      	,"RFX"+cEmpAnt+"0" 	,"Períodos de estabilidade" ,"Periodo de estabilidad","Period of stability", ""      	,FwModeAccess("SRA",3)   	,0     	,""    ,"RFX_FILIAL+RFX_MAT+DTOS(RFX_DATAI)+RFX_TPESTB" 	,"S"   	,FwModeAccess("SRA",2)	   	,FwModeAccess("SRA",1)		})

	//				ARQUIVO	|ORDEM  	|CAMPO       	|TIPO   |TAMANHO			|DEC	|TITULO         	|TITSPA           	|TITENG           	|DESCRIC                    |DESCSPA                    |DESCENG           	   			|PICTURE 	|VALID             										|USADO    	|RELACAO									|F3   	|NIVEL	|RESERV 		|CHECK 		|TRIGGER 	|PROPRI 	|BROWSE 	|VISUAL 	|CONTEXT	|OBRIGAT	|VLDUSER	|X3_CBOX    		|X3_CBOXSPA       	|X3_CBOXENG     	|PICTVAR 	|WHEN      |INIBRW 	|GRPSXG 	|FOLDER 	|PYME 	|CONDSQL 	|X3_CHKSQL 	|X3_IDXSRV 	|X3_ORTOGRA 	|X3_IDXFLD 	|X3_TELA
	//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
	aAdd(aSX3Cpos,{"RFX",  	"01",   	"RFX_FILIAL",  	"C",    FWGETTAMFILIAL,		0, 		"Filial", 			"Sucursal",    		"Branch",			"Filial",       			"Sucursal",       			"Branch",      					"@!",     	"",    													X3_nU,    	"SRA->RA_FILIAL",         					"",   	1,    	X3_nU_R,   		"",    		"",     	"S",    	"S",    	"V",   		"R",    	"S",	  	"",     	"           ",  	"           ",   	"           ",  	"",      	"",   		"",     "033",    	"1",    	"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
   	aAdd(aSX3Cpos,{"RFX",  	"02",   	"RFX_MAT",  	"C",     6,					0, 		"Matrícula", 		"Matricula",    	"Registration",		"Matrícula do Funcionário", "Matricula del empleado",   "Employee Registration",   		"999999",   "",    													X3_iUOB,    "SRA->RA_MAT",         						"SRA", 	1,    	X3_iUOB_R,   	"",    		"",     	"S",    	"S",    	"A",   		"R",    	"S",	 	"",     	"           ",  	"           ",   	"           ",  	"",      	"",   		"",     "",    		"1",    	"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
   	aAdd(aSX3Cpos,{"RFX",  	"03",   	"RFX_DATAI",  	"D",     8,					0, 		"Data Início", 		"Fecha inicio",    	"Start Date",  		"Data Início",       		"Fecha inicio",       		"Start Date",  					"",     	"RFXDATAIVL()",    										X3_UOB,    	"",         								"",   	1,    	X3_UOB_R,  		"",    		"",     	"S",    	"S",    	"A",   		"R",    	"S",	  	"",     	"           ",  	"           ",   	"           ",  	"",      	"",   		"",     "",    		"1",    	"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
   	aAdd(aSX3Cpos,{"RFX",  	"04",   	"RFX_DATAF",  	"D",     8,					0, 		"Data Término", 	"Fc.Finaliz.",    	"End Date",			"Data Término",       		"Fecha finalizacion",       "End Date",    	   				"",     	"RFXDATAFVL()",    										X3_UOB,    	"",         								"",   	1,    	X3_UnOB_R,   	"",    		"",     	"S",    	"S",    	"A",   		"R",    	"",	  		"",     	"           ",  	"           ",   	"           ",  	"",      	"",   		"",     "",    		"1",    	"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
   	aAdd(aSX3Cpos,{"RFX",  	"05",   	"RFX_TPESTB",  	"C",     3,					0, 		"Tp. Estab.", 		"Tp.Estab.",    	"Stability Tp",  	"Tipo de Estabilidade",     "Tipo de estabilidad",      "Stability Type",  				"@!",     	"NAOVAZIO() .AND. ValidRCC('S053',M->RFX_TPESTB,1,3) .AND. fGp923TpEst()", 	X3_UOB,    	"",         								"S53", 	1,    	X3_UOB_R,   	"",    		"S",     	"S",    	"S",    	"A",   		"R",    	"",	  		"",     	"           ",  	"           ",   	"           ",  	"",      	"",   		"",     "",    		"1",    	"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
   	aAdd(aSX3Cpos,{"RFX",  	"06",   	"RFX_DSCEST",  	"C",     100,				0, 		"Descr.Estab.",		"Desc.Estab.",    	"Stab. Descr.",		"Descr. Tipo Estabilidade", "Desc.tipo estabilidad",    "Stability Type Descr.",		"@!",     	"",    												    X3_UOB,    	"fDescRCC('S053',RFX->RFX_TPESTB,1,3,4,100)","", 	1,    	X3_UnOnB_R,   	"",    		"",     	"S",    	"N",    	"V",   		"V",    	"",	  		"",     	"           ",  	"           ",   	"           ",  	"",      	"",   		"",     "",    		"1",    	"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
   	aAdd(aSX3Cpos,{"RFX",  	"07",   	"RFX_OBSEST",  	"M",     60,				0, 		"Observação", 		"Observacion",    	"Note",				"Observação Estabilidade",  "Observacion Estabilidad",  "Stability Note",  				"@!",     	"",    													X3_UOB,    	"",         								"", 	1,    	X3_UnOnB_R,   	"",    		"",     	"S",    	"N",    	"A",   		"R",    	"",	  		"",     	"           ",  	"           ",   	"           ",  	"",      	"",   		"",     "",    		"1",    	"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )


		  //{"X7_CAMPO" ,"SEQ","X7_REGRA"	 								,"X7_CDOMIN","TP","SK","ALIAS","ORD"	,"X7_CHAVE"	,"COND","PROP"}
	aAdd( aSX7cPos ,{"RFX_TPESTB" ,"001", "fDescRCC('S053',M->RFX_TPESTB,1,3,4,100)" 		,"RFX_DSCEST","P"	 ,""  ,""  ,0     	,'' 		,""    ,"S"})

	//              {"X9_DOM"	,"X9_IDENT"	,"X9_CDOM"	,"X9_EXPDOM","X9_EXPCDOM"	,"X9_PROPRI","X9_LIGDOM","X9_LIGCDOM","X9_CONDSQL","X9_USEFIL","X9_ENABLE"	,"X9_VINFIL"	,"X9_CHVFOR"}
	aAdd( aSX9Cpos ,{"SRA"   	,"001"		,"RFX"		,"RA_MAT"	,"RFX_MAT"		,"S"		,"1"		,"N"		 ,""		  ,"S"		  ,"S"			,"S"    		,"S"})

	fDeleteInd( "RFX" )
	
	dbSelecArea("SIX")
	DbSetorder(1)
	If SIX->(dbSeek("RFX0"))
		nSave := SIX->(recno())
		SIX->(dbGoTo(nSave))
				
		SIX->( RecLock( "SIX",.F.,.T.) )
		SIX->( dbDelete())
		MsUnlock()	
	Endif

	//	 aSiXCpos   IND , ORD ,"CHAVE"                                         ,"DESCRICAO"                        ,"DESCSPA" ,"DESCENG" ,"PROPRI"   ,"F3" ,NICKNAME ,SHOWPESQ
	aAdd(aSiXCpos,{"RFX", "1", "RFX_FILIAL+RFX_MAT+DTOS(RFX_DATAI)+RFX_TPESTB", "Matricula+Data Inicio+Tp. Estab.", ""	,     "",        "S"      ,  ""   ,""       ,"S"})
	
	//Consulta: S53 - Consulta padrão "Tipos de Estabilidades EFD-Social"
				 //"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"                      ,"XB_DESCSPA"                     ,"XB_DESCENG"                     ,"XB_CONTEM"
	Aadd(aSXBCpos,{"S53"     ,"1"     ,"01"    ,"DB"       ,"Tipos Estabilidades"            ,""           ,""           ,"RCC"                          })
	Aadd(aSXBCpos,{"S53"     ,"2"     ,"01"    ,"01"       ,"Codigo + Descrição"             ,"Codigo + Descripc."             ,"Code + Description"             ,""                             })
	Aadd(aSXBCpos,{"S53"     ,"4"     ,"01"    ,"01"       ,"Codigo"                         ,"Codigo"                         ,"Code"                           ,"SUBSTR(RCC->RCC_CONTEU,1,3)"  })
	Aadd(aSXBCpos,{"S53"     ,"4"     ,"01"    ,"02"       ,"Descricao"                      ,"Descripcion"                    ,"Description"                    ,"SUBSTR(RCC->RCC_CONTEU,4,100)"})
	Aadd(aSXBCpos,{"S53"     ,"5"     ,"01"    ,""         ,""                               ,""                               ,""                               ,"SUBSTR(RCC->RCC_CONTEU,1,3)"  })
	Aadd(aSXBCpos,{"S53"     ,"5"     ,"02"    ,""         ,""                               ,""                               ,""                               ,"SUBSTR(RCC->RCC_CONTEU,4,100)"})
	Aadd(aSXBCpos,{"S53"     ,"6"     ,"01"    ,""         ,""                               ,""                               ,""                               ,'RCC->RCC_CODIGO = "S053"'     })

//###############################################
// AVISO PREVIO - RFY
//###############################################
	// Criacao de tabelas utilizadas no RFY
	//   aSX2Cpos CHAVE   ,PATH	 	,ARQUIVO		  	,NOME				        ,NOMESPA		     ,NOMEENG			,ROTINA     ,MODO                   	,DELET 	,TTS   ,UNICO							        			,PYME  	,MODOUN	               		,MODOEMP
	aAdd(aSX2Cpos,{"RFY"  ,""      	,"RFY"+cEmpAnt+"0" 	,"Aviso Prévio " 			,"Aviso previo"      ,"Prior Notice"    ,""      	,FwModeAccess("SRA",3)   	,0     	,""    ,"RFY_FILIAL+RFY_MAT+DTOS(RFY_DTASVP)" 	,"S"   	,FwModeAccess("SRA",2)	   	,FwModeAccess("SRA",1)		})


	//				ARQUIVO	|ORDEM  	|CAMPO       	|TIPO   |TAMANHO			|DEC	|TITULO         	|TITSPA           	|TITENG           	|DESCRIC                    |DESCSPA                    |DESCENG           	   			|PICTURE 	|VALID             	 			|USADO    	|RELACAO					|F3   		|NIVEL	|RESERV 		|CHECK 		|TRIGGER 	|PROPRI 	|BROWSE 	|VISUAL 	|CONTEXT	|OBRIGAT	|VLDUSER	|X3_CBOX    		|X3_CBOXSPA       	|X3_CBOXENG     	|PICTVAR 	|WHEN      	|INIBRW 	|GRPSXG 	|FOLDER 	|PYME 	|CONDSQL 	|X3_CHKSQL 	|X3_IDXSRV 	|X3_ORTOGRA 	|X3_IDXFLD 	|X3_TELA
	//-----------------------------------==========------------------------------------------=============-------=============-------============--------=========================---=========================---=========================----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
	aAdd(aSX3Cpos,{"RFY",  	"01",   	"RFY_FILIAL",  	"C",    FWGETTAMFILIAL,		0, 		"Filial", 			"Sucursal",			"Branch",			"Filial",       			"Sucursal",					"Branch",      					"@!",     	"",    				  			X3_nU,    	"SRA->RA_FILIAL",         	"",   		1,    	X3_nU_R,   		"",    		"",     	"S",    	"S",    	"V",   		"R",    	"S",	  	"",     	"           ",  	"           ",   	"           ",  	"",      	"",   			"",     "033",    	"1",    	"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
   	aAdd(aSX3Cpos,{"RFY",  	"02",   	"RFY_MAT",  	"C",     6,					0, 		"Matrícula", 		"Matricula",		"Registration",		"Matrícula do Funcionário", "Matricula del empleado",	"Employee Registration",   		"999999",   "",    				   			X3_UOB,     "SRA->RA_MAT",        		"SRA", 		1,    	X3_UnOnB_R,   	"",    		"",     	"S",    	"S",    	"V",   		"R",    	"S",	 	"",     	"           ",  	"           ",   	"           ",  	"",      	"",  			"",     "",    		"1",    	"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
   	aAdd(aSX3Cpos,{"RFY",  	"03",   	"RFY_TPAVIS", 	"C",     1,					0, 		"Tp.Av.Prev.", 		"Tp.Av.Prev.",		"PriorNoticTp",		"Tipo de Aviso Prévio",     "Tipo de aviso previo",     "Type of Prior Notice",			"@!",     	"VAZIO() .OR. RFYTPAVVLD()",	X3_UOB,    	"",         				"RFYAP",	1,    	X3_UOB_R,   	"",    		"",     	"S",    	"S",    	"A",   		"R",    	"S",  		"",     	"           ",  	"           ",   	"           ",  	"",      	"",   	   		"",     "",    		"1",    	"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
   	aAdd(aSX3Cpos,{"RFY",  	"04",   	"RFY_DTASVP",  	"D",     8,					0, 		"Entrega A.P.",		"Entrega A.P.",    	"Entrega A.P.",		"Data Entrega Aviso Prévio","Data Entrega Aviso Prévio","Data Entrega Aviso Prévio",			"",     	"RFYDTASVPVLD()",  	   			X3_UOB,    	"",         				"",   		1,    	X3_UOB_R,  		"",    		"",     	"S",    	"S",    	"A",   		"R",    	"S",	  	"",     	"           ",  	"           ",   	"           ",  	"",      	"",   			"",     "",    		"1",    	"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
   	aAdd(aSX3Cpos,{"RFY",  	"05",   	"RFY_DIASAV",  	"N",     2,					0, 		"Dias A.Prév", 		"Dias A. Prev",    	"PriNotcDays",  	"Dias Aviso Prévio",    	"Dias aviso previo",       	"Days of Prior Notice",  		"99",   	"RFYDIASAVVLD()",	   			X3_UOB,    	"",         				"",   		1,    	X3_UOB_R,   	"",    		"",     	"S",    	"S",    	"A",   		"R",    	"S",  		"",     	"           ",  	"           ",   	"           ",  	"",      	"",   	   		"",     "",    		"1",    	"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
   	aAdd(aSX3Cpos,{"RFY",  	"06",   	"RFY_DTPJAV",  	"D",     8,					0, 		"Dt.Prj.Av.",	 	"FC.Prj.Av.",    	"Est.NoticeDt",		"Data Projetada do Aviso",	"Fecha proyec.aviso",       "Estimated Date of Notice",		"",     	"RFYDTPJAVVLD()",  				X3_UOB,    	"",         				"",   		1,    	X3_UOB_R,   	"",    		"",     	"S",    	"S",    	"V",   		"R",    	"S",  		"",     	"           ",  	"           ",   	"           ",  	"",      	"",   	   		"",     "",    		"1",    	"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
   	aAdd(aSX3Cpos,{"RFY",  	"07",   	"RFY_OBSAV",  	"M",     60,				0, 		"Obs.Av.Prv.", 		"Obs.Av.Prv",		"Pr.Notc.Note",		"Observação Aviso Previo",  "Observacion aviso previo",	"Prior Notice Note",			"@!",     	"",    	  						X3_UOB,    	"",         				"", 		1,    	X3_UnOB_R,   	"",    		"",     	"S",    	"N",    	"A",   		"R",    	"",	  		"",     	"           ",  	"           ",   	"           ",  	"",      	"",   	   		"",     "",    		"1",    	"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
   	aAdd(aSX3Cpos,{"RFY",  	"08",   	"RFY_TPCAP", 	"C",     1,					0, 		"Tp.Canc.Av.P", 	"Tp.An.Av.P",		"Pr.N.Canc.Tp",		"Tp Mot. Cancelam. Av.Prev","Tp.Mot.Anulacion Av.Prev", "Prior Not. Canc. Reas. Tp",	"@!",     	"VAZIO() .OR. fRfyTpCAPVld()",	X3_UOB,    	"",         				"RFYCAP",	1,    	X3_UnOB_R,   	"",    		"",     	"S",    	"S",    	"A",   		"R",    	"",  		"",     	"           ",  	"           ",   	"           ",  	"",      	"",   	   		"",     "",    		"1",    	"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
   	aAdd(aSX3Cpos,{"RFY",  	"09",   	"RFY_DTCAP",  	"D",     8,					0, 		"Dt Cancel.AP",		"Fc.An.AP",			"Pr.N.Canc.Dt",		"Dt cancelamento Avis Prev","Fc.Anulacion Avis.Prev.",	"Prior Not. Cancellat. Dt",     "", 		"fRfyDtCAP()",  	   			X3_UOB,    	"",         				"",   		1,    	X3_UnOB_R,  	"",    		"",     	"S",    	"S",    	"A",   		"R",    	"",	  		"",     	"           ",  	"           ",   	"           ",  	"",      	"",   			"",     "",    		"1",    	"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
   	aAdd(aSX3Cpos,{"RFY",  	"10",   	"RFY_OBSCAP",  	"M",     60,				0, 		"Obs.Canc.A.P", 	"Obs.An.A.P.",      "Pr.N.Canc.Nt",		"Obs.Cancelamento Av.Prev.","Obs.Anulacion Av.Prev.",	"Prior Not. Canc. Note",		"@!",     	"",    	  						X3_UOB,    	"",         				"",    		1,    	X3_UnOB_R,   	"",    		"",     	"S",    	"N",    	"A",   		"R",    	"",	  		"",     	"           ",  	"           ",   	"           ",  	"",      	"",   	   		"",     "",    		"1",    	"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )

   	//              {"X9_DOM"	,"X9_IDENT"	,"X9_CDOM"	,"X9_EXPDOM","X9_EXPCDOM"	,"X9_PROPRI","X9_LIGDOM","X9_LIGCDOM","X9_CONDSQL","X9_USEFIL","X9_ENABLE"	,"X9_VINFIL"	,"X9_CHVFOR"}
	aAdd( aSX9Cpos ,{"SRA"   	,"001"		,"RFY"		,"RA_MAT"	,"RFY_MAT"		,"S"		,"1"		,"N"		 ,""		  ,"S"		  ,"S"			,"S"    		,"S"})

	fDeleteInd( "RFY" )
	dbSelecArea("SIX")
	DbSetorder(1)	
	If SIX->(dbSeek("RFY0"))
		nSave := SIX->(recno())
		SIX->(dbGoTo(nSave))
		
		SIX->( RecLock( "SIX",.F.,.T.) )
		SIX->( dbDelete())
		MsUnlock()	
	Endif
	
	//	 aSiXCpos   IND , ORD ,"CHAVE"                                         	,"DESCRICAO"                        ,"DESCSPA" ,"DESCENG" ,"PROPRI"   ,"F3" ,NICKNAME ,SHOWPESQ
	aAdd(aSiXCpos,{"RFY", "1", "RFY_FILIAL+RFY_MAT+DTOS(RFY_DTASVP)", 			"Matricula+Dt Av.Prévio", 			""	,     "",        "S"      ,  ""   ,""       ,"S"})

     //Consulta: RFYAP - Consulta padrão especifica "Tipos de aviso prévio"
				 //"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"                    ,"XB_DESCSPA"       ,"XB_DESCENG"   ,"XB_CONTEM"
	Aadd(aSXBCpos,{"RFYAP"     ,"1"     ,"01"    ,"RE"       ,"Tipos Aviso Prévio"        	,""           		,""           	,"RFY"   			})
	Aadd(aSXBCpos,{"RFYAP"     ,"2"     ,"01"    ,"01"       ,""             				,""             	,""             ,"fTpAvPrevBox()"   })
	Aadd(aSXBCpos,{"RFYAP"     ,"5"     ,"01"    ,""         ,""                            ,""                 ,""             ,"VAR_IXB"  		})

	Aadd(aSXBCpos,{"RFYCAP"     ,"1"     ,"01"    ,"RE"       ,"Tp Cancelam. Av Prev"      	,""           		,""           	,"RFY" 				})
	Aadd(aSXBCpos,{"RFYCAP"     ,"2"     ,"01"    ,"01"       ,""             				,""             	,""             ,"fTpCAPBox()"		})
	Aadd(aSXBCpos,{"RFYCAP"     ,"5"     ,"01"    ,""         ,""                           ,""                 ,""             ,"VAR_IXB"  		})

	
//####################################################
// Criaca indices - SRD
//####################################################
                                                                         
	 aAdd(aSiXCpos,{"SRD","G","RD_FILIAL+RD_MAT+RD_DATARQ+RD_CC+RD_PD"						,"Filial + Matricula + Competencia + Centro de Custo"						,"Filial + Matricula + Competencia + Centro de Custo"					,"Filial + Matricula + Competencia + Centro de Custo"						,"S"     ,"" 			,""     ,"N"})


//#################################################
// CADASTRO DE VERBAS SRV - 
//#################################################

	//SRV- Cadastro de Verbas
	// Criacao das pastas para campos do arquivo SRV
				//  {"XA_ALIAS","XA_ORDEM","XA_DESCRIC"		,"XA_DESCSPA"	,"XA_DESCENG"	,"XA_PROPRI"}
				//-------------------------------------------------------------------------------------------
	aAdd( aSXACpos ,{"SRV"     ,    "D"   ,"eSocial"		, "eSocial"		,"eSocial"    	,"S"        })

	//Consulta: S47 - Consulta padrão "EFD - Tab. Rubricas"
				 //"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"                    ,"XB_DESCSPA"                     	,"XB_DESCENG"                     	,"XB_CONTEM"
    Aadd(aSXBCpos,{"S47"       ,"1"     ,"01"    ,"RE"       ,"Tab. Rubricas"        		,"Tab. Rubricas"					,"Initials Tb."           			,"RCC"   		   				})
	Aadd(aSXBCpos,{"S47"       ,"2"     ,"01"    ,"01"       ,""             				,""             					,""             					,"GP310SXB('S047','COD')"   	})
	Aadd(aSXBCpos,{"S47"       ,"5"     ,"01"    ,""         ,""                            ,""                 				,""             					,"VAR_IXB"  					})

    Aadd(aSXBCpos,{"SRVCP"     ,"1"     ,"01"    ,"RE"       ,"Tp Rubr.Prev.Social"        	,"Tp Rubr.Prev.Social"				,"Soc.Sec.Signtr.Type"           						,"SRV"   		   				})
	Aadd(aSXBCpos,{"SRVCP"     ,"2"     ,"01"    ,"01"       ,""             				,""             					,""             					,"fRetOpcGPE('RV_INCCP')"   	})
	Aadd(aSXBCpos,{"SRVCP"     ,"5"     ,"01"    ,""         ,""                            ,""                 				,""             					,"VAR_IXB"  					})

	Aadd(aSXBCpos,{"SRVRF"     ,"1"     ,"01"    ,"RE"       ,"Tipo Rubrica IRRF"      		,"Tipo Rubrica IRRF" 				,"IRRF Signature Type"           						,"SRV" 							})
	Aadd(aSXBCpos,{"SRVRF"     ,"2"     ,"01"    ,"01"       ,""             				,""             					,""             					,"fRetOpcGPE('RV_INCIRF')"		})
	Aadd(aSXBCpos,{"SRVRF"     ,"5"     ,"01"    ,""         ,""                           	,""                 				,""             					,"VAR_IXB"  	   				})

	Aadd(aSXBCpos,{"SRVFGT"     ,"1"     ,"01"    ,"RE"       ,"Tipo Rubrica FGTS"        	,"Tipo Rubrica FGTS"				,"FGTS Signature Type"            						,"SRV"   		   				})
	Aadd(aSXBCpos,{"SRVFGT"     ,"2"     ,"01"    ,"01"       ,""             				,""             					,""             					,"fRetOpcGPE('RV_INCFGTS')"   	})
	Aadd(aSXBCpos,{"SRVFGT"     ,"5"     ,"01"    ,""         ,""                           ,""                 				,""             					,"VAR_IXB"  	   				})

	Aadd(aSXBCpos,{"SRVSIN"     ,"1"     ,"01"    ,"RE"       ,"Tp. rubrica sindical"      	,"Tp. rubrica sindical"				,"Union Signature Type"            						,"SRV" 						})
	Aadd(aSXBCpos,{"SRVSIN"     ,"2"     ,"01"    ,"01"       ,""             				,""             					,""             					,"fRetOpcGPE('RV_INCSIND')"		})
	Aadd(aSXBCpos,{"SRVSIN"     ,"5"     ,"01"    ,""         ,""                           ,""                 				,""             					,"VAR_IXB"  					})


	//				ARQUIVO	|ORDEM  	|CAMPO       	|TIPO   |TAMANHO			|DEC	|TITULO         	|TITSPA           	|TITENG           	|DESCRIC                    	|DESCSPA                    |DESCENG           	   			|PICTURE 	|VALID             	 				|USADO    	|RELACAO					|F3   		|NIVEL	|RESERV 		|CHECK 		|TRIGGER 	|PROPRI 	|BROWSE 	|VISUAL 	|CONTEXT	|OBRIGAT	|VLDUSER	|X3_CBOX    											|X3_CBOXSPA       							|X3_CBOXENG     										|PICTVAR 	|WHEN      					|INIBRW 	|GRPSXG 	|FOLDER 	|PYME 	|CONDSQL 	|X3_CHKSQL 	|X3_IDXSRV 	|X3_ORTOGRA 	|X3_IDXFLD 	|X3_TELA
	//-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
	aAdd(aSX3Cpos,{"SRV",  	"F1",   	"RV_NATUREZ", 	"C",     4,					0, 		"Natureza", 		"Modalidad",		"Class",			"Natureza da Rubrica",			"Modalidad de la rubrica",	"Initials Class",				"9999",     "fValNatur()",						X3_UOB,    	"",         				"S47",		1,    	X3_UnOB_R,   	"",    		"",     	"S",    	"S",    	"A",   		"R",    	"",  		"",     	"",  													"           ",   										"           ",  										"",      	"",   	   					"",     	"",    		"D",    	"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
	aAdd(aSX3Cpos,{"SRV",  	"F2",   	"RV_INCIRF", 	"C",     2,					0, 		"Cd.Inc. IRRF", 	"Cd.Inc. IRRF",		"IRRF Lv. Cd.",		"Cod. Incidencia IRRF",			"Cod.Incidencia IRRF", 		"IRRF Levy Code",				"99",     	"fValIRRF()",						X3_UOB,    	"",         				"SRVRF",	1,    	X3_UnOB_R,   	"",    		"",     	"S",    	"S",    	"A",   		"R",    	"",  		"",     	"",  													"           ",   										"           ",  										"",      	"!empty(M->RV_NATUREZ)",	"",     	"",    		"D",    	"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
	aAdd(aSX3Cpos,{"SRV",  	"F3",   	"RV_INCFGTS", 	"C",     2,					0, 		"Cd.Inc.FGTS", 		"Cd.Inc.FGTS",		"FGTS Lv. Cd.",		"Cod.Incidencia FGTS",			"Cod.Incidencia Ctr.Prev.", "FGTS Levy Code",				"99",     	"fValIFGTS()",									X3_UOB,    	"",         				"SRVFGT",	1,    	X3_UnOB_R,   	"",    		"",     	"S",    	"S",    	"A",   		"R",    	"",  		"",     	"",  													"           ",   										"           ",  										"",      	"!empty(M->RV_NATUREZ)",	"",     	"",    		"D",    	"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
	aAdd(aSX3Cpos,{"SRV",  	"F4",   	"RV_INCSIND", 	"C",     2,					0, 		"Cd.Inc.SIND.", 	"Cd.Inc.Sind",		"L.U. Inc. Cd",		"Cod.Incidencia Sindical", 		"Cod.Incidencia Sindical",	"Labor Union Incid. Code",		"99",     	"fValISIND()",									X3_UOB,    	"",         				"SRVSIN",	1,    	X3_UnOB_R,   	"",    		"",     	"S",    	"S",    	"A",   		"R",    	"",  		"",     	"",   													"           ",   										"           ",  										"",      	"!empty(M->RV_NATUREZ)",	"",     	"",    		"D",    	"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
	aAdd(aSX3Cpos,{"SRV",  	"F5",   	"RV_INCCP", 	"C",     2,					0, 		"Cd.Inc.CP", 		"Cd.Inc.CP",		"SSC Ind.Cd.",		"Cod.Incidencia Ctr.Prev.",		"Cod.Incidencia Ctr.Prev.", "Soc.Sec. Ctr. Incid. Code",	"99",     	"fValINCCP()",						X3_UOB,    	"",         				"SRVCP",	1,    	X3_UnOB_R,   	"",    		"",     	"S",    	"S",    	"A",   		"R",    	"",  		"",     	"",  													"           ",   										"           ",  										"",      	"!empty(M->RV_NATUREZ)",	"",     	"",    		"D",    	"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
	aAdd(aSX3Cpos,{"SRV",  	"F7",   	"RV_NRPIRRF", 	"C",    20,					0, 		"Nr.Proc.IRRF", 	"No.Proc.IRRF",		"IRRF Proc.No",		"Nr.Processo IRRF",				"No.Proceso IRRF",			"IRRF Process No.",				"@!",     	"",									X3_nU,    	"",         				"",			1,    	X3_nU_R,   	"",    		"",     	"S",    	"S",    	"A",   		"R",    	"",  		"",     	"           ",  										"           ",   										"           ",  										"",      	"",   						"",     	"",    		"D",    	"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
	aAdd(aSX3Cpos,{"SRV",  	"G1",   	"RV_NRPFGTS", 	"C",    20,					0, 		"Nr.Proc.FGTS", 	"No.Proc.FGTS",		"FGTS Proc.No",		"Nr.Processo FGTS",				"No.Proceso FGTS",			"FGTS Process No.",				"@!",     	"",									X3_nU,    	"",         				"",	   		1,    	X3_nU_R,   	"",    		"",     	"S",    	"S",    	"A",   		"R",    	"",  		"",     	"           ",  										"           ",   										"           ",     										"",      	"",   						"",     	"",    		"D",    	"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
	aAdd(aSX3Cpos,{"SRV",  	"G3",   	"RV_NRPSIND", 	"C",    20,					0, 		"Nr.Proc.Sind.", 	"No.Proc.Sind",		"UnionProcNr",		"No.Processo Sindical",			"No Proceso Sindical",		"Labor Union Process Nr",		"@!",     	"",									X3_nU,    	"",         				"",	   		1,    	X3_nU_R,   	"",    		"",     	"S",    	"S",    	"A",   		"R",    	"",  		"",     	"           ",  										"           ",   										"           ",  										"",      	"",   						"",     	"",    		"D",    	"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
	aAdd(aSX3Cpos,{"SRV",  	"G4",   	"RV_TPPROCP", 	"C",     1,					0, 		"Tp.Proc.Prev.", 	"Tp.Proc.Prev",		"S.S.Proc.Tp",		"Tp.Processo Contr.Previd.",	"Tp Proceso Contr.Previd",	"Social Sec Process Tp",		"@!",     	'VAZIO() .OR. Pertence("12")',		X3_nU,    	"",         				"",	   		1,    	X3_nU_R,   	"",    		"",     	"S",    	"S",    	"A",   		"R",    	"",  		"",     	"1=Administrativo;2=Judicial",  						"1=Administrativo;2=Judicial",   						"1=Administrativo;2=Judicial",  						"",      	"",   						"",     	"",    		"D",    	"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )	
	aAdd(aSX3Cpos,{"SRV",  	"G5",   	"RV_NRPROCP", 	"C",    20,					0, 		"Nr.Proc.Prev", 	"No.Proc.Prev",		"S.S.Proc.Nr",		"Nr.Processo Contr.Previd.",	"No.Proceso Contr.Previd", 	"Social Sec Process Nr",		"@!",     	"",									X3_nU,    	"",         				"",			1,    	X3_nU_R,   	"",    		"",     	"S",    	"S",    	"A",   		"R",    	"",  		"",     	"           ",  										"           ",   										"           ",  										"",      	"",   						"",     	"",    		"D",    	"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
	aAdd(aSX3Cpos,{"SRV",  	"G6",   	"RV_EXPROCP", 	"C",     1,					0, 		"Ex.Dec/Sente", 	"Ex.Dec/Sent",		"Dec/Sent Ex.",		"Extensão Decisão/Sentença",	"Extens.Decision/Sentencia","Decision/Sentence Exten.",		"9",     	'VAZIO() .OR. Pertence("12")',		X3_nU,    	"",         				"",			1,    	X3_nU_R,   	"",    		"",     	"S",    	"S",    	"A",   		"R",    	"",  		"",     	"1=Contrib. Patronais;2=Contrib. Patronais + Segurados","1=Contrib.Empleador;2=Contrib.Empleador + Segurados",  "1=Employer Contr.;2=Employer Contrib. + Insured",		"",      	"",   						"",     	"",    		"D",    	"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
	
	aAdd(aSX3Cpos,{"SRV",	"G8",		"RV_INFDED"	,	"C",	 1,					0,		"Verba Inf De",		"Verba Inf De",		"Verba Inf De",		"Tp de Verba Informat Dedutora","Tp de Verba Informat Dedutora","Tp de Verba Informat Dedutora","@!",		"VAZIO() .OR. Pertence ('12')",		X3_UOB ,	"",	""		,1 ,X3_UnOB_R	,""  ,"" ,"S" ,"N","A"  ,"R"  ,"N" ,""   ,"1=Sim;2=Não"	,"1=Si;2=No","1=Yes;2=No"	,"" ,"M->RV_TIPOCOD=='3'"  						,"" ,"","D","S"})
//retirar os campos da Tabela de Verbas
	If (SX3->(dbSeek("RV_TPPIRRF"))) .AND. X3USO(SX3->X3_USADO)
		fEncCMPUpdField("SX3",2,"RV_TPPIRRF"   ,"X3_USADO"	, X3_nU)
		fEncCMPUpdField("SX3",2,"RV_TPPIRRF"   ,"X3_RESERV"	, X3_nU_R)
	EndIf
	If (SX3->(dbSeek("RV_TPPFGTS"))) .AND. X3USO(SX3->X3_USADO)
		fEncCMPUpdField("SX3",2,"RV_TPPFGTS"   ,"X3_USADO"	, X3_nU)
		fEncCMPUpdField("SX3",2,"RV_TPPFGTS"   ,"X3_RESERV"	, X3_nU_R)
	EndIf                   
	If (SX3->(dbSeek("RV_TPPSIND"))) .AND. X3USO(SX3->X3_USADO)
		fEncCMPUpdField("SX3",2,"RV_TPPSIND"   ,"X3_USADO"	, X3_nU)
		fEncCMPUpdField("SX3",2,"RV_TPPSIND"   ,"X3_RESERV"	, X3_nU_R)
	EndIf 
	//===AJUSTE SOLICITADO PARA VERSÃO FUTURA, POR ESTE MOTIVO ESTÁ COMENTADO
	/*If (SX3->(dbSeek("RV_NRPIRRF"))) .AND. X3USO(SX3->X3_USADO)
		fEncCMPUpdField("SX3",2,"RV_NRPIRRF"   ,"X3_USADO"	, X3_nU)
		fEncCMPUpdField("SX3",2,"RV_NRPIRRF"   ,"X3_RESERV"	, X3_nU_R)
	EndIf 
	If (SX3->(dbSeek("RV_NRPFGST"))) .AND. X3USO(SX3->X3_USADO)
		fEncCMPUpdField("SX3",2,"RV_NRPFGST"   ,"X3_USADO"	, X3_nU)
		fEncCMPUpdField("SX3",2,"RV_NRPFGST"   ,"X3_RESERV"	, X3_nU_R)
	EndIf
	If (SX3->(dbSeek("RV_NRPSIND"))) .AND. X3USO(SX3->X3_USADO)
		fEncCMPUpdField("SX3",2,"RV_NRPSIND"   ,"X3_USADO"	, X3_nU)
		fEncCMPUpdField("SX3",2,"RV_NRPSIND"   ,"X3_RESERV"	, X3_nU_R)
	EndIf                 
	If (SX3->(dbSeek("RV_TPPROCP"))) .AND. X3USO(SX3->X3_USADO)
		fEncCMPUpdField("SX3",2,"RV_TPPROCP"   ,"X3_USADO"	, X3_nU)
		fEncCMPUpdField("SX3",2,"RV_TPPROCP"   ,"X3_RESERV"	, X3_nU_R)
	EndIf  
	
	If (SX3->(dbSeek("RV_NRPRPCP"))) .AND. X3USO(SX3->X3_USADO)
		fEncCMPUpdField("SX3",2,"RV_NRPRPCP"   ,"X3_USADO"	, X3_nU)
		fEncCMPUpdField("SX3",2,"RV_NRPRPCP"   ,"X3_RESERV"	, X3_nU_R)
	EndIf  
	
	If (SX3->(dbSeek("RV_EXPROCP"))) .AND. X3USO(SX3->X3_USADO)
		fEncCMPUpdField("SX3",2,"RV_EXPROCP"   ,"X3_USADO"	, X3_nU)
		fEncCMPUpdField("SX3",2,"RV_EXPROCP"   ,"X3_RESERV"	, X3_nU_R)
	EndIf  */
		If (SX3->(dbSeek("RA_HOPARC"))) .AND. X3USO(SX3->X3_USADO)
		fEncCMPUpdField("SX3",2,"RA_HOPARC"   ,"X3_USADO"	, X3_nU)
		fEncCMPUpdField("SX3",2,"RA_HOPARC"   ,"X3_RESERV"	, X3_nU_R)
	EndIf  
	If (SX3->(dbSeek("RA_NJUD14"))) .AND. X3USO(SX3->X3_USADO)
		fEncCMPUpdField("SX3",2,"RA_NJUD14"   ,"X3_USADO"	, X3_nU)
	EndIf 
	
	If (SX3->(dbSeek("RA_TPPREVI"))) .AND. X3USO(SX3->X3_USADO)
		fEncCMPUpdField("SX3",2,"RA_TPPREVI"   ,"X3_USADO"	, X3_iUOB)
	EndIf 
	If (SX3->(dbSeek("RA_TPJORNA"))) .AND. X3USO(SX3->X3_USADO)
		fEncCMPUpdField("SX3",2,"RA_TPJORNA"   ,"X3_USADO"	, X3_iUOB)
	EndIf 



	
	
// fim 	



//#################################################
// CADATROS DE AFASTAMENTOS  Tab SR8 - FASE 1
//#################################################

	//SR8- Cadastro de Afastamentos
	//				ARQUIVO	|ORDEM  	|CAMPO       	|TIPO   |TAMANHO			|DEC	|TITULO         	|TITSPA           	|TITENG           	|DESCRIC                    	|DESCSPA                    |DESCENG           	   			|PICTURE 					|VALID             	 															|USADO    	|RELACAO					|F3   		|NIVEL	|RESERV 		|CHECK 		|TRIGGER 	|PROPRI 	|BROWSE 	|VISUAL 	|CONTEXT	|OBRIGAT	|VLDUSER	|X3_CBOX    															|X3_CBOXSPA       															|X3_CBOXENG     									   							|PICTVAR 	|WHEN      					|INIBRW 	|GRPSXG 	|FOLDER 	|PYME 	|CONDSQL 	|X3_CHKSQL 	|X3_IDXSRV 	|X3_ORTOGRA 	|X3_IDXFLD 	|X3_TELA
	//------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
 	aAdd(aSX3Cpos,{"SR8",  	"56",   	"R8_TPEFD", 	"C",     2,					0, 		"Cd.Mtv.AFST.", 	"Cod.Mtv.Licen",	"L.R.Cd.",			"Cod Motivo Afastamento",		"Cod.Motivo Licencia",		"Leave Reason Code",			"@!",     					"fEfdREGRA() .and. (Vazio() .OR. ValidRCC('S048',M->R8_TPEFD,1,2))",			X3_UOB,    	"",         				"S48",		1,    	X3_UnOB_R,   	"",    		"",     	"S",    	"S",    	"A",   		"R",    	"",  		"",     	"",  																	"",              															"",             																"",      	"",							"",     	"",    		"",    		"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
	aAdd(aSX3Cpos,{"SR8",  	"57",   	"R8_TIPOAT", 	"C",     1,					0, 		"Tp Ac Trâns.", 	"Tp.Ac.Trans",		"Traff.Ac.Tp.",		"Tipo Afast. Acid.Trânsito",	"Tipo licen.accid.transito","Traffic.Accid.L.Reason",		"@!",     					"fEfdREGRA() .and. (VAZIO() .OR. (Pertence('123 ')))"		,					X3_UOB,    	"",         				"",			1,    	X3_UnOB_R,   	"",    		"",     	"S",    	"N",    	"A",   		"R",    	"",  		"",     	"1=Atropelamento;2=Colisão;3=Outros;",  								"1=Atropello;2=Colision;3=Otros;",											"1=Running Over;2=Collision;3=Others",											"",      	"",							"",     	"",    		"",    		"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
	aAdd(aSX3Cpos,{"SR8",  	"59",   	"R8_NMMED", 	"C",    80,					0, 		"Nm Emitente", 		"Nm Emitente",		"Nm Emitente",		"Nome do Emitente",				"Nombre del medico",		"Doctor Name",					"@!",     					"",						                    									X3_UOB,    	"",         				"",			1,    	X3_UnOB_R,   	"",    		"",     	"S",    	"S",    	"A",   		"R",    	"",  		"",     	"",  																	"",              															"",             																"",      	"fGP240Edit()",				"",     	"",    		"",    		"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
	aAdd(aSX3Cpos,{"SR8",  	"60",   	"R8_CRMMED", 	"C",     8,					0, 		"Insc Emitent", 	"Insc Emitent",		"Insc Emitent",		"Inscrição do Emitente",		"Inscrição do Emitente",	"Inscrição do Emitente",		"@!",     					"",		           						        			   					X3_UOB,    	"",         				"",			1,    	X3_UnOB_R,   	"",    		"",     	"S",    	"S",    	"A",   		"R",    	"",  		"",     	"",  																	"",              															"",             																"",      	"fGP240Edit()",				"",     	"",    		"",    		"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
	aAdd(aSX3Cpos,{"SR8",  	"61",   	"R8_UFCRM", 	"C",     2,					0, 		"Cod. UF", 			"Cod.E/P/R",		"FU Code"			,"Cód. Unidade da Federação"	,	"Cod.Est/Prov/Reg"			,"Federation Unit Code"		    ,	"@!",	'VAZIO() .OR. ExistCpo("SX5","12"+M->R8_UFCRM)', X3_UOB,    	"",         				"12",		1,    	X3_UnOB_R,   	"",    		"",     	"S",    	"S",    	"A",   		"R",    	"",  		"",     	"",  																	"",              						   									"",             																"",      	"fGP240Edit()",				"",     	"",    		"",    		"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
	aAdd(aSX3Cpos,{"SR8",  	"62",   	"R8_CNPJCES", 	"C",    14,					0, 		"CNPJ Cession",		"RNPJ Cesion.",		"Transf.CNPJ",		"CNPJ do Cessionário",			"RNPJ del cesionario",		"Transferee CNPJ",				"@R 99.999.999/9999-99",    "",  															    			X3_UOB,    	"",         				"",			1,    	X3_UnOB_R,   	"",    		"",     	"S",    	"N",    	"A",   		"R",    	"",  		"",     	"",  																	"",              															"",             																"",      	"fGP240Edit()",				"",     	"",    		"",    		"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
	aAdd(aSX3Cpos,{"SR8",  	"63",   	"R8_TPCES", 	"C",     1,					0, 		"Tp Ônus Cess",		"Tp.Costo CE",		"Tr.Burd.Tp",		"Tipo Ônus da Cessão",			"Tipo costo de cesion",		"Transfer Burden Type",			"9",     					"fEfdREGRA() .and. (VAZIO() .OR. (Pertence('123 ')))",   		  		   		X3_UOB,    	"",         				"",			1,    	X3_UnOB_R,   	"",    		"",     	"S",    	"N",    	"A",   		"R",    	"",  		"",     	"1=Ônus do Cedente;2=Ônus do Cessionário;3=Ônus do Cedente e Cessionário;","1=Ônus do Cedente;2=Ônus do Cessionário;3=Ônus do Cedente e Cessionário;" ,"1=Ônus do Cedente;2=Ônus do Cessionário;3=Ônus do Cedente e Cessionário;",  "",      	""			,				"",     	"",    		"",    		"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
	aAdd(aSX3Cpos,{"SR8",  	"64",   	"R8_CNPJSIN", 	"C",    14,					0, 		"CNPJ Sindica", 	"RNPJ Sindic.",		"Union CNPJ",		"CNPJ do Sindicato",			"RNPJ del Sindicato",		"Union CNPJ",					"@R 99.999.999/9999-99",    ""																,      			X3_UOB,    	"",         				"",			1,    	X3_UnOB_R,   	"",    		"",     	"S",    	"N",    	"A",   		"R",    	"",  		"",     	"",  																	"",              															"",             																"",      	"fGP240Edit()",				"",     	"",    		"",    		"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
	aAdd(aSX3Cpos,{"SR8",  	"65",   	"R8_TPSIND ", 	"C",     1,					0, 		"Tp Ônus Sind", 	"Tp.Costo Sin",		"Union B.Tp",		"Tipo Ônus Rem. Sindicato", 	"Tipo costo rem.sindicato",	"Union Burden Type",			"9",					    "fEfdREGRA() .and. (VAZIO() .OR. (Pertence('123 ')))",    						X3_UOB,    	"",         				"",			1,    	X3_UnOB_R,   	"",    		"",     	"S",    	"N",    	"A",   		"R",    	"",  		"",     	"1=Ônus Empregador;2=Ônus Sindicato;3=Dif.Salarial paga pelo Sindicato;"  ,"1=Ônus Empregador;2=Ônus Sindicato;3=Dif.Salarial paga pelo Sindicato;"	  ,"1=Ônus Empregador;2=Ônus Sindicato;3=Dif.Salarial paga pelo Sindicato;",  "",      	""			,				"",     	"",    		"",    		"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
	
	//CAMPOS PARA CONTROLE DE 
	aAdd(aSX3Cpos,{"SR8",  	"66",   	"R8_ORIGALT", 	"C",     1,					0, 		"Orig Alterac"	, 	"Cambio Origen"	,	"Change origin"		,	"Origem da Alteracao"		, 	"Tipo costo rem.sindicato"	,	"Union Burden Type"			,	"9",	"",    						X3_UOB,    	"",         				"",			1,    	X3_UnOB_R,   	"",    		"",     	"S",    	"N",    	"A",   		"R",    	"",  		"",     	"1=Por iniciativa do empregador;2=Revisao Administrativa;3=Determinacao Judicial;"  ,"1 = Por iniciativa del empleador, 2 = Revisión Administrativa, 3 = Determinación Judicial"	  ,"1=At the initiative of the employer,2=Administrative Review,3=Judicial Determinatio",  "",      	""			,				"",     	"",    		"",    		"S",  	"",      	"",        					"N",			"N",			"N",		""     } )
	aAdd(aSX3Cpos,{"SR8",  	"67",   	"R8_IDEOC", 	"C",     1,					0, 		"Org.Classe  "	, 	"Org. Clase"	,	"Class Ent."		,	"Organismo de clase      "		, 	"Organismo de clase"	,	"Class Entity "				,	"9",	'Vazio() .Or. Pertence("12")',    						X3_UOB,    	"",         				"",			1,    	X3_UnOB_R,   	"",    		"",     	"S",    	"N",    	"A",   		"R",    	"",  		"",     	"1=CRM;2=CRO;"  ,"1=CRM;2=CRO;"	  ,"1=CRM;2=CRO",  "",      	"fGP240Edit()"			,				"",     	"",    		"",    		"S",  	"",      	"",        	"N",       	"N",        	"N",       	""     } )
	aAdd(aSX3Cpos,{"SR8",  	"68",   	"R8_NRPRCJU", 	"C",     20,				0, 		"Processo Jud"	, 	"Proceso Jud"	,	"Judicial Process"	,	"Nr. Processo Judicial"		, 	"Nr. Proceso Judicial"		,	"Nb Judicial Process"		,	"@!",	"",    						X3_UOB,    	"",         				"",			1,    	X3_UnOB_R,   	"",    		"",     	"S",    	"N",    	"A",   		"R",    	"",  		"",     	""  ,""	  ,"",  "",      	""			,				"",     	"",    		"",    		"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
	aAdd(aSX3Cpos,{"SR8",  	"69",   	"R8_TPEFDAN", 	"C",     2,					0, 		"Mot Anterior"	, 	"Mot Anterior"	,	"Mot Previous"		,	"Cod Motiv Afastamento Ant"	, 	"Cod Motivo Separación Ant"	,	"Ant Motive Code"			,	"@!",	"",    						X3_UOB,    	"",         				"",			1,    	X3_UnOB_R,   	"",    		"",     	"S",    	"N",    	"V",   		"R",    	"",  		"",     	""  ,""	  ,"",  "",      	""			,				"",     	"",    		"",    		"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
	aAdd(aSX3Cpos,{"SR8",  	"70",   	"R8_EFDRETR", 	"C",     1,					0, 		"Info Retroat"	, 	"Info Retreat"	,	"Info Retroat"		,	"Efeito Retroativo Afastam"	, 	"Efeito Retroativo Afastam"	,	"Retroactive effect away"	,	"9",	"",    						X3_UOB,    	"",         				"",			1,    	X3_UnOB_R,   	"",    		"",     	"S",    	"N",    	"A",   		"R",    	"",  		"",     	"1=Sim;2=Nao;"  ,"1=Si;2=No;"	  ,"1=Yes;2=No;",  "",      	""			,				"",     	"",    		"",    		"S",  	"",      	"",        	"N",       	"N",        	"N",       	""     } )
	aAdd(aSX3Cpos,{"SR8",  	"71",  		"R8_INTGTAF", 	"D",     8,					0, 		"Integ TAF"		, 	"Integ TAF"		,	"Integ TAF"			,	"Integrado com TAF"			, 	"Integrado con TAF"			,	"Integrated with TAF"		,	"@!",	"",    						X3_UOB,    	"",         				"",			1,    	X3_UnOnB_R,   	"",    		"",     	"S",    	"N",    	"V",   		"R",    	"",  		"",     	""  ,""	  ,"",  "",      	""			,				"",     	"",    		"",    		"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
	fEncCMPUpdField("SX3",2,"R8_CID","X3_VALID",'VAZIO() .OR. ExistCpo( "TMR", M->R8_CID )' )
	If (SX3->(dbSeek("R8_OBSTPA")) .AND. X3USO(SX3->X3_USADO))
		fEncCMPUpdField("SX3",2,"R8_OBSTPA"   ,"X3_USADO"	, X3_nU)
		fEncCMPUpdField("SX3",2,"R8_OBSTPA"   ,"X3_RESERV"	, X3_nU_R)
	EndIf


   	//              {"X9_DOM"	,"X9_IDENT"	,"X9_CDOM"	,"X9_EXPDOM","X9_EXPCDOM"	,"X9_PROPRI","X9_LIGDOM","X9_LIGCDOM","X9_CONDSQL","X9_USEFIL","X9_ENABLE"	,"X9_VINFIL"	,"X9_CHVFOR"}
	aAdd( aSX9Cpos ,{"SR8"   	,"008"		,"TMR"		,"TMR_CID"	,"R8_CID"		,"S"		,"1"		,"N"		 ,""		  ,"N"		  ,"S"			,"N"    		,"N"})

	//Consulta: S48 - Consulta padrão "Motivos de Afastamento Temporário"
				 //"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"                    ,"XB_DESCSPA"                     	,"XB_DESCENG"                     	,"XB_CONTEM"
	Aadd(aSXBCpos,{"S48"     ,"1"     ,"01"    ,"DB"       ,"Afastamentos"           		,""           						,""           					 	,"RCC"                          })
	Aadd(aSXBCpos,{"S48"     ,"2"     ,"01"    ,"01"       ,"Codigo + Descrição"            ,"Codigo + Descripc."             	,"Code + Description"             	,""                             })
	Aadd(aSXBCpos,{"S48"     ,"4"     ,"01"    ,"01"       ,"Codigo"                        ,"Codigo"                         	,"Code"                           	,"SUBSTR(RCC->RCC_CONTEU,1,2)"  })
	Aadd(aSXBCpos,{"S48"     ,"4"     ,"01"    ,"02"       ,"Descricao"                     ,"Descripcion"                    	,"Description"                    	,"SUBSTR(RCC->RCC_CONTEU,3,200)"})
	Aadd(aSXBCpos,{"S48"     ,"5"     ,"01"    ,""         ,""                              ,""                               	,""                               	,"SUBSTR(RCC->RCC_CONTEU,1,2)"  })
	Aadd(aSXBCpos,{"S48"     ,"6"     ,"01"    ,""         ,""                              ,""                               	,""                               	,'RCC->RCC_CODIGO = "S048"'     })


//###############################################
// ACORDO COLETIVO RHH
//###############################################
	//             "ARQ","ORD"	,"CAMPO"  		,"TP","TAM","Dec"	,"TITULO"   	,"TITSPA"    		,"TITENG"     	,"DESCRIC"           ,"DESCSPA"       		,"DESCENG"             ,"PIC"  	,"VALID"	,"USADO","RELACAO" ,"F3"	,NL,RESERV   	,CHK ,TRG,PRP ,BRW,VISL ,CTXT ,OBR ,VUSER,CBOX"	,"CBOXSPA"	, CBOXENG 	,PC	,WHEN	,IBW,SXG,Fd,PYME   ,"CONDSQL"   ,"CHKSQL"}
	aAdd(aSX3Cpos,{"RHH","32"	,"RHH_DTACOR"	,"D" ,8 	,0 		,"Data Acordo"	,"Data Acordo"		,"Data Acordo","Data Acordo Coletivo","Data Acordo Coletivo","Data Acordo Coletivo",""       ,"" 		,X3_UOB ,""      	,""		,1 ,X3_UnOB_R	,""  ,"" ,"S" ,"N","A"  ,"R"  ,"N" ,""   ,""	,""			,""			,"" ,""  	,"" ,"","","S"} )

	//				X1_GRUPO;X1_ORDEM	;X1_PERGUNT						;X1_PERSPA						;X1_PERENG					;X1_VARIAVL;X1_TP	;X1_TAMANHO				;X1_DECIMAL ,X1_PRESEL 	, X1_GSC,X1_VALID		, X1_VAR01	, X1_DEF01	, X1_DEFSPA1, X1_DEFENG1, X1_CNT01 	, X1_VAR02	, X1_DEF02	, "X1_DEFSPA2", X1_DEFENG2, X1_CNT02,X1_VAR03, X1_DEF03 , X1_DEFSPA3 , X1_DEFENG3,X1_CNT03,X1_VAR04,X1_DEF04,X1_DEFSPA4,X1_DEFENG4,X1_CNT04,X1_VAR05,X1_DEF05, X1_DEFSPA5, X1_DEFENG5,X1_CNT05		,X1_F3 ,X1_PYME,X1_GRPSXG, "X1_HELP" , X1_PICTURE
	Aadd( aSX1Cpos,{"GPCR07    " ,"01"	,"Data De (MMAAAA) ?"           ,"¿De Fecha  (MMAAAA) ?"        ,"From Date  (MMYYYY) ?"      ,"mv_ch1"	,"C"	   ,06        			,0         ,0        ,"G"      ,""  			,"mv_par01"	,""         ,""         ,""        	,"" 		,"" 		, "" 	  	, "" 	      , "" 	  		, ""	, ""  		, "" 	  , "" 	  		, "" 	  , ""  	, ""	  , ""		, ""	  	, "" 	  , ""		, ""	  , "" 	, "" 	  	, "" 	  	, "" 	   	, "" 	,"S" 	  , ""    ,".GPCR0101." , "" 	  } )
	Aadd( aSX1Cpos,{"GPCR07    " ,"02" 	,"Data Ate(MMAAAA) ?"           ,"¿A Fecha (MMAAAA) ?"          ,"To Date    (MMYYYY) ?"      ,"mv_ch2"	,"C"       ,06        			,0         ,0        ,"G"      ,"" 			,"mv_par02"	,""         ,""         ,""         ,""         ,"" 		, "" 	  	, "" 	      , "" 	  		, ""	, ""  		, "" 	  , "" 	  		, "" 	  , ""  	, ""	  , ""		, ""		, "" 	  , ""		, ""	  , "" 	, ""		, "" 	  	, "" 	   	, "" 	,"S" 	  , ""    ,".GPCR0102." , "" 	  } )
	Aadd( aSX1Cpos,{"GPCR07    " ,"03" 	,"Indice ?"                     ,"¿Indice ?"                    ,"Index ? "                   ,"mv_ch3"	,"N"       ,01        			,0         ,2        ,"C"      ,"" 			,"mv_par03"	,"Mensal"   ,"Mensual"  ,"Monthly"  ,""         ,""         ,"Unico"    ,"Unico"      ,"Single"   	,""  	,""         , "" 	  , "" 	  		, "" 	  ,"" 		, "" 	  , "" 		, "" 	  	, "" 	  ,"" 		, "" 	  , "" 	, "" 	  	,""           ,""    	,""     ,"S"      ,""     ,".GPCR0103." , "" 	  } )
	Aadd( aSX1Cpos,{"GPCR07    " ,"04" 	,"Filial De ?"                  ,"¿De Sucursal ?"               ,"From Branch ?"              ,"mv_ch4"	,"C"       ,FWGETTAMFILIAL 		,0         ,0        ,"G"      ,"" 			,"mv_par04"	,""         ,""         ,""         ,""         ,""         ,""         ,""           ,""         	,""  	,""         , "" 	  , "" 	  		, "" 	  ,""		, "" 	  , "" 		, "" 	  	, "" 	  ,""		, "" 	  , "" 	, "" 	  	,""          ,""	   	,"XM0"  ,"S"      ,"033"  ,".RHFILDE."    , "" 	  } )
	Aadd( aSX1Cpos,{"GPCR07    " ,"05" 	,"Filial Ate ?"                 ,"¿A Sucursal ?"                ,"To Branch ?"                ,"mv_ch5"	,"C"       ,FWGETTAMFILIAL    	,0         ,0        ,"G"      ,"" 	 		,"mv_par05" ,""         ,""         ,""         ,""         ,""         ,""         ,""           ,""         	,""  	,""         , "" 	  , "" 	  		, "" 	  ,""		, "" 	  , "" 		, "" 	  	, "" 	  ,""		, "" 	  , "" 	, "" 	  	,""          ,""	   	,"XM0"  ,"S"      ,"033"  ,".RHFILAT."    ,"" 	  } )
	Aadd( aSX1Cpos,{"GPCR07    " ,"06" 	,"Centro de Custo De ?"         ,"¿De Centro de Costo ?"        ,"From Cost Center ?"         ,"mv_ch6"	,"C"       ,TAMSX3("RA_CC")[1] 	,0         ,0        ,"G"      ,""  			,"mv_par06" ,""         ,""         ,""         ,""         ,""         ,""         ,""           ,""         	,""  	,""         , "" 	  , "" 	  		, "" 	  ,""		, "" 	  , "" 		, "" 	  	, "" 	  ,""		, "" 	  , "" 	, "" 	  	,""          ,""     	,"CTT"  ,"S"      ,"004"  ,".RHCCDE."     ,"" 	  } )
	Aadd( aSX1Cpos,{"GPCR07    " ,"07" 	,"Centro de Custo Ate ?"        ,"¿A Centro de Costo ?"         ,"To Cost Center ?"           ,"mv_ch7"	,"C"       ,TAMSX3("RA_CC")[1]	,0         ,0        ,"G"      ,""			,"mv_par07" ,""         ,""         ,""         ,""         ,""         ,""         ,""           ,""         	,""  	,""         , "" 	  , "" 	  		, "" 	  ,""		, "" 	  , "" 		, "" 	  	, "" 	  ,""		, "" 	  , "" 	, "" 	  	,""          ,""		,"CTT"  ,"S"      ,"004"  ,".RHCCAT."     ,"" 	  } )
	Aadd( aSX1Cpos,{"GPCR07    " ,"08" 	,"Matricula De ?"               ,"¿De Matricula ?"              ,"From Registration ?"        ,"mv_ch8"	,"C"       ,06        			,0         ,0        ,"G"      ,"" 			,"mv_par08" ,""         ,""         ,""         ,""         ,""         ,""         ,""           ,""         	,""  	,""         , "" 	  , "" 	  		, "" 	  ,""		, "" 	  , "" 		, "" 	  	, "" 	  ,""		, "" 	  , "" 	, "" 	  	,""          ,""		,"SRA"  ,"S"      ,""     ,".RHMATD."     ,"" 	  } )
	Aadd( aSX1Cpos,{"GPCR07    " ,"09" 	,"Matricula Ate ?"              ,"¿A Matricula ?"               ,"To Registration ?"          ,"mv_ch9"	,"C"       ,06        			,0         ,0        ,"G"      ,""			,"mv_par09" ,""         ,""         ,""         ,""         ,""         ,""         ,""           ,""         	,""  	,""         , "" 	  , "" 	  		, "" 	  ,""		, "" 	  , "" 		, "" 	  	, "" 	  ,""		, "" 	  , "" 	, "" 	  	,""          ,""		,"SRA"  ,"S"      ,""     ,".RHMATA."     ,"" 	  } )
	Aadd( aSX1Cpos,{"GPCR07    " ,"10" 	,"Nome De ?"                    ,"¿De Nombre ?"                 ,"From Name ?"                ,"mv_ch0"	,"C"       ,30        			,0         ,0        ,"G"      , "" 	  		,"mv_par10" ,""         ,""         ,""         ,""         ,""         ,""         ,""           ,""         	,""  	,""         , "" 	  , "" 	  		, "" 	  ,""		, "" 	  , "" 		, "" 	  	, "" 	  ,""		, "" 	  , "" 	, "" 	  	,""          ,""		,""     ,"S"      ,""     ,".RHNOMED."    ,"" 	  } )
	Aadd( aSX1Cpos,{"GPCR07    " ,"11" 	,"Nome Ate ?"                   ,"¿A Nombre ?"                  ,"To Name ?"                  ,"mv_cha"	,"C"       ,30        			,0         ,0        ,"G"      , "" 	  		,"mv_par11" ,""         ,""         ,""         ,""         ,""         ,""         ,""           ,""         	,""  	,""         , "" 	  , "" 	  		, "" 	  ,""		, "" 	  , "" 		, "" 	  	, "" 	  ,""		, "" 	  , "" 	, "" 	  	,""          ,""		,""     ,"S"      ,""     ,".RHNOMEA."    ,"" 	  } )
	Aadd( aSX1Cpos,{"GPCR07    " ,"12" 	,"Situações ?"                  ,"¿Situaciones ?"               ,"Status ?"                   ,"mv_chb"	,"C"       ,05        			,0         ,0        ,"G"      ,"fSituacao" 	,"mv_par12" ,""         ,""         ,""         ,""         ,""         ,""         ,""           ,""         	,""  	,""         , "" 	  , "" 	  		, "" 	  ,""		, "" 	  , "" 		, "" 	  	, "" 	  ,""		, "" 	  , "" 	, "" 	  	,""          ,""		,""     ,"S"      ,""     ,".RHSITUA."    ,"" 	  } )
	Aadd( aSX1Cpos,{"GPCR07    " ,"13" 	,"Categorias ?"                 ,"¿Categorias ?"                ,"Categories ?"               ,"mv_chc"	,"C"       ,15        			,0         ,0        ,"G"      ,"fCategoria"	,"mv_par13" ,""         ,""         ,""         ,""         ,""         ,""         ,""           ,""         	,""  	,""         , "" 	  , "" 	  		, "" 	  ,""		, "" 	  , "" 		, "" 	  	, "" 	  ,""		, "" 	  , "" 	, "" 	  	,""          ,""		,""     ,"S"      ,""     ,".RHCATEG."    ,"" 	  } )
	Aadd( aSX1Cpos,{"GPCR07    " ,"14" 	,"Tipo Aumento ?"               ,"¿Tipo Aumento ?"              ,"Raise Type ?"               ,"mv_chd"	,"C"       ,03        			,0         ,0        ,"G"      ,"fTipAumen" 	,"mv_par14" ,""         ,""         ,""         ,""         ,""         ,""         ,""           ,""         	,""  	,""         , "" 	  , "" 	  		, "" 	  ,""		, "" 	  , "" 		, "" 	  	, "" 	  ,""		, "" 	  , "" 	, "" 	  	,""          ,""		,""     ,"S"      ,""     ,".GPCR0114."   ,"" 	  } )
	Aadd( aSX1Cpos,{"GPCR07    " ,"15" 	,"Sindicato ?"                  ,"¿Sindicato ?"                 ,"Labor Union ?"              ,"MV_CHE"	,"C"       ,02        			,0         ,0        ,"G"      , "" 	  		,"mv_par15" ,""         ,""         ,""         ,""         ,""         ,""         ,""           ,""         	,""  	,""         , "" 	  , "" 	  		, "" 	  ,""		, "" 	  , "" 		, "" 	  	, "" 	  ,""		, "" 	  , "" 	, "" 	  	,""          ,""		,"RCE"  ,"S"      ,""     ,".GPCR0115."   ,"" 	  } )
	Aadd( aSX1Cpos,{"GPCR07    " ,"16" 	,"Data Acordo Coletivo ?" 		,"Data Acordo Coletivo ?"	 	,"Data Acordo Coletivo " 	  ,"MV_CHF","D"        ,08	      			,0         ,0	   	   ,"G"      ,"NAOVAZIO()" 	,"mv_par16" , "" 	  	,"" 		, "" 	  	,"" 		,"" 		, "" 	  	, "" 	     , "" 	  	  	,""		,"" 	 	, "" 	  , "" 	  		, "" 	  , "" 		, ""	  , ""		, ""		, "" 	  ,""	  	, ""	  , "" 	, "" 	  	, "" 	  	, "" 	 	, "" 	,"S" 	  ,""	  ,".GPCR0716."   , "" 	  } )
	Aadd( aSX1Cpos,{"GPCR07    " ,"17" 	,"Criterio de Arredond. ?"      ,"¿Criterio de Redondeo ?"      ,"Round Off Criterion ?"      ,"MV_CHG","N"        ,01        			,0         ,1        ,"C"      , "" 	  		,"mv_par17" ,"Nao"      ,"No"       ,"No"       ,""         ,""         ,"Padrao"   ,"Estandar"   ,"Standard" 	,""  	,""         ,"Acima"  ,"Para mas"	,"Above"  ,""	    , "" 	  , "" 		, ""	  	, "" 	  ,""		, "" 	  , "" 	, "" 		,""          ,""		,""     ,"S"      ,""	  ,".GPCR0116."	 ,""	  } )
	Aadd( aSX1Cpos,{"GPCR07    " ,"18" 	,"Arredonda em R$ ?"            ,"¿Redondea R$ ?"               ,"Round Off in R$ ?"          ,"MV_CHH","N"        ,12        			,2         ,0        ,"G"      , "" 			,"mv_par18" ,""         ,""         ,""         ,""         ,""         ,""         ,""           ,""         	,""  	,""         , "" 	  , "" 	  		, "" 	  ,""		, "" 	  , "" 		, "" 		, "" 	  ,""		, "" 	  , "" 	, "" 		,""          ,""		,""     ,"S"      ,""     ,".GPCR0117."	 ,"" 	  } )
	Aadd( aSX1Cpos,{"GPCR07    " ,"19" 	,"Proporc.a Admissao ?"         ,"¿Proporc.a Admision ?"        ,"Proportional to admission ?","MV_CHI","N"        ,01        			,0         ,1        ,"C"      , "" 			,"mv_par19" ,"Nao"      ,"No"       ,"No"       ,""         ,""         ,"Sim"      ,"Si"         ,"Yes"      	,""  	,""         , "" 	  , "" 	  		, "" 	  ,""		, "" 	  , "" 		, "" 		, "" 	  ,""		, "" 	  , "" 	, "" 		,""          ,""		,""     ,"S"      ,""     ,".GPCR0118."	 ,"" 	  } )
	Aadd( aSX1Cpos,{"GPCR07    " ,"20" 	,"No Meses p/Admissao Proporc.?","¿Nº Meses p/Admision Proporc.","Nbr.months for prop. addm.?","MV_CHJ","C"        ,02        			,0         ,0        ,"G"      , "" 			,"mv_par20" ,""         ,""         ,""         ,""         ,""         ,""         ,""           ,""         	,""  	,""         , "" 	  , "" 	  		, "" 	  ,""		, "" 	  , "" 		, "" 		, "" 	  ,""		, "" 	  , "" 	, "" 		,""          ,""		,""     ,"S"      ,""     ,".GPCR0119."	 ,"" 	  } )
	Aadd( aSX1Cpos,{"GPCR07    " ,"21" 	,"Calcular Semanalistas ?"      ,"¿Semana ?"                    ,"Calculate week workers ?"   ,"MV_CHK","C"        ,01        			,0         ,1        ,"C"      , "" 			,"mv_par21" ,"Nao"      ,"No"       ,"No"       ,""         ,""         ,"Sim"      ,"Si"         ,"Yes"      	,""  	,""         , "" 	  , "" 	  		, "" 	  ,""		, "" 	  , "" 		, "" 		, "" 	  ,""		, "" 	  , "" 	, "" 		,""          ,""		,""     ,"S"      ,""     ,".GPCR0120."	 ,"" 	  } )
	Aadd( aSX1Cpos,{"GPCR07    " ,"22" 	,"Piso Salarial ?"              ,"¿Piso Salarial ?"             ,"Minimum salary ?"           ,"MV_CHL","N"        ,12        			,2         ,0        ,"G"      , "" 			,"mv_par22" ,""         ,""         ,""         ,""         ,""         ,""         ,""           ,""         	,""  	,""         , "" 	  , "" 	  		, "" 	  ,""		, "" 	  , "" 		, "" 		, "" 	  ,""		, "" 	  , "" 	, "" 		,""          ,""		,""     ,"S"      ,""     ,".RHPISOSL."   ,"" 	  } )
	Aadd( aSX1Cpos,{"GPCR07    " ,"23" 	,"Mês/Ano do Calculo(MMAAAA) ?" ,"¿Mes/Ano de Calculo(MMAAAA) ?","Calcul. Month/Year(MMYYYY)?","MV_CHM","C"        ,06        			,0         ,0        ,"G"      , "" 			,"mv_par23" ,""         ,""         ,""         ,""         ,""         ,""         ,""           ,""         	,""  	,""         , "" 	  , "" 	  		, "" 	  ,""		, "" 	  , "" 		, "" 		, "" 	  ,""		, "" 	  , "" 	, "" 		,""          ,""		,""     ,"S"      ,""     ,".RHMMAACAL."  ,"" 	  } )
	Aadd( aSX1Cpos,{"GPCR07    " ,"24" 	,"Função De ?"                  ,"¿De Funcion ?"                ,"Function from ?"            ,"MV_CHN","C"        ,05        			,0         ,0        ,"G"      , "" 			,"mv_par24" ,""         ,""         ,""         ,""         ,""         ,""         ,""           ,""         	,""  	,""         , "" 	  , "" 	  		, "" 	  ,""		, "" 	  , "" 		, "" 		, "" 	  ,""		, "" 	  , "" 	, "" 		,""          ,""		,"SRJ"  ,"S"      ,""     ,".RHFUNCD."    ,"" 	  } )
	Aadd( aSX1Cpos,{"GPCR07    " ,"25" 	,"Função Ate ?"                 ,"¿A Funcion ?"                 ,"Function to ?"              ,"MV_CHO","C"        ,05        			,0         ,0        ,"G"      ,"NAOVAZIO()" 	,"mv_par25" ,""         ,""         ,""         ,""         ,""         ,""         ,""           ,""         	,""  	,""         , "" 	  , "" 	  		, "" 	  ,""		, "" 	  , "" 		, "" 		, "" 	  ,""		, "" 	  , "" 	, "" 		,""          ,""		,"SRJ"  ,"S"      ,""     ,".RHFUNCA."    ,"" 	  } )
	Aadd( aSX1Cpos,{"GPCR07    " ,"26" 	,"Complemento?"                 ,"Complemento?"                 ,"Complemento?"               ,"MV_CHP","C"        ,06        			,0         ,0        ,"G"      , "" 			,"MV_PAR26" ,""         ,""         ,""         ,""			,""         ,""         ,""           ,""         	,""  	,""         , "" 	  , "" 	  		, "" 	  ,""		, "" 	  , "" 		, "" 		, "" 	  ,""		, "" 	  , "" 	, "" 		,""          ,""		,"RF1"  ,"S"      ,""     ,".GPCR0125."   ,"" 	  } )
	

	fEncCMPUpdField("SX1",1,"GPCR03    22","X1_VAR01","MV_PAR22" )
	fEncCMPUpdField("SX1",1,"GPCR03    22","X1_CNT01","" )

	fEncCMPUpdField("SX1",1,"GPCR03    23","X1_VAR01","MV_PAR23" )
	fEncCMPUpdField("SX1",1,"GPCR03    23","X1_CNT01","" )


//#################################################
// ATIVIDADES DESEMPENHADAS - Tab RC6 - FASE 1
//#################################################

	//				ARQUIVO	|ORDEM  	|CAMPO       	|TIPO   |TAMANHO			|DEC	|TITULO         	|TITSPA           	|TITENG           	|DESCRIC                    	|DESCSPA                    |DESCENG           	   			|PICTURE 					|VALID             	 											|USADO    	|RELACAO					|F3   		|NIVEL	|RESERV 		|CHECK 		|TRIGGER 	|PROPRI 	|BROWSE 	|VISUAL 	|CONTEXT	|OBRIGAT	|VLDUSER	|X3_CBOX    															|X3_CBOXSPA       															|X3_CBOXENG     									   							|PICTVAR 	|WHEN      					|INIBRW 	|GRPSXG 	|FOLDER 	|PYME 	|CONDSQL 	|X3_CHKSQL 	|X3_IDXSRV 	|X3_ORTOGRA 	|X3_IDXFLD 	|X3_TELA
	//-----------------------------------==========------------------------------------------=============-------=============-------============--------=========================---=========================---=========================----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
	aAdd(aSX3Cpos,{"RC6",  	"10",  		"RC6_ATVDES", 	"C",     255,				0, 		"Ativ.Desemp.", 	"Act.Desemp.",		"Act.Perform.",		"Atividade desempenhada",		"Actividad desempenada",	"Activity Performed",			"@!",     					"",																X3_UOB,    	"",         				"",			1,    	X3_UnOB_R,   	"",    		"",     	"S",    	"N",    	"A",   		"R",    	"",  		"",     	"",  																	"",              															"",             																"",      	"",							"",     	"",    		"2",	    	"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
	fEncCMPUpdField("SX3",2,"RC6_ORIGEM"   	,"X3_ORDEM"  , '11')
	fEncCMPUpdField("SX3",2,"RC6_GFIP"   	,"X3_ORDEM"  , '12')


//#################################################
// 	SUCESSAO DE VINCULOS- Tab RFZ - 
//#################################################

	// Criacao de tabelas utilizadas no RFX
	//   aSX2Cpos CHAVE   ,PATH	 	,ARQUIVO		  	,NOME				        ,NOMESPA		     		,NOMEENG						,ROTINA     ,MODO                   	,DELET 	,TTS   ,UNICO							        			,PYME  	,MODOUN	               		,MODOEMP
	aAdd(aSX2Cpos,{"RFZ"  ,""      	,"RFZ"+cEmpAnt+"0" 	,"Sucessão de Vínculos"		,"Sucesion de vinculos"     ,"Sequence of Relationships"    ,""      	,FwModeAccess("SRA",3)   	,0     	,""    ,"RFZ_FILIAL+RFZ_MAT+RFZ_TPADM" 						,"S"   	,FwModeAccess("SRA",2)	   	,FwModeAccess("SRA",1)		})

	//RFZ - Sucessão de vínculos
	//				ARQUIVO	|ORDEM  	|CAMPO       	|TIPO   |TAMANHO			|DEC	|TITULO         	|TITSPA           	|TITENG           	|DESCRIC                  	|DESCSPA                    |DESCENG           	   			|PICTURE 					|VALID             	 				|USADO    	|RELACAO					|F3   		|NIVEL	|RESERV 		|CHECK 		|TRIGGER 	|PROPRI 	|BROWSE 	|VISUAL 	|CONTEXT	|OBRIGAT	|VLDUSER	|X3_CBOX    														   		|X3_CBOXSPA       															|X3_CBOXENG     									   							|PICTVAR 	|WHEN      					|INIBRW 	|GRPSXG 	|FOLDER 	|PYME 	|CONDSQL 	|X3_CHKSQL 	|X3_IDXSRV 	|X3_ORTOGRA 	|X3_IDXFLD 	|X3_TELA
	//-----------------------------------==========------------------------------------------=============-------=============-------============--------=========================---=========================---=========================----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
	aAdd(aSX3Cpos,{"RFZ",  	"01",   	"RFZ_FILIAL",  	"C",    FWGETTAMFILIAL,		0, 		"Filial", 			"Sucursal",			"Branch",			"Filial do sistema",       	"Sucursal del sistema",		"System branch",				"@!",     					"",    				  				X3_nU,    	"SRA->RA_FILIAL",         	"",   		1,    	X3_nU_R,   		"",    		"",     	"S",    	"N",    	"V",   		"R",    	"N",  		"",     	"",  																		"",   																		"",  																			"",      	"",   						"",     	"033",    	"",    		"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
   	aAdd(aSX3Cpos,{"RFZ",  	"02",   	"RFZ_MAT",  	"C",     6,					0, 		"Matrícula", 		"Matricula",		"Registratio",		"Matrícula do Funcionário", "Matricula del empleado",	"Employee Registration",   		"999999",   				"",    				   				X3_UOB,     "SRA->RA_MAT",         		"", 		1,    	X3_UnOnB_R,   	"",    		"",     	"S",    	"N",    	"V",   		"R",    	"N", 		"",     	"",  																		"",   																		"",  																			"",      	"",  						"",     	"",    		"",    		"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
   	aAdd(aSX3Cpos,{"RFZ",  	"03",  		"RFZ_TPADM", 	"C",     1,					0, 		"Tp.Admissão", 		"Tp.Ingreso",		"Adm. Tp.",			"Tp. Admissão Trabalhador",	"Tp. Ingreso trabajador",	"Worker Hiring Tp.",		   	"9",     					"VAZIO() .OR. fTpAdmVld()",			X3_UOB,    	"",         				"RFZTPA",	1,    	X3_UnOnB_R,   	"",    		"",     	"S",    	"N",    	"A",   		"R",    	"N",  		"",     	"",  																		"",              															"",             																"",      	"",							"",     	"",    		"",	    	"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
   	aAdd(aSX3Cpos,{"RFZ",  	"04",  		"RFZ_INDADM", 	"C",     1,					0, 		"Indic.Admiss", 	"Indic.Ingres",		"Adm. Indic.",		"Indicativo de admissão",	"Indicativo de ingreso",	"Admission indicative",		   	"9",     					"VAZIO() .OR. Pertence('123')",		X3_UOB,    	"",         				"",			1,    	X3_UnOnB_R,   	"",    		"",     	"S",    	"N",    	"A",   		"R",    	"N",  		"",     	"1=Normal;2=Decorrente de ação fiscal;3=Decorrente de decisão judicial;",	"1=Normal;2=Resultante de accion fiscal;3=Resultante de decision judicial.","1=Normal;2=Due to tax action;3=Due to legal decision;",             			"",      	"",							"",     	"",    		"",	    	"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
   	aAdd(aSX3Cpos,{"RFZ",  	"05",  		"RFZ_INDPEM", 	"C",     1,					0, 		"Ind.Prim.Emp",		"Ind.Prim.Emp",		"First Empl .",		"Ind.Primeiro Emprego",		"Ind.Primer empleo",		"First Employ. Indicative",		"@!",     					"VAZIO() .OR. Pertence('SN')",		X3_UOB,    	"",         				"",			1,    	X3_UnOnB_R,   	"",    		"",     	"S",    	"N",    	"A",   		"R",    	"N",  		"",     	"S=Sim;N=Não",  															"S=Si;N=No",              													"S=Yes; N=No",             														"",      	"",							"",     	"",    		"",	    	"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
   	aAdd(aSX3Cpos,{"RFZ",  	"06",  		"RFZ_CNPJAN", 	"C",    14,					0, 		"CNPJ Empresa",		"RCPJ Empr.An",		"Prev.Comp.C", 		"CNPJ da Empresa Anterior",	"RCPJ empresa anterior",	"Previous Company CNPJ ",		"@R 99.999.999/9999-99",	"VAZIO() .OR. fGP926CNPJ()",		X3_UOB,    	"",         				"EMCNPJ",	1,    	X3_UnOnB_R,   	"",    		"",     	"S",    	"N",    	"A",   		"R",    	"N",  		"",     	"",			  																"",              															"",             																"",      	"fGP926Edit()",				"",     	"",    		"",	    	"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
   	aAdd(aSX3Cpos,{"RFZ",  	"07",  		"RFZ_MATANT", 	"C",    30,					0, 		"Mat.Anterior",		"Mat.Anterior",		"Prev. Reg.",		"Matrícula Anterior",		"Matricula anterior",		"Previous Registration",		"@!",						"",									X3_UOB,    	"",         				"",			1,    	X3_UnOnB_R,   	"",    		"",     	"S",    	"N",    	"A",   		"R",    	"N",  		"",     	"",			  																"",              															"",             																"",      	"fGP926Edit()",				"",     	"",    		"",	    	"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
   	aAdd(aSX3Cpos,{"RFZ",  	"08",  		"RFZ_DTADAN", 	"D",     8,					0, 		"Dt.Admissão ",		"Fch.Ingreso ",		"Prev. Adm. ", 		"Data Admissão Anterior",	"Fecha ingreso anterior",	"Previous Admission Date",		"",							"VAZIO() .OR. fDtAdAnVld(1)",		X3_UOB,    	"",         				"",			1,    	X3_UnOnB_R,   	"",    		"",     	"S",    	"N",    	"A",   		"R",    	"N",  		"",     	"",			  																"",              															"",             																"",      	"fGP926Edit()",				"",     	"",    		"",	    	"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
   	aAdd(aSX3Cpos,{"RFZ",  	"09",  		"RFZ_OBSVAN", 	"M",    60,					0, 		"Obs.Vínc.Ant",		"Obs.Vinc.Ant.",	"Prev.Rel.No", 		"Obs. Vínculo Anterior",	"Obs. Vinculo anterior",	"Previous Relat. Notes",		"@!",						"",									X3_UOB,    	"",         				"",			1,    	X3_UnOnB_R,   	"",    		"",     	"S",    	"N",    	"A",   		"R",    	"N",  		"",     	"",			  																"",              															"",             																"",      	"fGP926Edit()",				"",     	"",    		"",	    	"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )


	If (SX3->(dbSeek("RFZ_CNPJCE"))) .AND. X3USO(SX3->X3_USADO)
		fEncCMPUpdField("SX3",2,"RFZ_CNPJCE"   ,"X3_USADO"	, X3_nU)
		fEncCMPUpdField("SX3",2,"RFZ_CNPJCE"   ,"X3_RESERV"	, X3_nU_R)
	EndIf                              
                    
	If (SX3->(dbSeek("RFZ_MATCED"))) .AND. X3USO(SX3->X3_USADO)
		fEncCMPUpdField("SX3",2,"RFZ_MATCED"   ,"X3_USADO"	, X3_nU)
		fEncCMPUpdField("SX3",2,"RFZ_MATCED"   ,"X3_RESERV"	, X3_nU_R)
	EndIf          
	
	If (SX3->(dbSeek("RFZ_DTADCE"))) .AND. X3USO(SX3->X3_USADO)
		fEncCMPUpdField("SX3",2,"RFZ_DTADCE"   ,"X3_USADO"	, X3_nU)
		fEncCMPUpdField("SX3",2,"RFZ_DTADCE"   ,"X3_RESERV"	, X3_nU_R)
	EndIf                              
                    
	If (SX3->(dbSeek("RFZ_INFONU"))) .AND. X3USO(SX3->X3_USADO)
		fEncCMPUpdField("SX3",2,"RFZ_INFONU"   ,"X3_USADO"	, X3_nU)
		fEncCMPUpdField("SX3",2,"RFZ_INFONU"   ,"X3_RESERV"	, X3_nU_R)
	EndIf          


	If (SX3->(dbSeek("RFZ_CATODS"))) .AND. X3USO(SX3->X3_USADO)
		fEncCMPUpdField("SX3",2,"RFZ_CATODS"   ,"X3_USADO"	, X3_nU)
		fEncCMPUpdField("SX3",2,"RFZ_CATODS"   ,"X3_RESERV"	, X3_nU_R)
	EndIf          	                    

   	

	//              {"X9_DOM"	,"X9_IDENT"	,"X9_CDOM"	,"X9_EXPDOM","X9_EXPCDOM"	,"X9_PROPRI","X9_LIGDOM","X9_LIGCDOM","X9_CONDSQL","X9_USEFIL","X9_ENABLE"	,"X9_VINFIL"	,"X9_CHVFOR"}
	aAdd( aSX9Cpos ,{"SRA"   	,"001"		,"RFZ"		,"RA_MAT"	,"RFZ_MAT"		,"S"		,"1"		,"N"		 ,""		  ,"S"		  ,"S"			,"S"    		,"S"})

	fDeleteInd( "RFZ" )
	dbSelecArea("SIX")
	DbSetorder(1)	
	If SIX->(dbSeek("RFZ0"))
		nSave := SIX->(recno())
		SIX->(dbGoTo(nSave))
				
		SIX->( RecLock( "SIX",.F.,.T.) )
		SIX->( dbDelete())
		MsUnlock()	
	Endif	
	
	//	 aSiXCpos   IND , ORD ,"CHAVE",								"DESCRICAO",                        	"DESCSPA" 								,"DESCENG" ,								"PROPRI",	"F3",	NICKNAME,	SHOWPESQ
	aAdd(aSiXCpos,{"RFZ", "1", "RFZ_FILIAL+RFZ_MAT+RFZ_TPADM", 	"Filial + Matrícula + Tp.Admissão",		"Sucursal + Matricula + Tp.Ingreso",	"Branch + Registration + Admission Type",   "S",  		"",		"",			"S"})
	
    //Consulta: RFZTPA - "Tipo de Admissão do Trabalhador"
				 //"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"                    ,"XB_DESCSPA"                     	,"XB_DESCENG"                     	,"XB_CONTEM"
	Aadd(aSXBCpos,{"RFZTPA"     ,"1"     ,"01"    ,"RE"       ,"Tp.Admissão"        		,"Tp.Ingreso"						,"Adm. Tp."            				,"RFZ"   		   				})
	Aadd(aSXBCpos,{"RFZTPA"     ,"2"     ,"01"    ,"01"       ,""             				,""             					,""             					,"fTpAdmBox()"   				})
	Aadd(aSXBCpos,{"RFZTPA"     ,"5"     ,"01"    ,""         ,""                           ,""                 				,""             					,"VAR_IXB"  	   				})

    Aadd(aSXBCpos,{"EMCNPJ"     ,"1"     ,"01"    ,"DB"       ,"CNPJ Empresas Grupo"       		,"RCPJ Empresas Grupo"				,"Companies Group CNPJ"			 	,"SM0"                          })
	Aadd(aSXBCpos,{"EMCNPJ"     ,"2"     ,"01"    ,"01"       ,"Codigo + Descrição"            	,"Codigo + Descripc."             	,"Code + Description"             	,""                             })
	Aadd(aSXBCpos,{"EMCNPJ"     ,"4"     ,"01"    ,"01"       ,"Cód. Grupo"                     ,"Cod. Grupo"                       ,"Group Cod."                       ,"M0_CODIGO"  					})
	Aadd(aSXBCpos,{"EMCNPJ"     ,"4"     ,"01"    ,"02"       ,"Grupo"                     		,"Grupo"                       		,"Group"                    		,"M0_NOME"						})
	Aadd(aSXBCpos,{"EMCNPJ"     ,"4"     ,"01"    ,"03"       ,"Cód. Filial"                    ,"Cod. Sucursal"                    ,"Branch Cod."                    	,"M0_CODFIL"					})
	Aadd(aSXBCpos,{"EMCNPJ"     ,"4"     ,"01"    ,"04"       ,"Filial"                     	,"Sucursal"                    		,"Branch"                    		,"M0_FILIAL"					})
	Aadd(aSXBCpos,{"EMCNPJ"     ,"4"     ,"01"    ,"05"       ,"Cidade"                     	,"Ciudad"                    		,"City"                    			,"M0_CIDENT"					})
	Aadd(aSXBCpos,{"EMCNPJ"     ,"5"     ,"01"    ,""         ,""                              	,""                               	,""                               	,"M0_CGC"  						})
	Aadd(aSXBCpos,{"EMCNPJ"     ,"6"     ,"01"    ,""         ,""                              	,""                               	,""                               	,"!Empty(M0_CGC)"     			})




//####################################################
// TABELA SX5
//####################################################

	fEncCMPUpdField("SX5", 1, xFilial("SX5")+"33"+PadR("Q", TAMSX3("X5_CHAVE")[1]), "X5_DESCRI", "Desquitado(a)/Separado(a)")					   

	cwFil := SPACE(FWGETTAMFILIAL)
    //aSX5Cpos        X5_FILIAL    ,X5_TABELA"	,"X5_CHAVE"	,"X5_DESCRI"		,"X5_DESCSPA"		,"X5_DESCENG"
	aAdd( aSX5Cpos, {cwFil 		   ,"33"		,"M"		,"Uniao Estavel"	,"Uniao Estavel"	,"Uniao Estavel"} )
	aAdd( aSX5Cpos, {cwFil 		   ,"33"		,"O"		,"Outros"			,"Otros"			,"Other"} )

	//Atualiza o SX5
	dbSelectArea("SX5")
	SX5->(dbSetOrder( 1 ))
	For i:=1 To Len(aSX5Cpos)
		If !( SX5->( dbseek( aSX5Cpos[i][1] + aSX5Cpos[i][2] + aSX5Cpos[i][3]  ) ) )
			SX5->(RecLock("SX5", .T.))
		Else
			SX5->(RecLock("SX5", .F.))
		Endif
		lUpdSX5 := .T.  //Variavel utilizada para indicar que ocorreu atualizacao no SX5

		SX5->X5_FILIAL  := aSX5Cpos[i][1]
		SX5->X5_TABELA  := aSX5Cpos[i][2]
		SX5->X5_CHAVE   := aSX5Cpos[i][3]
		SX5->X5_DESCRI  := aSX5Cpos[i][4]
		SX5->X5_DESCSPA := aSX5Cpos[i][5]
		SX5->X5_DESCENG := aSX5Cpos[i][6]
		SX5->(msUnlock())
	Next


//#######################################################
// CADASTRO DE PROCESSOS RE0
//#######################################################
		//RE0- Cadastro de Processos
	//				ARQUIVO	|ORDEM  	|CAMPO       	|TIPO   |TAMANHO			|DEC	|TITULO         	|TITSPA           	|TITENG           	|DESCRIC                    	|DESCSPA                    |DESCENG           	   			|PICTURE 	|VALID             	 													|USADO    	|RELACAO					|F3   		|NIVEL	|RESERV 		|CHECK 		|TRIGGER 	|PROPRI 	|BROWSE 	|VISUAL 	|CONTEXT	|OBRIGAT	|VLDUSER	|X3_CBOX    															|X3_CBOXSPA       															|X3_CBOXENG     									   							|PICTVAR 	|WHEN      					|INIBRW 	|GRPSXG 	|FOLDER 	|PYME 	|CONDSQL 	|X3_CHKSQL 	|X3_IDXSRV 	|X3_ORTOGRA 	|X3_IDXFLD 	|X3_TELA
	//-----------------------------------==========------------------------------------------=============-------=============-------============--------=========================---=========================---=========================----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
	aAdd(aSX3Cpos,{"RE0",  	"22",   	"RE0_TPPROC", 	"C",      1,				0, 		"Tp.Processo"	, 	"Tp. de proceso",	"Process Tp",		"Tipo de Processo eSocial",		"Tipo de proceso",			"Process Type",					"@!",     	"VAZIO() .OR. Pertence('AJ')",											X3_UOB,    	"",         				"",			1,    	X3_UnOnB_R,   	"",    		"",     	"S",    	"N",    	"A",   		"R",    	"",  		"",     	"A=Administrativo;J=Judicial;",											"",              															"",             																"",      	"",							"",     	"",    		"",    		"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
	aAdd(aSX3Cpos,{"RE0",  	"23",   	"RE0_PROJUD", 	"C",     20,				0, 		"Nº Processo"	, 	"Nº del proceso",	"Process No.",		"Número Processo eSocial",		"Numero del proceso",		"Process Number",				"@!",     	"VAZIO() .OR. PROCJUD_VLD(M->RE0_PROJUD)",								X3_UOB,    	"",         				"",			1,    	X3_UnOnB_R,   	"",    		"",     	"S",    	"N",    	"A",   		"R",    	"",  		"",     	"",  																	"",              															"",             																"",      	"",							"",     	"",    		"",    		"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
	aAdd(aSX3Cpos,{"RE0",  	"24",   	"RE0_INDSUS", 	"C",      2,				0, 		"Ind.Suspensao"	, 	"Ind.Suspensao",	"Ind.Suspensao",	"Indicativo Suspensao Exib.",	"Indicativo Suspensao Exib.",	"Indicativo Suspensao Exib.",			"99",     	"VAZIO() .OR. Pertence('010203040508091011121314909192')",	X3_UOB,    	"",         				"",			1,    	X3_UnOnB_R,   	"",    		"",     	"S",    	"N",    	"A",   		"R",    	"",  		"",     	"#fOpcIndSusp()",														"#fOpcIndSusp()",              												"#fOpcIndSusp()", 																"",      	"",							"",     	"",    		"",    		"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
	aAdd(aSX3Cpos,{"RE0",  	"25",   	"RE0_DTDECI", 	"D",      8,				0, 		"Data Decisão"	, 	"Fecha decision",	"Decision Date",	"Data de Decisão eSocial",		"Fecha de decision",		"Decision Date",				"@!",     	"VAZIO() .OR. (!EMPTY(M->RE0_DTDECI) .AND. fAPT100Dt(M->RE0_DTDECI,1))",X3_UOB,    	"",         				"",			1,    	X3_UnOnB_R,   	"",    		"",     	"S",    	"N",    	"A",   		"R",    	"",  		"",     	"",  																	"",              															"",             																"",      	"!EMPTY(M->RE0_DTPROC)",	"",     	"",    		"",    		"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
	aAdd(aSX3Cpos,{"RE0",  	"26",   	"RE0_IDDEP", 	"C",      1,				0, 		"Id.Dep.Mont"	, 	"Id.Dep.Mont.Int",	"Full Amt.Dep.Id",	"Dep.Mont.Integr.eSocial",		"Dep. del monto integral",	"Full Amount Dep.",				"@!",     	"VAZIO() .OR. Pertence('SN')",											X3_UOB,    	"",         				"",			1,    	X3_UnOnB_R,   	"",    		"",     	"S",    	"N",    	"A",   		"R",    	"",  		"",     	"S=Sim;N=Não;",  														"1=Si;2=No",              													"1=Yes;2=No",      																"",      	"",							"",     	"",    		"",    		"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )

	If (SX3->(dbSeek("RE0_INDDEC"))) .AND. X3USO(SX3->X3_USADO)
		fEncCMPUpdField("SX3",2,"RE0_INDDEC"   ,"X3_USADO"	, X3_nU)
		fEncCMPUpdField("SX3",2,"RE0_INDDEC"   ,"X3_RESERV"	, X3_nU_R)
	EndIf                              
	

	fEncCMPUpdField("SX3",2,"RE0_COMAR",	"X3_ORDEM",'27' )
	fEncCMPUpdField("SX3",2,"RE0_CONOME",	"X3_ORDEM",'28' )
	fEncCMPUpdField("SX3",2,"RE0_REDESC",	"X3_ORDEM",'29' )
	fEncCMPUpdField("SX3",2,"RE0_VARA",		"X3_ORDEM",'30' )
	fEncCMPUpdField("SX3",2,"RE0_VADESC",	"X3_ORDEM",'31' )
	fEncCMPUpdField("SX3",2,"RE0_TPRECL",	"X3_ORDEM",'32' )
	fEncCMPUpdField("SX3",2,"RE0_CODFOR",	"X3_ORDEM",'33' )
	fEncCMPUpdField("SX3",2,"RE0_LOJFOR",	"X3_ORDEM",'34' )
	fEncCMPUpdField("SX3",2,"RE0_RZSCFO",	"X3_ORDEM",'35' )
	fEncCMPUpdField("SX3",2,"RE0_CODSIN",	"X3_ORDEM",'36' )
	fEncCMPUpdField("SX3",2,"RE0_SINDES",	"X3_ORDEM",'37' )
	fEncCMPUpdField("SX3",2,"RE0_CODCLI",	"X3_ORDEM",'38' )
	fEncCMPUpdField("SX3",2,"RE0_LOJA",		"X3_ORDEM",'39' )
	fEncCMPUpdField("SX3",2,"RE0_RAZSOC",	"X3_ORDEM",'40' )
	fEncCMPUpdField("SX3",2,"RE0_PSTPRT",	"X3_ORDEM",'41' )
	fEncCMPUpdField("SX3",2,"RE0_PSTDES",	"X3_ORDEM",'42' )
	fEncCMPUpdField("SX3",2,"RE0_DTPROT",	"X3_ORDEM",'43' )
	fEncCMPUpdField("SX3",2,"RE0_DTDIST",	"X3_ORDEM",'44' )
	fEncCMPUpdField("SX3",2,"RE0_DTCITA",	"X3_ORDEM",'45' )
	fEncCMPUpdField("SX3",2,"RE0_DTPRES",	"X3_ORDEM",'46' )
	fEncCMPUpdField("SX3",2,"RE0_DTARQU",	"X3_ORDEM",'47' )
	fEncCMPUpdField("SX3",2,"RE0_VLRCSA",	"X3_ORDEM",'48' )
	fEncCMPUpdField("SX3",2,"RE0_DTVLCS",	"X3_ORDEM",'49' )
	fEncCMPUpdField("SX3",2,"RE0_IDT",		"X3_ORDEM",'50' )
	fEncCMPUpdField("SX3",2,"RE0_VLRCOR",	"X3_ORDEM",'51' )
	fEncCMPUpdField("SX3",2,"RE0_RISCO",	"X3_ORDEM",'52' )
	fEncCMPUpdField("SX3",2,"RE0_VLRPGT",	"X3_ORDEM",'53' )
	fEncCMPUpdField("SX3",2,"RE0_VLPGCO",	"X3_ORDEM",'54' )
	fEncCMPUpdField("SX3",2,"RE0_SITE",		"X3_ORDEM",'55' )
	fEncCMPUpdField("SX3",2,"RE0_ENCERR",	"X3_ORDEM",'56' )
	fEncCMPUpdField("SX3",2,"RE0_LOCARQ",	"X3_ORDEM",'57' )
	fEncCMPUpdField("SX3",2,"RE0_PROGN",	"X3_ORDEM",'58' )
	fEncCMPUpdField("SX3",2,"RE0_PRDESC",	"X3_ORDEM",'59' )
	fEncCMPUpdField("SX3",2,"RE0_COBS",		"X3_ORDEM",'60' )
	fEncCMPUpdField("SX3",2,"RE0_OBS",		"X3_ORDEM",'61' )

//#######################################################
// CADASTRO DE VARAS - RE1 
//#######################################################
	//RE1- Cadastro de Varas
	fEncCMPUpdField("SX3",2,"RE1_DESCR",	"X3_ORDEM",		'05' )
	fEncCMPUpdField("SX3",2,"RE1_RUA",		"X3_ORDEM",		'06' )
	fEncCMPUpdField("SX3",2,"RE1_NUM",		"X3_ORDEM",		'07' )
	fEncCMPUpdField("SX3",2,"RE1_COMPL",	"X3_ORDEM",		'08' )
	fEncCMPUpdField("SX3",2,"RE1_BAIRRO",	"X3_ORDEM",		'09' )
	fEncCMPUpdField("SX3",2,"RE1_UF",		"X3_ORDEM",		'10' )
	fEncCMPUpdField("SX3",2,"RE1_MUNIC",	"X3_ORDEM",		'12' )
	fEncCMPUpdField("SX3",2,"RE1_MUNIC",	"X3_RELACAO", 	'' )
	fEncCMPUpdField("SX3",2,"RE1_CEP",		"X3_ORDEM",		'13' )
	fEncCMPUpdField("SX3",2,"RE1_DDI",		"X3_ORDEM",		'14' )
	fEncCMPUpdField("SX3",2,"RE1_DDD",		"X3_ORDEM",		'15' )
	fEncCMPUpdField("SX3",2,"RE1_FONE1",	"X3_ORDEM",		'16' )
	fEncCMPUpdField("SX3",2,"RE1_FONE2",	"X3_ORDEM",		'17' )
	fEncCMPUpdField("SX3",2,"RE1_FAX",		"X3_ORDEM",		'18' )
	fEncCMPUpdField("SX3",2,"RE1_EMAIL",	"X3_ORDEM",		'19' )

	//				ARQUIVO	|ORDEM  	|CAMPO       	|TIPO   |TAMANHO			|DEC	|TITULO         	|TITSPA           	|TITENG           	|DESCRIC                    	|DESCSPA                    |DESCENG           	   			|PICTURE 					|VALID             	 											|USADO    	|RELACAO		|F3   		|NIVEL	|RESERV 		|CHECK 		|TRIGGER 	|PROPRI 	|BROWSE 	|VISUAL 	|CONTEXT	|OBRIGAT	|VLDUSER	|X3_CBOX    															|X3_CBOXSPA       															|X3_CBOXENG     									   							|PICTVAR 	|WHEN      					|INIBRW 	|GRPSXG 	|FOLDER 	|PYME 	|CONDSQL 	|X3_CHKSQL 	|X3_IDXSRV 	|X3_ORTOGRA 	|X3_IDXFLD 	|X3_TELA
	//-----------------------------------==========------------------------------------------=============-------=============-------============--------=========================---=========================---=========================----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
	aAdd(aSX3Cpos,{"RE1",  	"04",   	"RE1_IDVARA", 	"C",      2,				0, 		"Id.Vara", 			"Id.Jurisdiccion",	"Court Id.",		"Identificação Vara eSocial",		"Ident. de la jurisdiccion","Court Identification",			"@!",     					"",																X3_UOB,    	"",         	"",			1,    	X3_UnOnB_R,   	"",    		"",     	"S",    	"N",    	"A",   		"R",    	"",  		"",     	"",  																	"",              															"",             																"",      	"",							"",     	"",    		"",    		"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
	aAdd(aSX3Cpos,{"RE1",  	"11",   	"RE1_CODMUN", 	"C",      5,				0, 		"Cód. Municipio", 	"Cod.  Municipio",	"Municip. Code",	"Código Município eSocial",			"Codigo del  municipio",	"Municipality Code",			"99999",   					"VAZIO() .OR. ExistCpo('CC2',M->RE1_UF+M->RE1_CODMUN) ",		X3_UOB,    	'',				"CC2RE1",	1,    	X3_UnOnB_R,   	"",    		"S",     	"S",    	"N",    	"A",   		"R",    	"",  		"",     	"",  													   				"",              															"",             																"",      	"",							"",     	"",    		"",    		"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )


    //aSiXCpos      IND, 	ORD,	"CHAVE",					"DESCRICAO",		"DESCSPA",			"DESCENG",			"PROPRI",	"F3",	"NICKNAME",		"SHOWPESQ
	aAdd(aSiXCpos,{"RE0",	"8",	"RE0_FILIAL+RE0_PROJUD",	"Nº do Processo",	"Nº del proceso",	"Process No.",		"S",		"",		"",				"N"      })


	//              {"X7_CAMPO"	 ,	"X7_SEQUENC",	"X7_REGRA",			"X7_CDOMIN",	"X7_TIPO",	"X7_SEEK",	"X7_ALIAS",	"X7_ORDEM",	"X7_CHAVE",									"X7_CONDIC",			"X7_PROPRI"}
	aAdd( aSX7cPos ,{"RE1_CODMUN",	"001",			"CC2->CC2_MUN",		"RE1_MUNIC",	"P",		"S",		"CC2",		1,			"XFILIAL('CC2')+M->RE1_UF+M->RE1_CODMUN",	"Empty(M->RE1_MUNIC)",	"S" })


	// 				{"X9_DOM",	"X9_IDENT",	"X9_CDOM",	"X9_EXPDOM",	"X9_EXPCDOM",	"X9_PROPRI",	"X9_LIGDOM",	"X9_LIGCDOM",	"X9_CONDSQL",	"X9_USEFIL",	"X9_ENABLE"	"X9_VINFIL", 	"X9_CHVFOR"	}
	aAdd( aSX9Cpos ,{"CC2",		"017",		"RE1",		"CC2_CODMUN",	"RE1_CODMUN",	"S",			"1",			"N",			"",				"S",			"S",		"2",			"2"			})


    //Consulta Padrao: CC2RE1
 				//"XB_ALIAS"	,"XB_TIPO"	,"XB_SEQ"	,"XB_COLUNA","XB_DESCRI"			,"XB_DESCSPA"			,"XB_DESCENG"			,"XB_CONTEM"
	Aadd(aSXBCpos,{"CC2RE1"		,"1"   		,"01"		,"DB"		,"Município"			,"Município"			,"Município"			,"CC2"})
	Aadd(aSXBCpos,{"CC2RE1"		,"2"   		,"01"		,"01"		,"Estado + Codigo IBGE"	,"Estado + Codigo IBGE"	,"Estado + Codigo IBGE"	," "})
 	Aadd(aSXBCpos,{"CC2RE1"		,"2"   		,"02"		,"02"		,"Município"			,"Município"			,"Município"			," "})
	Aadd(aSXBCpos,{"CC2RE1"		,"4"   		,"01"		,"01"		,"Estado"              	,"Estado"              	,"Estado"              	,"CC2_EST"})
	Aadd(aSXBCpos,{"CC2RE1"		,"4"   		,"01"		,"02"		,"Codigo IBGE"	     	,"Codigo IBGE"			,"Codigo IBGE"			,"CC2_CODMUN"})
	Aadd(aSXBCpos,{"CC2RE1"		,"4"   		,"01"		,"03"		,"Município"	     	,"Município"			,"Município"			,"CC2_MUN"})
	Aadd(aSXBCpos,{"CC2RE1"		,"4"   		,"02"		,"01"		,"Estado"              	,"Estado"              	,"Estado"              	,"CC2_EST"})
	Aadd(aSXBCpos,{"CC2RE1"		,"4"   		,"02"		,"02"		,"Codigo IBGE"	     	,"Codigo IBGE"			,"Codigo IBGE"			,"CC2_CODMUN"})
	Aadd(aSXBCpos,{"CC2RE1"		,"4"   		,"02"		,"03"		,"Município"	     	,"Município"			,"Município"			,"CC2_MUN"})
	Aadd(aSXBCpos,{"CC2RE1"		,"5"   		,"01"		,"  "		,"	                  "	,"                   "	,"                    "	,"CC2->CC2_CODMUN" })
	Aadd(aSXBCpos,{"CC2RE1"		,"6"   		,"01"		,"  "		,"	                  "	,"                   "	,"                    "	,"CC2->CC2_EST==M->RE1_UF" })


    //Consulta Padrao: CC2RE1
 				//"XB_ALIAS",	"XB_TIPO",	"XB_SEQ",	"XB_COLUNA",	"XB_DESCRI",				"XB_DESCSPA",					"XB_DESCENG",		   		"XB_CONTEM"
	Aadd(aSXBCpos,{"RE0UNI",	"1",		"01",		"DB",			"Nº do Processo",			"Nº del proceso",				"Process No.",				"RE0"})
	Aadd(aSXBCpos,{"RE0UNI",	"2",		"01",		"08",			"Filial + Nº do Processo",	"Sucursal + Nº del proceso",	"Branch + Process No.",		" "})
 	Aadd(aSXBCpos,{"RE0UNI",	"4",		"01",		"01",			"Filial",		   			"Sucursal",						"Branch",					"RE0_FILIAL"})
 	Aadd(aSXBCpos,{"RE0UNI",	"4",		"01",		"02",			"Nº do Processo",			"Nº del proceso",				"Process No.",	   			"RE0_PROJUD"})
	Aadd(aSXBCpos,{"RE0UNI",	"4",		"01",		"03",			"Descrição",				"Descripcion",					"Description",	   			"RE0_DESCR"})
	Aadd(aSXBCpos,{"RE0UNI",	"5",		"01",		"  ",			"",	                		"",                 			"",                 		"RE0->RE0_PROJUD" })
	Aadd(aSXBCpos,{"RE0UNI",   	"6",   		"01",		"  ",			"",	                  		"",                   			"",                    		"!Empty(RE0->RE0_PROJUD)" })

//#######################################################
// CADASTRO DE RESCISAO - SRG                           
//#######################################################

	//SRG- Cadastro RESCISAO
	//				ARQUIVO	|ORDEM  	|CAMPO       	|TIPO   |TAMANHO			|DEC	|TITULO         	|TITSPA           	|TITENG           	|DESCRIC                    	|DESCSPA                    |DESCENG           	   			|PICTURE 					|VALID             	 											|USADO    	|RELACAO					|F3   		|NIVEL	|RESERV 		|CHECK 		|TRIGGER 	|PROPRI 	|BROWSE 	|VISUAL 	|CONTEXT	|OBRIGAT	|VLDUSER	|X3_CBOX    															|X3_CBOXSPA       															|X3_CBOXENG     									   							|PICTVAR 	|WHEN      					|INIBRW 	|GRPSXG 	|FOLDER 	|PYME 	|CONDSQL 	|X3_CHKSQL 	|X3_IDXSRV 	|X3_ORTOGRA 	|X3_IDXFLD 	|X3_TELA
	//-----------------------------------==========------------------------------------------============--------============--------============--------=========================-------=========================---=========================----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
	aAdd(aSX3Cpos,{"SRG",  	"36",   	"RG_NPROC", 	"C",     20,				0, 		"Nº Processo", 		"Nº Proceso",	    "Process No.",		"Número do Processo",			"Numero del proceso",		"Process Number",				"@!",     					"VAZIO() .OR. PROCJUD_VLD(M->RG_NPROC)",						X3_UOB,    	"",         				"RE0UNI",	1,    	X3_UnOnB_R,   	"",    		"",     	"S",    	"N",    	"V",   		"R",    	"",  		"",     	"",  																	"",              															"",             																"",      	"",							"",     	"",    		"",    		"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
	aAdd(aSX3Cpos,{"SRG",  	"37",   	"RG_OBITO", 	"C",     30,				0, 		"Atest. óbito", 	"Cert.Defunc.",		"Death Cert",	    "Atestado de óbito",			"Certificado de defunción",	"Death Certificate",			"@!",     					"",					   											X3_UOB,    	"",         				"",			1,    	X3_UnOnB_R,   	"",    		"",     	"S",    	"N",    	"V",   		"R",    	"",  		"",     	"",																		"",              															"", 																			"",      	"",							"",     	"",    		"",    		"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
	aAdd(aSX3Cpos,{"SRG",  	"38",   	"RG_SUCES", 	"C",     14,				0, 		"CNPJ Emp.Suc", 	"RCPJ Emp.Suc",		"Suc.Com.CNPJ",		"CNPJ empresa sucessora",		"RCPJ empresa sucesora",	"Successor Company CNPJ",		"@R 99.999.999/9999-99",	"",					   											X3_UOB,    	"",         				"",			1,    	X3_UnOnB_R,   	"",    		"",     	"S",    	"N",    	"V",   		"R",    	"",  		"",     	"",  																	"",              															"",             																"",      	"",							"",     	"",    		"",    		"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
	aAdd(aSX3Cpos,{"SRG",  	"39",   	"RG_OBS", 		"C",    255,				0, 		"Observação", 		"Observacion",		"Note",				"Observação",					"Observacion",				"Note",							"@!",     					"",																X3_UOB,    	"",         				"",			1,    	X3_UnOnB_R,   	"",    		"",     	"S",    	"N",    	"V",   		"R",    	"",  		"",     	"",  																	"",              															"",             																"",      	"",							"",     	"",    		"",    		"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
	aAdd(aSX3Cpos, {"SRG", "40"	, "RG_TPDIR"	, "C", 2   	, 0  	, "Tp Resc Dire", "Tp Resc Dire", "Tp Resc Dire", "Tipo Rescisao do Diretor"	, "Tipo Rescisao do Diretor", "Tipo Rescisao do Diretor", "@!"	, ""	, X3_UOB, ""       , ""  	, 1   	, X3_UnOB_R , ""  	, "" , "S", "N"	, "V" , "R"	, "S", ""  	, ""	, ""		, ""		, "", ""	, ""   	, "" 	, "", "S"})		



	//Consulta: S56 - Consulta padrão Motivos de Desligamento
				 //"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"                    ,"XB_DESCSPA"                     	,"XB_DESCENG"                     	,"XB_CONTEM"
    Aadd(aSXBCpos,{"S56"       ,"1"     ,"01"    ,"RE"       ,"Mot. Deslig. eSocial"   		,"Mot. Desp. eSocial"				,"eSocial Term.Reason"    			,"RCC"   		   				})
	Aadd(aSXBCpos,{"S56"       ,"2"     ,"01"    ,"01"       ,""             				,""             					,""             					,"GP310SXB('S056','COD')"   	})
	Aadd(aSXBCpos,{"S56"       ,"5"     ,"01"    ,""         ,""                            ,""                 				,""             					,"VAR_IXB"  					})
	Aadd(aSXBCpos,{"SRGDIR"		, "1"   	, "01"		, "RE"		, "Tipo Resc. Diretor"	, "Tipo Resc. Diretor"	, "Tipo Resc. Diretor"	, "SRG"})
	Aadd(aSXBCpos,{"SRGDIR"		, "2"   	, "01"		, "01"		, ""					, ""					, ""			    	, "fTpRescDir()"})	
	Aadd(aSXBCpos,{"SRGDIR"		, "5"   	, "01"		, ""		, ""	    			, ""					, ""					, "VAR_IXB"})


//###############################################
// SINDICATOS - Tab RCE 
//###############################################

	//				ARQUIVO	|ORDEM  	|CAMPO       	|TIPO   |TAMANHO			|DEC	|TITULO       	|TITSPA           	|TITENG           	|DESCRIC         |DESCSPA 			DESCENG           	   			|PICTURE 					|VALID             	 											|USADO    	|RELACAO		|F3   		|NIVEL	|RESERV 		|CHECK 		|TRIGGER 	|PROPRI 	|BROWSE 	|VISUAL 	|CONTEXT	|OBRIGAT	|VLDUSER	|X3_CBOX    															|X3_CBOXSPA       															|X3_CBOXENG     									   							|PICTVAR 	|WHEN      					|INIBRW 	|GRPSXG 	|FOLDER 	|PYME 	|CONDSQL 	|X3_CHKSQL 	|X3_IDXSRV 	|X3_ORTOGRA 	|X3_IDXFLD 	|X3_TELA
	//-----------------------------------==========------------------------------------------=============-=============-------============--------==========================================---=========================----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
	aAdd(aSX3Cpos,{"RCE",  	"87",      "RCE_FPAS", 	    "C",      3,				0, 		"Fpas", 		"Fpas",	            "Fpas",				"Fpas",			 "Fpas",		   "Fpas",							"999",     					"",																X3_UOB,    	"",         	"",			1,    	X3_UnOnB_R,   	"",    		"",     	"S",    	"N",    	"A",   		"R",    	"N",  		"",     	"",  																	"",              															"",             																"",      	"",							"",     	"",    		"1",    		"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
	aAdd(aSX3Cpos,{"RCE",   "88" ,     "RCE_TERC" ,     "C", 	  4,				0,		"Cod. Terc.", 	"Cod. Terc.",       "Cod. Terc.",       "Cod. Terc.",    "Cod. Terc.",     "Cod. Terc.",				    "9999",						"", 															X3_UOB,		"",				"",			1,		X3_UnOnB_R,		"",			"",			"S",		"N",		"A",		"R",		"N",		"",			"",																		"",																			"",																				"" ,		"",							"",			"",			"1",			"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )


//###############################################
//MULTIPLOS VINCULOS - RAW
//###############################################

	//aSX2Cpos		 CHAVE	,PATH		,ARQUIVO			,NOME							,NOMESPA							,NOMEENG			                ,ROTINA	   ,MODO	    				,DELET	,TTS	,UNICO					    					,PYME	    ,MODOUN	   					,MODOEMP				,SYSOBJ,USROBJ,X2_POSLGT
	aAdd(aSX2Cpos,	{"RAW"	,""	       ,"RAW"+cEmpAnt+"0"	,"Cabecalho Multiplos Vinculos"	,"Cabecalho Multiplos Vinculos"		,"Cabecalho Multiplos Vinculos" 	,"" 		,FwModeAccess("SRA",3)	    ,0		,""		,"RAW_FILIAL+RAW_MAT+RAW_FOLMES+RAW_TPFOL"	 	,"S"	    ,FwModeAccess("SRA",2)	   ,FwModeAccess("SRA",1)	,"GPEA924"	})
                                      
	//           "ARQ","ORD" ,"CAMPO"  		,"TP","TAM"       	,"Dec","TITULO"   	,"TITSPA"    	,"TITENG"     	,"DESCRIC"                     	,"DESCSPA"                 	,"DESCENG"              	,"PIC"  	,"VALID"                        	,"USADO","RELACAO"                                              														,"F3"		,NL,RESERV   	,CHK ,TRG,PRP ,BRW,VISL ,CTXT ,OBR,VUSER		,CBOX"                                               				,"CBOXSPA"                                          			,CBOXENG                                          							,PC,WHEN,IBW,SXG,Fd,PYME   ,"CONDSQL"   ,"CHKSQL"}
	aAdd(aSX3Cpos,{"RAW","01" ,"RAW_FILIAL"	,"C" ,FWSIZEFILIAL(),0 ,"Filial"     	,"Sucursal"    	,"Branch"     	,"Filial"      					,"Sucursal"    				,"Branch"                	,""     	,""                              	,X3_nU   ,"SRA->RA_FILIAL"                                         														,"XM0"		,1 ,X3_nU_R   	,""  ,"" ,"S"  ,""  ,"V"  ,"R"   ,"S" ,""   	,""                                                					,""                                                  			,""                                                							,"" ,""  ,"" ,"033","","S"})
	aAdd(aSX3Cpos,{"RAW","02" ,"RAW_MAT"   	,"C" ,6             ,0 ,"Matrícula"  	,"Matrícula"   	,"Registration"	,"Matrícula do Funcionário"  	,"Matricula del Empleado"	,"Employee Registration"	,"999999"	,"NAOVAZIO()"                    	,X3_iUOB ,"SRA->RA_MAT"                                             													,"SRA"		,1 ,X3_iUOB_R 	,""  ,"" ,"S"  ,"S" ,"V"  ,"R"   ,"S" ,""  	 ,""                                                 				,""                                                   			,""                                               							,"" ,"" ,"" ,""   ,"","S"})
	aAdd(aSX3Cpos,{"RAW","03" ,"RAW_FOLMES"	,"C" ,6           	,0 ,"Per Apur"		,"Per Apur"		,"Per Apur" 	,"Período de  Apuração"      	,"Período de  Apuração"		,"Período de  Apuração"  	,"999999"  	,"NAOVAZIO()"  						,X3_UOB  ,'fVldMesAno(SUPERGETMV("MV_FOLMES"),2) .AND. RIGHT(SUPERGETMV("MV_FOLMES"),2)+LEFT(SUPERGETMV("MV_FOLMES"),4)',""  		,1 ,X3_UOB_R 	,""  ,"" ,"S"  ,"S" ,"V"  ,"R"   ,"S" ,""   	,""                 					,""                     	,""                       										,"" 																		,"" ,""  ,""   ,"","S"})
	aAdd(aSX3Cpos,{"RAW","04" ,"RAW_TPFOL" 	,"C" ,1           	,0 ,"Tipo Folha" 	,"Tipo Folha" 	,"Tipo Folha" 	,"Tipo de Folha Pagamento"     	,"Tipo de Folha Pagamento" 	,"Tipo de Folha Pagamento" 	,"9"   		,"NAOVAZIO() .AND. PERTENCE('12')"	,X3_UOB  ,'IIf(EMPTY(RAW_TPFOL),IIF(IsInCallStack("GPEA090"),"1","2"),RAW_TPFOL)'										,""  		,1 ,X3_UOB_R 	,""  ,"" ,"S"  ,"S" ,"V"  ,"R"   ,"S" ,""   	,"1=Folha Pagto Mensal;2=Folha 13. Salário"							,"1=Folha Pagto Mensal;2=Folha 13. Salário"						,"1=Folha Pagto Mensal;2=Folha 13. Salário"									,"" ,"" ,"" ,""   ,"","S"})
	aAdd(aSX3Cpos,{"RAW","05" ,"RAW_TPREC" 	,"C" ,1          	,0 ,"Tp Recolhim."	,"Tp Recolhim." ,"Tp Recolhim."	,"Tipo de Recolhimento"   		,"Tipo de Recolhimento" 	,"Tipo de Recolhimento"		,"9"   		,"NAOVAZIO() .AND. PERTENCE('123')"	,X3_UOB  ,""                                                       														,""  		,1 ,X3_UOB_R 	,""  ,"" ,"S"  ,"N" ,"A"  ,"R"   ,"S" ,""   	,cBoxRAW                                                 			,cBoxRAW                                                  		,cBoxRAW                                                					,"" ,"" ,"" ,""   ,"","S"})


			//aSiXCpos    IND,ORD,"CHAVE"          						,"DESCRICAO"       									,"DESCSPA"            								,"DESCENG","PROPRI"									,"F3","NICKNAME","SHOWPESQ
	aAdd(aSiXCpos,{"RAW","1","RAW_FILIAL+RAW_MAT+RAW_FOLMES+RAW_TPFOL"	,"Filial + Matricula + Per Apuracao + Tipo Folha"	,"Filial + Matricula + Per Apuracao + Tipo Folha"	,"Filial + Matricula + Per Apuracao + Tipo Folha"	,"RAW",""         ,"S"})
 
 			// {"X9_DOM","X9_IDENT"	,"X9_CDOM"		,"X9_EXPDOM"	,"X9_EXPCDOM"	,"X9_PROPRI","X9_LIGDOM","X9_LIGCDOM","X9_CONDSQL","X9_USEFIL","X9_ENABLE"}
	aAdd( aSX9Cpos ,{"SRA","001"	,"RAW"  		,"RA_MAT"	    ,"RAW_MAT"     	,"S"   		,"1"   		,"N"    	,""    			,"S"   ,"S"    ,"1"    ,"1"})

       
//###############################################
//DETALHE DE MULTIPLOS VINCULOS - RAZ
//###############################################

	//aSX2Cpos		 CHAVE	,PATH		,ARQUIVO			,NOME								,NOMESPA							,NOMEENG			                ,ROTINA	   ,MODO	    				,DELET	,TTS	,UNICO					    								,PYME	    ,MODOUN	   					,MODOEMP				,SYSOBJ,USROBJ,X2_POSLGT
	aAdd(aSX2Cpos,	{"RAZ"	,""	       ,"RAZ"+cEmpAnt+"0"	,"Detalhes Multiplos Vinculos"		,"Detalhes Multiplos Vinculos"		,"Detalhes Multiplos Vinculos"   	,"" 		,FwModeAccess("SRA",3)	    ,0		,""		,"RAZ_FILIAL+RAZ_MAT+RAZ_FOLMES+RAZ_TPFOL+RAZ_INSCR"	 	,"S"	    ,FwModeAccess("SRA",2)	   ,FwModeAccess("SRA",1)	,"GPEA924"	})

	//           "ARQ","ORD" ,"CAMPO"  		,"TP","TAM"       	,"Dec","TITULO"   	,"TITSPA"    	,"TITENG"     	,"DESCRIC"                     	,"DESCSPA"                 	,"DESCENG"              	,"PIC"  			,"VALID"                        																	,"USADO","RELACAO"                   						,"F3"		,NL,RESERV   ,CHK 	,TRG,PRP ,BRW,VISL ,CTXT ,OBR,VUSER		,CBOX"                                               				,"CBOXSPA"                                          			,CBOXENG                                          							,PC,WHEN,IBW,SXG,Fd,PYME   ,"CONDSQL"   ,"CHKSQL"}
	aAdd(aSX3Cpos,{"RAZ","01" ,"RAZ_FILIAL"	,"C" ,FWSIZEFILIAL(),0 ,"Filial"     	,"Sucursal"    	,"Branch"     	,"Filial"      					,"Sucursal"    				,"Branch"                	,""     			,""                              																	,X3_nU   ,"SRA->RA_FILIAL"                                  ,"XM0"		,1 ,X3_nU_R   ,""  	,"" ,"S"  ,""  ,"V"  ,"R"   ,"S" ,""   	,""                                                					,""                                                  			,""                                                							,"" ,"" ,"" ,"033","","S"})
	aAdd(aSX3Cpos,{"RAZ","02" ,"RAZ_MAT"   	,"C" ,6             ,0 ,"Matrícula"  	,"Matrícula"   	,"Registration"	,"Matrícula do Funcionário"  	,"Matricula del Empleado"	,"Employee Registration"	,"999999"			,"NAOVAZIO()"                    																	,X3_iUOB ,"SRA->RA_MAT"                                     ,"SRA"		,1 ,X3_iUOB_R ,""  	,"" ,"S"  ,"S" ,"V"  ,"R"   ,"S" ,""  	 ,""                                                 				,""                                                   			,""                                               							,"" ,"" ,"" ,""   ,"","S"})
	aAdd(aSX3Cpos,{"RAZ","03" ,"RAZ_FOLMES"	,"C" ,6           	,0 ,"Per Apur"		,"Per Apur"		,"Per Apur" 	,"Período de  Apuração"      	,"Período de  Apuração"		,"Período de  Apuração"  	,"999999"  			,"NAOVAZIO() .AND. fVldMesAno(SUPERGETMV('MV_FOLMES'),2)"											,X3_UOB  ,"FwFldGet('RAW_FOLMES')"         					,""  		,1 ,X3_UOB_R  ,""  ,"" ,"S"  ,"S" ,"A"  ,"R"   ,"S" ,""   	,""                 												,""                     										,""                       													,"" ,"" ,"" ,""   ,"","S"})
	aAdd(aSX3Cpos,{"RAZ","04" ,"RAZ_TPFOL" 	,"C" ,1           	,0 ,"Tipo Folha" 	,"Tipo Folha" 	,"Tipo Folha" 	,"Tipo de Folha Pagamento"     	,"Tipo de Folha Pagamento" 	,"Tipo de Folha Pagamento" 	,"9"   				,"NAOVAZIO() .AND. PERTENCE('12')"																	,X3_UOB  ,"FwFldGet('RAW_TPFOL')"                           ,""  		,1 ,X3_UOB_R ,""  	,"" ,"S"  ,"S" ,"A"  ,"R"   ,"S" ,""   	,"1=Folha Pagto Mensal;2=Folha 13. Salário"							,"1=Folha Pagto Mensal;2=Folha 13. Salário"						,"1=Folha Pagto Mensal;2=Folha 13. Salário"									,"" ,"" ,"" ,""   ,"","S"})
	aAdd(aSX3Cpos,{"RAZ","05" ,"RAZ_TPINS" 	,"C" ,1          	,0 ,"Tp  Inscr."	,"Tp  Inscr." 	,"Tp  Inscr."	,"Tp Inscr Múltiplo Vínculo" 	,"Tp Inscr Múltiplo Vínculo","Tp Inscr Múltiplo Vínculo","9"   				,"NAOVAZIO() .AND. PERTENCE('12')"																	,X3_UOB  ,""                                                ,""  		,1 ,X3_UnOB_R ,""  	,"S","S"  ,"N" ,"A"  ,"R"   ,"S" ,""  	,"1=CNPJ;2=CPF"                                                 	,"1=CNPJ;2=CPF"                                              	,"1=CNPJ;2=CPF"                                                				,"" ,""	,"" ,""   ,"","S"})
	aAdd(aSX3Cpos,{"RAZ","06" ,"RAZ_INSCR" 	,"C" ,14          	,0 ,"Nr Inscrição"	,"Nr Inscrição"	,"Nr Inscrição"	,"Nr Inscr Múltiplo Vínculo" 	,"Nr Inscr Múltiplo Vínculo","Nr Inscr Múltiplo Vínculo","@!"  				,"NAOVAZIO() .AND. fGP924INSC()"																	,X3_UOB  ,""                                                ,""  		,1 ,X3_UnOB_R ,""  	,"" ,"S"  ,"N" ,"A"  ,"R"   ,"S" ,""  	,""                                                 				,""                                              	,""                                                										,"" ,""	,"" ,""   ,"","S"})
	aAdd(aSX3Cpos,{"RAZ","07" ,"RAZ_VALOR" 	,"N" ,12          	,2 ,"Valor Remun"	,"Valor Remun"	,"Valor Remun"	,"Valor da Remuneração" 		,"Valor da Remuneração"		,"Valor da Remuneração"		,"@E 9,999,999.99" 	,"IIF(FwFldGet('RAW_TPREC')#'3',(NAOVAZIO() .AND. POSITIVO() .AND. fGP924VAL('VALOR')),POSITIVO())"	,X3_UOB  ,""                                                ,""  		,1 ,X3_UnOB_R ,""  	,"" ,"S"  ,"N" ,"A"  ,"R"   ,"S" ,""  	,""                                                 				,""                                              	,""                                                										,"" ,""	,"" ,""   ,"","S"})
	aAdd(aSX3Cpos,{"RAZ","08" ,"RAZ_CATEG" 	,"C" ,3          		,0 ,"Cat eSocial"	,"Cat.eSocial"	,"Cat.eSocial"	,"Cat.eSocial" 		,"Cat.eSocial"		,"Cat.eSocial"		,"@!" 	,""	,X3_UOB  ,""                                                ,"S49B"  		,1 ,X3_UnOB_R ,""  	,"" ,"S"  ,"N" ,"A"  ,"R"   ,"S" ,""  	,""                                                 				,""                                              	,""                                                										,"" ,""	,"" ,""   ,"","S"})
	
			//aSiXCpos    IND,ORD,"CHAVE"          									,"DESCRICAO"       											,"DESCSPA"            										,"DESCENG","PROPRI"											,"F3","NICKNAME","SHOWPESQ
	aAdd(aSiXCpos,{"RAZ","1","RAZ_FILIAL+RAZ_MAT+RAZ_FOLMES+RAZ_TPFOL+RAZ_INSCR"	,"Filial + Matricula + Per Apuracao + Tipo Folha + Inscri"	,"Filial + Matricula + Per Apuracao + Tipo Folha + Inscri"	,"Filial + Matricula + Per Apuracao + Tipo Folha + Inscri"	,"RAZ",""         ,"S"})

 			// {"X9_DOM","X9_IDENT"	,"X9_CDOM"		,"X9_EXPDOM"	,"X9_EXPCDOM"	,"X9_PROPRI","X9_LIGDOM","X9_LIGCDOM","X9_CONDSQL","X9_USEFIL","X9_ENABLE"}
	aAdd( aSX9Cpos ,{"SRA","001"	,"RAZ"  		,"RA_MAT"	    ,"RAZ_MAT"     	,"S"   		,"1"   		,"N"    	,""    			,"S"   ,"S"    ,"1"    ,"1"})
	aAdd( aSX9Cpos ,{"RAW","001"	,"RAZ"  		,"RAW_MAT"	    ,"RAZ_MAT"     	,"S"   		,"1"   		,"N"    	,""    			,"S"   ,"S"    ,"1"    ,"1"})

	//            {"X7_CAMPO"	,"X7_SEQUENC"	,"X7_REGRA"  ,"X7_CDOMIN","X7_TIPO","X7_SEEK"	,"X7_ALIAS"	,"X7_ORDEM","X7_CHAVE"                           		,"X7_CONDIC"      ,"X7_PROPRI"}
	aAdd( aSX7cPos ,{"RAZ_TPINS","001"        ,"SRA->RA_CIC","RAZ_INSCR"   ,"P"	     ,"N"       ,""       ,0         ,""  											,"M->RAZ_TPINS=='2'" 					,"S" })
	aAdd( aSX7cPos ,{"RAZ_TPINS","002"        ,'""'			,"RAZ_INSCR"   ,"P"	     ,"N"       ,""       ,0         ,""  											,"M->RAZ_TPINS=='1'" 					,"S" })

	
//###############################################
//FUNCIONARIOS TEMPORARIOS - RBW
//###############################################

	//aSX2Cpos		 CHAVE	,PATH		,ARQUIVO			,NOME							,NOMESPA							,NOMEENG			                ,ROTINA	   ,MODO	    				,DELET	,TTS	,UNICO					    					,PYME	    ,MODOUN	   					,MODOEMP				,SYSOBJ,USROBJ,X2_POSLGT
	aAdd(aSX2Cpos,  {"RBW"  ,""        ,"RBW"+cEmpAnt+"0" 	,"Funcionarios Temporarios"     ,"Personal Temporal"                ,"Temporary Staff"                  , ""      	,FwModeAccess("SRA",3)   	,0     	,""     ,"RBW_FILIAL+RBW_MAT" 	                        ,"S"   	    ,FwModeAccess("SRA",2)	   ,FwModeAccess("SRA",1)	,"GPEA927"	})                                            

    //             "ARQ","ORD","CAMPO"  	,"TP","TAM"       	,"Dec","TITULO"   	 ,"TITSPA"    	 ,"TITENG"     	,"DESCRIC"                     	,"DESCSPA"                 	,"DESCENG"              	,"PIC"  	        ,"VALID"                     ,"USADO","RELACAO"       ,"F3"	 ,NL,RESERV   	,CHK ,TRG,PRP ,BRW,VISL ,CTXT ,OBR,VUSER		,CBOX"                                               				,"CBOXSPA"                                          			,CBOXENG                                          							,PC,WHEN,IBW,SXG,Fd,PYME   ,"CONDSQL"   ,"CHKSQL"}
	aAdd(aSX3Cpos,{"RBW","01" ,"RBW_FILIAL"	,"C" ,FWSIZEFILIAL(),0 ,"Filial"      	 ,"Sucursal"     ,"Branch"      ,"Filial"      				,"Sucursal"    				,"Branch"                	,""     	        ,""                      ,X3_nU  ,"SRA->RA_FILIAL", "XM0",1 ,X3_nU_R   	,""  ,"" ,"S"  ,""  ,"V"  ,"R"   ,"S" ,"",""     ,""     ,""     ,"","" 		   ,"","033","","S"})
	aAdd(aSX3Cpos,{"RBW","02" ,"RBW_MAT"   	,"C" ,6           	,0 ,"Matrícula"   	 ,"Matrícula"    ,"Registration","Numero da Matricula"     	,"Matricula del Empleado"	,"Employee Registration"	,"999999"	        ,""                      ,X3_UOB ,"SRA->RA_MAT"	  ,"SRA" ,1 ,X3_iUOB_R 	,""  ,"" ,"S"  ,"S" ,"V"  ,"R"   ,"S" ,"",""     ,""     ,""     ,"","" 		   ,"",""   ,"","S"})
	aAdd(aSX3Cpos,{"RBW","03" ,"RBW_MOTIVO"	,"C" ,1           	,0 ,"Mot Contratacao","Mot Contrat." ,"Mot Contrat.","Motivo da Contrat."   		,"Motivo da Contratacao"	,"Motivo da Contratacao"  	,"9"  	            ,"PERTENCE('12')"			 ,X3_UOB ,""			  ,""  	 ,1 ,X3_UOB_R 	,""  ,"S","S"  ,"S" ,"A"  ,"R"   ,"S" ,"",cBoxRBW,cBoxRBW,cBoxRBW,"","" 		   ,"",""   ,"","S"})	
	aAdd(aSX3Cpos,{"RBW","04" ,"RBW_MATSUB" ,"C" ,6           	,0 ,"Mat. Subst." 	 ,"Mat. Subst."	 ,"Mat. Subst."	,"Matricula do Substituido"		,"Matricula do Substituido"	,"Matricula do Substituido"	,"999999"	        ,"fGp927Valid('RBW_MATSUB')" ,X3_UOB ,""            ,"SRA" ,1 ,X3_nU_R 	,""  ,"S","S"  ,"S" ,"A"  ,"R"   ,"S" ,"",""     ,""     ,""     ,"","fGp927When()","",""   ,"","S"})
	aAdd(aSX3Cpos,{"RBW","05" ,"RBW_CPFSUB"	,"C" ,11          	,0 ,"CPF Subst."   	 ,"CPF Subst."	 ,"CPF Subst."  ,"CPF do Func. Substituido"     ,"CPF del Empleado Subst."	,"Employee CPF Subst."      ,"@R 999.999.999-99","fGp927Valid('RBW_CPFSUB') ",X3_UOB ,""			  ,""  	 ,1 ,X3_nU_R 	,""  ,"" ,"S"  ,"S" ,"V"  ,"R"   ,"S" ,"",""	 ,""	 ,""	 ,"",""            ,"",""   ,"","S"})	
	aAdd(aSX3Cpos,{"RBW","06" ,"RBW_JUST"	,"C" ,254			,0 ,"Just.Contrat"	 ,"Just.Contrat" ,"Just.Contrat","Justificativa da contratação"    	,"Justificativa da contratação"  	,"Justificativa da contratação"  						,"@!"       				,"" 								,X3_UOB_R	,''      				,""		,1 ,X3_UOB_R	,""  ,"" ,"S" ,"N","A"  ,"R"  ,"N" ,""   ,""	,"",""	,"" ,""  			,"" ,"","","S"} )
	aAdd(aSX3Cpos,{"RBW","07" ,"RBW_TPCONT"	,"C" ,1				,0 ,"Tp de Inc.Contr.",	"Tp de Inc.Contr." 	,"Tp de Inc.Contr." 	,"Tp de Incl do Contrat"    	,"Tp de Incl do Contrat"  	,"Tp de Incl do Contrat"  						,"@!"       				,"VAZIO() .OR. Pertence ('123')" 								,X3_UOB_R 	,''      				,""		,1 ,X3_UOB_R	,"'2'"  ,"" ,"S" ,"N","A"  ,"R"  ,"N" ,""   ,"1=Local sem filiais;2=Estudo de Mercado;3=Contratação superior a 3 meses"	,"1=Local sem filiais;2=Estudo de Mercado;3=Contratação superior a 3 meses","1=Local sem filiais;2=Estudo de Mercado;3=Contratação superior a 3 meses"	,"" ,""  			,"" ,"","","S"} )
			//aSiXCpos    IND,ORD,"CHAVE"          						,"DESCRICAO"       									,"DESCSPA"            								,"DESCENG","PROPRI"									,"F3","NICKNAME","SHOWPESQ
	aAdd(aSiXCpos,{"RBW","1","RBW_FILIAL+RBW_MAT"	                    ,"Filial + Matricula"	                            ,"Filial + Matricula"	                            ,"Filial + Matricula"	                            ,"RBW",""         ,"S"})    

 			// {"X9_DOM","X9_IDENT"	,"X9_CDOM"		,"X9_EXPDOM"	,"X9_EXPCDOM"	,"X9_PROPRI","X9_LIGDOM","X9_LIGCDOM","X9_CONDSQL","X9_USEFIL","X9_ENABLE"}
	aAdd( aSX9Cpos ,{"SRA","001"	,"RBW"  		,"RA_MAT"	    ,"RBW_MAT"  	,"S"   		,"1"   		,"1"    	,""    			,"S"   ,"S"    ,"1"    ,"1"})        
	
	//              {"X7_CAMPO"	 ,"X7_SEQUENC","X7_REGRA"   ,"X7_CDOMIN" ,"X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE"                       ,"X7_CONDIC","X7_PROPRI"}
	aAdd( aSX7cPos ,{"RBW_MATSUB","001"       ,"SRA->RA_CIC","RBW_CPFSUB","P"	    ,"S"      ,"SRA"     ,1         ,"xFilial('SRA') + M->RBW_MATSUB" ,""         ,"S"})
	aAdd( aSX7cPos ,{"RBW_MOTIVO","001"       ,''           ,"RBW_MATSUB","P"	    ,"N"      ,""        ,1         ,""                               ,""         ,"S"})    
	aAdd( aSX7cPos ,{"RBW_MOTIVO","002"       ,''           ,"RBW_CPFSUB","P"	    ,"N"      ,""        ,1         ,""                               ,""         ,"S"})    

	
//###############################################
//CENTRO DE CUSTO - CTT
//###############################################
	//				{"XA_ALIAS"	,"XA_ORDEM"	,"XA_DESCRIC"			,"XA_DESCSPA"		,"XA_DESCENG"	,"XA_PROPRI"	}
	aAdd( aSXACpos,	{"CTT"     	,"1"  		,"Cadastro"  			,"Cadastro"			,"Cadastro"  	,"S"        	})
	aAdd( aSXACpos,	{"CTT"     	,"2"  		,"Tomador"  			,"Tomador"			,"Tomador"  	,"S"        	})

	dbSelectArea("SX3")
	DbSetOrder(1)
	SX3->(dbSeek( "CTT" ))
	While SX3->X3_ARQUIVO=="CTT"
		fEncCMPUpdField("SX3",2,SX3->X3_CAMPO   	,"X3_FOLDER"	, cCadastro)
		SX3->(DbSkip())
	End

	fEncCMPUpdField("SX3",2,"CTT_NOME"   	,"X3_FOLDER"	, cTomador)
	fEncCMPUpdField("SX3",2,"CTT_TIPO"   	,"X3_FOLDER"	, cTomador)
	fEncCMPUpdField("SX3",2,"CTT_CEI"   	,"X3_FOLDER"	, cTomador)
	fEncCMPUpdField("SX3",2,"CTT_ENDER"   	,"X3_FOLDER"	, cTomador)
	fEncCMPUpdField("SX3",2,"CTT_BAIRRO"   	,"X3_FOLDER"	, cTomador)
	fEncCMPUpdField("SX3",2,"CTT_CEP"   	,"X3_FOLDER"	, cTomador)
	fEncCMPUpdField("SX3",2,"CTT_ESTADO"   	,"X3_FOLDER"	, cTomador)
	fEncCMPUpdField("SX3",2,"CTT_CODMUN"   	,"X3_FOLDER"	, cTomador)
	fEncCMPUpdField("SX3",2,"CTT_MUNIC"  	,"X3_FOLDER"	, cTomador)	
	fEncCMPUpdField("SX3",2,"CTT_VALFAT"   	,"X3_FOLDER"	, cTomador)
	fEncCMPUpdField("SX3",2,"CTT_RECFAT"   	,"X3_FOLDER"	, cTomador)
	fEncCMPUpdField("SX3",2,"CTT_RETIDO"   	,"X3_FOLDER"	, cTomador)
	fEncCMPUpdField("SX3",2,"CTT_OCORRE"   	,"X3_FOLDER"	, cTomador)
	fEncCMPUpdField("SX3",2,"CTT_PEREMP"   	,"X3_FOLDER"	, cTomador)
	fEncCMPUpdField("SX3",2,"CTT_PERCAC"   	,"X3_FOLDER"	, cTomador)
	fEncCMPUpdField("SX3",2,"CTT_PERFPA"   	,"X3_FOLDER"	, cTomador)

	fEncCMPUpdField("SX3",2,"CTT_NOME"   	,"X3_USADO"	, X3_UOB)
	fEncCMPUpdField("SX3",2,"CTT_TIPO"   	,"X3_USADO"	, X3_UOB)
	fEncCMPUpdField("SX3",2,"CTT_CEI"   	,"X3_USADO"	, X3_UOB)
	fEncCMPUpdField("SX3",2,"CTT_ENDER"   	,"X3_USADO"	, X3_UOB)
	fEncCMPUpdField("SX3",2,"CTT_BAIRRO"   	,"X3_USADO"	, X3_UOB)
	fEncCMPUpdField("SX3",2,"CTT_CEP"   	,"X3_USADO"	, X3_UOB)
	fEncCMPUpdField("SX3",2,"CTT_CODMUN"   	,"X3_USADO"	, X3_UOB)
	fEncCMPUpdField("SX3",2,"CTT_MUNIC"  	,"X3_USADO"	, X3_UOB)
	fEncCMPUpdField("SX3",2,"CTT_ESTADO"   	,"X3_USADO"	, X3_UOB)
	fEncCMPUpdField("SX3",2,"CTT_VALFAT"   	,"X3_USADO"	, X3_UOB)
	fEncCMPUpdField("SX3",2,"CTT_RECFAT"   	,"X3_USADO"	, X3_UOB)
	fEncCMPUpdField("SX3",2,"CTT_RETIDO"   	,"X3_USADO"	, X3_UOB)
	fEncCMPUpdField("SX3",2,"CTT_OCORRE"   	,"X3_USADO"	, X3_UOB)
	fEncCMPUpdField("SX3",2,"CTT_PEREMP"   	,"X3_USADO"	, X3_UOB)
	fEncCMPUpdField("SX3",2,"CTT_PERCAC"   	,"X3_USADO"	, X3_UOB)
	fEncCMPUpdField("SX3",2,"CTT_PERFPA"   	,"X3_USADO"	, X3_UOB)

	fEncCMPUpdField("SX3",2,"CTT_NOME"   	,"X3_RESERV"	, X3_UnOB_R)
	fEncCMPUpdField("SX3",2,"CTT_TIPO"   	,"X3_RESERV"	, X3_UnOB_R)
	fEncCMPUpdField("SX3",2,"CTT_CEI"   	,"X3_RESERV"	, X3_UnOB_R)
	fEncCMPUpdField("SX3",2,"CTT_ENDER"   	,"X3_RESERV"	, X3_UnOB_R)
	fEncCMPUpdField("SX3",2,"CTT_BAIRRO"   	,"X3_RESERV"	, X3_UnOB_R)
	fEncCMPUpdField("SX3",2,"CTT_CEP"   	,"X3_RESERV"	, X3_UnOB_R)
	fEncCMPUpdField("SX3",2,"CTT_CODMUN"   	,"X3_RESERV"	, X3_UnOB_R)
	fEncCMPUpdField("SX3",2,"CTT_MUNIC"  	,"X3_RESERV"	, X3_UnOB_R)
	fEncCMPUpdField("SX3",2,"CTT_ESTADO"   	,"X3_RESERV"	, X3_UnOB_R)
	fEncCMPUpdField("SX3",2,"CTT_VALFAT"   	,"X3_RESERV"	, X3_UnOB_R)
	fEncCMPUpdField("SX3",2,"CTT_RECFAT"   	,"X3_RESERV"	, X3_UnOB_R)
	fEncCMPUpdField("SX3",2,"CTT_RETIDO"   	,"X3_RESERV"	, X3_UnOB_R)
	fEncCMPUpdField("SX3",2,"CTT_OCORRE"   	,"X3_RESERV"	, X3_UnOB_R)
	fEncCMPUpdField("SX3",2,"CTT_PEREMP"   	,"X3_RESERV"	, X3_UnOB_R)
	fEncCMPUpdField("SX3",2,"CTT_PERCAC"   	,"X3_RESERV"	, X3_UnOB_R)
	fEncCMPUpdField("SX3",2,"CTT_PERFPA"   	,"X3_RESERV"	, X3_UnOB_R)
	
	nOrdemCTT	:= 69

	fEncCMPUpdField("SX3",2,"CTT_TIPO"   	,"X3_TRIGGER"	, "S")

		//           "ARQ","ORD" 					,"CAMPO"  		,"TP","TAM"       	,"Dec","TITULO"   	,"TITSPA"    	,"TITENG"     	,"DESCRIC"                     	,"DESCSPA"                 	,"DESCENG"              	,"PIC"  					,"VALID"                        		,"USADO","RELACAO"                   												,"F3"		,NL,RESERV   	,CHK ,TRG	,PRP ,BRW,VISL ,CTXT ,OBR,VUSER		,CBOX"                                               				,"CBOXSPA"                                          			,CBOXENG                                          							,PC,WHEN,IBW,SXG,Fd,PYME   ,"CONDSQL"   ,"CHKSQL"}
	aAdd(aSX3Cpos,{"CTT",RetAsc(STR(++nOrdemCTT),2,.T.) 	,"CTT_TPLOT" 	,"C" ,2 ,0 			,"Tipo Lotação" 	,"Tipo Lotação"    	,"Tipo Lotação"    	,"Tipo Lotação" 				,"Tipo Lotação"				,"Tipo Lotação"         	,"@!"     	,'VAZIO() .OR. fGPM17vLT(M->CTT_TPLOT)'	,X3_UOB  ,""																		,"S57"  	,1 ,X3_UnOB_R  	,""  ,"S"  	,"S"  ,"N" ,"A"  ,"R"  ,"N" ,""   ,""      ,""        ,""      	,"" ,'IIf(FindFunction("fEFDSocial"),fEFDSocial()[2],.F.)' 	,"" ,"",cTomador,"S"})
	aAdd(aSX3Cpos,{"CTT",RetAsc(STR(++nOrdemCTT),2,.T.) 	,"CTT_DTPLO" 	,"C" ,100,0 		,"Desc Lotação" 	,"Desc Lotação"    	,"Desc Lotação"   	,"Descrição Tipo Lotação" 		,"Descrição Tipo Lotação"	,"Descrição Tipo Lotação"  	,"@!"     	,''										,X3_UOB  ,"If(!Inclui .AND.!EMPTY(M->CTT_TPLOT) ,fGPM17LOT(M->CTT_TPLOT),'')"	,""    		,1 ,X3_UnOB_R  	,""  ,""  	,"S"  ,"N" ,"V"  ,"V"  ,"N" ,""   ,""      ,""        ,""      	,"" ,"" 	,"" ,"",cTomador,"S"})

	fEncCMPUpdField("SX3",2,"CTT_NOME"   	,"X3_ORDEM"		, RetAsc(STR(++nOrdemCTT),2,.T.))
	fEncCMPUpdField("SX3",2,"CTT_TIPO"   	,"X3_ORDEM"		, RetAsc(STR(++nOrdemCTT),2,.T.))
	fEncCMPUpdField("SX3",2,"CTT_CEI"   	,"X3_ORDEM"		, RetAsc(STR(++nOrdemCTT),2,.T.))

		//           "ARQ","ORD" 					,        "CAMPO"  		,"TP","TAM","Dec"	,"TITULO"   			,"TITSPA"    		,"TITENG"     		,"DESCRIC"                     	,"DESCSPA"                 	,"DESCENG"              	,"PIC"  	,"VALID"                        					,"USADO","RELACAO"   																				,"F3"		,NL,RESERV   	,CHK ,TRG	,PRP  ,BRW	,VISL ,CTXT ,OBR	,VUSER	,CBOX"							,"CBOXSPA"                          	,CBOXENG  						,PC	,WHEN																	,IBW,SXG,Fd,PYME   ,"CONDSQL"   ,"CHKSQL"}
	aAdd(aSX3Cpos,{"CTT",RetAsc(STR(++nOrdemCTT),2,.T.) 	,"CTT_TIPO2" 	,"C" ,1 ,0 			,"Tp eSocial" 			,"Tp eSocial"    	,"Tp eSocial"    	,"Tipo Tomador eSocial" 		,"Tipo Tomador eSocial"		,"Tipo Tomador eSocial"     ,"@!"     	,"fGp17VlLot(M->CTT_TPLOT, M->CTT_TIPO2)"			,X3_UOB  ,""																						,""    		,1 ,X3_UnOB_R  	,""  ,"S"  	,"S"  ,"N" ,"A"  ,"R"  ,"N" 	,""   	,"1=CNPJ;2=CPF;3=CAEPF;4=CNO" 	,"1=CNPJ;2=CPF;3=CAEPF;4=CNO"  			,"1=CNPJ;2=CPF;3=CAEPF;4=CNO"   ,"" ,"FindFunction('fGPM17INSC') .AND. fGPM17T2(M->CTT_TPLOT)"	,"" ,"",cTomador,"S"})
	aAdd(aSX3Cpos,{"CTT",RetAsc(STR(++nOrdemCTT),2,.T.) 	,"CTT_CEI2"  	,"C" ,14,0 			,"Insc eSocial" 		,"Insc eSocial" 	,"Insc eSocial" 	,"Inscr. Tomador eSocial"  		,"Inscr. Tomador eSocial" 	,"Inscr. Tomador eSocial"	,"@!" 		,"VAZIO() .OR. fGPM17INSC(M->CTT_TIPO2, M->CTT_CEI2)",X3_UOB ,""																						,""   		,1 ,X3_UnOB_R  	,""  ,""	,"S"  ,"N" ,"A"  ,"R"  ,"N" 	,""   	,""      					,""        								,""      						,"" ,"FindFunction('fGPM17INSC') .AND. fGPM17T2(M->CTT_TPLOT)" 	,"" ,"",cTomador,"S"})
	aAdd(aSX3Cpos,{"CTT",RetAsc(STR(++nOrdemCTT),2,.T.) 	,"CTT_LOGRTP" 	,"C" ,4 ,0 			,"Tipo Lograd" 			,"Tipo Lograd" 		,"Tipo Lograd"    	,"Tipo Logradouro" 				,"Tipo Logradouro"			,"Tipo Logradouro"        	,"@!"     	,"VAZIO() .OR. (ValidRCC('S054',M->CTT_LOGRTP,1,4))",X3_UOB  ,""																						,"S54"    	,1 ,X3_UnOB_R  	,""  ,"S"  	,"S"  ,"N" ,"A"  ,"R"  ,"N" 	,""   	,""      ,""        ,""      	,"" ,'FindFunction("FGP17LG20")' 					,"" ,"",cTomador,"S"})
	aAdd(aSX3Cpos,{"CTT",RetAsc(STR(++nOrdemCTT),2,.T.) 	,"CTT_LOGRTD" 	,"C" ,10,0 			,"Des.Tp.Logr" 			,"Des.Tp.Logr" 		,"Des.Tp.Logr" 		,"Descrição Tp Logradouro"  	,"Descrição Tp Logradouro" 	,"Descrição Tp Logradouro"	,"@!" 		,""													,X3_UOB  ,"If(Inclui,'',IIf(FindFunction('fDescRCC'),fDescRCC('S054',CTT->CTT_LOGRTP,1,4,5,20),''))",""   		,1 ,X3_UnOB_R  	,""  ,""  	,"S"  ,"N" ,"V"  ,"V"  ,"N" 	,""  	,""      ,""        ,""      	,"" ,""  					,"" ,"",cTomador,"S"})
	aAdd(aSX3Cpos,{"CTT",RetAsc(STR(++nOrdemCTT),2,.T.) 	,"CTT_LOGRDS" 	,"C" ,80,0 			,"Descr.Lograd"			,"Des.Tp.Logr" 		,"Des.Tp.Logr" 		,"Descrição Logradouro"			,"Descrição Logradouro"     ,"Descrição Logradouro" 	,"@!" 		,""													,X3_UOB  ,""     																					,""   		,1 ,X3_UnOB_R  	,""  ,"S" 	,"S"  ,"N" ,"A"  ,"R"  ,"N" 	,""   	,""      ,""        ,""      	,"" ,'FindFunction("fGP17LG20")'  					,"" ,"",cTomador,"S"})
	aAdd(aSX3Cpos,{"CTT",RetAsc(STR(++nOrdemCTT),2,.T.) 	,"CTT_LOGRNR" 	,"C" ,10,0 			,"NrLogradouro"			,"NrLogradouro"		,"NrLogradouro" 	,"Número Logradouro"  			,"Número Logradouro"       	,"Número Logradouro"     	,"@!" 		,""													,X3_UOB  ,""     																					,""   		,1 ,X3_UnOB_R 	,""  ,""  	,"S"  ,"N" ,"A"  ,"R"  ,"N" 	,""   	,""      ,""        ,""      	,"" ,""  					,"" ,"",cTomador,"S"})

	fEncCMPUpdField("SX3",2,"CTT_ENDER"   	,"X3_ORDEM"	, RetAsc(STR(++nOrdemCTT),2,.T.))

	aAdd(aSX3Cpos,{"CTT",STRZERO(++nOrdemCTT,2) 	,"CTT_COMPL"  	,"C" ,30,0 			,"Compl Logradouro"		,"Compl Logradouro"	,"Compl Logradouro" ,"Complemento Logradouro"  		,"Complemento Logradouro"    ,"Complemento Logradouro"   ,"@!" 		,""													,X3_UOB  ,""     													,""   		,1 ,X3_UnOB_R 	,""  ,""  ,"S"  ,"N" ,"A"  ,"R"  ,"N" ,""   ,""      ,""        ,""      	,"" ,""  					,"" ,"",cTomador,"S"})

	fEncCMPUpdField("SX3",2,"CTT_BAIRRO"   	,"X3_ORDEM"	, RetAsc(STR(++nOrdemCTT),2,.T.))
	fEncCMPUpdField("SX3",2,"CTT_CEP"   	,"X3_ORDEM"	, RetAsc(STR(++nOrdemCTT),2,.T.))
	fEncCMPUpdField("SX3",2,"CTT_ESTADO"   	,"X3_ORDEM"	, RetAsc(STR(++nOrdemCTT),2,.T.))
	fEncCMPUpdField("SX3",2,"CTT_CODMUN"   	,"X3_ORDEM"	, RetAsc(STR(++nOrdemCTT),2,.T.))
	fEncCMPUpdField("SX3",2,"CTT_CODMUN"   	,"X3_F3"	, "CC2CTT")
	fEncCMPUpdField("SX3",2,"CTT_CODMUN"   	,"X3_TRIGGER", "S")
	fEncCMPUpdField("SX3",2,"CTT_CODMUN"   	,"X3_VALID"	, "VAZIO() .OR. ExistCpo('CC2',M->CTT_ESTADO+M->CTT_CODMUN)")

		//           "ARQ","ORD" 					,"CAMPO"  		,"TP","TAM"	,"Dec"	,"TITULO"   		,"TITSPA"    	,"TITENG"     	,"DESCRIC"                     	,"DESCSPA"                 	,"DESCENG"      				,"PIC"  ,"VALID"           															,"USADO","RELACAO"                   																							,"F3"		,NL,RESERV   	,CHK,TRG	,PRP ,BRW,VISL ,CTXT ,OBR	,VUSER	,CBOX"                 "CBOXSPA"         ,CBOXENG            ,PC,WHEN,IBW,SXG,Fd,PYME   ,"CONDSQL"   ,"CHKSQL"}
	aAdd(aSX3Cpos,{"CTT",RetAsc(STR(++nOrdemCTT),2,.T.) 	,"CTT_DCODMU" 	,"C" ,80,0 			,"Nome Municip" 	,"Nome Municip" ,"Nome Municip" ,"Nom Munic Tomador eSocial" 	,"Nom Munic Tomador eSocial","Nom Munic Tomador eSocial" 	,"@!"    ,""																		,X3_UOB  ,"IF(Inclui,'',fDesc('CC2',CTT->CTT_ESTADO+CTT->CTT_CODMUN,'CC2_MUN',,CTT->CTT_FILIAL))"		,""    		,1 ,X3_UnOB_R  	,""  ,""  	,"S"  ,"N" ,"V"  ,"V"  ,"N" ,""   	,""      						,""        				,""   ,"" ,"" 	,"" ,"",cTomador,"S"})

	fEncCMPUpdField("SX3",2,"CTT_MUNIC"   	,"X3_ORDEM"	, RetAsc(STR(++nOrdemCTT),2,.T.))	
	
		//           "ARQ","ORD" 							,"CAMPO"  		,"TP","TAM"	,"Dec"	,"TITULO"   		,"TITSPA"    	,"TITENG"     	,"DESCRIC"                     	,"DESCSPA"                 	,"DESCENG"      				,"PIC"  ,"VALID"           															,"USADO","RELACAO"  ,"F3"		,NL,RESERV   	,CHK,TRG	,PRP ,BRW,VISL ,CTXT ,OBR	,VUSER	,CBOX"                 "CBOXSPA"         ,CBOXENG            ,PC,WHEN,IBW,SXG,Fd,PYME   ,"CONDSQL"   ,"CHKSQL"}
	aAdd(aSX3Cpos,{"CTT",RetAsc(STR(++nOrdemCTT),2,.T.) 	,"CTT_FPAS" 	,"C" ,3,0 		,"Cód. FPAS" 			,"Cód. FPAS" 	,"Cód.FPAS" 	,"Código FPAS"  				,"Código FPAS" 				  ,"Código FPAS"				,"999" 		 ,''					   												,X3_UOB  ,""		,""  		,1 ,X3_UnOB_R  	,""  ,"S"  	,"S"  ,"N" ,"A"  ,"R"  ,"N" ,""   	,""      			,""        			,""      			,"" ,"" 		   												,"" ,"",cTomador,"S"})
	aAdd(aSX3Cpos,{"CTT",RetAsc(STR(++nOrdemCTT),2,.T.) 	,"CTT_CODTER" 	,"C" ,4,0 		,"Terc FPAS"			,"Terc FPAS" 	,"Terc FPAS" 	,"Cód. Terceiro FPAS"  			,"Cód. Terceiro FPAS" 		  ,"Cód. Terceiro FPAS"		    ,"9999" 		 ,""																,X3_UOB  ,""		,""   		,1 ,X3_UnOB_R  	,""  ,""  	,"S"  ,"N" ,"A"  ,"R"  ,"N" ,""   	,""      			,""        			,""      			,"" ,"" 														,"" ,"",cTomador,"S"})
	
	fEncCMPUpdField("SX3",2,"CTT_PEREMP"   	,"X3_ORDEM"	, RetAsc(STR(++nOrdemCTT),2,.T.))
	fEncCMPUpdField("SX3",2,"CTT_PERFPA"   	,"X3_ORDEM"	, RetAsc(STR(++nOrdemCTT),2,.T.))
	fEncCMPUpdField("SX3",2,"CTT_PERCAC"   	,"X3_ORDEM"	, RetAsc(STR(++nOrdemCTT),2,.T.))
	
	aAdd(aSX3Cpos,{"CTT",RetAsc(STR(++nOrdemCTT),2,.T.)		,"CTT_FAP" 		,"N" ,6,4 	    ,"Fat.Acd.Prev"			,"Fat.Acd.Prev" , "Fat.Acd.Prev", "Fator acid. de prevencao"  	,"Fator acid. de prevencao"   ,"Fator acid. de prevencao"   ,"@E 9.9999" ,""							 											,X3_UOB  ,""	      																				,""   									,1 ,X3_UnOB_R	,""  ,"S"	,"S"  ,"N" ,"A"  , "R" , "N",""     ,""  				,""     			,""     			,"" ,""  														,"" ,"",cTomador,"S"})
	aAdd(aSX3Cpos,{"CTT",RetAsc(STR(++nOrdemCTT),2,.T.)		,"CTT_PERRAT"	,"N" ,6,4 	    ,"% RAT"			    ,"% RAT"       , "% RAT"      , "% Riscos Amb. Trabalho"  	,"% Riscos Amb. Trabalho"     ,"% Riscos Amb. Trabalho"     ,"@E 9.9999" ,""							 											,X3_UOB  ,""	      																				,""   									,1 ,X3_UnOB_R	,""  ,"S"	,"S"  ,"N" ,"A"  , "R" , "N",""     ,""  				,""     			,""     			,"" ,""  														,"" ,"",cTomador,"S"})
	
	fEncCMPUpdField("SX3",2,"CTT_OCORRE"   	,"X3_ORDEM"	, RetAsc(STR(++nOrdemCTT),2,.T.))		
	fEncCMPUpdField("SX3",2,"CTT_VALFAT"   	,"X3_ORDEM"	, RetAsc(STR(++nOrdemCTT),2,.T.))
	fEncCMPUpdField("SX3",2,"CTT_RETIDO"   	,"X3_ORDEM"	, RetAsc(STR(++nOrdemCTT),2,.T.))	
	fEncCMPUpdField("SX3",2,"CTT_RECFAT"   	,"X3_ORDEM"	, RetAsc(STR(++nOrdemCTT),2,.T.))
		//           "ARQ","ORD" 							,"CAMPO"  		,"TP","TAM"	,"Dec"	,"TITULO"   		,"TITSPA"    	,"TITENG"     	,"DESCRIC"                     	,"DESCSPA"                 	,"DESCENG"      				,"PIC"  ,"VALID"           															,"USADO","RELACAO"                   																							,"F3"			,NL,RESERV   	,CHK,TRG	,PRP ,BRW,VISL ,CTXT ,OBR	,VUSER	,CBOX"                 "CBOXSPA"         ,CBOXENG            ,PC,WHEN,IBW,SXG,Fd,PYME   ,"CONDSQL"   ,"CHKSQL"}	
	aAdd(aSX3Cpos,{"CTT",RetAsc(STR(++nOrdemCTT),2,.T.) 	,"CTT_ICTPAT" 	,"C" ,1 ,0 		,"Ind.Cont.Pat" 		,"Ind.Cont.Pat"	,"Ind.Cont.Pat"	,"Indice Contr. Patronal" 	   ,"Indice Contr. Patronal"	  ,"Indice Contr. Patronal"	    ,"@!"     	 ,"VAZIO() .OR. Pertence(' 12')"											,X3_UOB  ,""																						,""    									,1 ,X3_UnOB_R  	,""  ,"S"  	,"S"  ,"N" ,"A"  ,"R"  ,"N" ,""   	,"1=Contribuição Patronal Substituída;2=Contribuição Patronal não Substituída","1=Contribuição Patronal Substituída;2=Contribuição Patronal não Substituída","1=Contribuição Patronal Substituída;2=Contribuição Patronal não Substituída","" ,"" 														 ,"" ,"",cTomador,"S"})
	aAdd(aSX3Cpos,{"CTT",RetAsc(STR(++nOrdemCTT),2,.T.)		,"CTT_CNAE" 	,"C" ,9,0 	    ,"Cod CNAE"    		,"Cod CNAE"     , "Cod CNAE"    , "CNAE do Tomador"	,"CNAE do Tomador" ,"CNAE do Tomador" ,"9999-9/99" ,"(VAZIO() .OR. ExistCpo('CC3'))"											,X3_UOB  ,""		  																				,"CC3"									,1 ,X3_UnOB_R	,""  ,"S"	,"S"  ,"N" ,"A"  ,"R"  ,"N" ,""    ,""  												  						  ,""     																		,""     											  						  	  ,"" ,""  														 ,"" ,"",cTomador,"S"})	
	aAdd(aSX3Cpos,{"CTT",RetAsc(STR(++nOrdemCTT),2,.T.) 	,"CTT_TPINCT" 	,"C" ,1 ,0 		,"T.InsContrat" 		,"T.InsContrat"	,"T.InsContrat"	,"Tp Inscrição Contratante" 	,"Tp Inscrição Contratante"	  ,"Tp Inscrição Contratante"	,"@!"     	 ,"VAZIO() .OR. Pertence(' 12')"											,X3_UOB  ,""																						,""    									,1 ,X3_UnOB_R  	,""  ,"S"  	,"S"  ,"N" ,"A"  ,"R"  ,"N" ,""   	,"1=CNPJ;2=CPF"   									  						  ,"1=CNPJ;2=CPF"     															,"1=CNPJ;2=CPF"     								  						  ,"" ,"FindFunction('fGPM17INSC') .AND. (M->CTT_TPLOT == '02')" ,"" ,"",cTomador,"S"})
	aAdd(aSX3Cpos,{"CTT",RetAsc(STR(++nOrdemCTT),2,.T.) 	,"CTT_NRINCT" 	,"C" ,14,0 		,"N.InsContrat" 		,"N.InsContrat"	,"N.InsContrat"	,"Descrição Tp Logradouro"  	,"Descrição Tp Logradouro" 	  ,"Descrição Tp Logradouro"	,"@!" 		 ,"VAZIO() .OR. fGPM17INSC(ALLTRIM(M->CTT_TPINCT), ALLTRIM(M->CTT_NRINCT))"	,X3_UOB  ,""																						,""   									,1 ,X3_UnOB_R  	,""  ,""  	,"S"  ,"N" ,"A"  ,"R"  ,"N" ,""   	,""      											  						  ,""        																	,""      											 	 					  ,"" ,"FindFunction('fGPM17INSC') .AND. (!empty(M->CTT_TPINCT))","" ,"",cTomador,"S"})
	aAdd(aSX3Cpos,{"CTT",RetAsc(STR(++nOrdemCTT),2,.T.) 	,"CTT_TPINPR" 	,"C" ,1,0 		,"T.InsPropriet"		,"T.InsPropriet","T.InsPropriet","Tp Inscrição Proprietário"	,"Tp Inscrição Proprietário"  ,"Tp Inscrição Proprietário"  ,"@!" 		 ,"VAZIO() .OR. Pertence(' 12')"											,X3_UOB  ,""     																					,""   									,1 ,X3_UnOB_R  	,""  ,"S" 	,"S"  ,"N" ,"A"  ,"R"  ,"N" ,""   	,"1=CNPJ;2=CPF"     								  						  ,"1=CNPJ;2=CPF"     															,"1=CNPJ;2=CPF"     								  						  ,"" ,"FindFunction('fGPM17INSC') .AND. (M->CTT_TPLOT == '02')" ,"" ,"",cTomador,"S"})
	aAdd(aSX3Cpos,{"CTT",RetAsc(STR(++nOrdemCTT),2,.T.) 	,"CTT_NRINPR" 	,"C" ,14,0 		,"N.InsPropriet"		,"N.InsPropriet","N.InsPropriet","Nr Inscrição Proprietário" 	,"Nr Inscrição Proprietário"  ,"Nr Inscrição Proprietário"  ,"@!" 		 ,"VAZIO() .OR. fGPM17INSC(ALLTRIM(M->CTT_TPINPR), ALLTRIM(M->CTT_NRINPR))"	,X3_UOB  ,""     																					,""   									,1 ,X3_UnOB_R 	,""  ,""  	,"S"  ,"N" ,"A"  ,"R"  ,"N" ,""   	,""      											  						  ,""        																	,""      											  						  ,"" ,"FindFunction('fGPM17INSC') .AND. (!empty(M->CTT_TPINPR))","" ,"",cTomador,"S"})			

				// {"X9_DOM","X9_IDENT","X9_CDOM"	,"X9_EXPDOM"	,"X9_EXPCDOM"	,"X9_PROPRI","X9_LIGDOM","X9_LIGCDOM","X9_CONDSQL","X9_USEFIL","X9_ENABLE"}
	aAdd( aSX9Cpos ,{"CC2"	,"001"		,"CTT"  	,"CC2_CODMUN"   ,"CTT_CODMUN"    ,"S"   	,"1"   ,"N"    ,""    ,"S"   ,"S"    ,"2"    ,"2"})

		//            {"X7_CAMPO","X7_SEQUENC","X7_REGRA"  					,"X7_CDOMIN"			,"X7_TIPO","X7_SEEK","X7_ALIAS"	,"X7_ORDEM","X7_CHAVE"                           ,"X7_CONDIC"      ,"X7_PROPRI"}
	aAdd( aSX7cPos ,{"CTT_CODMUN","001"       ,"CC2->CC2_MUN"				,"CTT_DCODMU"   		,"P"	  ,"S"       ,"CC2"      	,1         ,"XFILIAL('CC2')+M->CTT_ESTADO+M->CTT_CODMUN"  ,"" ,"S" })
	aAdd( aSX7cPos ,{"CTT_CODMUN","002"       ,"''"							,"CTT_DCODMU"   		,"P"	  ,"N"       ,""			,0         ,""  							,"Empty(M->CTT_CODMUN)" ,"S" })

	aAdd( aSX7cPos ,{"CTT_TPLOT","001"       ,"''"							,"CTT_TIPO2"   			,"P"	  ,"N"       ,""	       ,0         ,""  								,"(M->CTT_TPLOT $ '07*10*90')" ,"S" })
	aAdd( aSX7cPos ,{"CTT_TPLOT","002"       ,"''"							,"CTT_CEI2"   			,"P"	  ,"N"       ,""    	   ,0         ,""  								,"(M->CTT_TPLOT $ '07*10*90')" ,"S" })
	aAdd( aSX7cPos ,{"CTT_TPLOT","003"       ,"''"							,"CTT_FPAS"   			,"P"	  ,"N"       ,""	       ,0         ,""  								,"(!(M->CTT_TPLOT $ '09*11'))" ,"S" })
	aAdd( aSX7cPos ,{"CTT_TPLOT","004"       ,"''"							,"CTT_CODTER"  			,"P"	  ,"N"       ,""    	   ,0         ,""  								,"(!(M->CTT_TPLOT $ '09*11'))" ,"S" })
	aAdd( aSX7cPos ,{"CTT_TPLOT","005"       ,"''"							,"CTT_TPINCT"   		,"P"	  ,"N"       ,""	       ,0         ,""  								,"(M->CTT_TPLOT <> '03')" 		,"S" })
	aAdd( aSX7cPos ,{"CTT_TPLOT","006"       ,"''"							,"CTT_NRINCT"   		,"P"	  ,"N"       ,""    	   ,0         ,""  								,"(M->CTT_TPLOT <> '03')" 		,"S" })
	aAdd( aSX7cPos ,{"CTT_TPLOT","007"       ,"''"							,"CTT_TPINPR"  			,"P"	  ,"N"       ,""    	   ,0         ,""  								,"(M->CTT_TPLOT <> '03')" 		,"S" })
	aAdd( aSX7cPos ,{"CTT_TPLOT","008"       ,"''"							,"CTT_NRINPR"  			,"P"	  ,"N"       ,""    	   ,0         ,""  								,"(M->CTT_TPLOT <> '03')" 		,"S" })
	aAdd( aSX7cPos ,{"CTT_TPLOT","009"       ,"fGPM17LOT(M->CTT_TPLOT)"		,"CTT_DTPLO"  			,"P"	  ,"N"       ,""    	   ,0         ,""  								,"!Empty(M->CTT_TPLOT)" 		,"S" })

	aAdd( aSX7cPos ,{"CTT_LOGRTP","001"       	,"ALLTRIM(fDescRCC('S054',M->CTT_LOGRTP,1,4,5,20))"		,"CTT_LOGRTD" 	,"P"	     ,"N"       ,""       	 ,0         ,""											,""						,"S" })
	aAdd( aSX7cPos ,{"CTT_LOGRTP","002"       	,"fGP17LG20(M->CTT_LOGRTP,M->CTT_LOGRDS,M->CTT_LOGRDSD,'CTT')"	,"CTT_ENDER" 	,"P"	     ,"N"       ,""       	 ,0         ,""											,"fGPM17LGC(M->CTT_LOGRDS,M->CTT_ENDER)"			,"S" })

	aAdd( aSX7cPos ,{"CTT_LOGRDS","001"       	,"fGPM17LGR(M->CTT_LOGRTP,M->CTT_LOGRDS,M->CTT_LOGRDSD,'CTT')"	,"CTT_ENDER" 	,"P"	     ,"N"       ,""       	 ,0         ,""											,"fGPM17LGC(M->CTT_LOGRDS,M->CTT_ENDER)"			,"S" })

	aAdd( aSX7cPos ,{"CTT_FPAS"	,"001"       ,"''"				,"CTT_CODTER"  			,"P"	  ,"N"       ,""    	   ,0         ,""  								,"Empty(M->CTT_FPAS)" ,"S" })

	aAdd( aSX7cPos ,{"CTT_TIPO"	,"001"       ,'""'													,"CTT_CEI"  			,"P"	  ,"N"       ,""    	   ,0         ,""  								,"" 					,"S" })
	aAdd( aSX7cPos ,{"CTT_TIPO2","002"       ,'""'													,"CTT_CEI2"  			,"P"	  ,"N"       ,""    	   ,0         ,""  								,"" 					,"S" })

	aAdd( aSX7cPos ,{"CTT_TPINCT","001"       ,'""'													,"CTT_NRINCT"  			,"P"	  ,"N"       ,""    	   ,0         ,""  								,"" 					,"S" })
	aAdd( aSX7cPos ,{"CTT_TPINPR","001"       ,'""'													,"CTT_NRINPR"  			,"P"	  ,"N"       ,""    	   ,0         ,""  								,"" 					,"S" })

				//"XB_ALIAS","XB_TIPO"	,"XB_SEQ"	,"XB_COLUNA","XB_DESCRI"			,"XB_DESCSPA"				,"XB_DESCENG"			,"XB_CONTEM"
	Aadd(aSXBCpos,{"CC2CTT"		,"1"   		,"01"		,"DB"	,"Município Entidade"	,"Municipio Entidad"		,"Entity City"       	,"CC2"})
	Aadd(aSXBCpos,{"CC2CTT"		,"2"   		,"01"		,"01"	,"Estado + Codigo IBGE"	,"Es/Pr/Reg + Codigo IBGE"	,"State + IBGE Code"    ," "})
	Aadd(aSXBCpos,{"CC2CTT"		,"2"   		,"02"		,"02"	,"Município"			,"Municipio"				,"City"				    ," "})
	Aadd(aSXBCpos,{"CC2CTT"		,"4"   		,"01"		,"01"	,"Estado"            	,"Est/Prov/Reg"            	,"State"              	,"CC2_EST"})
	Aadd(aSXBCpos,{"CC2CTT"		,"4"   		,"01"		,"02"	,"Codigo IBGE"	    	,"Codigo IBGE"				,"IBGE Code"			,"CC2_CODMUN"})
	Aadd(aSXBCpos,{"CC2CTT"		,"4"   		,"01"		,"03"	,"Município"	     	,"Municipio"				,"City"				    ,"CC2_MUN"})
	Aadd(aSXBCpos,{"CC2CTT"		,"4"   		,"02"		,"01"	,"Estado"            	,"Estado"            		,"State"              	,"CC2_EST"})
	Aadd(aSXBCpos,{"CC2CTT"		,"4"   		,"02"		,"02"	,"Codigo IBGE"	    	,"Codigo IBGE"				,"IBGE Code"			,"CC2_CODMUN"})
	Aadd(aSXBCpos,{"CC2CTT"		,"4"   		,"02"		,"03"	,"Município"	     	,"Municipio"				,"City"				    ,"CC2_MUN"})
	Aadd(aSXBCpos,{"CC2CTT"		,"5"   		,"01"		,"  "	,"	                 "	,"                   "		,"                    "	,"CC2_CODMUN" })
	Aadd(aSXBCpos,{"CC2CTT"		,"5"   		,"02"		,"  "	,"	                 "	,"                   "		,"                    "	,"CC2_MUN" })
	Aadd(aSXBCpos,{"CC2CTT"		,"6"   		,"01"		,"  "	,"	                 "	,"                   "		,"                    "	,"CC2->CC2_EST==M->CTT_ESTADO" })

	//Apaga consulta Padrao S54 pois agora sera especifica
 	dbSelectArea("SXB")
	SXB->( DbSetorder(1) )
	SXB->( dbSeek( "S54" ) )
   	While SXB->(!EOF()) .And. AllTrim(SXB->XB_ALIAS) == "S54"
		// Deleta as demais, deixando apenas a primeira ocorrencia
		SXB->( recLock("SXB",.F.,.T.) )
		SXB->( dbDelete() )
		SXB->( msUnlock() )
		
		SXB->( dbSkip() )
	EndDo
	
				//"XB_ALIAS","XB_TIPO"	,"XB_SEQ","XB_COLUNA"	,"XB_DESCRI"         	,"XB_DESCSPA"         	,"XB_DESCENG"           ,"XB_CONTEM"
	Aadd(aSXBCpos,{"S54"       ,"1"     ,"01"    ,"RE"       ,"Tipos Logradouros" 	,"Tipos Logradouros"	,"Tipos Logradouros"	,"RCC"   		   				})
	Aadd(aSXBCpos,{"S54"       ,"2"     ,"01"    ,"01"       ,""             		,""             		,""             		,"GP310SXB('S054','CODIGO')"   	})
	Aadd(aSXBCpos,{"S54"       ,"5"     ,"01"    ,""         ,""               	,""                 	,""             		,"VAR_IXB"  					})	

				//"XB_ALIAS","XB_TIPO"	,"XB_SEQ","XB_COLUNA","XB_DESCRI"         	,"XB_DESCSPA"         	,"XB_DESCENG"           ,"XB_CONTEM"
	Aadd(aSXBCpos,{"S57"       ,"1"     ,"01"    ,"RE"       ,"Tipos de Lotacao"	,"Tipos de Lotacao"		,"Tipos de Lotacao"   	,"RCC"   		   				})
	Aadd(aSXBCpos,{"S57"       ,"2"     ,"01"    ,"01"       ,""             	,""             		,""             		,"GP310SXB('S057','COD')"   	})
	Aadd(aSXBCpos,{"S57"       ,"5"     ,"01"    ,""         ,""               ,""                 	,""             		,"VAR_IXB"  					})
	
	Aadd(aSXBCpos,{"S49B"     ,"1"     ,"01"    ,"DB"       ,"Códigos Categorias"         ,""           			,""           				,"RCC"                          })
	Aadd(aSXBCpos,{"S49B"     ,"2"     ,"01"    ,"01"       ,"Codigo + Descrição"         ,"Codigo + Descripc."     ,"Code + Description"      ,""                             })
	Aadd(aSXBCpos,{"S49B"     ,"4"     ,"01"    ,"01"       ,"Cod Categ eSocial"          ,"Codigo"                ,"Code"                  ,"SUBSTR(RCC->RCC_CONTEU,1,3)"  })
	Aadd(aSXBCpos,{"S49B"     ,"4"     ,"01"    ,"02"       ,"Descr Categ eSocial"        ,"Descripcion"            ,"Description"            ,"SUBSTR(RCC->RCC_CONTEU,6,100)"})
	Aadd(aSXBCpos,{"S49B"     ,"5"     ,"01"    ,""         ,""                         ,""                      ,""                     ,"SUBSTR(RCC->RCC_CONTEU,1,3) " })
	Aadd(aSXBCpos,{"S49B"     ,"6"     ,"01"    ,""         ,""                         ,""                      ,""                     ,'RCC->RCC_CODIGO = "S049"'     })


//#######################################################
// TURNO DE TRABALHO - SR6
//#######################################################
		      
	nOrdemSR6 := 40
	//             "ARQ","ORD"						   ,"CAMPO"    ,"TP","TAM","Dec","TITULO"      	,"TITSPA"      	,"TITENG"    	 ,"DESCRIC"                 ,"DESCSPA"                 ,"DESCENG"              	  ,"PIC"	,"VALID"                       			,"USADO","RELACAO","F3",NL,RESERV   ,CHK,TRG,PRP,BRW,VISL,CTXT,OBR,VUSER,CBOX"	                                                                                      ,"CBOXSPA"                                                                                    , CBOXENG                   ,PC	,WHEN,IBW,SXG,Fd,PYME,"CONDSQL","CHKSQL"}
	aAdd(aSX3Cpos,{"SR6",RetAsc(STR(++nOrdemSR6),2,.T.),"R6_TPJORN","C" ,2   ,0    ,"Tp Jornada"	,"Tp Jornada"	,"Work Tp"		,"Tipo Jornada eSocial"		,"Tipo Jornada de Trabalho","Tipo Jornada de Trabalho","@9" 	,"VAZIO() .OR. Pertence('  0001020399')",X3_UOB ,""      ,""  ,1 ,X3_UnOB_R,"","" ,"S","N","A" ,"R" ,"N",""   ,"00=Normal;01=Escala12x36;02=Escala24x72;03=Turno de Revezamento;99=Outros;","00=Normal;01=Escala12x36;02=Escala24x72;03=Turno de Relevo;99=Otros;","00=Normal;01=Schedule12x36;02=Schedule24x72;03=Shift;99=Others;",""  ,""  ,"" ,"" ,"3","S"} )   						
	aAdd(aSX3Cpos,{"SR6",RetAsc(STR(++nOrdemSR6),2,.T.),"R6_DTPJOR","C" ,100 ,0    ,"Desc.Tp.Jorn"	,"Desc.Tp.Jorn"	,"Work Tp Desc"	,"Descrição Jornada eSocial","Descrição Jornada eSocial","Descrição Jornada eSocial","@!" 	,""										,X3_UOB ,""      ,""  ,1 ,X3_UnOB_R,"","" ,"S","N","A" ,"R" ,"N",""   ,"","" ,"",""  ,""  ,"" ,"" ,"3","S"} )

	aAdd(aSX3Cpos,{"SR3",  	"11",  "R3_INTGTAF", 	"D",     8,					0, 		"Integ TAF"		, 	"Integ TAF"		,	"Integ TAF"			,	"Integrado com TAF"			, 	"Integrado con TAF"			,	"Integrated with TAF"		,	"@!",	"",    						X3_nU,    	"",         				"",			1,    	X3_nU_R,   	"",    		"",     	"S",    	"N",    	"A",   		"R",    	"",  		"",     	""  ,""	  ,"",  "",      	""			,				"",     	"",    		"",    		"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
//#######################################################
// CADASTRO DE FUNCIONA´RIOS - SRA
//#######################################################


	//				{"XA_ALIAS"	,"XA_ORDEM"	,"XA_DESCRIC"			,"XA_DESCSPA"		,"XA_DESCENG"	,"XA_PROPRI"	}
	aAdd( aSXACpos,	{"SRA"     	,"D"  		,"Estrangeiro"  		,"Estrangeiro"		,"Estrangeiro"  ,"S"        	})
	aAdd( aSXACpos,	{"SRA"     	,cPastaRes	,"Endereço"  			,"Endereço"			,"Endereço"    	,"S"        	})
	aAdd( aSXACpos,	{"SRA"     	,cPastaSoci	,"eSocial"  			,"eSocial"			,"eSocial"    	,"S"        	})

	fEncCMPUpdField("SXA",1,"SRA3"   	,"XA_DESCRIC"	, "Documentos")
	fEncCMPUpdField("SXA",1,"SRA3"   	,"XA_DESCSPA"	, "Documentos")
	fEncCMPUpdField("SXA",1,"SRA3"   	,"XA_DESCENG"	, "Document")
	
	nOrdemSra := Val(GetSx3Cache("RA_COMPSAB","X3_ORDEM")) 
	If nOrdemSRA== 0
		nOrdemSra:=98
	EndIf
	//             "ARQ","ORD"						   ,"CAMPO"    ,"TP","TAM","Dec"	,"TITULO" ,"TITSPA"    ,"TITENG"    ,"DESCRIC"                 ,"DESCSPA"                 ,"DESCENG"              	  ,"PIC","VALID"                       ,"USADO","RELACAO","F3",NL,RESERV   ,CHK,TRG,PRP,BRW,VISL,CTXT,OBR,VUSER,CBOX"	      ,"CBOXSPA"  , CBOXENG     ,PC	,WHEN,IBW,SXG,Fd        ,PYME,"CONDSQL","CHKSQL"}
	aAdd(aSX3Cpos,{"SRA",RetAsc(STR(++nOrdemSra),2,.T.),"RA_EAPOSEN","C" ,1   ,0    ,"Aposentado","Aposentado","Aposentado","Trabalhador é Aposentado","Trabalhador é Aposentado","Trabalhador é Aposentado","@!" ,"VAZIO() .OR. PERTENCE('12')"	,X3_UOB ,""      ,""  ,1 ,X3_UnOB_R,"","" ,"S","N","A" ,"R" ,"N",""   ,"1=Sim;2=Não","1=Si;2=No","1=Yes;2=No",""  ,""  ,"" ,"" ,cPastaFun,"S"} )


	nOrdemSra := Val(GetSx3Cache("RA_DESCTUR","X3_ORDEM"))
	//             "ARQ","ORD"						   ,"CAMPO"    ,"TP","TAM","Dec","TITULO"      	,"TITSPA"      	,"TITENG"    	 ,"DESCRIC"                 ,"DESCSPA"           "DESCENG"               ,"PIC","VALID"                       ,"USADO","RELACAO","F3",NL,RESERV   ,CHK,TRG,PRP,BRW,VISL,CTXT,OBR,VUSER,CBOX"	                                                                                      ,"CBOXSPA"                                                                                    , CBOXENG 	                                                                                  ,PC	,WHEN,IBW,SXG,Fd        ,PYME,"CONDSQL","CHKSQL"}
	aAdd(aSX3Cpos,{"SRA",RetAsc(STR(++nOrdemSra),2,.T.),"RA_TPJORNA","C" ,1   ,0    ,"Tp Reg.J.Trab","Tp Reg.J.Trab","Tp Reg.J.Trab","Tp Regime Jorn. Trab.","Tp Regime Jorn. Trab.","Tp Regime Jorn. Trab.","@9" ,"VAZIO() .OR. PERTENCE('123')",X3_UOB  ,""      ,""  ,1 ,X3_UOB_R,"","" ,"S","N","A" ,"R" ,"S"," "   ,"1=Submetidos a Horario de Trabalho;2=Atividade Externa especificada;3=Funções especificadas","1=Sometidos a Horario de Trabajo;2=Actividade Externa especificada;3=Funciones especificadas","1=Submitted to Work Hours;2=External Activity specified;3=Specified functions",""  ,""  ,"" ,"" ,cPastaPont,"S"} )


	// Correcoes
	dbSelectArea("SX3")
	DbSetorder(2)
	
	If (SX3->(dbSeek("RA_RESPROP")) .AND. X3USO(SX3->X3_USADO))
		fEncCMPUpdField("SX3",2,"RA_RESPROP"   ,"X3_USADO"	, X3_nU)
		fEncCMPUpdField("SX3",2,"RA_RESPROP"   ,"X3_RESERV"	, X3_nU_R)
	Endif

	If (SX3->(dbSeek("RA_RESFGTS")) .AND. X3USO(SX3->X3_USADO))
		fEncCMPUpdField("SX3",2,"RA_RESFGTS"   ,"X3_USADO"	, X3_nU)
		fEncCMPUpdField("SX3",2,"RA_RESFGTS"   ,"X3_RESERV"	, X3_nU_R)
	EndIf

	If (SX3->(dbSeek("RA_TPCTDEP"))) .AND. X3USO(SX3->X3_USADO)
		fEncCMPUpdField("SX3",2,"RA_TPCTDEP"   ,"X3_USADO"	, X3_nU)
		fEncCMPUpdField("SX3",2,"RA_TPCTDEP"   ,"X3_RESERV"	, X3_nU_R)
	EndIf

	If !lPeSocial  //Se nao criar pasta eSocial no cadastro SRA, reordenar os campos
		//***********************
		//PASTA CADASTRAIS
		//***********************
		fEncCMPUpdField("SX3",2,"RA_RACACOR"	,"X3_FOLDER"	, '1')
		fEncCMPUpdField("SX3",2,"RA_GRINRAI"	,"X3_FOLDER"	, '1')
		fEncCMPUpdField("SX3",2,"RA_DESCGIN"	,"X3_FOLDER"	, '1')
		fEncCMPUpdField("SX3",2,"RA_BITMAP"		,"X3_FOLDER"	, '1')
		fEncCMPUpdField("SX3",2,"RA_EMAIL"		,"X3_FOLDER"	, '1')
		fEncCMPUpdField("SX3",2,"RA_EMAIL2"		,"X3_FOLDER"	, '1')
		fEncCMPUpdField("SX3",2,"RA_RECMAIL"	,"X3_FOLDER"	, '1')
		fEncCMPUpdField("SX3",2,"RA_TPMAIL"		,"X3_FOLDER"	, '1')
		fEncCMPUpdField("SX3",2,"RA_DEFIFIS"	,"X3_FOLDER"	, '1')
		fEncCMPUpdField("SX3",2,"RA_BRPDH"		,"X3_FOLDER"	, '1')
		fEncCMPUpdField("SX3",2,"RA_TPDEFFI"	,"X3_FOLDER"	, '1')
		fEncCMPUpdField("SX3",2,"RA_NOMECMP"	,"X3_FOLDER"	, '1')

		nOrdemSra	:= VAL(GetSx3Cache("RA_FILIAL","X3_ORDEM"))
		fEncCMPUpdField("SX3",2,"RA_BITMAP"   	,"X3_ORDEM"		, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_MAT"   		,"X3_ORDEM"		, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_NOME"   	,"X3_ORDEM"		, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_NOMECMP"   	,"X3_ORDEM"		, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_ALTNOME"   	,"X3_ORDEM"		, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_MAE"		,"X3_ORDEM"		, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_PAI"		,"X3_ORDEM"		, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_SEXO"		,"X3_ORDEM"		, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_RACACOR"	,"X3_ORDEM"		, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_NASC"		,"X3_ORDEM"		, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_ALTNASC"	,"X3_ORDEM"		, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_ESTCIVI"	,"X3_ORDEM"		, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_CPAISOR"	,"X3_ORDEM"		, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_PAISORI"	,"X3_ORDEM"		, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_NACIONA"	,"X3_ORDEM"		, STRZERO(++nOrdemSra,2))

		//             "ARQ","ORD" 						,"CAMPO"  ,"TP","TAM","Dec"		,"TITULO"   	,"TITSPA"    	,"TITENG"     	,"DESCRIC"                  ,"DESCSPA"             		,"DESCENG"              	,"PIC"  	,"VALID"                        				,"USADO","RELACAO" 																,"F3"		,NL,RESERV   	,CHK ,TRG,PRP ,BRW,VISL ,CTXT ,OBR	,VUSER,CBOX" ,"CBOXSPA" ,CBOXENG 	,PC,WHEN,IBW,SXG,Fd,PYME   ,"CONDSQL"   ,"CHKSQL"}
		aAdd(aSX3Cpos,{"SRA",STRZERO(++nOrdemSra,2)	,"RA_NACIONC","C" ,5 ,0 		,"C Nacion RFB"	,"C Nacion RFB","C Nacion RFB" 	,"Codigo Nacionalidade RFB" ,"Codigo Nacionalidade RFB" ,"Codigo Nacionalidade RFB" ,"@9"       ,'VAZIO() .OR. EXISTCPO("CCH",M->RA_NACIONC)' 	,X3_UOB ,""      																,"CCHSRA"	,1 ,X3_UnOB_R	,""  ,"S" ,"S" ,"N","A"  ,"R"  ,"N" ,""   ,""       ,""			,""		,"" ,""  ,"" ,"","1","S"} )
		aAdd(aSX3Cpos,{"SRA",STRZERO(++nOrdemSra,2)	,"RA_NACIONN","C" ,20 ,0 		,"N Nacion RFB"	,"N Nacion RFB" ,"N Nacion RFB"	,"Nome Nacionalidade RFB"   ,"Nome Nacionalidade RFB"   ,"Nome Nacionalidade RFB"  	,"@!"       ,'' 											,X3_UOB ,"IF(Inclui,'',fDesc('CCH',SRA->RA_NACIONC,'CCH_PAIS',,SRA->RA_FILIAL))",""			,1 ,X3_UnOB_R	,""  ,""  ,"S" ,"N","V"  ,"V"  ,"N" ,""   ,""       ,""			,""		,"" ,""  ,"" ,"","1","S"} )

		fEncCMPUpdField("SX3",2,"RA_BRNASEX"	,"X3_ORDEM"		, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_NATURAL"	,"X3_ORDEM"		, STRZERO(++nOrdemSra,2))

		//             "ARQ","ORD" 						,"CAMPO"  ,"TP","TAM","Dec"	,"TITULO"   	,"TITSPA"    	,"TITENG"     	,"DESCRIC"                     	,"DESCSPA"                 	,"DESCENG"              	,"PIC"  	,"VALID"                        										,"USADO","RELACAO" ,"F3"	,NL,RESERV   	,CHK ,TRG,PRP ,BRW,VISL ,CTXT ,OBR	,VUSER,CBOX" ,"CBOXSPA" ,CBOXENG 	,PC,WHEN,IBW,SXG,Fd,PYME   ,"CONDSQL"   ,"CHKSQL"}
		aAdd(aSX3Cpos,{"SRA",STRZERO(++nOrdemSra,2)	,"RA_CODMUNN","C" ,9 ,0 	,"Cod Mun Nasc"	,"Cod Mun Nasc" ,"Cod Mun Nasc" ,"Cod Município Nasc"   	 	,"Cod Município Nasc"   	,"Cod Município Nasc"   	,"@9"       ,'VAZIO() .OR. ExistCpo("CC2",M->RA_NATURAL+M->RA_CODMUNN)' 			,X3_UOB ,""      ,"CC2RA"	,1 ,X3_UnOB_R	,""  ,"S" ,"S" ,"N","A"  ,"R"  ,"S" ,""   ,""       ,""			,""		,"" ,""  ,"" ,"","1","S"} )

		fEncCMPUpdField("SX3",2,"RA_MUNNASC"	,"X3_ORDEM"		, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_APELIDO"	,"X3_ORDEM"		, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_GRINRAI"	,"X3_ORDEM"		, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_DESCGIN"	,"X3_ORDEM"		, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_EMAIL"		,"X3_ORDEM"		, STRZERO(++nOrdemSra,2))

		//             "ARQ","ORD" 						,"CAMPO"  		,"TP","TAM","Dec"	,"TITULO"   	,"TITSPA"    	,"TITENG"     	,"DESCRIC"                     	,"DESCSPA"                 	,"DESCENG"              			,"PIC"  	,"VALID"                        										,"USADO","RELACAO" ,"F3"	,NL,RESERV   	,CHK ,TRG,PRP ,BRW,VISL ,CTXT ,OBR	,VUSER,CBOX" ,"CBOXSPA" ,CBOXENG 	,PC,WHEN,IBW,SXG,Fd,PYME   ,"CONDSQL"   ,"CHKSQL"}
		aAdd(aSX3Cpos,{"SRA",STRZERO(++nOrdemSra,2)	,"RA_EMAIL2"	,"C" ,60 	,0 		,"Email Altern","Email Altern","Email Altern","Endereco de Email Alternativo","Endereco de Email Alternativo","Endereco de Email Alternativo"	,"@!"       ,"VAZIO() .OR. (('@' $ M->RA_EMAIL2) .AND. ('.' $ M->RA_EMAIL2))" 		,X3_UOB ,""      	,""		,1 ,X3_UnOB_R	,""  ,"" ,"S" ,"N","A"  ,"R"  ,"N" ,""   ,""			,""			,""				,"" ,""  	,"" ,"","1"	,"S"} )

		fEncCMPUpdField("SX3",2,"RA_RECMAIL"	,"X3_ORDEM"		, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_TPMAIL"		,"X3_ORDEM"		, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_DEFIFIS"	,"X3_ORDEM"		, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_BRPDH"		,"X3_ORDEM"		, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_TPDEFFI"	,"X3_ORDEM"		, STRZERO(++nOrdemSra,2))

		//             "ARQ","ORD" 							,"CAMPO"  	,"TP","TAM","Dec"	,"TITULO"   	,"TITSPA"    	,"TITENG"     	,"DESCRIC"                     	,"DESCSPA"                 	,"DESCENG"              	,"PIC"  	,"VALID"       	,"USADO","RELACAO" ,"F3"	,NL,RESERV   	,CHK ,TRG,PRP ,BRW,VISL ,CTXT ,OBR	,VUSER,CBOX" ,"CBOXSPA" ,CBOXENG 	,PC,WHEN			,IBW,SXG,Fd,PYME   ,"CONDSQL"   ,"CHKSQL"}
		aAdd(aSX3Cpos,{"SRA",STRZERO(++nOrdemSra,2)	,"RA_PORTDEF","C" ,6 ,0 		,"Defi eSocial"	,"Defi eSocial" ,"Defi eSocial" ,"Tipo Deficiência eSocial"   	,"Tipo Deficiência eSocial"	,"Tipo Deficiência eSocial" ,"@!"     	,'' 			,X3_UOB ,""      ,""		,1 ,X3_UnOB_R	,""  ,"" ,"S" ,"N","A"  ,"R"  ,"S" ,""   ,""       ,""			,""		,"" ,"fTpDeficie()" ,"" ,"","1","S"} )
		
		aAdd(aSX3Cpos,{"SRA",STRZERO(++nOrdemSra,2)	,"RA_OBSDEFI","M" ,250 ,0 		,"Obs.Deficien"	,"Obs.Deficien" ,"Obs.Deficien" ,"Obs. sobre deficiência"  		,"Obs. sobre deficiência" 	,"Obs. sobre deficiência" 	,"@!"       ,'' 			,X3_UOB ,""      ,""		,1 ,X3_UnOB_R	,""  ,"" ,"S" ,"N","A"  ,"R"  ,"S" ,""   ,""       ,""			,""		,"" ,""  			,"" ,"","1","S"} )

		//***********************
		//PASTA DOCUMENTOS
		//***********************

		//Documento RG
		nOrdemSra	:= VAL(GetSx3Cache("RA_PIS","X3_ORDEM"))
		fEncCMPUpdField("SX3",2,"RA_ALTPIS"		,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))

		fEncCMPUpdField("SX3",2,"RA_RGEXP"   	,"X3_FOLDER"	, cPastaDoc)
		fEncCMPUpdField("SX3",2,"RA_DTRGEXP"   	,"X3_FOLDER"	, cPastaDoc)
		fEncCMPUpdField("SX3",2,"RA_ORGEMRG"   	,"X3_FOLDER"	, cPastaDoc)
		fEncCMPUpdField("SX3",2,"RA_RGUF"   	,"X3_FOLDER"	, cPastaDoc)

		fEncCMPUpdField("SX3",2,"RA_RG"   		,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_DTRGEXP"   	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_RGUF"   	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_RGORG"   	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_RGEXP"   	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_ORGEMRG"   	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_COMPLRG"   	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))

		//Documento Carteira Profissional
		fEncCMPUpdField("SX3",2,"RA_DTCPEXP"   	,"X3_FOLDER"	, cPastaDoc)
		fEncCMPUpdField("SX3",2,"RA_NUMCP"   	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_SERCP"   	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_UFCP"   	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_DTCPEXP"   	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_ALTCP"   	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))

		//Documento Carteira Nacional Habilitacao
		fEncCMPUpdField("SX3",2,"RA_HABILIT"   	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		//             "ARQ","ORD"						,"CAMPO"  		,"TP","TAM","Dec"	,"TITULO"   	,"TITSPA"    	,"TITENG"     	,"DESCRIC"                     	,"DESCSPA"                 	,"DESCENG"              	,"PIC"  	,"VALID"                        								,"USADO","RELACAO" ,"F3"	,NL,RESERV   	,CHK ,TRG,PRP ,BRW,VISL ,CTXT ,OBR ,VUSER,CBOX" 		,"CBOXSPA" 	,CBOXENG 		,PC	,WHEN	,IBW,SXG,Fd,PYME   ,"CONDSQL"   ,"CHKSQL"}
		aAdd(aSX3Cpos,{"SRA",STRZERO(++nOrdemSra,2)	,"RA_CNHORG"	,"C" ,20 	,0 		,"CNH Emissor"	,"CNH Emissor" 	,"CNH Emissor" 	,"CNH Orgão Emissor"    		,"CNH Orgão Emissor" 		,"CNH Orgão Emissor" 		,"@!"       ,"" 															,X3_UOB ,""      	,""		,1 ,X3_UnOB_R	,""  ,"" ,"S" ,"N","A"  ,"R"  ,"N" ,""   ,""			,""			,""				,"" ,""  	,"" ,"",cPastaDoc,"S"} )
		aAdd(aSX3Cpos,{"SRA",STRZERO(++nOrdemSra,2)	,"RA_DTEMCNH"	,"D" ,8 	,0 		,"CNH DtEmis"	,"CNH DtEmis" 	,"CNH DtEmis" 	,"CNH Data Emissão"    			,"CNH Data Emissão" 		,"CNH Data Emissão" 		,""       	,"VAZIO() .OR. fGP10Nasc(M->RA_DTEMCNH, 1)" 					,X3_UOB ,""      	,""		,1 ,X3_UnOB_R	,""  ,"" ,"S" ,"N","A"  ,"R"  ,"N" ,""   ,""			,""			,""				,"" ,""  	,"" ,"",cPastaDoc,"S"} )
		aAdd(aSX3Cpos,{"SRA",STRZERO(++nOrdemSra,2)	,"RA_DTVCCNH"	,"D" ,8 	,0 		,"CNH Dt Val"	,"CNH Dt Val" 	,"CNH Dt Val" 	,"CNH Data Validade"    		,"CNH Data Validade" 		,"CNH Data Validade" 		,""       	,"VAZIO() .OR. ( fValidDoc(M->RA_DTEMCNH, M->RA_DTVCCNH,2))"	,X3_UOB ,""      	,""		,1 ,X3_UnOB_R	,""  ,"" ,"S" ,"N","A"  ,"R"  ,"N" ,""   ,""			,""			,""				,"" ,""  	,"" ,"",cPastaDoc,"S"} )
		aAdd(aSX3Cpos,{"SRA",STRZERO(++nOrdemSra,2)	,"RA_CATCNH"	,"C" ,1 	,0 	,"CNH Categ.","CNH Categ.","CNH Categ.","CNH Categ.    "   		 		,"CNH Categ." 		,"CNH Categ. " 		,"@9"      	,"VAZIO() .OR. PERTENCE('123456789')"							,X3_UOB ,""      	,""		,1 ,X3_UnOB_R	,""  ,"" ,"S" ,"N","A"  ,"R"  ,"N" ,""   ,"1=Categ. A; 2=Categ. B; 3=Categ. C; 4=Categ. D; 5=Categ. E; 6=Categ. AB; 7=Categ. AC; 8=Categ. AD; 9=Categ. AE"					,"1=Categ. A; 2=Categ. B; 3=Categ. C; 4=Categ. D; 5=Categ. E; 6=Categ. AB; 7=Categ. AC; 8=Categ. AD; 9=Categ. AE"	   												,"1=Categ. A; 2=Categ. B; 3=Categ. C; 4=Categ. D; 5=Categ. E; 6=Categ. AB; 7=Categ. AC; 8=Categ. AD; 9=Categ. AE"			 										,"" ,""  	,"" ,"",cPastaDoc,"S"} )
		aAdd(aSX3Cpos,{"SRA",STRZERO(++nOrdemSra,2)	,"RA_UFCNH"  	,"C", 2 	,0 	,"CNH UF","CNH UF","CNH UF","CNH UF "   		 		,"CNH UF" 		,"CNH UF " 		,"@!"      	,'VAZIO() .OR. ExistCpo("SX5","12"+M->RA_UFCNH)'							,X3_UOB ,""      	,"12",1 ,X3_UnOB_R	,""  ,"" ,"S" ,"S","A"  ,"R"  ,"" ,""   ,""					,""	   												,""			 										,"" ,""  	,"" ,"",cPastaDoc,"S"} )


		fEncCMPUpdField("SX3",2,"RA_RESERV"   	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_TITULOE"   	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_ZONASEC"   	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_SECAO"   	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))

		//Documento de Orgão de Classe
		fEncCMPUpdField("SX3",2,"RA_CODIGO"   	,"X3_FOLDER"	, cPastaDoc)
		fEncCMPUpdField("SX3",2,"RA_CODIGO"   	,"X3_ORDEM"		, "P0")
		fEncCMPUpdField("SX3",2,"RA_CODIGO"		,"X3_TAMANHO", 14)

/*		IF lMVEFD
		// dados de nome
			fEncCMPUpdField("SX3",2,"RA_MAE"		,"X3_TAMANHO", 70)
			fEncCMPUpdField("SX3",2,"RA_PAI"		,"X3_TAMANHO", 70)
			fEncCMPUpdField("SX3",2,"RB_NOME"		,"X3_TAMANHO", 70)
    	Endif*/
    	
		//             "ARQ","ORD"						,"CAMPO"  		,"TP","TAM","Dec"	,"TITULO"   	,"TITSPA"    	,"TITENG"     	,"DESCRIC"                     	,"DESCSPA"                 	,"DESCENG"              	,"PIC"  	,"VALID"                					,"USADO","RELACAO" ,"F3"	,NL,RESERV   	,CHK ,TRG,PRP ,BRW,VISL ,CTXT ,OBR ,VUSER,CBOX" 		,"CBOXSPA" 	,CBOXENG 		,PC	,WHEN	,IBW,SXG,Fd,PYME   ,"CONDSQL"   ,"CHKSQL"}
		aAdd(aSX3Cpos,{"SRA","P1"	,"RA_OCEMIS"	,"C" ,20 	,0 		,"OrgClEmissor"	,"OrgClEmissor"	,"OrgClEmissor"	,"Orgão de Classe Emissor"    	,"Orgão de Classe Emissor"	,"Orgão de Classe Emissor" 	,"@!"       ,"" 															,X3_UOB ,""      	,""		,1 ,X3_UnOB_R	,""  ,"" ,"S" ,"N","A"  ,"R"  ,"N" ,""   ,""			,""			,""				,"" ,""  	,"" ,"",cPastaDoc,"S"} )
		aAdd(aSX3Cpos,{"SRA","P2"	,"RA_OCDTEXP"	,"D" ,8 	,0 		,"OrgCl DtEmis"	,"OrgCl DtEmis" ,"OrgCl DtEmis"	,"Orgão Classe Data Emissão" 	,"OC Data Emissão" 			,"OC Data Emissão" 			,""       	,"VAZIO() .OR. fGP10Nasc(M->RA_OCDTEXP, 2)" 					,X3_UOB ,""      	,""		,1 ,X3_UnOB_R	,""  ,"" ,"S" ,"N","A"  ,"R"  ,"N" ,""   ,""			,""			,""				,"" ,""  	,"" ,"",cPastaDoc,"S"} )
		aAdd(aSX3Cpos,{"SRA","P3"	,"RA_OCDTVAL"	,"D" ,8 	,0 		,"OrgCl Dt Val"	,"OrgCl Dt Val"	,"OrgCl Dt Val" ,"Orgão Classe Dt Validade" 	,"OC Data Validade" 		,"OC Data Validade" 		,""       	,"VAZIO() .OR. ( fValidDoc(M->RA_OCDTEXP, M->RA_OCDTVAL,1))" 	,X3_UOB ,""      	,""		,1 ,X3_UnOB_R	,""  ,"" ,"S" ,"N","A"  ,"R"  ,"N" ,""   ,""			,""			,""				,"" ,""  	,"" ,"",cPastaDoc,"S"} )

		//*****************
		//Informacao Exclusiva Estrangeiro
		//*****************
		fEncCMPUpdField("SX3",2,"RA_DATCHEG"   	,"X3_FOLDER"	, cPastaEstr)
		fEncCMPUpdField("SX3",2,"RA_ANOCHEG"   	,"X3_FOLDER"	, cPastaEstr)
		fEncCMPUpdField("SX3",2,"RA_NUMNATU"   	,"X3_FOLDER"	, cPastaEstr)
		fEncCMPUpdField("SX3",2,"RA_DATNATU"   	,"X3_FOLDER"	, cPastaEstr)
		fEncCMPUpdField("SX3",2,"RA_INSSAUT"	,"X3_FOLDER"	, cPastaFun)

		//             "ARQ","ORD"			,"CAMPO"  		,"TP","TAM","Dec"	,"TITULO"   	,"TITSPA"    	,"TITENG"     	,"DESCRIC"                     	,"DESCSPA"                 	,"DESCENG"              	,"PIC"  	,"VALID"                        									,"USADO","RELACAO" ,"F3"	,NL,RESERV   	,CHK ,TRG,PRP ,BRW,VISL ,CTXT ,OBR ,VUSER,CBOX" 		,"CBOXSPA" 	,CBOXENG 		,PC	,WHEN	,IBW,SXG,Fd,PYME   ,"CONDSQL"   ,"CHKSQL"}
		aAdd(aSX3Cpos,{"SRA",cPastaEstr+"0"	,"RA_RNE"		,"C" ,14 	,0 		,"Número RNE"	,"Número RNE" 	,"Número RNE" 	,"Número RNE"    				,"Número RNE" 				,"Número RNE" 				,"@!"       ,"" 																,X3_UOB ,""      	,""		,1 ,X3_UnOB_R	,""  ,"" ,"N" ,"S","A"  ,"R"  ,"N" ,""   ,""			,""			,""				,"" ,""  	,"" ,"",cPastaEstr,"S"} )
		aAdd(aSX3Cpos,{"SRA",cPastaEstr+"1"	,"RA_RNEORG"	,"C" ,20 	,0 		,"Org.Emis.RNE"	,"Org.Emis.RNE"	,"Org.Emis.RNE" ,"Órgão Emissor RNE"   			,"Órgão Emissor RNE" 		,"Órgão Emissor RNE" 		,"@!"       ,"" 																,X3_UOB ,""      	,""		,1 ,X3_UnOB_R	,""  ,"" ,"N" ,"S","A"  ,"R"  ,"N" ,""   ,""			,""			,""				,"" ,""  	,"" ,"",cPastaEstr,"S"} )
		aAdd(aSX3Cpos,{"SRA",cPastaEstr+"2"	,"RA_RNEDEXP"	,"D" ,8 	,0 		,"Dt.Exp.RNE"	,"Dt.Exp.RNE" 	,"Dt.Exp.RNE" 	,"Data Expedição do RNE"   		,"Data Expedição do RNE" 	,"Data Expedição do RNE" 	,"@!"       ,"VAZIO() .OR. fGP10Nasc(M->RA_RNEDEXP, 3)"							,X3_UOB ,""      	,""		,1 ,X3_UnOB_R	,""  ,"" ,"N" ,"S","A"  ,"R"  ,"N" ,""   ,""			,""			,""				,"" ,""  	,"" ,"",cPastaEstr,"S"} )

		fEncCMPUpdField("SX3",2,"RA_DATCHEG"	,"X3_ORDEM"		, cPastaEstr+"3")
		fEncCMPUpdField("SX3",2,"RA_ANOCHEG"	,"X3_ORDEM"		, cPastaEstr+"4")
		fEncCMPUpdField("SX3",2,"RA_NUMNATU"	,"X3_ORDEM"		, cPastaEstr+"5")
		fEncCMPUpdField("SX3",2,"RA_DATNATU"	,"X3_ORDEM"		, cPastaEstr+"6")

		//             "ARQ","ORD"			,"CAMPO"  		,"TP","TAM","Dec"	,"TITULO"   	,"TITSPA"    	,"TITENG"     	,"DESCRIC"                     	,"DESCSPA"                 	,"DESCENG"              	,"PIC"  	,"VALID"                        		,"USADO","RELACAO" ,"F3"	,NL,RESERV   	,CHK ,TRG,PRP ,BRW,VISL ,CTXT ,OBR ,VUSER,CBOX" 		,"CBOXSPA" 	,CBOXENG 		,PC	,WHEN						,IBW,SXG,Fd,PYME   ,"CONDSQL"   ,"CHKSQL"}
		aAdd(aSX3Cpos,{"SRA",cPastaEstr+"7"	,"RA_CASADBR"	,"C" ,1 	,0 		,"Casado Bras."		,"Casado Bras."		,"Casado Bras." 	,"Casado com  Brasileiro"    	,"Casado com  Brasileiro" 		," Casado com  Brasileiro" 		,"@!"       ,"VAZIO() .OR. Pertence ('12')" 		,X3_UOB ,""      	,""		,1 ,X3_UnOB_R	,""  ,"" ,"S" ,"N","A"  ,"R"  ,"N" ,""   ,"1=Sim;2=Não"	,"1=Si;2=No","1=Yes;2=No"	,"" ,""  						,"" ,"",cPastaEstr,"S"} )
		aAdd(aSX3Cpos,{"SRA",cPastaEstr+"8"	,"RA_FILHOBR"	,"C" ,1 	,0 		,"Filho Bras." 		,"Filho Bras."		,"Filho Bras." 		,"Filho(s) Brasileiro(s)"    	,"Filho(s) Brasileiro(s)" 	 	,"Filho(s) Brasileiro(s)"  		,"@!"       ,"VAZIO() .OR. Pertence ('12')" 		,X3_UOB ,""      	,""		,1 ,X3_UnOB_R	,""  ,"" ,"S" ,"N","A"  ,"R"  ,"N" ,""   ,"1=Sim;2=Não"	,"1=Si;2=No","1=Yes;2=No"	,"" ,""  						,"" ,"",cPastaEstr,"S"} )
		aAdd(aSX3Cpos,{"SRA",cPastaEstr+"9"	,"RA_CLASEST "	,"C" ,2 	,0 		,"Class. Estrang."	,"Class. Estrang." 	,"Class. Estrang." 	,"Classificação Estrangeiro"  	,"Classificação Estrangeiro"  	,"Classificação Estrangeiro"  	,"99"       ,''				,X3_UOB ,""      	,""		,1 ,X3_UnOB_R	,""  ,"" ,"S" ,"N","A"  ,"R"  ,"N" ,""   ,""				,""			,""				,"" ,"fTpEstran()" 	,"" ,"",cPastaEstr,"S"} )
		


		//*****************
		//PASTA FUNCIONAIS
		//*****************
		nOrdemSra	:= VAL(GetSx3Cache("RA_DESCCC","X3_ORDEM"))
		fEncCMPUpdField("SX3",2,"RA_ADMISSA"   	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_ALTADM"   	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_TIPOADM"   	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_DEMISSA"   	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_OPCAO"   	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_ALTOPC"   	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_BCDPFGT"   	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_CTDPFGT"   	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_PERFGTS"   	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_BCDEPSA"   	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))

		If !lTpCtaNew
			//             "ARQ","ORD"						,"CAMPO"  		,"TP","TAM","Dec"	,"TITULO"   	,"TITSPA"    		,"TITENG"     	,"DESCRIC"                     		,"DESCSPA"                 		,"DESCENG"              		,"PIC"  	,"VALID"                        	,"USADO","RELACAO" ,"F3"	,NL,RESERV   	,CHK ,TRG,PRP ,BRW,VISL ,CTXT ,OBR ,VUSER,CBOX"	,"CBOXSPA"	, CBOXENG 	,PC	,WHEN	,IBW,SXG,Fd,PYME   ,"CONDSQL"   ,"CHKSQL"}
			aAdd(aSX3Cpos,{"SRA",STRZERO(++nOrdemSra,2)	,"RA_TPCTSAL"	,"C" ,1 	,0 		,"Tp Cta Sal"	,"Tp Cta Depos"		,"Tp Cta Depos"	,"Tp Conta Depósito Salário"		,"Tipo Conta Deposito Salario"	,"Tipo Conta Deposito Salario"	,"@!"       ,"VAZIO() .OR. PERTENCE('12')" 		,X3_UOB ,""      	,""		,1 ,X3_UnOB_R	,""  ,"" ,"S" ,"N","A"  ,"R"  ,"N" ,""   ,"1=Conta Corrente;2=Conta Poupança"									,"1=Conta Corrente;2=Conta Poupança"									,"1=Conta Corrente;2=Conta Poupança"									,"" ,""  	,"" ,"",cPastaFun,"S"} )
		Else
			fEncCMPUpdField("SX3",2,"RA_TPCTSAL"   	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		EndIf

		fEncCMPUpdField("SX3",2,"RA_CTDEPSA"   	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_CTDEPSA"   	,"X3_USADO"	,X3_UOB)
		
		aAdd(aSX3Cpos,{"SRA",STRZERO(++nOrdemSra,2)	,"RA_TPPREVI"	,"C" ,1 	,0 		,"Tp Previden."	,"Tp Previden."		,"Tp Previden."	,"Tp Regime Previdenciário"			,"Tp Regime Previdenciário"		,"Tp Regime Previdenciário"		,"@9"       ,"VAZIO() .OR. PERTENCE('123')" 	,X3_UOB ,""      	,""		,1 ,X3_UOB_R	,""  ,"" ,"S" ,"N","A"  ,"R"  ,"S" ,""   ,"1=RGPS-Reg. Geral Previdência Social; 2=RPPS-Reg. Próprio Previdência Social; 3= RPPE-Reg. Próprio Previdência Social Exterior"	,"1=RGPS-Reg. Geral Previdência Social; 2=RPPS-Reg. Próprio Previdência Social; 3= RPPE-Reg. Próprio Previdência Social Exterior"									,"1=RGPS-Reg. Geral Previdência Social; 2=RPPS-Reg. Próprio Previdência Social; 3= RPPE-Reg. Próprio Previdência Social Exterior"									,"" ,""  	,"" ,"",cPastaFun,"S"} )

		fEncCMPUpdField("SX3",2,"RA_SITFOLH"   	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_HRSMES"   	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_HRSEMAN"  	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))

		fEncCMPUpdField("SX3",2,"RA_CODFUNC"  	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_DESCFUN"  	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))

		fEncCMPUpdField("SX3",2,"RA_SALARIO"  	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_ANTEAUM"  	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_TIPOALT"  	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_DATAALT"  	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))

		fEncCMPUpdField("SX3",2,"RA_TPCONTR" 	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_DTFIMCT" 	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_HOPARC" 	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_CLAURES" 	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))

		fEncCMPUpdField("SX3",2,"RA_PERCADT" 	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_SINDICA" 	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_DESCSIN" 	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_CBO"	 	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_CODCBO"	 	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_ALTCBO"	 	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_TIPOPGT" 	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_CATFUNC" 	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_VIEMRAI"   	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_CATEG" 		,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))

		//             "ARQ","ORD"						,"CAMPO"  		,"TP","TAM","Dec"	,"TITULO"   	,"TITSPA"    		,"TITENG"     	,"DESCRIC"                     		,"DESCSPA"                 		,"DESCENG"              		,"PIC"  	,"VALID"                        									,"USADO","RELACAO" ,"F3"	,NL,RESERV   	,CHK ,TRG,PRP ,BRW,VISL ,CTXT ,OBR ,VUSER,CBOX"	,"CBOXSPA"	, CBOXENG 	,PC	,WHEN	,IBW,SXG,Fd,PYME   ,"CONDSQL"   ,"CHKSQL"}
		aAdd(aSX3Cpos,{"SRA",STRZERO(++nOrdemSra,2)	,"RA_CATEFD"	,"C" ,3 	,0 		,"Categ. eSocial","Categ. eSocial"	,"Categ. eSocial","Categoria Trabalhador eSocial"	,"Categoria Trabalhador eSocial","Categoria Trabalhador eSocial","@9"       ,"VAZIO() .OR.  (ValidRCC('S049',M->RA_CATEFD,1,3))" 				,X3_UOB ,""      	,"S49B"	,1 ,X3_UnOB_R	,""  ,"" ,"S" ,"N","A"  ,"R"  ,"N" ,""   ,""	,""			,""			,"" ,""  	,"" ,"",cPastaFun,"S"} )

		fEncCMPUpdField("SX3",2,"RA_VCTOEXP"   	,"X3_FOLDER"	, cPastaFun)
		fEncCMPUpdField("SX3",2,"RA_VCTEXP2"   	,"X3_FOLDER"	, cPastaFun)
		fEncCMPUpdField("SX3",2,"RA_EXAMEDI"   	,"X3_FOLDER"	, cPastaFun)
		fEncCMPUpdField("SX3",2,"RA_DTVTEST"   	,"X3_FOLDER"	, cPastaFun)
		fEncCMPUpdField("SX3",2,"RA_AFASFGT"   	,"X3_FOLDER"	, cPastaFun)
		fEncCMPUpdField("SX3",2,"RA_ASSIST"   	,"X3_FOLDER"	, cPastaFun)
		fEncCMPUpdField("SX3",2,"RA_CONFED"   	,"X3_FOLDER"	, cPastaFun)
		fEncCMPUpdField("SX3",2,"RA_MENSIND"   	,"X3_FOLDER"	, cPastaFun)
		fEncCMPUpdField("SX3",2,"RA_MOLEST" 	,"X3_FOLDER"	, cPastaFun)


		fEncCMPUpdField("SX3",2,"RA_VCTOEXP" 	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_VCTEXP2" 	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_EXAMEDI" 	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_DTVTEST" 	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_AFASFGT" 	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_ASSIST"   	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_CONFED"   	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_MENSIND"   	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))

		fEncCMPUpdField("SX3",2,"RA_RESCRAI"   	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_MESTRAB"   	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_MESESAN"   	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_FTINSAL"   	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_INSSSC"   	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_CLASSEC"   	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_INSSAUT"	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_OCORREN"   	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_PERCSAT"   	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_MOLEST"   	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_PERCSAT"   	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_MOLEST"   	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_CARGO"   	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_DCARGO"   	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_CODTIT"   	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_COMPSAB"   	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_DEPTO"   	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_DDEPTO"   	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))

		//             "ARQ","ORD"						,"CAMPO"  		,"TP","TAM","Dec"	,"TITULO"   	,"TITSPA"    		,"TITENG"     	,"DESCRIC"            		,"DESCSPA"                 	,"DESCENG"              	,"PIC"  	,"VALID"                        		,"USADO","RELACAO" 	,"F3"			,NL,RESERV   	,CHK ,TRG,PRP ,BRW,VISL ,CTXT ,OBR ,VUSER,CBOX"	,"CBOXSPA"	, CBOXENG 	,PC	,WHEN												,IBW,SXG,Fd		,PYME   ,"CONDSQL"   ,"CHKSQL"}
		aAdd(aSX3Cpos,{"SRA",STRZERO(++nOrdemSra,2)	,"RA_NJUD14"	,"C" ,20 	,0 		,"ProcMenor 14"	,"ProcMenor 14"		,"ProcMenor 14","Proc. Jud. Menor 14 anos"	,"Proc. Jud. Menor 14 anos","Proc. Jud. Menor 14 anos"	,"@!"       ,"VAZIO() .OR. ProcJud_VLD(M->RA_NJUD14)" ,X3_UnOnB_R ,""      	,""		,1 ,X3_UnOB_R	,""  ,"" ,"S" ,"N","A"  ,"R"  ,"N" ,""   ,""	,""			,""			,"" 		,"fGPM17Jud(M->RA_NASC,M->RA_ADMISSA,M->RA_CATEFD)","" ,"",cPastaFun,"S"} )

		//Reintegracao de Funcionários - SRA - Cadastro de Funcionários
		fEncCMPUpdField("SX3",2,"RA_FECREI" 	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))
		fEncCMPUpdField("SX3",2,"RA_DEMIANT" 	,"X3_ORDEM"	, STRZERO(++nOrdemSra,2))

		//				ARQUIVO	|ORDEM  						|CAMPO       	|TIPO   |TAMANHO			|DEC	|TITULO         	|TITSPA           	|TITENG           	|DESCRIC                    	|DESCSPA                    |DESCENG           	   			|PICTURE 					|VALID             	 											|USADO    	|RELACAO					|F3   		|NIVEL	|RESERV 		|CHECK 		|TRIGGER 	|PROPRI 	|BROWSE 	|VISUAL 	|CONTEXT	|OBRIGAT	|VLDUSER	|X3_CBOX    															|X3_CBOXSPA       															|X3_CBOXENG     									   							|PICTVAR 	|WHEN      					|INIBRW 	|GRPSXG 	|FOLDER 	|PYME 	|CONDSQL 	|X3_CHKSQL 	|X3_IDXSRV 	|X3_ORTOGRA 	|X3_IDXFLD 	|X3_TELA
		//-----------------------------------==========------------------------------------------=============-------=============-------============--------=========================---=========================---=========================----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
		If lMVEFD
			aAdd(aSX3Cpos,{"SRA",  	STRZERO(++nOrdemSra,2),  		"RA_TPREINT", 	"C",     2,					0, 		"Tp.Rein.eSocial", 	"Tp.Rein.eSocial",	"Rt. Tp. eSocial",	"Tp. Reint. para eSocial",		"Tp. Reint. para eSocial",	"Reint. Tp. for eSocial",		"9",     					"VAZIO() .OR. Pertence('1234591A2A3A4A5A9A')",									X3_UOB,    	"",         				"",			1,    	X3_UnOB_R,   	"",    		"S",     	"S",    	"N",    	"A",   		"R",    	"",  		"",     	"#fOpcTpRein()",  														"#fOpcTpRein()",              												"#fOpcTpRein()",             													"",      	"",							"",     	"",    		cPastaFun, 	"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
			aAdd(aSX3Cpos,{"SRA",  	STRZERO(++nOrdemSra,2),  		"RA_NRLEIAN", 	"C",     13,			    	0, 		"Nro.Lei Anistia", 	"Nº Ley Amnist.",	"Amnesty Law No.",	"Número da Lei de Anistia",		"Número Ley de Amnist.",	"Amnesty Law Number",		       	"@!",     					"VAZIO()"									 ,			 					       	X3_UOB,    	"",         				"",			1,    	X3_UnOB_R,   	"",    		"",     	"S",    	"N",    	"A",   		"R",    	"",  		"",     	""		        ,  														""			   ,              												""             ,             													"",      	"M->RA_TPREINT == '2'",		"",     	"",    	cPastaFun, 	"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
		Else
			aAdd(aSX3Cpos,{"SRA",  	STRZERO(++nOrdemSra,2),  		"RA_TPREINT", 	"C",     1,					0, 		"Tp.Rein.eSocial", 	"Tp.Rein.eSocial",	"Rt. Tp. eSocial",	"Tp. Reint. para eSocial",		"Tp. Reint. para eSocial",	"Reint. Tp. for eSocial",		"9",     					"VAZIO() .OR. Pertence('129')",									X3_UOB,    	"",         				"",			1,    	X3_UnOB_R,   	"",    		"S",     	"S",    	"N",    	"A",   		"R",    	"",  		"",     	"#fOpcTpRein()",  														"#fOpcTpRein()",              												"#fOpcTpRein()",             													"",      	"",							"",     	"",    		cPastaFun, 	"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
			aAdd(aSX3Cpos,{"SRA",  	STRZERO(++nOrdemSra,2),  		"RA_NRLEIAN", 	"C",     1,					0, 		"Nro.Lei Anistia", 	"Nº Ley Amnist.",	"Amnesty Law No.",	"Número da Lei de Anistia",		"Número Ley de Amnist.",	"Amnesty Law Number",			"9",     					"VAZIO() .OR. Pertence('12345')",								X3_UOB,    	"",         				"",			1,    	X3_UnOB_R,   	"",    		"",     	"S",    	"N",    	"A",   		"R",    	"",  		"",     	"#fOpcLeiAnis()",  														"#fOpcLeiAnis()",              												"#fOpcLeiAnis()",             													"",      	"M->RA_TPREINT == '2'",		"",     	"",    		cPastaFun, 	"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
		EndIf
		aAdd(aSX3Cpos,{"SRA",  	STRZERO(++nOrdemSra,2),  		"RA_NRPROC", 	"C",    20,					0, 		"Id. Proc.Jud."		, 	"Id. Proc.Jud.",	"Legal Proc. Id.",	"Identif.Processo Judicial",	"Identif.Proceso Judicial",	"Legal Proc.Identification",	"@!",     					"(VAZIO() .OR. ProcJud_VLD(M->RA_NRPROC)) .AND. FHIST()",		X3_UOB,    	"",         				"",			1,    	X3_UnOB_R,   	"",    		"",     	"S",    	"N",    	"A",   		"R",    	"",  		"",     	"",  																	"",              															"",             																"",      	"M->RA_TPREINT == '1'",		"",     	"",    		cPastaFun, 	"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
		aAdd(aSX3Cpos,{"SRA",  	STRZERO(++nOrdemSra,2),  		"RA_DTEFRET", 	"D",     8,					0, 		"Dt. Efetivo Ret."	, 		"Fecha efectiva",	"Effect Date",		"Dt. Efetivo Ret.",					"Fecha efectiva",			"Effect Data",					"",     					"FHIST() .AND. fGpEfReiVld()",									X3_UOB,    	"",         				"",			1,    	X3_UnOB_R,   	"",    		"",     	"S",    	"N",    	"A",   		"R",    	"",  		"",     	"",  																	"",              															"",             																"",      	"",							"",     	"",    		cPastaFun, 	"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
		aAdd(aSX3Cpos,{"SRA",  	STRZERO(++nOrdemSra,2),  		"RA_DTEFRTN", 	"D",     8,					0, 		"Dt Efet.Retorno"	, 	"Fch Efect.Regr.",	"Return Effect Dt",	"Data Efetivo Retorno",			"Fecha efectiva regreso",	"Return Effect Date",			"",     					"FHIST() .AND. fGpEfRetVld()"	,X3_UOB,    "", "" ,	1,    	X3_UnOB_R,   	"",    		"",     	"S",    	"N",    	"A",   		"R",    	"",  		"",     	"",  		""	  ,		""		,		"",    	"",	"",  "",cPastaFun, 	"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
		aAdd(aSX3Cpos,{"SRA",	STRZERO(++nOrdemSra,2),			"RA_HOPARC"	,	"C",	 1,					0,		"Ct.T.Parcial"		,	"Ct.T.Parcial"	 ,"Ct.T.Parcial","Contrato a tempo parcial ","Contrato a tempo parcial ","Contrato a tempo parcial ","@!"									,'Pertence("12")'								,X3_UOB,	"",	"" , 	1,"ƒ€"		 	 ,		"",			"",			"S",		"N",		"A",		"R",		"",			"","1=Sim;2=Não","1=Sim;2=Não","1=Sim;2=Não",""			,""	  ,""	,""	,cPastaFun,"S"})
		aAdd(aSX3Cpos,{"SRA",	STRZERO(++nOrdemSra,2)			,"RA_CTPCD"		,"C" ,	 1,					0,		"Cota Def."			,	"Cota Def." 	,"Cota Def." 	,"Cota de Deficiente"    	,"Cota de Deficiente"  	,"Cota de Deficiente"  						,"@!"       				,"VAZIO() .OR. Pertence ('12')" 								,X3_UOB 	,''      				,""		,1 ,X3_UnOB_R	,"'2'"  ,"" ,"S" ,"N","A"  ,"R"  ,"N" ,""   ,"1=Sim;2=Não"	,"1=Si;2=No","1=Yes;2=No"	,"" ,"M->RA_PORTDEF <> '******' .And. !Empty(M->RA_PORTDEF)"  			,"" ,"",cPastaFun,"S"} )
		cDTEFRTN:= STRZERO(nOrdemSra,2)
		//*****************
		//Pasta Beneficios
		//*****************
		fEncCMPUpdField("SX3",2,"RA_PERICUL"   	,"X3_FOLDER"	, cPastaBene)
		fEncCMPUpdField("SX3",2,"RA_INSMIN"   	,"X3_FOLDER"	, cPastaBene)
		fEncCMPUpdField("SX3",2,"RA_INSMED"   	,"X3_FOLDER"	, cPastaBene)
		fEncCMPUpdField("SX3",2,"RA_INSMAX"   	,"X3_FOLDER"	, cPastaBene)
		fEncCMPUpdField("SX3",2,"RA_ADCCONF"   	,"X3_FOLDER"	, cPastaBene)
		fEncCMPUpdField("SX3",2,"RA_ADCTRF"   	,"X3_FOLDER"	, cPastaBene)

		//*****************
		//Sem Pasta
		//*****************
		fEncCMPUpdField("SX3",2,"RA_CODRET"   	,"X3_FOLDER"	, "")

	Else
		nOrdemSra:= 18
		//             "ARQ","ORD" 						,"CAMPO"  	,"TP","TM","Dec"	,"TITULO"   		,"TITSPA"    		,"TITENG"     		,"DESCRIC"                     	,"DESCSPA"                 		,"DESCENG"              		,"PIC"  	,"VALID"                        								,"USADO","RELACAO" 																				,"F3"		,NL,RESERV   	,CHK ,TRG,PRP 	,BRW,VISL ,CTXT ,OBR	,VUSER,CBOX" ,"CBOXSPA" ,CBOXENG 	,PC,WHEN					,IBW,SXG,Fd		 ,PYME   ,"CONDSQL"   ,"CHKSQL"}
		aAdd(aSX3Cpos,{"SRA",STRZERO(++nOrdemSra,2)		,"RA_NACIONC"	,"C" ,5 ,0 		,"C Nacion RFB"	,"C Nacion RFB"	,"C Nacion RFB" 	,"Codigo Nacionalidade RFB" 	,"Codigo Nacionalidade RFB" ,"Codigo Nacionalidade RFB" 			,"@9"       ,'VAZIO() .OR. EXISTCPO("CCH",M->RA_NACIONC)' 							,X3_UOB ,""      	,"CCHSRA"	,1 ,X3_UnOB_R	,""  ,"S" ,"S" ,"N","A"  ,"R"  ,"N" ,""   ,""       ,""			,""		,"" ,""  ,"" ,"",cPastaSoci,"S"} )
		aAdd(aSX3Cpos,{"SRA",STRZERO(++nOrdemSra,2)		,"RA_NACIONN"	,"C" ,20 ,0 	,"N Nacion RFB"	,"N Nacion RFB" ,"N Nacion RFB"	,"Nome Nacionalidade RFB"   		,"Nome Nacionalidade RFB"   ,"Nome Nacionalidade RFB"  				,"@!"       ,'' 																	,X3_UOB ,"IF(Inclui,'',fDesc('CCH',SRA->RA_NACIONC,'CCH_PAIS',,SRA->RA_FILIAL))",""			,1 ,X3_UnOB_R	,""  ,""  ,"S" ,"N","V"  ,"V"  ,"N" ,""   ,""       ,""			,""		,"" ,""  ,"" ,"",cPastaSoci,"S"} )
		aAdd(aSX3Cpos,{"SRA",STRZERO(++nOrdemSra,2)		,"RA_CODMUNN"	,"C" ,9 ,0 		,"Cod Mun Nasc"	,"Cod Mun Nasc" ,"Cod Mun Nasc" ,"Cod Município Nasc"   	 		,"Cod Município Nasc"   	,"Cod Município Nasc"   				,"@9"       ,'VAZIO() .OR. ExistCpo("CC2",M->RA_NATURAL+M->RA_CODMUNN)' 			,X3_UOB ,""      	,"CC2RA"	,1 ,X3_UnOB_R	,""  ,"S" ,"S" ,"N","A"  ,"R"  ,"S" ,""   ,""       ,""			,""		,"" ,""  ,"" ,"",cPastaSoci,"S"} )
		aAdd(aSX3Cpos,{"SRA",STRZERO(++nOrdemSra,2)		,"RA_EMAIL2"	,"C" ,60 	,0 	,"Email Altern","Email Altern"	,"Email Altern","Endereco de Email Alternativo"		,"Endereco de Email Alternativo","Endereco de Email Alternativo"	,"@!"       ,"VAZIO() .OR. (('@' $ M->RA_EMAIL2) .AND. ('.' $ M->RA_EMAIL2))" 		,X3_UOB ,""      	,""		,1 ,X3_UnOB_R	,""  ,"" ,"S" ,"N","A"  ,"R"  ,"N" ,""   ,""			,""			,""				,"" ,""  	,"" ,"",cPastaSoci	,"S"} )
		aAdd(aSX3Cpos,{"SRA",STRZERO(++nOrdemSra,2)		,"RA_PORTDEF"	,"C" ,6 ,0 		,"Defi eSocial"	,"Defi eSocial" ,"Defi eSocial" ,"Tipo Deficiência eSocial"   		,"Tipo Deficiência eSocial"	,"Tipo Deficiência eSocial" 			,"@!"     	,'' 																	,X3_UOB ,""      	,""		,1 ,X3_UnOB_R	,""  ,"" ,"S" ,"N","A"  ,"R"  ,"S" ,""   ,""       ,""			,""		,"" ,"fTpDeficie()" ,"" ,"",cPastaSoci,"S"} )
		aAdd(aSX3Cpos,{"SRA",STRZERO(++nOrdemSra,2)		,"RA_OBSDEFI"	,"M" ,250 ,0 	,"Obs.Deficien"	,"Obs.Deficien" ,"Obs.Deficien" ,"Obs. sobre deficiência"  			,"Obs. sobre deficiência" 	,"Obs. sobre deficiência" 				,"@!"       ,'' 																	,X3_UOB ,""      	,""		,1 ,X3_UnOB_R	,""  ,"" ,"S" ,"N","A"  ,"R"  ,"S" ,""   ,""       ,""			,""		,"" ,""  			,"" ,"",cPastaSoci,"S"} )
		aAdd(aSX3Cpos,{"SRA",STRZERO(++nOrdemSra,2)		,"RA_CNHORG"	,"C" ,20 	,0 	,"CNH Emissor"	,"CNH Emissor" 	,"CNH Emissor" 	,"CNH Orgão Emissor"    			,"CNH Orgão Emissor" 		,"CNH Orgão Emissor" 					,"@!"       ,"" 																	,X3_UOB ,""      	,""		,1 ,X3_UnOB_R	,""  ,"" ,"S" ,"N","A"  ,"R"  ,"N" ,""   ,""			,""			,""				,"" ,""  	,"" ,"",cPastaSoci,"S"} )
		aAdd(aSX3Cpos,{"SRA",STRZERO(++nOrdemSra,2)		,"RA_DTEMCNH"	,"D" ,8 	,0 	,"CNH DtEmis"	,"CNH DtEmis" 	,"CNH DtEmis" 	,"CNH Data Emissão"    				,"CNH Data Emissão" 		,"CNH Data Emissão" 					,""       	,"VAZIO() .OR. fGP10Nasc(M->RA_DTEMCNH, 1)" 							,X3_UOB ,""      	,""		,1 ,X3_UnOB_R	,""  ,"" ,"S" ,"N","A"  ,"R"  ,"N" ,""   ,""			,""			,""				,"" ,""  	,"" ,"",cPastaSoci,"S"} )
		aAdd(aSX3Cpos,{"SRA",STRZERO(++nOrdemSra,2)		,"RA_DTVCCNH"	,"D" ,8 	,0 	,"CNH Dt Val"	,"CNH Dt Val" 	,"CNH Dt Val" 	,"CNH Data Validade"    			,"CNH Data Validade" 		,"CNH Data Validade" 					,""       	,"VAZIO() .OR. ( fValidDoc(M->RA_DTEMCNH, M->RA_DTVCCNH,2))"			,X3_UOB ,""      	,""		,1 ,X3_UnOB_R	,""  ,"" ,"S" ,"N","A"  ,"R"  ,"N" ,""   ,""			,""			,""				,"" ,""  	,"" ,"",cPastaSoci,"S"} )
		aAdd(aSX3Cpos,{"SRA",STRZERO(++nOrdemSra,2)		,"RA_CATCNH"	,"C" ,1 	,0 	,"CNH Categ.","CNH Categ.","CNH Categ.","CNH Categ.    "   		 		,"CNH Categ." 		,"CNH Categ. " 		,"@9"      	,"VAZIO() .OR. PERTENCE('123456789')"							,X3_UOB ,""      	,""		,1 ,X3_UnOB_R	,""  ,"" ,"S" ,"N","A"  ,"R"  ,"N" ,""   ,"1=Categ. A; 2=Categ. B; 3=Categ. C; 4=Categ. D; 5=Categ. E; 6=Categ. AB; 7=Categ. AC; 8=Categ. AD; 9=Categ. AE"					,"1=Categ. A; 2=Categ. B; 3=Categ. C; 4=Categ. D; 5=Categ. E; 6=Categ. AB; 7=Categ. AC; 8=Categ. AD; 9=Categ. AE"	   												,"1=Categ. A; 2=Categ. B; 3=Categ. C; 4=Categ. D; 5=Categ. E; 6=Categ. AB; 7=Categ. AC; 8=Categ. AD; 9=Categ. AE"			 										,"" ,""  	,"" ,"",cPastaSoci,"S"} )
		aAdd(aSX3Cpos,{"SRA",STRZERO(++nOrdemSra,2)    	,"RA_UFCNH"  	,"C", 2 	,0 	,"CNH UF"	 ,"CNH UF"	  ,"CNH UF"    ,"CNH UF "   		 			,"CNH UF" 	   		,"CNH UF " 	   		,"@!"      	,'VAZIO() .OR. ExistCpo("SX5","12"+M->RA_UFCNH)'				,X3_UOB ,""      	,"12"	,1 ,X3_UnOB_R	,""  ,"" ,"S" ,"S","A"  ,"R"  ,"" ,""   ,""					,""	   												,""			 										,"" ,""  	,"" ,"",cPastaSoci,"S"} )

		aAdd(aSX3Cpos,{"SRA",STRZERO(++nOrdemSra,2)		,"RA_OCEMIS"	,"C" ,20 	,0 	,"OrgClEmissor"	,"OrgClEmissor"	,"OrgClEmissor"	,"Orgão de Classe Emissor"    		,"Orgão de Classe Emissor"	,"Orgão de Classe Emissor" 				,"@!"       ,"" 																	,X3_UOB ,""      	,""		,1 ,X3_UnOB_R	,""  ,"" ,"S" ,"N","A"  ,"R"  ,"N" ,""   ,""			,""			,""				,"" ,""  	,"" ,"",cPastaSoci,"S"} )
		aAdd(aSX3Cpos,{"SRA",STRZERO(++nOrdemSra,2)		,"RA_OCDTEXP"	,"D" ,8 	,0 	,"OrgCl DtEmis"	,"OrgCl DtEmis" ,"OrgCl DtEmis"	,"Orgão Classe Data Emissão" 		,"OC Data Emissão" 			,"OC Data Emissão" 						,""       	,"VAZIO() .OR. fGP10Nasc(M->RA_OCDTEXP, 2)" 							,X3_UOB ,""      	,""		,1 ,X3_UnOB_R	,""  ,"" ,"S" ,"N","A"  ,"R"  ,"N" ,""   ,""			,""			,""				,"" ,""  	,"" ,"",cPastaSoci,"S"} )
		aAdd(aSX3Cpos,{"SRA",STRZERO(++nOrdemSra,2)		,"RA_OCDTVAL"	,"D" ,8 	,0 	,"OrgCl Dt Val"	,"OrgCl Dt Val"	,"OrgCl Dt Val" ,"Orgão Classe Dt Validade" 		,"OC Data Validade" 		,"OC Data Validade" 					,""       	,"VAZIO() .OR. ( fValidDoc(M->RA_OCDTEXP, M->RA_OCDTVAL,1))" 			,X3_UOB ,""      	,""		,1 ,X3_UnOB_R	,""  ,"" ,"S" ,"N","A"  ,"R"  ,"N" ,""   ,""			,""			,""				,"" ,""  	,"" ,"",cPastaSoci,"S"} )
		aAdd(aSX3Cpos,{"SRA",STRZERO(++nOrdemSra,2)		,"RA_RNE"		,"C" ,14 	,0 	,"Número RNE"	,"Número RNE" 	,"Número RNE" 	,"Número RNE"    					,"Número RNE" 				,"Número RNE" 							,"@!"       ,"" 																	,X3_UOB ,""      	,""		,1 ,X3_UnOB_R	,""  ,"" ,"N" ,"S","A"  ,"R"  ,"N" ,""   ,""			,""			,""				,"" ,""  	,"" ,"",cPastaSoci,"S"} )
		aAdd(aSX3Cpos,{"SRA",STRZERO(++nOrdemSra,2)		,"RA_RNEORG"	,"C" ,20 	,0 	,"Org.Emis.RNE"	,"Org.Emis.RNE"	,"Org.Emis.RNE" ,"Órgão Emissor RNE"   				,"Órgão Emissor RNE" 		,"Órgão Emissor RNE" 					,"@!"       ,"" 																	,X3_UOB ,""      	,""		,1 ,X3_UnOB_R	,""  ,"" ,"N" ,"S","A"  ,"R"  ,"N" ,""   ,""			,""			,""				,"" ,""  	,"" ,"",cPastaSoci,"S"} )
		aAdd(aSX3Cpos,{"SRA",STRZERO(++nOrdemSra,2)		,"RA_RNEDEXP"	,"D" ,8 	,0 	,"Dt.Exp.RNE"	,"Dt.Exp.RNE" 	,"Dt.Exp.RNE" 	,"Data Expedição do RNE"   			,"Data Expedição do RNE" 	,"Data Expedição do RNE" 				,"@!"       ,"VAZIO() .OR. fGP10Nasc(M->RA_RNEDEXP, 3)"								,X3_UOB ,""      	,""		,1 ,X3_UnOB_R	,""  ,"" ,"N" ,"S","A"  ,"R"  ,"N" ,""   ,""			,""			,""				,"" ,""  	,"" ,"",cPastaSoci,"S"} )
		aAdd(aSX3Cpos,{"SRA",STRZERO(++nOrdemSra,2)		,"RA_CASADBR"	,"C" ,1 	,0 	,"Casado Bras."	,"Casado Bras." ,"Casado Bras." ,"Casado com  Brasileiro"    		,"Casado com  Brasileiro" 	," Casado com  Brasileiro" 				,"@!"       ,"VAZIO() .OR. Pertence ('12')" 										,X3_UOB ,""      	,""		,1 ,X3_UnOB_R	,""  ,"" ,"S" ,"N","A"  ,"R"  ,"N" ,""   ,"1=Sim;2=Não"	,"1=Si;2=No","1=Yes;2=No"	,"" ,""  						,"" ,"",cPastaSoci,"S"} )
		aAdd(aSX3Cpos,{"SRA",STRZERO(++nOrdemSra,2)		,"RA_FILHOBR"	,"C" ,1 	,0 	,"Filho Bras."	,"Filho Bras." 	,"Filho Bras." 	,"Filho(s) Brasileiro(s)"    		,"Filho(s) Brasileiro(s)"  	,"Filho(s) Brasileiro(s)"  				,"@!"       ,"VAZIO() .OR. Pertence ('12')" 										,X3_UOB ,""      	,""		,1 ,X3_UnOB_R	,""  ,"" ,"S" ,"N","A"  ,"R"  ,"N" ,""   ,"1=Sim;2=Não"	,"1=Si;2=No","1=Yes;2=No"	,"" ,""  						,"" ,"",cPastaSoci,"S"} )
		aAdd(aSX3Cpos,{"SRA",STRZERO(++nOrdemSra,2)		,"RA_CLASEST "	,"C" ,2 	,0 	,"Class. Estrang."	,"Class. Estrang." 	,"Class. Estrang." 	,"Classificação Estrangeiro"  	,"Classificação Estrangeiro"  	,"Classificação Estrangeiro"  	,"99"       ,"" 	   						,X3_UOB ,""      	,""		,1 ,X3_UnOB_R	,""  ,"" ,"S" ,"N","A"  ,"R"  ,"N" ,""   ,""				,""			,""				,"" ,"fTpEstran()"  						,"" ,"",cPastaSoci,"S"} )
		aAdd(aSX3Cpos,{"SRA",STRZERO(++nOrdemSra,2)		,"RA_CTPCD"		,"C" ,1 	,0 	,"Cota Def."	,"Cota Def." 	,"Cota Def." 	,"Cota de Deficiente"    		,"Cota de Deficiente"  	,"Cota de Deficiente"  				,"@!"       ,"VAZIO() .OR. Pertence ('12')" 										,X3_UOB ,""      	,'"2"'		,1 ,X3_UnOB_R	,""  ,"" ,"S" ,"N","A"  ,"R"  ,"N" ,""   ,"1=Sim;2=Não"	,"1=Si;2=No","1=Yes;2=No"	,"" ,""  			,"" ,"",cPastaSoci,"S"} )

		If !lTpCtaNew
			aAdd(aSX3Cpos,{"SRA",STRZERO(++nOrdemSra,2)	,"RA_TPCTSAL"	,"C" ,1 	,0 	,"Tp Cta Sal"	,"Tp Cta Depos"	,"Tp Cta Depos"	,"Tp Conta Depósito Salário"		,"Tipo Conta Deposito Salario"	,"Tipo Conta Deposito Salario"		,"@!"       ,"VAZIO() .OR. PERTENCE('12')" 											,X3_UOB ,""      	,""		,1 ,X3_UnOB_R	,""  ,"" ,"S" ,"N","A"  ,"R"  ,"N" ,""   ,"1=Conta Corrente;2=Conta Poupança"									,"1=Conta Corrente;2=Conta Poupança"									,"1=Conta Corrente;2=Conta Poupança"									,"" ,""  	,"" ,"",cPastaSoci,"S"} )
		EndIf

		aAdd(aSX3Cpos,{"SRA",STRZERO(++nOrdemSra,2)		,"RA_TPPREVI"	,"C" ,1 	,0 	,"Tp Previden."	,"Tp Previden."	,"Tp Previden."	,"Tp Regime Previdenciário"			,"Tp Regime Previdenciário"		,"Tp Regime Previdenciário"			,"@9"       ,"VAZIO() .OR. PERTENCE('123')" 										,X3_UOB ,""      	,""		,1 ,X3_UnOB_R	,""  ,"" ,"S" ,"N","A"  ,"R"  ,"S" ,""   ,"1=RGPS-Reg. Geral Previdência Social; 2=RPPS-Reg. Próprio Previdência Social; 3= RPPE-Reg. Próprio Previdência Social Exterior"	,"1=RGPS-Reg. Geral Previdência Social; 2=RPPS-Reg. Próprio Previdência Social; 3= RPPE-Reg. Próprio Previdência Social Exterior"									,"1=RGPS-Reg. Geral Previdência Social; 2=RPPS-Reg. Próprio Previdência Social; 3= RPPE-Reg. Próprio Previdência Social Exterior"									,"" ,""  	,"" ,"",cPastaSoci,"S"} )
		aAdd(aSX3Cpos,{"SRA",STRZERO(++nOrdemSra,2)		,"RA_NJUD14"	,"C" ,20 	,0 	,"ProcMenor 14"	,"ProcMenor 14"	,"ProcMenor 14"	,"Proc. Jud. Menor 14 anos"			,"Proc. Jud. Menor 14 anos","Proc. Jud. Menor 14 anos"				,"@!"       ,"VAZIO() .OR. ProcJud_VLD(M->RA_NJUD14)" 								,X3_UOB ,""      	,""		,1 ,X3_UnOB_R	,""  ,"" ,"S" ,"N","A"  ,"R"  ,"N" ,""   ,""	,""			,""			,"" ,"fGPM17Jud(M->RA_NASC,M->RA_ADMISSA,M->RA_CATEFD)","" ,"",cPastaSoci,"S"} )

			//Reintegracao de Funcionários - SRA - Cadastro de Funcionários
			//				ARQUIVO	|ORDEM  						|CAMPO       	|TIPO   |TAMANHO					|DEC	|TITULO         	|TITSPA           	|TITENG           	|DESCRIC                    	|DESCSPA                    |DESCENG           	   			|PICTURE 					|VALID             	 																	|USADO    	|RELACAO										|F3   		|NIVEL	|RESERV 		|CHECK 		|TRIGGER 	|PROPRI 	|BROWSE 	|VISUAL 	|CONTEXT	|OBRIGAT	|VLDUSER	|X3_CBOX    															|X3_CBOXSPA       															|X3_CBOXENG     									   							|PICTVAR 	|WHEN      					|INIBRW 	|GRPSXG 	|FOLDER 	|PYME 	|CONDSQL 	|X3_CHKSQL 	|X3_IDXSRV 	|X3_ORTOGRA 	|X3_IDXFLD 	|X3_TELA
		//-----------------------------------==========------------------------------------------=============-------=============-------============--------=========================---=========================---=========================----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
		If lMVEFD
			aAdd(aSX3Cpos,{"SRA",  	STRZERO(++nOrdemSra,2), 		"RA_TPREINT", 	"C",     2,					0, 		"Tp.Rein.eSocial", 	"Tp.Rein.eSocial",	"Rt. Tp. eSocial",	"Tp. Reint. para eSocial",		"Tp. Reint. para eSocial",	"Reint. Tp. for eSocial",		"9",     					"VAZIO() .OR. Pertence('1234591A2A3A4A5A9A')",									X3_UOB,    	"",         				"",			1,    	X3_UnOB_R,   	"",    		"S",     	"S",    	"N",    	"A",   		"R",    	"",  		"",     	"#fOpcTpRein()",  														"#fOpcTpRein()",              												"#fOpcTpRein()",             													"",      	"",							"",     	"",    		cPastaSoci,	"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
			aAdd(aSX3Cpos,{"SRA",  	STRZERO(++nOrdemSra,2),  	"RA_NRLEIAN", 	"C",     13,			    	0, 		"Nro.Lei Anistia", 	"Nº Ley Amnist.",  	"Amnesty Law No.",	"Número da Lei de Anistia",		"Número Ley de Amnist."  ,	"Amnesty Law Number",			"@!",     					"VAZIO()"								          ,			 						X3_UOB,    	"",         				"",			1,    	X3_UnOB_R,   	"",    		"",     	"S",    	"N",    	"A",   		"R",    	"",  		"",     	""		    	   ,  														""			   ,              												""             ,             											     		"",      	"M->RA_TPREINT == '2'",		"",    "",    		cPastaSoci, 	"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
			
		Else
			aAdd(aSX3Cpos,{"SRA",  	STRZERO(++nOrdemSra,2), 		"RA_TPREINT", 	"C",     1,					0, 		"Tp.Rein.eSocial", 	"Tp.Rein.eSocial",	"Rt. Tp. eSocial",	"Tp. Reint. para eSocial",		"Tp. Reint. para eSocial",	"Reint. Tp. for eSocial",		"9",     					"VAZIO() .OR. Pertence('129')",									X3_UOB,    	"",         				"",			1,    	X3_UnOB_R,   	"",    		"S",     	"S",    	"N",    	"A",   		"R",    	"",  		"",     	"#fOpcTpRein()",  														"#fOpcTpRein()",              												"#fOpcTpRein()",             													"",      	"",							"",     	"",    		cPastaSoci,	"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
			aAdd(aSX3Cpos,{"SRA",  	STRZERO(++nOrdemSra,2),  		"RA_NRLEIAN", 	"C",     13,					0, 		"Nro.Lei Anistia", 	"Nº Ley Amnist.",	"Amnesty Law No.",	"Número da Lei de Anistia",		"Número Ley de Amnist.",	"Amnesty Law Number",			"9",     					"VAZIO()",								X3_UOB,    	"",         				"",			1,    	X3_UnOB_R,   	"",    		"",     	"S",    	"N",    	"A",   		"R",    	"",  		"",     	"",  														"",              												"",             													"",      	"M->RA_TPREINT == '2'",		"",     	"",    		cPastaSoci,	"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
		EndIf
		aAdd(aSX3Cpos,{"SRA",  	STRZERO(++nOrdemSra,2),  		"RA_NRPROC", 	"C",    20,					0, 		"Id. Proc.Jud.", 	"Id. Proc.Jud.",	"Legal Proc. Id.",	"Identif.Processo Judicial",	"Identif.Proceso Judicial",	"Legal Proc.Identification",	"@!",     					"(VAZIO() .OR. ProcJud_VLD(M->RA_NRPROC)) .AND. FHIST()",		X3_UOB,    	"",         				"",			1,    	X3_UnOB_R,   	"",    		"",     	"S",    	"N",    	"A",   		"R",    	"",  		"",     	"",  																	"",              															"",             																"",      	"M->RA_TPREINT == '1'",		"",     	"",    		cPastaSoci,	"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
		aAdd(aSX3Cpos,{"SRA",  	STRZERO(++nOrdemSra,2),  		"RA_DTEFRET", 	"D",     8,					0, 		"Dt. Efetivo Ret.", 		"Fecha efectiva",	"Effect Date",		"Dt. Efetivo Ret.",					"Fecha efectiva",			"Effect Data",					"",     					"FHIST() .AND. fGpEfReiVld()",									X3_UOB,    	"",         				"",			1,    	X3_UnOB_R,   	"",    		"",     	"S",    	"N",    	"A",   		"R",    	"",  		"",     	"",  																	"",              															"",             																"",      	"",							"",     	"",    		cPastaSoci,	"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
		aAdd(aSX3Cpos,{"SRA",  	STRZERO(++nOrdemSra,2),  		"RA_DTEFRTN", 	"D",     8,					0, 		"Dt Efet.Retorno", 	"Fch Efect.Regr.",	"Return Effect Dt",	"Data Efetivo Retorno",			"Fecha efectiva regreso",	"Return Effect Date",			"",     					"FHIST() .AND. fGpEfRetVld()",									X3_UOB,    	"",         				"",			1,    	X3_UnOB_R,   	"",    		"",     	"S",    	"N",    	"A",   		"R",    	"",  		"",     	"",  																	"",              															"",             																"",      	"",							"",     	"",    		cPastaSoci,	"S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
		//O campo categoria eSocial devera ser ultimo, pois a sua consulta padrao preenche o campo seguinte,
		//como aqui esta fora de ordem desejada, inicializa o campo seguinte automaticamente, o que nao e desejado.
		aAdd(aSX3Cpos,{"SRA",	STRZERO(++nOrdemSra,2),			"RA_CATEFD",	"C",	3 	,0 	,"Categ. eSocial","Categ. eSocial","Categ. eSocial","Categoria Trabalhador eSocial"	,"Categoria Trabalhador eSocial","Categoria Trabalhador eSocial"	,"@9"       ,"VAZIO() .OR.  (ValidRCC('S049',M->RA_CATEFD,1,3))" 					,X3_UOB ,""      	,"S49B"	,1 ,X3_UnOB_R	,""  ,"" ,"S" ,"N","A"  ,"R"  ,"N" ,""   ,""	,""			,""			,"" ,""  	,"" ,"",cPastaSoci,"S"} )
		
		
		cDTEFRTN:= STRZERO(nOrdemSra,2)
	EndIf
	
	//****************************************************
	//ATUALIZAÇÃO DOS CAMPOS NA PASTA OUTRAS INFORMAÇÕES
	//****************************************************
	aAdd(aSX3Cpos,{"SRA",STRZERO(++nOrdemSra,2) 	,"RA_NSOCIAL" 	,"C" ,70,0 		,"Nome Social"  ,"Nomb Social"	,"Social Name"	,"Nome Social              "  	,"Nombre social            ","Social Name              ",""     	,""  												,X3_UOB  ,""   ,""			,1 ,X3_UnOB_R  	,""  ,""  ,"S"  ,"N" ,"A"  ,"R"  ,"N" ,""   ,""      ,""        ,""      	,"" ,""  					,"" ,"","","S"})
	
	//****************************************
	//ATUALIZAÇÃO DOS CAMPOS NA PASTA ENDERECO
	//****************************************                                    

	//             "ARQ","ORD" 				,"CAMPO"  		,"TP","TAM","Dec"	,"TITULO"   ,"TITSPA"    	,"TITENG"     	,"DESCRIC"                     	,"DESCSPA"                 	,"DESCENG"              	,"PIC"  	,"VALID"                        					,"USADO","RELACAO" 																	,"F3"		,NL,RESERV   	,CHK ,TRG,PRP 	,BRW,VISL ,CTXT ,OBR	,VUSER,CBOX" ,"CBOXSPA" ,CBOXENG 	,PC,WHEN					,IBW,SXG,Fd,PYME   ,"CONDSQL"   ,"CHKSQL"}
	aAdd(aSX3Cpos,{"SRA",'01' 			 	,"RA_PAISEXT" 	,"C" ,05,0 		,"País Res Ext" ,"País Res Ext"	,"País Res Ext"	,"País Residência Exterior"  	,"País Residência Exterior"	,"País Residência Exterior" ,"@9"     	,"VAZIO() .OR. EXISTCPO('CCH',M->RA_PAISEXT)" 		,X3_UOB  ,""      																	,"CCHSRA"	,1 ,X3_UnOB_R  	,""  ,"S" ,"S"  ,"N" ,"A"  ,"R"  ,"N" ,""   ,""      ,""        ,""      	,"" ,"M->RA_RESEXT =='1'"  	,"" ,"",cPastaRes,"S"})

	nOrdemSra	:= 1
	aAdd(aSX3Cpos,{"SRA",STRZERO(++nOrdemSra,2) 	,"RA_PAISEXN" 	,"C" ,20,0 		,"N. País Res"  ,"N. País Res"	,"N. País Res"	,"Nome País Resid. Exterior"  	,"Nome País Resid. Exterior","Nome País Resid. Exterior","@!"     	,""  												,X3_UOB  ,"IF(Inclui,'',fDesc('CCH',SRA->RA_PAISEXT,'CCH_PAIS',,SRA->RA_FILIAL))"   ,""			,1 ,X3_UnOB_R  	,""  ,""  ,"S"  ,"N" ,"V"  ,"V"  ,"N" ,""   ,""      ,""        ,""      	,"" ,""  					,"" ,"",cPastaRes,"S"})
		        
	fEncCMPUpdField("SX3",2,"RA_TIPENDE"   	,"X3_ORDEM"		, STRZERO(++nOrdemSra,2))

	aAdd(aSX3Cpos,{"SRA",STRZERO(++nOrdemSra,2) 	,"RA_LOGRTP" 	,"C" ,4 ,0 		,"Tipo Lograd" 	,"Tipo End"    	,"Tipo End"    	,"Tipo Logradouro" 				,"Tipo Logradouro"			,"Tipo Logradouro"         ,"@!"     	,"VAZIO() .OR. (ValidRCC('S054',M->RA_LOGRTP,1,4))",X3_UOB  ,""																		,"S54"    	,1 ,X3_UnOB_R  	,""  ,"S"  ,"S"  ,"N" ,"A"  ,"R"  ,"N" ,""   ,""      ,""        ,""      	,"" ,"M->RA_RESEXT <>'1'" 	,"" ,"",cPastaRes,"S"})
	aAdd(aSX3Cpos,{"SRA",STRZERO(++nOrdemSra,2) 	,"RA_LOGRTPD"  	,"C" ,10,0 		,"Des.Tp.Logr" 	,"Des.Tp.Logr" 	,"Des.Tp.Logr" 	,"Descrição Tp Logradouro"  	,"Descrição Tp Logradouro" 	,"Descrição Tp Logradouro"	,"@!" 		,""													,X3_UOB  ,"If(Inclui,'',fDescRCC('S054',SRA->RA_LOGRTP,1,4,5,20))"					,""   		,1 ,X3_UnOB_R  	,""  ,""  ,"S"  ,"N" ,"V"  ,"V"  ,"N" ,""   ,""      ,""        ,""      	,"" ,""  					,"" ,"",cPastaRes,"S"})
	aAdd(aSX3Cpos,{"SRA",STRZERO(++nOrdemSra,2) 	,"RA_LOGRDSC"  	,"C" ,80,0 		,"Descr.Lograd"	,"Des.Tp.Logr" 	,"Des.Tp.Logr" 	,"Descrição Logradouro"			,"Descrição Logradouro"     ,"Descrição Logradouro" 	,"@!" 		,""													,X3_UOB  ,""     																	,""   		,1 ,X3_UnOB_R  	,""  ,"S" ,"S"  ,"N" ,"A"  ,"R"  ,"N" ,""   ,""      ,""        ,""      	,"" ,""  					,"" ,"",cPastaRes,"S"})
	aAdd(aSX3Cpos,{"SRA",STRZERO(++nOrdemSra,2) 	,"RA_LOGRNUM"  	,"C" ,10,0 		,"NrLogradouro"	,"NrLogradouro"	,"NrLogradouro" ,"Número Logradouro"  			,"Número Logradouro"       	,"Número Logradouro"     	,"@!" 		,""													,X3_UOB  ,""     																	,""   		,1 ,X3_UnOB_R 	,""  ,"S"  ,"S"  ,"N" ,"A"  ,"R"  ,"N" ,""   ,""      ,""        ,""      	,"" ,""  					,"" ,"",cPastaRes,"S"})

	fEncCMPUpdField("SX3",2,"RA_ENDEREC"   	,"X3_ORDEM"		, STRZERO(++nOrdemSra,2))
	fEncCMPUpdField("SX3",2,"RA_NUMENDE"   	,"X3_ORDEM"		, STRZERO(++nOrdemSra,2))
	fEncCMPUpdField("SX3",2,"RA_COMPLEM"   	,"X3_ORDEM"		, STRZERO(++nOrdemSra,2))
	fEncCMPUpdField("SX3",2,"RA_BAIRRO"   	,"X3_ORDEM"		, STRZERO(++nOrdemSra,2))
	fEncCMPUpdField("SX3",2,"RA_ESTADO"   	,"X3_ORDEM"		, STRZERO(++nOrdemSra,2))

	fEncCMPUpdField("SX3",2,"RA_NUMENDE"   	,"X3_FOLDER"	, cPastaRes)
	fEncCMPUpdField("SX3",2,"RA_ENDEREC"   	,"X3_FOLDER"	, cPastaRes)
	fEncCMPUpdField("SX3",2,"RA_COMPLEM"   	,"X3_FOLDER"	, cPastaRes)
	fEncCMPUpdField("SX3",2,"RA_BAIRRO"   	,"X3_FOLDER"	, cPastaRes)
	fEncCMPUpdField("SX3",2,"RA_ESTADO"   	,"X3_FOLDER"	, cPastaRes)

	//             "ARQ","ORD" 						,"CAMPO"  	,"TP","TAM","Dec"	,"TITULO"   	,"TITSPA"    	,"TITENG"     		,"DESCRIC"                     	,"DESCSPA"                 	,"DESCENG"              	,"PIC"  	,"VALID"                        								,"USADO","RELACAO" ,"F3"	,NL			,RESERV   	,CHK ,TRG,PRP ,BRW,VISL ,CTXT ,OBR	,VUSER,CBOX" ,"CBOXSPA" ,CBOXENG 		,PC,WHEN					,IBW,SXG,Fd,PYME   ,"CONDSQL"   ,"CHKSQL"}
	aAdd(aSX3Cpos,{"SRA",STRZERO(++nOrdemSra,2)	,"RA_CODMUN"	,"C" ,5 	,0 	,"Cod Municip"	,"Cod Municip" ,"Cod Municip" 		,"Cod IBGE Município Ender"    	,"Cod IBGE Município Ender"	,"Cod IBGE Município Ender" ,"@9"       ,'VAZIO() .OR. ExistCpo("CC2",M->RA_ESTADO+M->RA_CODMUN)' 		,X3_UOB ,""      ,"CC2SRA"	,1 			,X3_UnOB_R	,""  ,"S" ,"S" ,"N","A"  ,"R"  ,"S" ,""   ,""       ,""			,""		,"" ,"M->RA_RESEXT <>'1'"	,"" ,""		,cPastaRes,"S"} )
	aAdd(aSX3Cpos,{"SRA",STRZERO(++nOrdemSra,2)	,"RA_CODMUNE"	,"C" ,80 	,0 	,"Nom Municip"	,"Nom Municip" ,"Nom Municip" 		,"Nom IBGE Município Ender"    	,"Nom IBGE Município Ender"	,"Nom IBGE Município Ender" ,"@!"       ,'' 															,X3_UOB ,"IF(Inclui,'',fDesc('CC2',SRA->RA_ESTADO+SRA->RA_CODMUN,'CC2_MUN',,SRA->RA_FILIAL))"	,""			,1 ,X3_UnOB_R	,""  ,""  ,"S" ,"N"	,"V"  ,"V"  ,"S" ,""   ,""       ,""			,""		,"" ,"M->RA_RESEXT <>'1'"	,"" ,""	,cPastaRes,"S"} )
	
	
		
	fEncCMPUpdField("SX3",2,"RA_MUNICIP"   	,"X3_ORDEM"		, STRZERO(++nOrdemSra,2))
	fEncCMPUpdField("SX3",2,"RA_CEP"   		,"X3_ORDEM"		, STRZERO(++nOrdemSra,2))
	fEncCMPUpdField("SX3",2,"RA_CPOSTAL"	,"X3_ORDEM"		, STRZERO(++nOrdemSra,2))
	fEncCMPUpdField("SX3",2,"RA_CEPCXPO"	,"X3_ORDEM"		, STRZERO(++nOrdemSra,2))

	fEncCMPUpdField("SX3",2,"RA_MUNICIP"   	,"X3_FOLDER"	, cPastaRes)
	fEncCMPUpdField("SX3",2,"RA_CEP"   		,"X3_FOLDER"	, cPastaRes)
	fEncCMPUpdField("SX3",2,"RA_CPOSTAL"	,"X3_FOLDER"	, cPastaRes)
	fEncCMPUpdField("SX3",2,"RA_CEPCXPO"	,"X3_FOLDER"	, cPastaRes)

	fEncCMPUpdField("SX3",2,"RA_ALTEND"		,"X3_ORDEM"		, STRZERO(++nOrdemSra,2))
	fEncCMPUpdField("SX3",2,"RA_DDDFONE"	,"X3_ORDEM"		, STRZERO(++nOrdemSra,2))
	fEncCMPUpdField("SX3",2,"RA_TELEFON"	,"X3_ORDEM"		, STRZERO(++nOrdemSra,2))
	fEncCMPUpdField("SX3",2,"RA_DDDCELU"	,"X3_ORDEM"		, STRZERO(++nOrdemSra,2))
	fEncCMPUpdField("SX3",2,"RA_NUMCELU"	,"X3_ORDEM"		, STRZERO(++nOrdemSra,2))

	fEncCMPUpdField("SX3",2,"RA_ALTEND"		,"X3_FOLDER"	, cPastaRes)
	fEncCMPUpdField("SX3",2,"RA_DDDFONE"	,"X3_FOLDER"	, cPastaRes)
	fEncCMPUpdField("SX3",2,"RA_TELEFON"	,"X3_FOLDER"	, cPastaRes)
	fEncCMPUpdField("SX3",2,"RA_DDDCELU"	,"X3_FOLDER"	, cPastaRes)
	fEncCMPUpdField("SX3",2,"RA_NUMCELU"	,"X3_FOLDER"	, cPastaRes)	
	//************************************************************************************************************** 

	fEncCMPUpdField("SX3",2,"RA_DATCHEG", "X3_USADO", X3_UOB)
	fEncCMPUpdField("SX3",2,"RA_CODCBO"	, "X3_USADO", X3_UOB)
	fEncCMPUpdField("SX3",2,"RA_ESTCIVI", "X3_USADO", X3_UOB)
	fEncCMPUpdField("SX3",2,"RA_NACIONA", "X3_USADO", X3_UOB)
		
	fEncCMPUpdField("SX3",2,"RA_DATCHEG", "X3_RESERV", X3_UnOB_R)
	fEncCMPUpdField("SX3",2,"RA_CODCBO"	, "X3_RESERV", X3_UnOnB_R)
	fEncCMPUpdField("SX3",2,"RA_ESTCIVI", "X3_RESERV", X3_UOB_R)
	fEncCMPUpdField("SX3",2,"RA_NACIONA", "X3_RESERV", X3_UOB_R)

	fEncCMPUpdField("SX3",2,"RA_RESEXT"   	,"X3_TRIGGER"	, "S")
	fEncCMPUpdField("SX3",2,"RA_NATURAL"	,"X3_TITULO"	, "Naturalid UF")
	fEncCMPUpdField("SX3",2,"RA_EMAIL"		,"X3_TITULO"	, "Email Princ")
	fEncCMPUpdField("SX3",2,"RA_TPDEFFI"	,"X3_TRIGGER"	, "S")
	fEncCMPUpdField("SX3",2,"RA_CATFUNC"	,"X3_TRIGGER"	, "S")
	fEncCMPUpdField("SX3",2,"RA_VIEMRAI"	,"X3_TRIGGER"	, "S")
	fEncCMPUpdField("SX3",2,"RA_CATEG"		,"X3_TRIGGER"	, "S")
	fEncCMPUpdField("SX3",2,"RA_TPDEFFI"	,"X3_TRIGGER"	, "S")
	fEncCMPUpdField("SX3",2,"RA_NOME"		,"X3_TRIGGER"	, "S")

	fEncCMPUpdField("SX3",2,"RA_NUMENDE"   	,"X3_USADO"		, X3_UOB)
	fEncCMPUpdField("SX3",2,"RA_NUMENDE"   	,"X3_RESERV"	, X3_UnOB_R)

	fEncCMPUpdField("SX3",2,"RA_RGUF"   	,"X3_VALID"		, "VAZIO() .OR. EXISTCPO('SX5','12'+M->RA_RGUF)")
	fEncCMPUpdField("SX3",2,"RA_RGUF"   	,"X3_F3"		, "12")
	fEncCMPUpdField("SX3",2,"RA_RGUF"   	,"X3_GRPSXG"	, "010")

	//X3_USADO e X3_RELACAO do campo RA_CODIGO estão como usados no AtuSX - so esta aqui por garantia
	fEncCMPUpdField("SX3",2,"RA_CODIGO"   	,"X3_USADO"		, X3_UOB )
	fEncCMPUpdField("SX3",2,"RA_CODIGO"   	,"X3_RESERV"	, X3_UnOB_R)
	fEncCMPUpdField("SX3",2,"RA_CODIGO"   	,"X3_VALID"		, "")
	fEncCMPUpdField("SX3",2,"RA_CODIGO"   	,"X3_WHEN"		, "")
	fEncCMPUpdField("SX3",2,"RA_CODIGO"		,"X3_TAMANHO", 14)


	//Adequacao de titulos de campos
	fEncCMPUpdField("SX3",2,"RA_EMISPAS"   	,"X3_TITULO"	, "Emissor Pass")
	fEncCMPUpdField("SX3",2,"RA_UFPAS"   	,"X3_TITULO"	, "UF Passaport")
	fEncCMPUpdField("SX3",2,"RA_DEMIPAS"   	,"X3_TITULO"	, "Dt Emis Pass")
	fEncCMPUpdField("SX3",2,"RA_DVALPAS"   	,"X3_TITULO"	, "Dt Val Pass")
	fEncCMPUpdField("SX3",2,"RA_CODPAIS"   	,"X3_TITULO"	, "Cd.País Pass")
	fEncCMPUpdField("SX3",2,"RA_CODPAIS"   	,"X3_DESCRIC"	, "Cod Pais Emis Passaporte")
	fEncCMPUpdField("SX3",2,"RA_PAISPAS"   	,"X3_TITULO"	, "N.País Pass")

	fEncCMPUpdField("SX3",2,"RA_EMISRIC"   	,"X3_TITULO"	, "Emissor RIC")
	fEncCMPUpdField("SX3",2,"RA_UFRIC"   	,"X3_TITULO"	, "UF RIC")
	fEncCMPUpdField("SX3",2,"RA_CDMURIC"   	,"X3_TITULO"	, "Cod.Mun.RIC")
	fEncCMPUpdField("SX3",2,"RA_MUNIRIC"   	,"X3_TITULO"	, "Nome Mun.RIC")
	fEncCMPUpdField("SX3",2,"RA_DEXPRIC"   	,"X3_TITULO"	, "Dt.Exped RIC")
	fEncCMPUpdField("SX3",2,"RA_TIPOALT"   	,"X3_DESCRIC"	, "Tipo Alteracao Salarial")

				// {"X9_DOM","X9_IDENT","X9_CDOM"	,"X9_EXPDOM"			,"X9_EXPCDOM"		,"X9_PROPRI","X9_LIGDOM","X9_LIGCDOM","X9_CONDSQL","X9_USEFIL","X9_ENABLE"}
	aAdd( aSX9Cpos ,{"CCH","002","SRA"  			,"CCH_CODIGO"			,"RA_NACIONC"   	,"S"   	,"1"   		,"N"    	,""    		,"S"   		,"1"    ,"2"    ,"2"})
	aAdd( aSX9Cpos ,{"CCH","003","SRA"  			,"CCH_CODIGO"			,"RA_CODPAIS"   	,"S"   	,"1"   		,"N"    	,""    		,"S"   		,"1"    ,"2"    ,"2"})
	aAdd( aSX9Cpos ,{"SX5","002","SRA"  			,"X5_TABELA+X5_CHAVE"	,"'FF'+RA_CODTIT"   ,"S"   	,"1"   		,"N"    	,""    		,"S"   		,"1"    ,"2"    ,"2"})
	aAdd( aSX9Cpos ,{"SX5","003","SRA"  			,"X5_TABELA+X5_CHAVE"	,"'64'+RA_RGORG"   	,"S"   	,"1"   		,"N"    	,""    		,"S"   		,"1"    ,"2"    ,"2"})
	aAdd( aSX9Cpos ,{"SX5","004","SRA"  			,"X5_TABELA+X5_CHAVE"	,"'41'+RA_TIPOALT"  ,"S"   	,"1"   		,"N"    	,""    		,"S"   		,"1"    ,"2"    ,"2"})
	aAdd( aSX9Cpos ,{"SX5","005","SRA"  			,"X5_TABELA+X5_CHAVE"	,"'31'+RA_SITFOLH"  ,"S"   	,"1"   		,"N"    	,""    		,"S"   		,"1"    ,"2"    ,"2"})
	aAdd( aSX9Cpos ,{"CC2","002","SRA"  			,"CC2_CODMUN"			,"RA_CODMUN"	   	,"S"   	,"1"   		,"N"    	,""    		,"S"   		,"1"    ,"2"    ,"2"})
	aAdd( aSX9Cpos ,{"CC2","003","SRA"  			,"CC2_CODMUN"			,"RA_CODMUNN"   	,"S"   	,"1"   		,"N"    	,""    		,"S"   		,"1"    ,"2"    ,"2"})
	aAdd( aSX9Cpos ,{"CCH","004","SRA"  			,"CCH_CODIGO"			,"RA_PAISEXT"   	,"S"   	,"1"   		,"N"    	,""    		,"S"   		,"1"    ,"2"    ,"2"})

		//            {"X7_CAMPO"	,"X7_SEQUENC"	,"X7_REGRA"  												,"X7_CDOMIN"	,"X7_TIPO","X7_SEEK"	,"X7_ALIAS"	,"X7_ORDEM","X7_CHAVE"                           		,"X7_CONDIC"      ,"X7_PROPRI"}
	aAdd( aSX7cPos ,{"RA_NACIONA"	,"002"       	,"'01058'"												,"RA_NACIONC" 	,"P"	     ,"N"       ,""       	 ,0         ,""     						  			,"M->RA_NACIONA=='10'"	,"S" })
	aAdd( aSX7cPos ,{"RA_CODMUN"	,"001"       	,"CC2->CC2_MUN"											,"RA_CODMUNE" 	,"P"	     ,"S"       ,"CC2"       ,1         ,"XFILIAL('CC2')+M->RA_ESTADO+M->RA_CODMUN"  ,"" 					,"S" })
	aAdd( aSX7cPos ,{"RA_CODMUN"	,"002"       	,"SUBSTR(ALLTRIM(CC2->CC2_MUN),1,20)"					,"RA_MUNICIP" 	,"P"	     ,"S"       ,"CC2"       ,1         ,"XFILIAL('CC2')+M->RA_ESTADO+M->RA_CODMUN"  ,"EMPTY(M->RA_MUNICIP)","S" })
	aAdd( aSX7cPos ,{"RA_CODMUNN"	,"001"       	,"CC2->CC2_MUN"											,"RA_MUNNASC" 	,"P"	     ,"S"       ,"CC2"       ,1         ,"XFILIAL('CC2')+M->RA_NATURAL+M->RA_CODMUNN","" 					,"S" })
	aAdd( aSX7cPos ,{"RA_PAISEXT"	,"001"       	,"CCH->CCH_PAIS"										,"RA_PAISEXN" 	,"P"	     ,"S"       ,"CCH"       ,1         ,"XFILIAL('CCH')+M->RA_PAISEXT"  			,"M->RA_RESEXT=='1'"	,"S" })
	aAdd( aSX7cPos ,{"RA_NACIONC"	,"001"       	,"CCH->CCH_PAIS"										,"RA_NACIONN" 	,"P"	     ,"S"       ,"CCH"       ,1         ,"XFILIAL('CCH')+M->RA_NACIONC"  			,""						,"S" })
	aAdd( aSX7cPos ,{"RA_RESEXT"	,"001"       	,'""'													,"RA_PAISEXT" 	,"P"	     ,"N"       ,""       	 ,0         ,""								  			,"M->RA_RESEXT=='2'"	,"S" })
	aAdd( aSX7cPos ,{"RA_RESEXT"	,"002"       	,'""'													,"RA_PAISEXN" 	,"P"	     ,"N"       ,""       	 ,0         ,""								  			,"M->RA_RESEXT=='2'"	,"S" })
	aAdd( aSX7cPos ,{"RA_RESEXT"	,"003"       	,'""'													,"RA_CODMUN" 	,"P"	     ,"N"       ,""       	 ,0         ,""								  			,"M->RA_RESEXT=='1'"	,"S" })
	aAdd( aSX7cPos ,{"RA_RESEXT"	,"004"       	,'""'													,"RA_LOGRTP"	,"P"	     ,"N"       ,""       	 ,0         ,""								  			,"M->RA_RESEXT=='1'"	,"S" })
	aAdd( aSX7cPos ,{"RA_RESEXT"	,"005"       	,'""'													,"RA_LOGRTPD" 	,"P"	     ,"N"       ,""       	 ,0         ,""								  			,"M->RA_RESEXT=='1'"	,"S" })
	aAdd( aSX7cPos ,{"RA_RESEXT"	,"006"       	,'""'													,"RA_CODMUNE"	,"P"	     ,"N"       ,""       	 ,0         ,""								  			,"M->RA_RESEXT=='1'"	,"S" })
	aAdd( aSX7cPos ,{"RA_CATFUNC"	,"001"       	,"'901'"												,"RA_CATEFD" 	,"P"	     ,"N"       ,""       	 ,0         ,""						  					,"fCondCateg(1)"		,"S" })
	aAdd( aSX7cPos ,{"RA_VIEMRAI"	,"001"       	,"'106'"												,"RA_CATEFD" 	,"P"	     ,"N"       ,""       	 ,0         ,""						  					,"fCondCateg(2)"		,"S" })
	aAdd( aSX7cPos ,{"RA_CATEG"		,"001"       	,"fDescRCC('S049',M->(RA_CATEG),4,2,1,3)"				,"RA_CATEFD" 	,"P"	     ,"N"       ,""       	 ,0         ,""						  					,"EMPTY(M->RA_CATEFD)"	,"S" })
	aAdd( aSX7cPos ,{"RA_TPDEFFI"	,"001"       	,"fX7DEFFI()"											,"RA_PORTDEF" 	,"P"	     ,"N"       ,""       	 ,0         ,""											,"fCondDefi()"			,"S" })
	//aAdd( aSX7cPos ,{"RA_PORTDEF"	,"001"       	,"IF(M->RA_PORTDEF <> '******','1','2')"				,"RA_CTPCD" 	,"P"	     ,"N"       ,""       	 ,0         ,""											,".T."			,"S" })
	aAdd( aSX7cPos ,{"RA_LOGRTP"	,"001"       	,"ALLTRIM(fDescRCC('S054',M->RA_LOGRTP,1,4,5,20))"		,"RA_LOGRTPD" 	,"P"	     ,"N"       ,""       	 ,0         ,""											,""						,"S" })

	aAdd( aSX7cPos ,{"RA_LOGRTP"	,"002"       	,"FGP17LG20()"											,"RA_ENDEREC" 	,"P"	     ,"N"       ,""       	 ,0         ,""											,"fGPM17LGC()"			,"S" })
	aAdd( aSX7cPos ,{"RA_LOGRDSC"	,"001"       	,"FGP17LG20()"											,"RA_ENDEREC" 	,"P"	     ,"N"       ,""       	 ,0         ,""											,"fGPM17LGC()"			,"S" })

	aAdd( aSX7cPos ,{"RA_LOGRNUM"	,"001"       	,"SUBSTR(ALLTRIM(RA_LOGRNUM),1,6)"						,"RA_NUMENDE" 	,"P"	     ,"N"       ,""       	 ,0         ,""											,"EMPTY(M->RA_NUMENDE)"	,"S" })
	aAdd( aSX7cPos ,{"RA_NOME"		,"001"       	,"M->RA_NOME"											,"RA_NOMECMP" 	,"P"	     ,"N"       ,""       	 ,0         ,""											,"EMPTY(M->RA_NOMECMP)"	,"S" })
	aAdd( aSX7cPos ,{"RA_TPREINT"	,"001"       	,'""'													,"RA_NRLEIAN" 	,"P"	     ,"N"       ,""       	 ,0         ,""								  			,"M->RA_TPREINT=='1'"	,"S" })
	aAdd( aSX7cPos ,{"RA_TPREINT"	,"002"       	,'""'													,"RA_NRPROC"	,"P"	     ,"N"       ,""       	 ,0         ,""								  			,"M->RA_TPREINT=='2'"	,"S" })
	aAdd( aSX7cPos ,{"RA_TPREINT"	,"003"       	,'""'													,"RA_NRLEIAN"	,"P"	     ,"N"       ,""       	 ,0         ,""								  			,"M->RA_TPREINT=='9'"	,"S" })
	aAdd( aSX7cPos ,{"RA_TPREINT"	,"004"       	,'""'													,"RA_NRPROC"	,"P"	     ,"N"       ,""       	 ,0         ,""								  			,"M->RA_TPREINT=='9'"	,"S" })

					//"XB_ALIAS","XB_TIPO"	,"XB_SEQ"	,"XB_COLUNA","XB_DESCRI"		,"XB_DESCSPA"				,"XB_DESCENG"			,"XB_CONTEM"
	Aadd(aSXBCpos,{"CC2SRA"		,"1"   		,"01"		,"DB"	,"Estado End. Funcion."	,"Estado End. Funcion."		,"Estado End. Funcion." ,"CC2"})
	Aadd(aSXBCpos,{"CC2SRA"		,"2"   		,"01"		,"01"	,"Estado + Codigo IBGE"	,"Es/Pr/Reg + Codigo IBGE"	,"State + IBGE Code"    ," "})
	Aadd(aSXBCpos,{"CC2SRA"		,"2"   		,"02"		,"02"	,"Município"			,"Municipio"				,"City"				    ," "})
	Aadd(aSXBCpos,{"CC2SRA"		,"4"   		,"01"		,"01"	,"Estado"            	,"Est/Prov/Reg"            	,"State"              	,"CC2_EST"})
	Aadd(aSXBCpos,{"CC2SRA"		,"4"   		,"01"		,"02"	,"Codigo IBGE"	    	,"Codigo IBGE"				,"IBGE Code"			,"CC2_CODMUN"})
	Aadd(aSXBCpos,{"CC2SRA"		,"4"   		,"01"		,"03"	,"Município"	     	,"Municipio"				,"City"				    ,"CC2_MUN"})
	Aadd(aSXBCpos,{"CC2SRA"		,"4"   		,"02"		,"01"	,"Município"           ,"Município"           		,"City"           		,"CC2_MUN"})
	Aadd(aSXBCpos,{"CC2SRA"		,"4"   		,"02"		,"02"	,"Codigo IBGE"	    	,"Codigo IBGE"				,"IBGE Code"			,"CC2_CODMUN"})
	Aadd(aSXBCpos,{"CC2SRA"		,"4"   		,"02"		,"03"	,"Estado"            	,"Estado"            		,"State"              	,"CC2_EST"})
	Aadd(aSXBCpos,{"CC2SRA"		,"5"   		,"01"		,"  "	,"	                 "	,"                   "		,"                    "	,"CC2_CODMUN" })
	Aadd(aSXBCpos,{"CC2SRA"		,"6"   		,"01"		,"  "	,"	                 "	,"                   "		,"                    "	,"CC2->CC2_EST==M->RA_ESTADO" })
	
				//"XB_ALIAS","XB_TIPO"	,"XB_SEQ"	,"XB_COLUNA","XB_DESCRI"		,"XB_DESCSPA"				,"XB_DESCENG"			,"XB_CONTEM"
	Aadd(aSXBCpos,{"CC2RA"	,"1"   		,"01"		,"DB"	,"Cod.Mun.Naturalidade"	,"Cod.Mun.Naturalidade"		,"Cod.Mun.Naturalidade","CC2"})
	Aadd(aSXBCpos,{"CC2RA"	,"2"   		,"01"		,"01"	,"Estado + Codigo IBGE"	,"Es/Pr/Reg + Codigo IBGE"	,"State + IBGE Code"    ," "})
	Aadd(aSXBCpos,{"CC2RA"	,"2"   		,"02"		,"02"	,"Município"			,"Municipio"				,"City"				    ," "})
	Aadd(aSXBCpos,{"CC2RA"	,"4"   		,"01"		,"01"	,"Estado"            	,"Est/Prov/Reg"            	,"State"              	,"CC2_EST"})
	Aadd(aSXBCpos,{"CC2RA"	,"4"   		,"01"		,"02"	,"Codigo IBGE"	    	,"Codigo IBGE"				,"IBGE Code"			,"CC2_CODMUN"})
	Aadd(aSXBCpos,{"CC2RA"	,"4"   		,"01"		,"03"	,"Município"	     	,"Municipio"				,"City"				    ,"CC2_MUN"})
	Aadd(aSXBCpos,{"CC2RA"	,"4"   		,"02"		,"01"	,"Município"           ,"Município"           		,"City"           		,"CC2_MUN"})
	Aadd(aSXBCpos,{"CC2RA"	,"4"   		,"02"		,"02"	,"Codigo IBGE"	    	,"Codigo IBGE"				,"IBGE Code"			,"CC2_CODMUN"})
	Aadd(aSXBCpos,{"CC2RA"	,"4"   		,"02"		,"03"	,"Estado"            	,"Estado"            		,"State"              	,"CC2_EST"})
	Aadd(aSXBCpos,{"CC2RA"	,"5"   		,"01"		,"  "	,"	                 "	,"                   "		,"                    "	,"CC2_CODMUN" })
	Aadd(aSXBCpos,{"CC2RA"	,"6"   		,"01"		,"  "	,"	                 "	,"                   "		,"                    "	,"CC2->CC2_EST==M->RA_NATURAL" })

				 //"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"                      ,"XB_DESCSPA"                     ,"XB_DESCENG"                     ,"XB_CONTEM"
	Aadd(aSXBCpos,{"S49B"     ,"1"     ,"01"    ,"DB"       ,"Códigos Categorias"         ,""           			,""           				,"RCC"                          })
	Aadd(aSXBCpos,{"S49B"     ,"2"     ,"01"    ,"01"       ,"Codigo + Descrição"         ,"Codigo + Descripc."     ,"Code + Description"      ,""                             })
	Aadd(aSXBCpos,{"S49B"     ,"4"     ,"01"    ,"01"       ,"Cod Categ eSocial"          ,"Codigo"                ,"Code"                  ,"SUBSTR(RCC->RCC_CONTEU,1,3)"  })
	Aadd(aSXBCpos,{"S49B"     ,"4"     ,"01"    ,"02"       ,"Descr Categ eSocial"        ,"Descripcion"            ,"Description"            ,"SUBSTR(RCC->RCC_CONTEU,6,100)"})
	Aadd(aSXBCpos,{"S49B"     ,"5"     ,"01"    ,""         ,""                         ,""                      ,""                     ,"SUBSTR(RCC->RCC_CONTEU,1,3) " })
	Aadd(aSXBCpos,{"S49B"     ,"6"     ,"01"    ,""         ,""                         ,""                      ,""                     ,'RCC->RCC_CODIGO = "S049"'     })

				//"XB_ALIAS","XB_TIPO"	,"XB_SEQ","XB_COLUNA"	,"XB_DESCRI"         	,"XB_DESCSPA"         	,"XB_DESCENG"           ,"XB_CONTEM"
	Aadd(aSXBCpos,{"S54"       ,"1"     ,"01"    ,"RE"       ,"Tipos Logradouros" 	,"Tipos Logradouros"	,"Tipos Logradouros"	,"RCC"   		   				})
	Aadd(aSXBCpos,{"S54"       ,"2"     ,"01"    ,"01"       ,""             		,""             		,""             		,"GP310SXB('S054','CODIGO')"   	})
	Aadd(aSXBCpos,{"S54"       ,"5"     ,"01"    ,""         ,""               	,""                 	,""             		,"VAR_IXB"  					})	

	fEncCMPUpdField("SX7",1,"RA_LOGRTP "+"001","X7_REGRA","ALLTRIM(fDescRCC('S054',M->RA_LOGRTP,1,4,5,20))")
	//Ajustes CTT
	fEncCMPUpdField("SX3",2,"CTT_FPAS"	, "X3_TRIGGER", "S" )
	//fEncCMPUpdField("SX3",2,"CTT_CNAE"		, "X3_VALID", "(VAZIO().OR.ExistCpo('CC3')).And. !(M->CTT_TPLOT $ '01/02')" )
	

	If !lTpCtaNew
		nOrdemSra	:= VAL(GetSx3Cache("RA_BCDEPSA","X3_ORDEM"))
		//             "ARQ","ORD"						,"CAMPO"  		,"TP","TAM","Dec"	,"TITULO"   	,"TITSPA"    		,"TITENG"     	,"DESCRIC"                     		,"DESCSPA"                 		,"DESCENG"              		,"PIC"  	,"VALID"                        	,"USADO","RELACAO" ,"F3"	,NL,RESERV   	,CHK ,TRG,PRP ,BRW,VISL ,CTXT ,OBR ,VUSER,CBOX"	,"CBOXSPA"	, CBOXENG 	,PC	,WHEN	,IBW,SXG,Fd,PYME   ,"CONDSQL"   ,"CHKSQL"}
		aAdd(aSX3Cpos,{"SRA",RetAsc(STR(++nOrdemSRA),2,.T.)	,"RA_TPCTSAL"	,"C" ,1 	,0 		,"Tp Cta Sal"	,"Tp Cta Depos"		,"Tp Cta Depos"	,"Tp Conta Depósito Salário"		,"Tipo Conta Deposito Salario"	,"Tipo Conta Deposito Salario"	,"@!"       ,"VAZIO() .OR. PERTENCE('12')" 		,X3_UOB ,""      	,""		,1 ,X3_UnOB_R	,""  ,"" ,"S" ,"N","A"  ,"R"  ,"N" ,""   ,"1=Conta Corrente;2=Conta Poupança"									,"1=Conta Corrente;2=Conta Poupança"									,"1=Conta Corrente;2=Conta Poupança"									,"" ,""  	,"" ,"",cPastaFun,"S"} )
	EndIf

	CMPUpdField("SX3",2,"RA_MUNICIP"	, "X3_USADO", X3_UOB)
	CMPUpdField("SX3",2,"RA_NOMECMP"	, "X3_USADO", X3_UOB)
	CMPUpdField("SX3",2,"RA_NUMENDE"	, "X3_USADO", X3_UOB)
	CMPUpdField("SX3",2,"RA_RGUF"		, "X3_USADO", X3_UOB)
	CMPUpdField("SX3",2,"RA_ANOCHEG"	, "X3_USADO", X3_UOB)
	CMPUpdField("SX3",2,"RA_RACACOR"	, "X3_USADO", X3_UOB)
	CMPUpdField("SX3",2,"RA_TPDEFFI"	, "X3_USADO", X3_UOB)	
	CMPUpdField("SX3",2,"RA_DATCHEG"	, "X3_USADO", X3_UOB)
	CMPUpdField("SX3",2,"RA_CIC"		, "X3_USADO", X3_UOB)
	CMPUpdField("SX3",2,"RA_PIS"		, "X3_USADO", X3_UOB)
	CMPUpdField("SX3",2,"RA_REGRA"		, "X3_USADO", X3_UOB)
	CMPUpdField("SX3",2,"RA_SEQTURN"	, "X3_USADO", X3_UOB)
	CMPUpdField("SX3",2,"RA_BCDEPSA"	, "X3_USADO", X3_UOB)
	CMPUpdField("SX3",2,"RA_CTDEPSA"	, "X3_USADO", X3_UOB)
	CMPUpdField("SX3",2,"RA_TPCONTR"	, "X3_USADO", X3_UOB)
	CMPUpdField("SX3",2,"RA_RESEXT"		, "X3_USADO", X3_UOB)
	CMPUpdField("SX3",2,"RA_CPAISOR"	, "X3_USADO", X3_UOB)	
	CMPUpdField("SX3",2,"RA_ESTADO"		, "X3_USADO", X3_UOB)
	CMPUpdField("SX3",2,"RA_CEP"		, "X3_USADO", X3_UOB)
	CMPUpdField("SX3",2,"RA_CARGO"		, "X3_USADO", X3_UOB)
		
	CMPUpdField("SX3",2,"RA_MUNICIP"	, "X3_RESERV", X3_UnOB_R)
	CMPUpdField("SX3",2,"RA_NOMECMP"	, "X3_RESERV", X3_UnOB_R)
	CMPUpdField("SX3",2,"RA_NUMENDE"	, "X3_RESERV", X3_UnOB_R)
	CMPUpdField("SX3",2,"RA_RGUF"		, "X3_RESERV", X3_UnOB_R)
	CMPUpdField("SX3",2,"RA_ANOCHEG"	, "X3_RESERV", X3_UnOB_R)
	CMPUpdField("SX3",2,"RA_RACACOR"	, "X3_RESERV", X3_UnOB_R)
	CMPUpdField("SX3",2,"RA_TPDEFFI"	, "X3_RESERV", X3_UnOB_R)	
	CMPUpdField("SX3",2,"RA_DATCHEG"	, "X3_RESERV", X3_UnOB_R)
	CMPUpdField("SX3",2,"RA_CIC"		, "X3_RESERV", X3_UnOB_R)
	CMPUpdField("SX3",2,"RA_PIS"		, "X3_RESERV", X3_UnOB_R)
	CMPUpdField("SX3",2,"RA_REGRA"		, "X3_RESERV", X3_UnOB_R)
	CMPUpdField("SX3",2,"RA_SEQTURN"	, "X3_RESERV", X3_UnOB_R)
	CMPUpdField("SX3",2,"RA_BCDEPSA"	, "X3_RESERV", X3_UnOB_R)
	CMPUpdField("SX3",2,"RA_CTDEPSA"	, "X3_RESERV", X3_UnOB_R)
	CMPUpdField("SX3",2,"RA_TPCONTR"	, "X3_RESERV", X3_UnOB_R)
	CMPUpdField("SX3",2,"RA_RESEXT"		, "X3_RESERV", X3_UnOB_R)
	CMPUpdField("SX3",2,"RA_CPAISOR"	, "X3_RESERV", X3_UnOB_R)	
	CMPUpdField("SX3",2,"RA_ESTADO"		, "X3_RESERV", X3_UnOB_R)
	CMPUpdField("SX3",2,"RA_CEP"		, "X3_RESERV", X3_UnOB_R)
	CMPUpdField("SX3",2,"RA_CARGO"		, "X3_RESERV", X3_UnOB_R)
	CMPUpdField("SX3",2,"RA_CARGO"		, "X3_VALID", "GPEA010Vld() .AND. FHIST()")	

	if lMVEFD
		// dados de nome
		fEncCMPUpdField("SX3",2,"RA_MAE"		,"X3_TAMANHO", 70)
		fEncCMPUpdField("SX3",2,"RA_PAI"		,"X3_TAMANHO", 70)
		fEncCMPUpdField("SX3",2,"RB_NOME"		,"X3_TAMANHO", 70)
		fEncCMPUpdField("SX3",2,"RA_NRLEIAN"  ,"X3_VALID", "NaoVazio()")
		fEncCMPUpdField("SX3",2,"RA_NRLEIAN"  	,"X3_WHEN"	, "M->RA_TPREINT == '2' .OR. M->RA_TPREINT == '2A'")
		fEncCMPUpdField("SX3",2,"RA_NRLEIAN"  	,"X3_CBOX"	, "")
		
	Endif

aRet := {.T.,2}

fHlpFases()
fHlpFas1_1()
fHlF11Cor()                                  

////////          
//                rhupdunico         rhupdsocial
//aRet:={.T.,2}   executou           passou fase 1, 2, e correcoes
//aRet:={.F.,9}   Fechou a janela usuario nao proesseguiu


Return aRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³fHlpFases ³ Autor ³ Glaucia Messina       ³ Data ³ 31/01/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Atualizacao de help de tabelas especificas Fase 1.0        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ eSocial - Uso Exclusivo Pais Brasil                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fHlpFases()
Local aHelpPor:={}
Local aHelpEng:={}
Local aHelpSpa:={}
Local aHelpP:={}
Local aHelpI:={}
Local aHelpE:={}
	//#########################
	//RC6
	//#########################
    
    aHelpP	:= 	{"Informe as atividades desempenhadas ",;
    			 "pelo funcionário na função. ",;
    			 "Uso eSocial."}
	aHelpI  :=  {"Enter the activities performed by ",;
    			 "the employee in the role."}
	aHelpE  :=  {"Informe las actividades desempenadas ",;
    			 "por el empleado en la funcion."}
    PutSX1Help( "P"+"RC6_ATVDES",aHelpP,aHelpI,aHelpE )
    		
	
	//#########################
	//SRQ
	//#########################

	aHelpP:= {"Informe a data de nascimento do ",;
			  "beneficiário. Uso Obrigatório",;
			  "eSocial."}
	aHelpE:= {"Informe la fecha de nacimiento ",;
			  "del beneficiario."}
	aHelpI:= {"Enter the beneficiary's date of birth",;
			  "Mandatory use in the eSocial."}
	PutSX1Help("P"+"RQ_NASC",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:={"Informe a identificação do CPF ",;
		     "do beneficiário.",;
			 "Regra eSocial: O preenchimento é",;
			 "obrigatório se maior de 18 anos,",;
			 "não podendo haver duplicidade."}
	aHelpE:={"Informe la identificacion del CPF del",;
			 "beneficiario.",;
			 "Regla eSocial: la cumplimentacion es",;
			 "obligatoria si es mayor de 18 anos y",;
			 "no puede haber duplicacion."}
	aHelpI:={"Enter the beneficiary CPF ",;
			 "identification. Rule of eSocial: ",;
			 "The completion is mandatory if over",;
			 " 18 years old, so duplicity is not ",;
			 "allowed." }
	PutSX1Help("P"+"RQ_CIC",aHelpP,aHelpI,aHelpE,.T.)


	//#########################
	//SRA
	//#########################
aHelpP:={"Informe neste campo se o funcionário ",;
			 "preenche a cota de pessoas com deficiência."}

	aHelpE:={"Introduzca en este campo si el empleado ",;
			 "completa el cupo de personas con discapacidad."}

	aHelpI:={"Inform in this field if the employee ",;
			"fills the quota of people with disabilities."}

	PutSX1Help("P"+"RA_CTPCD",aHelpP,aHelpI,aHelpE,.T.)
	

	aHelpP:={"Informe o número do C.P.F. do ",;
			 "Funcionário. Esta informação será",;
			 "utilizada na emissão de relatórios e ",;
			 "geração de arquivos magnéticos de ",;
			 "carater legal. ",;
			 "Ex.: DIRF, Informe de rendimentos, ",;
			 "eSocial.",;
			 "Regra eSocial: O CPF do funcionário ",;
			 "e de seus beneficiários deverão",;
			 "ser diferentes." }

	aHelpE:={"Informe el numero del CPF del empleado.",;
			 "Esta informacion se utilizara en la ",;
			 "emision de informes y en la generacion",;
			 "de archivos magneticos de caracter ",;
			 "legal." ,;
			 "Ej.: DIRF, Informe de remuneraciones," ,;
			 "eSocial.",;
			 "Regla eSocial: El CPF del empleado" ,;
			 "y de sus beneficiarios deben ser ",;
			 "diferentes."}

	aHelpI:={"Enter the Employee CPF number. This",;
			"information is used in the issue of",;
			"reports and generation of legal",;
			"magnetic files. For example: DIRF,",;
			"Revenue Statement, eSocial." ,;
			"eSocial Rule: The CPF of the employee",;
			"and beneficiaries must be different."}

	PutSX1Help("P"+"RA_CIC",aHelpP,aHelpI,aHelpE,.T.)
	
	aHelpP	:= 	{"Selecione o Indicativo de Decisão: ",;
    			 "1=Reintegração por Determinação ",;
    			 "Judicial; ",;
    			 "2=Reintegração por Anistia Legal; ",;
    			 "9=Outros;",;
    			 "Uso eSocial."}
	aHelpI  :=  {"Select the Decision Indicative:",;
    			 "1 = Reintegration due to Legal ",;
    			 "Determination; ",;
    			 "2 = Reintegration due to Legal ",;
    			 "Amnesty; ",;
    			 "3= Others;"}
	aHelpE  :=  {"Seleccione el Indicativo de Decision: ",;
    			 "1=Reintegracion por Determinacion ",;
    			 "Judicial. ",;
    			 "2=Reintegracion por Amnistia Legal. ",;
    			 "9=Otros."}
    PutSX1Help( "P"+"RA_TPREINT",aHelpP,aHelpI,aHelpE )


    aHelpP	:= 	{"Preencher com a identificação do ",;
    			 "processo judicial, conforme ",;
    			 "padrão da justiça federal: ",;
    			 "NNNNNNNDDAAAAJTROOOO, onde ",;
    			 "NNNNNNN-Número do processo ",;
    			 "DD-Dígito Verificador ",;
    			 "AAAA-Ano de autuação do ",;
    			 "processo ",;
    			 "J-órgão ou segmento do judiciário, ",;
    			 "representado por número; ",;
    			 "TR-Número do tribunal ou, ",;
    			 "na Justiça Militar da união, a ",;
    			 "circunscrição judiciária, identificada ",;
    			 "pelos números de 01 a 27; ",;
    			 "OOOO-é a unidade de origem do processo,",;
    			 "representado por números, que",;
    			 "deve existir na tabela de PROCESSOS.",;
    			 "Uso eSocial."}
    aHelpI  :=  {"Fill out with the legal process ",;
    			 "identification  according ",;
    			 "to federal justice pattern: ",;
    			 "NNNNNNNDDAAAAJTROOOO, where ",;
    			 "NNNNNNN-process number  ",;
    			 "DD-Verifier Digit ",;
    			 "AAAA-process official notice ",;
    			 "J-legal  agency or segment ",;
    			 "represented by number; ",;
    			 "TR-Court number or, in the ",;
    			 "Union Military Justice, legal ",;
    			 "district, identified by numbers ",;
    			 "from 01 to 27; ",;
    			 "OOOO-is the unit of the ",;
    			 "origin of the process, represented ",;
    			 "by numbers that must be in the ",;
    			 "PROCESSES table."}
	aHelpE  :=  {"Completar con la identificacion ",;
    			 "del proceso judicial, de acuerdo ",;
    			 "con el estandar de la justicia federal: ",;
    			 "NNNNNNNDDAAAAJTROOOO, donde ",;
    			 "NNNNNNN - Número del proceso ",;
    			 "DD-Dígito Verificador ",;
    			 "AAAA-Ano de apertura del proceso ",;
    			 "J-Organo o segmento del poder ",;
    			 "judicial, representado por número. ",;
    			 "TR-Número del tribunal o, en la ",;
    			 "Justicia Militar de la nación, la ",;
    			 "circunscripción judicial, identificada ",;
    			 "por los números de 01 a 27.",;
    			 "OOOO-Es la unidad de origen del ",;
    			 "proceso, representado por números, ",;
    			 "que deben existir en la tabla ",;
    			 "de PROCESOS."}

    PutSX1Help( "P"+"RA_NRPROC",aHelpP,aHelpI,aHelpE,.T. )

    aHelpP	:= 	{"Selecione o número da lei de ",;
    			 "anistia correspondente: ",;
    			 "1=Lei  6.683/1979; ",;
    			 "2=Lei  8.632/1993; ",;
    			 "3=Lei 10.559/2002; ",;
    			 "4=Lei 10.790/2003; ",;
    			 "5=Lei 11.282/2006;",;
    			 "Uso eSocial."}
	aHelpI  :=  {"Select the corresponding ",;
    			 "amnesty law: ",;
    			 "1=Law  6.683/1979; ",;
    			 "2=Law  8.632/1993; ",;
    			 "3=Law 10.559/2002; ",;
    			 "4=Law 10.790/2003; ",;
    			 "5=Law 11.282/2006;"}
	aHelpE  :=  {"Seleccione el número da ley ",;
    			 "de amnistía correspondiente: ",;
    			 "1=Ley  6.683/1979. ",;
    			 "2=Ley  8.632/1993. ",;
    			 "3=Ley 10.559/2002. ",;
    			 "4=Ley 10.790/2003. ",;
    			 "5=Ley 11.282/2006."}
    PutSX1Help( "P"+"RA_NRLEIAN",aHelpP,aHelpI,aHelpE )

    aHelpP	:= 	{"Preencher com a data a partir da ",;
    			 "qual o trabalhador deverá ser ",;
    			 "considerado como reintegrado. ",;
    			 "Deve ser posterior a data de ",;
    			 "desligamento informado no evento ",;
    			 "de desligamento. Uso eSocial."}
	aHelpI  :=  {"Fill out with the date from ",;
    			 "which the employee must be ",;
    			 "considered as reintegrated. ",;
    			 "It must be later than the ",;
    			 "dismissal date indicated ",;
    			 "during dismissal."}
	aHelpE  :=  {"Completar con la fecha a partir ",;
    			 "de la cual el trabajador ",;
    			 "se considera como reintegrado. ",;
    			 "Debe ser posterior a la fecha de ",;
    			 "salida informada en el evento de ",;
    			 "salida."}
    PutSX1Help( "P"+"RA_DTEFRET",aHelpP,aHelpI,aHelpE )

    aHelpP	:= 	{"Preencher com a data do efetivo ",;
    			 "retorno do trabalho. Deverá ser ",;
    			 "maior ou igual a Dt. Efetivo Ret.",;
    			 "(Dt. Efetivo Ret.). Uso eSocial."}
	aHelpI  :=  {"Fill out with the return to work ",;
    			 "effective date. It must be later ",;
    			 "than than or equal to the Effect ",;
    			 "Date (Effect Dt)."}
	aHelpE  :=  {"Completar con la fecha efectiva ",;
    			 "de regreso al trabajo. Debe ser ",;
    			 "mayor o igual a la Fecha efectiva ",;
    			 "(Fch. Efectiva)."}
    PutSX1Help( "P"+"RA_DTEFRTN",aHelpP,aHelpI,aHelpE )

	aHelpP:= {	"Informe o código do país de residência",;
				" do funcionário conforme  tabela RFB, ",;
				"funcionário, conforme conteúdo ",;
				"caso o mesmo resida no exterior."}
	aHelpE:= {	"Informe el codigo del pais de ",;
			 	"residencia del empleado, de acuerdo",;
			 	" con la tabla RFB, en caso de que ",;
			 	"el viva en el exterior."}
	aHelpI:= {	"Enter the code contry of residence ",;
			 	"of employee according to RFB table,",;
			 	"if he/she lives abroad."}
	PutSX1Help("P"+"RA_PAISEXT",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Descrição do código do país da tabela ",;
				"RFB da residência do funcionário, caso o ",;
				"mesmo resida no exterior.Uso eSocial."}
	aHelpE:= {	"Descripcion del codigo del pais de la ",;
			 	"tabla RFB de la residencia del empleado, ",;
			 	"en caso de que el viva en el exterior."}
	aHelpI:= {	"Description of country code of table RFB ",;
			 	"of employee residence, in case he/she ",;
			 	"lives abroad."}
	PutSX1Help("P"+"RA_PAISEXN",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe o tipo de logradouro em que ",;
				"o funcionário reside. Uso eSocial."}
	aHelpE:= {	"Informe el tipo de direccion ",;
	 			"en que el empleado vive. "}
	aHelpI:= {	"Enter the public area type where ",;
			 	"the employee lives.  "}
	PutSX1Help("P"+"RA_LOGRTP",aHelpP,aHelpI,aHelpE,.T.)


	aHelpP:= {	"Descrição do tipo de logradouro em que ",;
				"o funcionário reside. Uso eSocial."}
	aHelpE:= {	"Descripcion del tipo de direccion  ",;
			 	"en que el empleado vive."}
	aHelpI:= {	"Description of the public area  ",;
			 	"type where the employee lives. "}
	PutSX1Help("P"+"RA_LOGRTPD",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe o logradouro em que o ",;
				"funcionário reside. Uso eSocial."}
	aHelpE:= {	"Informe la direccion en que ",;
			 	"el empleado vive."}
	aHelpI:= {	"Enter the public area  where the ",;
			 	"employee lives." }
	PutSX1Help("P"+"RA_LOGRDSC",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe o número do logradouro ",;
				"em que o funcionário reside.",;
				"Uso eSocial."}
	aHelpE:= {	"Informe el numero de la direccion ",;
			 	"en que em empleado vive."}
	aHelpI:= {	"Enter the public area number ",;
			 	"where the employee lives."}
	PutSX1Help("P"+"RA_LOGRNUM",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe o código de município do ",;
				"endereço do funcionário. Uso eSocial."}
	aHelpE:= {	"Informe el codigo del municipio ",;
			 	"de la direccion del empleado."}
	aHelpI:= {	"Enter employee address city code."}
	PutSX1Help("P"+"RA_CODMUN",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Nome do município do endereço do ",;
				"funcionário. Uso eSocial."}
	aHelpE:= {	"Nombre del municipio ",;
			 	"de la direccion del empleado."}
	aHelpI:= {	"Employee address city name."}
	PutSX1Help("P"+"RA_CODMUNE",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe o código do país da  ",;
				"nacionalidade do funcionário, ",;
				"conforme tabela de países da ",;
				"RFB. Uso eSocial."}
	aHelpE:= {	"Informe el codigo del pais de la  ",;
			 	"nacionalidad del empleado, de ",;
			 	"acuerdo con la tabla de paises ",;
			 	"de la RFB. "}
	aHelpI:= {	"Enter the employee nationality country ",;
			 	"code, according to RFB countries table."}
	PutSX1Help("P"+"RA_NACIONC",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"O nome do País de nacionalidade do ",;
				"funcionário, conforme tabela de ",;
				"países da RFB. Uso eSocial."}
	aHelpE:= {	"Informe el nombre del pais de la ",;
			 	"nacionalidad del empleado, de acuerdo ",;
			 	"con la tabla de paises de la RFB."}
	aHelpI:= {	"Employee nationality Country name, ",;
			 	"according to RFB countries table."}
	PutSX1Help("P"+"RA_NACIONN",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe o código de município de ",;
				"nascimento do funcionário. Uso eSocial."}
	aHelpE:= {	"Informe el codigo del municipio de ",;
			 	"nacimiento del empleado."}
	aHelpI:= {	"Enter employee birth city code. "}
	PutSX1Help("P"+"RA_CODMUNN",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"A descrição do grau instrução ",;
				"do funcionário, de acordo com a RAIS, ",;
				"e conforme a tabela 26.",;
				"Uso eSocial."}
	aHelpE:= {	"La descripcion del nivel de instruccion ",;
			 	"del empleado, de acuerdo con la RAIS ",;
			 	"y según la tabla 26. "}
	aHelpI:= {	"Description of the employee degree of ",;
			 	"education, according to RAIS and ",;
			 	"table 26."}
	PutSX1Help("P"+"RA_DESCGIN",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe o tipo do regime da jornada ",;
				"de trabalho. Uso eSocial.",;
				"1-Submetidos a Horário de Trabalho ",; 
				" (Cap. II da CLT); ",;
				"2-Atividade Externa especificada no ",;
				" Inciso I do Art. 62 da CLT;",;
				"3-Funções específicadas no Inciso  ",; 
				" II do Art. 62 da CLT. ",;				
				"Uso eSocial."}
	aHelpE:= {	"Informe o tipo do regime da jornada ",;
				"de trabalho. ",;
				"Submetidos a Horário de Trabalho ",; 
				"(Cap. II da CLT); ",;
				"Atividade Externa especificada no ",;
				"Inciso I do Art. 62 da CLT;",;
				" Funções específicadas no Inciso ",; 
				"II do Art. 62 da CLT. ",;				
				"Uso eSocial."}
	aHelpI:= {	"Informe o tipo do regime da jornada ",;
				"de trabalho. ",;
				"Submetidos a Horário de Trabalho ",; 
				"(Cap. II da CLT); ",;
				"Atividade Externa especificada no ",;
				"Inciso I do Art. 62 da CLT;",;
				" Funções específicadas no Inciso ",; 
				"II do Art. 62 da CLT. ",;				
				"Uso eSocial."}
	PutSX1Help("P"+"RA_TPJORNA",aHelpP,aHelpI,aHelpE,.T.)
	
	aHelpP:= {	"Informar se o trabalhador enquadra-se ",;
				"em uma ou mais situações disponíveis, ",;
				"quanto a sua deficiência se possuir. ",;
				"Uso eSocial.",;
				"Será permitida múltipla escolha, ",;
				"com as seguintes opções: ",;
				"Física ",;
				"Auditiva ",;
				"Visual ",;
				"Mental ",;
				"Intelectual ",;
				"Reabilitado"}

	aHelpE:= {	"Informar se o trabalhador enquadra-se ",;
				"em uma ou mais situações disponíveis, ",;
				"quanto a sua deficiência se possuir. ",;
				"Uso eSocial.",;
				"Será permitida múltipla escolha, ",;
				"com as seguintes opções: ",;
				"Física ",;
				"Auditiva ",;
				"Visual ",;
				"Mental ",;
				"Intelectual ",;
				"Reabilitado"}

	aHelpI:= {	"Informar se o trabalhador enquadra-se ",;
				"em uma ou mais situações disponíveis, ",;
				"quanto a sua deficiência se possuir. ",;
				"Uso eSocial.",;
				"Será permitida múltipla escolha, ",;
				"com as seguintes opções: ",;
				"Física ",;
				"Auditiva ",;
				"Visual ",;
				"Mental ",;
				"Intelectual ",;
				"Reabilitado"}
	
	PutSX1Help("P"+"RA_PORTDEF",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informar se necessário informações ",;
				"complementares quanto a deficiência ",;
				"do funcionário. Uso eSocial."}
	aHelpE:= {	"Si necesario, informar datos ",;
			 	"complementarios cuanto a la descapacitacion ",;
			 	"del empleado"}
	aHelpI:= {	"Enter whether additional information ",;
			 	"is needed in relation to the ",;
			 	"employee disability."}
	PutSX1Help("P"+"RA_OBSDEFI",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe o órgão emissor da Carteira ",;
				"Nacional de Habilitação do funcionário.",;
				"Uso eSocial."}
	aHelpE:= {	"Informe el organo emisor de la Licencia ",;
			 	"de Conducir del empleado."}
	aHelpI:= {	"Enter the body issuing the employee ",;
			 	"National Driver's License."}
	PutSX1Help("P"+"RA_CNHORG",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe a data de emissão da Carteira ",;
		 		"Nacional de Habilitação do funcionário.",;
		 		"Uso eSocial."}
	aHelpE:= {	"Informe la fecha de emision de la ",;
			 	"Licencia de Conducir del empleado."}
	aHelpI:= {	"Enter the issue date of the National ",;
			 	"Driver's License of the employee.  "}
	PutSX1Help("P"+"RA_DTEMCNH",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe a data de validade da Carteira ",;
				"Nacional de Habilitação do funcionário",;
				"Uso eSocial."}
	aHelpE:= {	"Informe la fecha de validez de ",;
			 	"la Licencia de Conducir del empleado."}
	aHelpI:= {	"Enter the validity date of National ",;
			 	"Driver's License of the employee.  "}
	PutSX1Help("P"+"RA_DTVCCNH",aHelpP,aHelpI,aHelpE,.T.)           


	aHelpP:= {	"Informe a categoria da CNH ",;
				"Carteira Nacional de Habilitação",;
				"Uso eSocial."}
	aHelpE:= {	"Informe a categoria da CNH ",;
				"Carteira Nacional de Habilitação",;
				"Uso eSocial."}
	aHelpI:= {	"Informe a categoria da CNH ",;
				"Carteira Nacional de Habilitação",;
				"Uso eSocial."}
	PutSX1Help("P"+"RA_CATCNH",aHelpP,aHelpI,aHelpE,.T.)           


	aHelpP:= {	"Informe a UF em que a CNH ",;
				"foi emitida",;
				"Uso eSocial."}
	aHelpE:= {	"Informe a UF em que a CNH ",;
				"foi emitida",;
				"Uso eSocial."}
	aHelpI:= {	"Informe a UF em que a CNH ",;
				"foi emitida",;
				"Uso eSocial."}
	PutSX1Help("P"+"RA_UFCNH",aHelpP,aHelpI,aHelpE,.T.)           
	

	aHelpP:= {	"Informe o número de inscrição no ",;
				"Órgão de Classe do funcionário. ",;
				"Uso eSocial."}
	aHelpE:= {	"Informe el numero de inscripcion ",;
			 	"en el Organo de Clase del empleado."}
	aHelpI:= {	"Enter the registration number at the ",;
			 	"Class Body of the employee. "}
	PutSX1Help("P"+"RA_CODIGO",aHelpP,aHelpI,aHelpE)

	aHelpP:= {	"Informe o órgão emissor do  ",;
				"documento de Orgão de Classe do ",;
				"funcionário.Uso eSocial."}
	aHelpE:= {	"Informe el organo emisor del ",;
			 	"documento de Organo de Clase ",;
			 	"del empleado."}
	aHelpI:= {	"Enter the body issuing the document ",;
			 	"of the employee Bargaining Unit."}
	PutSX1Help("P"+"RA_OCEMIS",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe a data de emissão do documento ",;
				"Órgão de Classe do funcionário.",;
				"Uso eSocial."}
	aHelpE:= {	"Informe la fecha de emision del  ",;
			 	"documento Organismo de Clase ",;
			 	"del Empleado. "}
	aHelpI:= {	"Enter the issue data of the document ",;
			 	"of the employee Bargaining Unit."}
	PutSX1Help("P"+"RA_OCDTEXP",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe a data de validade do  ",;
				"documento de Orgão de Classe ",;
				"do funcionário. Uso eSocial."}
	aHelpE:= {	"Informe la fecha de validez del ",;
			 	"documento de Organo de Clase del ",;
			 	"empleado."}
	aHelpI:= {	"Enter the effective date of ",;
			 	"the document of the employee ",;
			 	"Bargaining Unit."}
	PutSX1Help("P"+"RA_OCDTVAL",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe o tipo de conta de depósito ",;
				"do salário do funcionário. Uso eSocial.",;
				"Opções disponíveis: ",;
				"-Conta Corrente ou ",;
				"-Poupança."}
	aHelpE:= {	"Informe el tipo de cuenta de ",;
			 	"deposito del sueldo del empleado.",;
			 	"Opciones disponibles: ",;
			 	"-Cuenta corriente o",;
			 	"-Caja de ahorros."}
	aHelpI:= {	"Enter the salary deposit account type of ",;
				"employee. Available options: ",;
				"- Current Account or ",;
				"- Savings Account. "}
	PutSX1Help("P"+"RA_TPCTSAL",aHelpP,aHelpI,aHelpE,.T.)
	
	aHelpP:= {	"Informe o tipo de regime previdenciário",;
				"do funcionário. Uso eSocial.",;
				"Os tipos disponíveis são: ",;
				"1=RGPS- Regime Geral da Previdência ",;
				" Social ",;
				"2=RPPS- Regime Próprio Previdência ",;
				" Social",;
				"3=RPPE- Regime Próprio Previdência",;
				" Social no Exterior"}

	aHelpE:= {	"Informe el tipo de regimen ",;
			 	"previdenciario del empleado.  ",;
			 	"RGPS- Regimen General de la ",;
			 	"Previdencia Social",;
			 	"RPPS- Regimen Propio de Previdencia Social",;
			 	"RPPE- Regimen Propio de Previdencia ",;
			 	"Social en el Exterior"}

	aHelpI:= {	"Enter employee social security system ",;
			 	"type. The available types are: ",;
			 	"RGPS - Social Security General System",;
			 	"RPPS - Social Security Own System ",;
			 	"RPPE - Social Security Own System Abroad"}

	PutSX1Help("P"+"RA_TPPREVI",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe o Orgão Emissor do RG para uso",;
				" na emissão do CAT, TSA e eSocial. "}
	aHelpE:= {	"Informe el Organo Emisor del RG para que ",;
			 	"se utilice en la emision del CAT, ",;
			 	"TSA y eSocial." }
	aHelpI:= {	"Enter issue body of RG to issue CAT, ",;
			 	"TSA and eSocial. "}
	PutSX1Help("P"+"RA_RGEXP",aHelpP,aHelpI,aHelpE)

	aHelpP:= {	"Informe o país de nascimento do ",;
				"funcionário, conforme tabela de ",;
				"países da RFB. Uso eSocial."}
	aHelpE:= {	"Informe el pais de nacimiento del empleado, ",;
			 	"de acuerdo con la tabla de paises de la RFB."}
	aHelpI:= {	"Enter the country of birth of employee ",;
			 	"according  to RFB country table. "}
	PutSX1Help("P"+"RA_CPAISOR",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe o endereço de correio eletrônico",;
				" alternativo do funcionário (e-mail).",;
				"Uso eSocial."}
	aHelpE:= {	"Informe la direccion del correo electronico ",;
			 	"alternativo del empleado (e-mail)."}
	aHelpI:= {	"Enter the alternative electronic mail ",;
			 	" adress of the employee (e-mail)."}
	PutSX1Help("P"+"RA_EMAIL2",aHelpP,aHelpI,aHelpE,.T.)

 	aHelpP:= {	"Preencher com o código da categoria do  ",;
				"trabalhador, conforme tabela 1 ",;
				"da eSocial."}
	aHelpE:= {	"Complete con el codigo de la categoria  ",;
			 	"del trabajador, de acuerdo con la ",;
			 	"tabla 1 de la eSocial. "}
	aHelpI:= {	"Enter the employee category code, ",;
			 	"according to table 1 of eSocial."}
	PutSX1Help("P"+"RA_CATEFD",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe o número do Registro Nacional ",;
				"de Estrangeiro (RNE). Uso eSocial."}
	aHelpE:= {	"Informe el numero del Registro  ",;
			 	"Nacional de Extranjeros (RNE). "}
	aHelpI:= {	"Enter the number of Alien ",;
			 	"Registration Card (RNE)."}
	PutSX1Help("P"+"RA_RNE",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe o órgão emissor do Registro ",;
				"Nacional de Estrangeiro (RNE).",;
				"Uso eSocial."}
	aHelpE:= {	"Informe el organismo emisor del ",;
			 	"Registro Nacional de Extranjeros (RNE)."}
	aHelpI:= {	"Enter number of National Registration ",;
			 	"of Foreigner (RNE)."}
	PutSX1Help("P"+"RA_RNEORG",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe a data de Expedição do Registro ",;
				"Nacional de Estrangeiro (RNE).",;
				"Uso eSocial."}
	aHelpE:= {	"Informe la fecha de expedicion ",;
			 	"del Registro Nacional de Extranjero ",;
			 	"(RNE). "}
	aHelpI:= {	"Enter the dispatch date of Alien ",;
			 	"Registration Card (RNE)."}
	PutSX1Help("P"+"RA_RNEDEXP",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe a data de chegada do ",;
				"funcionário estrangeiro no Brasil.",;
				"Uso eSocial."}
	aHelpE:= {	"Infore la fecha de llegada ",;
			 	"del funcionario extranjero en ",;
			 	"Brasil. "}
	aHelpI:= {	"Enter the arrival date of",;
			 	"foreign employee in Brazil."}
	PutSX1Help("P"+"RA_DATCHEG",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe se funcionário  estrangeiro  ",;
				"está na condição 'Casado(a) com '",;
				"Brasileiro(a). Uso eSocial."}
	aHelpE:= {	"Informe si el empleado extranjero ",;
			 	"esta en la condicion 'Casado con  ",;
			 	"brasileno(a)'"}
	aHelpI:= {	"Indicate of foreign employee is ",;
			 	"under 'Married with Brazilian' condition."}
	PutSX1Help("P"+"RA_CASADBR",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe se funcionário  estrangeiro ",;
				"possui filho(a) brasileiro(a).",;
				"Uso eSocial."}
	aHelpE:= {	"Informe si el empleado extranjero ",;
			 	"tiene hijo(a) brasileno(a)."}
	aHelpI:= {	"Enter whether the foreigner ",;
			 	"employee has Brazilian child."}
	PutSX1Help("P"+"RA_FILHOBR",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Preencher com a identificação do ",;
				"processo judicial, caso o funcionário ",;  
				"na epoca da admissao, tinha menos de  ",;
				"14 anos de idade, conforme ",;
				"padrão da justiça federal: ",;
				"NNNNNNNDDAAAAJTROOOO, ",;
				"onde: NNNNNNN - Número do processo ",;
				"DD - Dígito Verificador ",;
				"AAAA - Ano de autuação do processo ",;
				"J - órgão ou segmento do judiciário, ",;
				" representado por número ",;
				"TR - Número do tribunal ou, na Justiça ",;
				"Militar da união, a circunscrição ",;
				"judiciária, identificada pelos números ",;
				"de 01 a 27, ",;
				"OOOO - é a unidade de origem do processo, ",;
				"representado por números, que deve ",;
				"existir na tabela de PROCESSOS. ",;
				"Uso eSocial."}

	aHelpE:= {	"Rellane con la identificacion del",;
				"proceso judicial, cuando el empleado",;
				"sea menor de 14 anos, conforme",;
				"estandar de la justicia federal:",;
				"NNNNNNNDDAAAAJTROOOO, donde",;
				"NNNNNNN - Numero del proceso",;
				"DD - Digito Verificador",;
				"AAAA - Ano de fiscalizacion del proceso",;
				"J - organo o segmento del judiciario,",;
				"representado por numero;",;
				"TR - Numero del tribunal o, en la",;
				"Justicia Militar de la union, la ",;
				"circunscripcion judiciaria,",;
				"identificada por los numeros de ",;
				"01 a 27;",;
				"OOOO - es la unidad de origen del",;
				"proceso, representado por numeros,",;
 				"que debe estar en la tabla de PROCESOS"}

	aHelpI:= {	"If the employee is under 14 years old,",;
				"fill out using the legal process" ,;
				"identification, according to federal",;
				"justice standard:",;
				"NNNNNNNDDAAAAJTROOOO, where",;
				"NNNNNNN - Process number",;
				"DD - Verifying digit ",;
				"AAAA - Year of the process work",;
				"J - judicial entity or segment,",;
				"represented by number;",;
				"TR - Court number or, in the ",;
				"confederation military justice,",;
				"the circuit court, identified by" ,;
				"number from 01 to 27;",;
				"OOOO - unit of the process origin,",;
				"represented by numbers, that must be",;
				"in the PROCESSES table."	}
	PutSX1Help("P"+"RA_NJUD14",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informar se o trabalhador já recebe",;
				" o benefício previdenciário da ",;
				"aposentadoria por tempo de ",;
				"contribuição ou por idade. ",;
				"Uso eSocial.",;
				"Opções: Sim ou Não"}
				
	aHelpE:= {	"Informar se o trabalhador já recebe",;
				" o benefício previdenciário da ",;
				"aposentadoria por tempo de ",;
				"contribuição ou por idade. ",;
				"Uso eSocial.",;
				"Opções: Sim ou Não"}
				
	aHelpI:= {	"Informar se o trabalhador já recebe",;
				" o benefício previdenciário da ",;
				"aposentadoria por tempo de ",;
				"contribuição ou por idade. ",;
				"Uso eSocial.",;
				"Opções: Sim ou Não"}								
	PutSX1Help("P"+"RA_EAPOSEN",aHelpP,aHelpI,aHelpE,.T.)
	
	
	
	//#########################
	//RFR
	//#########################

	aHelpP := {'Informe a Filial.'}
	aHelpE := {'Informe a Filial.'}
	aHelpI := {'Informe a Filial.'}
	PutSX1Help( "P"+"RFR_FILIAL", aHelpP, aHelpI, aHelpE, .T. )
	
	aHelpPor:={}; aHelpEng:={}; aHelpSpa:={}
	AADD(aHelpPor,"Informe o código do Agente de ")
	AADD(aHelpPor,"Integração Estagiário e Empresa.")
	AADD(aHelpEng,"Enter the code of Integration  ")
	AADD(aHelpEng,"Agent Trainee and Company.")
	AADD(aHelpSpa,"Informe el codigo del Agente de ")
	AADD(aHelpSpa,"Integracion Pasante y Empresa.")
	PutSX1Help("P"+"RFR_AGENTE",aHelpPor,aHelpEng,aHelpSpa, .T. )
	
	aHelpPor:={}; aHelpEng:={}; aHelpSpa:={}
	AADD(aHelpPor,"Informe nome ou razão social do ")
	AADD(aHelpPor,"Agente Integração Estagiário e Empresa.")
	AADD(aHelpEng,"Name or Company Name of Integration ")
	AADD(aHelpEng,"Agent Trainee and Company.")
	AADD(aHelpSpa,"Nombre o Razon Social del Agente ")
	AADD(aHelpSpa,"Integracion Pasante y Empresa.")
	PutSX1Help("P"+"RFR_NOME",aHelpPor,aHelpEng,aHelpSpa, .T. )

	aHelpPor:={}; aHelpEng:={}; aHelpSpa:={}
	AADD(aHelpPor,"Informe o tipo de inscrição do  Agente ")
	AADD(aHelpPor,"de Integração Estagiário e Empresa:    ")
	AADD(aHelpPor,"1-Física ou 2-Jurídica.")

	AADD(aHelpEng,"Enter if Integration Agent Trainee and ")
	AADD(aHelpEng,"Company is an Individual or Legal ")
	AADD(aHelpEng,"Entity. 1-Individual ou 2-Legal Entity.")

	AADD(aHelpSpa,"Informe el Agente de Integracion Pasante")
	AADD(aHelpSpa," y si la Empresa es Fisica o Juridica.")
	AADD(aHelpSpa,"1-Fisica ou 2-Juridica.")
	PutSX1Help("P"+"RFR_TIPO",aHelpPor,aHelpEng,aHelpSpa, .T. )

	aHelpPor:={}; aHelpEng:={}; aHelpSpa:={}
	AADD(aHelpPor,"Informe o CNPJ do Agente de ")
	AADD(aHelpPor,"Integração Estagiário e Empresa.")

	AADD(aHelpEng,"Enter CNPJ of Integration ")
	AADD(aHelpEng,"Agent Trainee and Company.")

	AADD(aHelpSpa,"Informe el CNPJ del Agente ")
	AADD(aHelpSpa,"Integracion Pasante y Empresa. ")
	PutSX1Help("P"+"RFR_CNPJ",aHelpPor,aHelpEng,aHelpSpa, .T. )

	aHelpPor:={}; aHelpEng:={}; aHelpSpa:={}
	AADD(aHelpPor,"Informe o Endereço do Agente de ")
	AADD(aHelpPor,"Integração Estagiário e Empresa. ")

	AADD(aHelpEng,"Address of Integration Agent ")
	AADD(aHelpEng,"Trainee and Company. ")

	AADD(aHelpSpa,"Direccion del Agente Integracion")
	AADD(aHelpSpa," Pasante y Empresa.")
	PutSX1Help("P"+"RFR_END",aHelpPor,aHelpEng,aHelpSpa,.T.)

	aHelpPor:={}; aHelpEng:={}; aHelpSpa:={}
	AADD(aHelpPor,"Informe o número do Endereço do      ")
	AADD(aHelpPor,"Agente de Integração Estagiário e      ")
	AADD(aHelpPor,"Empresa. ")

	AADD(aHelpEng,"Address number of Integration Agent ")
	AADD(aHelpEng,"Trainee and Company.")

	AADD(aHelpSpa,"Numero de la direccion del Agente ")
	AADD(aHelpSpa,"Integracion Pasante y Empresa.")
	PutSX1Help("P"+"RFR_NREND",aHelpPor,aHelpEng,aHelpSpa, .T. )

	aHelpPor:={}; aHelpEng:={}; aHelpSpa:={}
	AADD(aHelpPor,"Complemento do Endereço do ")
	AADD(aHelpPor,"Agente de Integração Estagiário e      ")
	AADD(aHelpPor,"Empresa. ")

	AADD(aHelpEng,"Address Complement of Integration ")
	AADD(aHelpEng,"Agent Trainee and Company.")

	AADD(aHelpSpa,"Complemento de direccion Agente  ")
	AADD(aHelpSpa,"Integracion Pasante y Empresa.")
	PutSX1Help("P"+"RFR_COMPL",aHelpPor,aHelpEng,aHelpSpa, .T. )

	aHelpPor:={}; aHelpEng:={}; aHelpSpa:={}
	AADD(aHelpPor,"Informe o bairro do Endereço do  ")
	AADD(aHelpPor,"Agente de Integração Estagiário e   ")
	AADD(aHelpPor,"Empresa. ")

	AADD(aHelpEng,"District of Address of Integration  ")
	AADD(aHelpEng,"Agent Trainee and Company.")

	AADD(aHelpSpa,"Barrio de La direccion del Agente ")
	AADD(aHelpSpa,"Integracion Pasante y Empresa. ")
	PutSX1Help("P"+"RFR_BAIRRO",aHelpPor,aHelpEng,aHelpSpa,.T.)

	aHelpPor:={}; aHelpEng:={}; aHelpSpa:={}
	AADD(aHelpPor,"Informe o código de endereçamento      ")
	AADD(aHelpPor,"Postal (CEP) do Endereço do Agente de")
	AADD(aHelpPor," Integração Estagiário e Empresa.    ")

	AADD(aHelpEng,"Postal Code of the address of ")
	AADD(aHelpEng,"Integration Agent Trainee and Company.")

	AADD(aHelpSpa,"Codigo de la direccion postal (CEP) ")
	AADD(aHelpSpa,"de la direccion del Agente ")
	AADD(aHelpSpa,"Integracion Pasante y Empresa. ")
	PutSX1Help("P"+"RFR_CEP",aHelpPor,aHelpEng,aHelpSpa, .T. )

	aHelpPor:={}; aHelpEng:={}; aHelpSpa:={}
	AADD(aHelpPor,"Informe a sigla do estado (UF) do      ")
	AADD(aHelpPor,"Endereço do Agente de integração     ")
	AADD(aHelpPor,"Estagiário e Empresa.    ")

	AADD(aHelpEng,"State acronym (UF) of the address of ")
	AADD(aHelpEng,"Integration Agent Trainee and Company.")

	AADD(aHelpSpa,"Sigla del estado/província/region ")
	AADD(aHelpSpa,"de la direccion del Agente Integracion ")
	AADD(aHelpSpa,"pasante y Empresa. ")
	PutSX1Help("P"+"RFR_UF",aHelpPor,aHelpEng,aHelpSpa, .T. )

	aHelpPor:={}; aHelpEng:={}; aHelpSpa:={}
	AADD(aHelpPor,"Informe o código IBGE do município do  ")
	AADD(aHelpPor,"Endereço do Agente de integração     ")
	AADD(aHelpPor,"Estagiário e Empresa.    ")

	AADD(aHelpEng,"IBGE Code of city of address of ")
	AADD(aHelpEng,"Integration Agent Trainee and Company.")

	AADD(aHelpSpa,"Codigo IBGE del municipio de la ")
	AADD(aHelpSpa,"direccion del Agente Integracion ")
	AADD(aHelpSpa,"Pasante y Empresa. ")
	PutSX1Help("P"+"RFR_CODMUN",aHelpPor,aHelpEng,aHelpSpa, .T. )

	aHelpPor:={}; aHelpEng:={}; aHelpSpa:={}
	AADD(aHelpPor,"Informe o nome do município do         ")
	AADD(aHelpPor,"Endereço do Agente de integração     ")
	AADD(aHelpPor,"Estagiário e Empresa.    ")

	AADD(aHelpEng,"Name of the city of the address of ")
	AADD(aHelpEng,"Integration Agent Trainee and Company.")

	AADD(aHelpSpa,"Nombre del municipio de la direccion ")
	AADD(aHelpSpa,"del Agente Integracion Pasante ")
	AADD(aHelpSpa,"y Empresa. ")
	PutSX1Help("P"+"RFR_MUN",aHelpPor,aHelpEng,aHelpSpa, .T. )

	//#########################
	//RFS
	//#########################

	aHelpPor:={}; aHelpEng:={}; aHelpSpa:={}
	AADD(aHelpPor,"Informe a Filial.")
	AADD(aHelpEng,"Enter branch code.")
	AADD(aHelpSpa,"Informe el codigo de la Sucursal.")
	PutSX1Help( "P"+"RFS_FILIAL", aHelpP, aHelpI, aHelpE, .T. )

	aHelpPor:={}; aHelpEng:={}; aHelpSpa:={}
	AADD(aHelpPor,"Informe a matrícula do funcionário.")
	AADD(aHelpEng,"Enter employee registration number.")
	AADD(aHelpSpa,"Informe la matricula del empleado")
	PutSX1Help("P"+"RFS_MAT",aHelpPor,aHelpEng,aHelpSpa, .T. )

	aHelpPor:={}; aHelpEng:={}; aHelpSpa:={}
	AADD(aHelpPor,"Informe a natureza do estágio,")
	AADD(aHelpPor,"conforme opções a seguir:")
	AADD(aHelpPor,"1-Obrigatório ")
	AADD(aHelpPor,"2-Não Obrigatório.")

	AADD(aHelpEng,"Enter the type of training, ")
	AADD(aHelpEng,"according to the following options:")
	AADD(aHelpEng,"1-Mandatory; ")
	AADD(aHelpEng,"2-No Mandatory.")

	AADD(aHelpSpa,"Informe la modalidad de la pasantia, ")
	AADD(aHelpSpa,"de acuerdo con las opciones:")
	AADD(aHelpSpa,"1-Obligatorio ")
	AADD(aHelpSpa,"2-No Obligatorio.")
	PutSX1Help("P"+"RFS_NATUR",aHelpPor,aHelpEng,aHelpSpa, .T. )

	aHelpPor:={}; aHelpEng:={}; aHelpSpa:={}
	AADD(aHelpPor,"Informe o nível do estágio,conforme ")
	AADD(aHelpPor,"opções a seguir: ")
	AADD(aHelpPor,"1-Fundamental;")
	AADD(aHelpPor,"2-Médio;")
	AADD(aHelpPor,"3-Formação Profissional;")
	AADD(aHelpPor,"4-Superior.")

	AADD(aHelpEng,"Enter the training level, ")
	AADD(aHelpEng,"according to the options:")
	AADD(aHelpEng,"1-Elementary; ")
	AADD(aHelpEng,"2-High School;")
	AADD(aHelpEng,"3-Professional Education; ")
	AADD(aHelpEng,"4- Higher Education.")

	AADD(aHelpSpa,"Informe el nivel de la pasantia,  ")
	AADD(aHelpSpa,"de acuerdo com las opciones:")
	AADD(aHelpSpa,"1-Fundamental;")
	AADD(aHelpSpa,"2-Mediana;")
	AADD(aHelpSpa,"3-Formacion Profesional;")
	AADD(aHelpSpa,"4-Superior.")
	PutSX1Help("P"+"RFS_NIVEL",aHelpPor,aHelpEng,aHelpSpa, .T. )

	aHelpPor:={}; aHelpEng:={}; aHelpSpa:={}
	AADD(aHelpPor,"Informe a área de atuação do estagiário.")
	AADD(aHelpEng,"Enter the segment of trainee.")
	AADD(aHelpSpa,"Informe el area de actividad del pasante.")
	PutSX1Help("P"+"RFS_ATUA",aHelpPor,aHelpEng,aHelpSpa, .T. )

	aHelpPor:={}; aHelpEng:={}; aHelpSpa:={}
	AADD(aHelpPor,"Informe o número da apólice de seguro, ")
	AADD(aHelpPor,"associada ao estagiário.")

	AADD(aHelpEng,"Enter the insurance policy ")
	AADD(aHelpEng,"number related to the trainee.")

	AADD(aHelpSpa,"Informe el numero de la poliza ")
	AADD(aHelpSpa,"de seguro asociado al pasante.")
	PutSX1Help("P"+"RFS_APOLIC",aHelpPor,aHelpEng,aHelpSpa, .T. )

	aHelpPor:={}; aHelpEng:={}; aHelpSpa:={}
	AADD(aHelpPor,"Informe a data prevista para o ")
	AADD(aHelpPor,"término do estágio.")

	AADD(aHelpEng,"Enter the planned date for ")
	AADD(aHelpEng,"the end of the training. ")

	AADD(aHelpSpa,"Informe la fecha prevista para ")
	AADD(aHelpSpa,"el final de la pasantia.")
	PutSX1Help("P"+"RFS_DTFIM",aHelpPor,aHelpEng,aHelpSpa, .T. )

	aHelpPor:={}; aHelpEng:={}; aHelpSpa:={}
	AADD(aHelpPor,"Código Entidade (Instituição Ensino).")
	AADD(aHelpEng,"Entity Code (Education Institution).")

	AADD(aHelpSpa,"Codigo Entidad ( Institucion ")
	AADD(aHelpSpa,"de Ensenanza).")
	PutSX1Help("P"+"RFS_ENTIDA",aHelpPor,aHelpEng,aHelpSpa, .T. )

	aHelpPor:={}; aHelpEng:={}; aHelpSpa:={}
	AADD(aHelpPor,"Nome da Entidade de Ensino ")
	AADD(aHelpPor,"(Instituição de Ensino).")

	AADD(aHelpEng,"Education Entity Name ")
	AADD(aHelpEng,"(Education Institution). ")

	AADD(aHelpSpa,"Nombre de la Entidad de Ensenanza ")
	AADD(aHelpSpa,"(Institucion de Ensenanza).")
	PutSX1Help("P"+"RFS_NENTID",aHelpPor,aHelpEng,aHelpSpa, .T. )

	aHelpPor:={}; aHelpEng:={}; aHelpSpa:={}
	AADD(aHelpPor,"Código do Agente de Integração.")
	AADD(aHelpEng,"Integration Agent Code.")
	AADD(aHelpSpa,"Código del agente de integracion.")
	PutSX1Help("P"+"RFS_AGENTE",aHelpPor,aHelpEng,aHelpSpa, .T. )

	aHelpPor:= {"Informe o código de identificação do",;
				"Supervisor de estágio."}
	aHelpEng:= {"Enter the identification code of ",;
				"the training coordinator. "}
	aHelpSpa:= {"Informe el codigo de identificacion ",;
				"del coordinador de la pasantia."}
	PutSX1Help("P"+"RFS_COORD",aHelpPor,aHelpEng,aHelpSpa, .T. )

	aHelpPor:={}; aHelpEng:={}; aHelpSpa:={}
	AADD(aHelpPor,"Informe o nome do agente de integração.")
	AADD(aHelpEng,"Integration Agent Name.")
	AADD(aHelpSpa,"Nombre del agente de integracion.")
	PutSX1Help("P"+"RFS_NAGENT",aHelpPor,aHelpEng,aHelpSpa, .T. )

	aHelpPor:={"Informe o nome de identificação do ",;
				"Supervisor de estágio."}
	aHelpEng:={"Training Coordinator Name."}
	aHelpSpa:={"Nombre del coordinador de pasantia."}
	PutSX1Help("P"+"RFS_NCOORD",aHelpPor,aHelpEng,aHelpSpa, .T. )
	
	//#########################
	//RAE
	//#########################

	aHelpP:= {	"Informe a filial do sistema. "}
	aHelpE:= {	"Informe la sucursal del Sistema." }
	aHelpI:= {	"Enter System Branch." }
	PutSX1Help("P"+"RAE_FILIAL",aHelpP,aHelpI,aHelpE)

	aHelpP:= {	"Informe a matrícula do funcionário."}
	aHelpE:= {	"Informe la Matricula del Empleado." }
	aHelpI:= {	"Enter the Employee Registration." }
	PutSX1Help("P"+"RAE_MAT",aHelpP,aHelpI,aHelpE)

	aHelpP:= {	"Sequencia por data e tipo do fato ",;
				"relevante da vida laboral do  ",;
				"funcionário."}

	aHelpE:= {	"Secuencia por fecha y tipo de ",;
			 	"hecho relevante de la vida" ,;
			  	"laboral del empleado." }

	aHelpI:= {	"Sequence per date and type of ",;
			 	"relevant fact of employee ",;
			 	"working life." }

	PutSX1Help("P"+"RAE_SEQ",aHelpP,aHelpI,aHelpE)

	aHelpP:= {	"Informe a data de ocorrência e ",;
				"registro do fato relevante da vida ",;
				"laboral do funcionário."}
	aHelpE:= {	"Informe la fecha de ocurrencia ",;
			 	"y registro del hecho relevante de ",;
			  	"la vida laboral del empleado." }

	aHelpI:= {	"Enter the event date and register ",;
			 	"of the relevant fact of employee ",;
			 	"working life." }
	PutSX1Help("P"+"RAE_DATA",aHelpP,aHelpI,aHelpE)

	aHelpP:= {	"Informe o código do tipo do fato ",;
				"relevante da vida laboral do ",;
				"funcionário, conforme conteúdo ",;
				"da tabela S051 - TIPOS FATOS ",;
				"RELEVANTES"}

	aHelpE:= {	"Informe el codigo del tipo del hecho ",;
			 	"relevante de la vida laboral del empleado, ",;
			 	"de acuerdo con el contenido de la tabla ",;
			 	"S051 - TIPOS HECHOS RELEVANTES."}

	aHelpI:= {	"Enter the type code of the relevant fact ",;
			 	"of the employee working life, according to ",;
			 	"content from table S051 ? RELEVANT FACT TYPES."}

	PutSX1Help("P"+"RAE_COD",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Descrição do código do tipo do fato ",;
				"relevante da vida laboral do ",;
				"funcionário, conforme conteúdo ",;
				"da tabela S051 - TIPOS FATOS ",;
				"RELEVANTES"}

	aHelpE:= {	"Descripcion del codigo del tipo de ",;
			 	"hecho relevante de la vida laboral ",;
			 	"del empleado, de acuerdo con el ",;
			 	"contenido de la tabla S051 - TIPOS",;
			 	"DE HECHOS RELEVANTES."}

	aHelpI:= {	"Description of the code of relevant ",;
			 	"fact type of employee working life, ",;
			 	"according to the content of the ",;
			 	"table S051 - RELEVANT FACT TYPES."}

	PutSX1Help("P"+"RAE_CDESCR",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Descrição detalhada da ocorrência ",;
				"e registro do fato relevante da vida",;
				"laboral do funcionário." }
	aHelpE:= {	"Descripción detallada de la ocurrencia",;
				"y el registro del hecho relevante de la",;
				"vida de trabajo del empleado."}
	aHelpI:= {	"Detailed description of the occurrence",;
				"and registration of the relevant fact",;
				"of the employee's working life."}

	PutSX1Help("P"+"RAE_DESC",aHelpP,aHelpI,aHelpE,.T.)
	
	aHelpP:= {	"Esta descrição é de preenchimento ",;
				"obrigatório e deverá possuir mais de",;
				"dez (10) caracteres." }
	aHelpE:= {	"Esta descripcion es de rellenado",;
				"obligatorio y debera tener mas de",;
				"diez (10) caracteres."}
	aHelpI:= {	"The completion of this description",;
				"is mandatory and must have 10 ",;
				"characters."}

	PutSX1Help("S"+"RAE_DESC",aHelpP,aHelpI,aHelpE,.T.)

	//#########################
	//SRB
	//#########################
	aHelpP:={}; aHelpE:={}; aHelpI:={}
	aAdd(aHelpP, 	"Informe o Tipo de dependente conforme      ")
	aAdd(aHelpP,	"tabela abaixo:                             ")
	aAdd(aHelpP,	"Ao gerar os dados do XML faremos um de->para")
	aAdd(aHelpP,	"conforme tabela 07-Tipos de Dependentes do eSocial, leiaute mais atual.")
	aAdd(aHelpP,	"01- Cônjuge ou companheiro(a) com o(a)     ")
	aAdd(aHelpP,	"    qual tenha filho ou viva há mais de    ")
	aAdd(aHelpP,	"    5(cinco) anos.                         ")
	aAdd(aHelpP,	"02- Filho(a) ou enteado(a) até 21 (vinte   ")
	aAdd(aHelpP,	"    e um) anos.                            ")
	aAdd(aHelpP,	"03- Filho(a) ou enteado(a) universitário(a)")
	aAdd(aHelpP,	"    ou cursando escola técnica de 2ºgrau   ")
	aAdd(aHelpP,	"    até 24 (vinte e quatro) anos.          ")
	aAdd(aHelpP,	"04- Filho(a) ou enteado(a) em qualquer     ")
	aAdd(aHelpP,	"    idade, quando incapacitado física      ")
	aAdd(aHelpP,	"    e/ou mentalmente para o trabalho.      ")
	aAdd(aHelpP,	"05- Irmão(ã), neto(a) ou bisneto(a) sem    ")
	aAdd(aHelpP,	"    arrimo dos pais, do(a) qual detenha    ")
	aAdd(aHelpP,	"    a guarda judicial, até 21 (vinte e     ")
	aAdd(aHelpP,	"    um) anos.                              ")
	aAdd(aHelpP,	"06- Irmão(ã), neto(a) ou bisneto(a) sem    ")
	aAdd(aHelpP,	"    arrimo dos pais, com idade até 24      ")
	aAdd(aHelpP,	"    anos, se ainda estiver cursando        ")
	aAdd(aHelpP,	"    estabelecimento de nível superior ou   ")
	aAdd(aHelpP,	"    escola técnica de 2º grau, desde que   ")
	aAdd(aHelpP,	"    tenha detido sua guarda judicial até   ")
	aAdd(aHelpP,	"    os 21 anos.                            ")
	aAdd(aHelpP,	"07- Irmão(ã), neto(a) ou bisneto(a) sem    ")
	aAdd(aHelpP,	"    arrimo dos pais, do(a) qual detenha    ")
	aAdd(aHelpP,	"    a guarda judicial, em qualquer idade,  ")
	aAdd(aHelpP,	"    quando incapacitado física e/ou        ")
	aAdd(aHelpP,	"    mentalmente para o trabalho.           ")
	aAdd(aHelpP,	"08- Pais, avós e bisavós.                  ")
	aAdd(aHelpP,	"09- Menor pobre, até 21 (vinte e um)       ")
	aAdd(aHelpP,	"    anos, que crie e eduque e do qual      ")
	aAdd(aHelpP,	"    detenha a guarda judicial.             ")
	aAdd(aHelpP,	"10- A pessoa absolutamente incapaz, da     ")
	aAdd(aHelpP,	"    qual seja tutor ou curador.            ")
	aAdd(aHelpP,	"Uso eSocial.")

	aHelpI	:= {	"Enter the Dependent Type according to the",;
					"table below:",;
					"When generating the XML data, we will for->to",;
					"According to table 07-Types of eSocial Dependents, most current layout.",;
					"01 ? Spouse or partner with whom you a ",;
					"child or with whom you have lived for more ",;
					"than five (5) years.",;
					"02 ? Child or stepchild under twenty one ",;
					"(21) years of age.",;
					"03 ? Child or stepchild at university or ",;
					"technical high school, under twenty four (24) ",;
					"years of age.",;
					"04 ? Child or stepchild in any age, when ",;
					"physically or mentally disabled to work.",;
					"05 ? Sibling, grandchild or great-grandchild ",;
					"with no support from parents, under legal ",;
					"custody, under twenty one (21) years of age.",;
					"06 ? Sibling, grandchild or great-grandchild ",;
					"with no support from parents, under twenty ",;
					"four (24) years of age, if still at university ",;
					"or technical high school, as long as having ",;
					"his/her legal custody until 21 years of age.",;
					"07 - Sibling, grandchild or great-grandchild ",;
					"with no support from parents, under legal ",;
					"custody, in any age, when physically or ",;
					"mentally disabled to work.",;
					"08 ? Parents, grandparents and ",;
					"great-grandparents.",;
					"09 ? Under-aged person in poverty situation, ",;
					"under twenty one (21) years of age, raised ",;
					"and educated and under legal custody.",;
					"10 ? Completely disabled person under ",;
					"legal custody."}

	aHelpE	:= {	"Informe el Tipo de dependiente de acuerdo ",;
					"con la tabla:  ",;
					"Para generar los datos XML hará una de->para",;
					"como tabla-07 Tipos de Dependiente eSocial, más diseño actual.",;
					"01 - Conjuge o companero(a) con el(la) cual  ",;
					"tiene hijo o vive hace más de 5 (cinco) anos. ",;
					"02 - Hijo(a) o enteado(a) hasta 21 (veintiuno)  ",;
					"anos. ",;
					"03 ? Hijo (a) o enteado(a) universitario(a)  ",;
					"o cursando escuela tecnica de 2º grado, hasta  ",;
					"24 (veinticuatro) anos. ",;
					"04 - Hijo(a) o enteado(a) en cualquier edad,  ",;
					"cuando incapacitado fisica y/o mentalmente  ",;
					"para el trabajo. ",;
					"05 - Hermano(a), nieto(a) o bisnieto(a) sin  ",;
					"apoyo de los padres, del (la) que detiene  ",;
					"la guardia judicial, hasta 21 (veintiun) anos. ",;
					"06 - Hermano(a), nieto(a) o bisnieto(a) sin  ",;
					"apoyo de los padres, con edad hasta 24 anos,  ",;
					"si aun esta cursando establecimiento de nivel  ",;
					"superior o escuela técnica de 2º grado, siempre  ",;
					"que haya detenido su guardia judicial hasta  ",;
					"los 21 anos. ",;
					"07 - Hermano(a), nieto(a) o bisnieto(a) sin  ",;
					"apoyo de los padres, del(la) que detiene la  ",;
					"guardia judicial, en cualquier edad, cuando  ",;
					"incapacitado fisica y/o mentalmente para el  ",;
					"trabajo. ",;
					"08 - Padres, abuelos y bisabuelos. ",;
					"09 - Menor pobre, hasta 21 (veintiun) anos,  ",;
					"que cree y eduque del que detiene la guardia  ",;
					"judicial. ",;
					"10 - Persona absolutamente incapaz, de la  ",;
					"que es tutor o curador."}

	PutSX1Help("P"+"RB_TPDEP",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:={}; aHelpE:={}; aHelpI:={}
	aAdd(aHelpP, 	"Informe o Tipo de dependente conforme t")
	aAdd(aHelpP, 	"abela abaixo: Ao gerar os dados do XML ")
	aAdd(aHelpP,	"faremos um de->para conforme tabela 07-")
	aAdd(aHelpP,	"Tipos de Dependentes do eSocial, leiaut")
	aAdd(aHelpP,	"e mais atual.")

	aHelpI	:= {	"Enter the Dependent Type according to t",;
					"he table below:When generating the XML ",;
					"data, we will for->to According to  tab",;
					"le 07-Types of eSocial Dependents, most",;
					" current layout."}
 
	aHelpE	:= {	"Informe el Tipo de dependiente de acuer",;
					"do con la tabla: Para generar los datos",;
					"XML hará una de->para como tabla-07 Ti",;
					"pos de Dependiente eSocial, más diseño",;
					"  actual."}
	PutHelp("P"+"RB_TPDEP",aHelpP,aHelpI,aHelpE,.T.)
	//#########################
	//RFX
	//#########################
	
  	aHelpP:= {	"Informe a filial do sistema. "}
	aHelpE:= {	"Informe la sucursal del Sistema." }
	aHelpI:= {	"Enter System Branch." }
	PutSX1Help( "P"+"RFX_FILIAL",aHelpP,aHelpI,aHelpE )

	aHelpP:= {	"Informe a matrícula do funcionário."}
	aHelpE:= {	"Informe la Matricula del Empleado." }
	aHelpI:= {	"Enter the Employee Registration." }
	PutSX1Help( "P"+"RFX_MAT",aHelpP,aHelpI,aHelpE )

	aHelpP:= {	"Informe a data inicial do período de ",;
				"estabilidade no emprego."}
	aHelpE:= {	"Informe la fecha inicial del periodo ",;
				"de estabilidad en el empleo.  " }
	aHelpI:= {	"Enter the initial date of the period ",;
				" of employment stability.  " }
	PutSX1Help( "P"+"RFX_DATAI",aHelpP,aHelpI,aHelpE )

	aHelpP:= {	"Informe a hora inicial do período de ",;
				"estabilidade no emprego quando for o ",;
				"caso. Deve estar no intervalo ",;
				"entre [0000] e [2359]. "}
	aHelpE:= {	"Informe la hora inicial del periodo ",;
				"de estabilidad en el empleo cuando ",;
				"sea el caso. Debe estar en el intervalo ",;
				"entre [0000] y [2359].    " }
	aHelpI:= {	"Enter the initial date of the period ",;
				" of employment stability when needed. ",;
				" It must be between [0000] and [2359]." }
	PutSX1Help( "P"+"RFX_HORAI",aHelpP,aHelpI,aHelpE )

	aHelpP:= {	"Informe a data final do período de ",;
				"estabilidade no emprego."}
	aHelpE:= {	"Informe la fecha final del periodo ",;
				"de estabilidad en el empleo. " }
	aHelpI:= {	"Enter the end date of the period of  ",;
				"employment stability.      " }
	PutSX1Help( "P"+"RFX_DATAF",aHelpP,aHelpI,aHelpE )

	aHelpP:= {	"Informe o tipo da estabilidade."}
	aHelpE:= {	"Informe el tipo de estabilidad." }
	aHelpI:= {	"Enter the stability type.      " }
	PutSX1Help( "P"+"RFX_TPESTB",aHelpP,aHelpI,aHelpE )

	aHelpP:= {	"Descrição do tipo de estabilidade ",;
				"no emprego."}
	aHelpE:= {	"Descripcion del tipo de estabilidad ",;
				"en el empleo.    " }
	aHelpI:= {	"Description of employment stability type." }
	PutSX1Help( "P"+"RFX_DSCEST",aHelpP,aHelpI,aHelpE )

	aHelpP:= {	"Observação a respeito do direito do ",;
				"empregado à estabilidade para o período ",;
				"informado."}
	aHelpE:= {	"Observacion con respecto al derecho del ",;
				"empleado a la estabilidad para el periodo ",;
				"informado." }
	aHelpI:= {	"Note about employee entitlement to  ",;
				"stability for the period entered." }
	PutSX1Help( "P"+"RFX_OBSEST",aHelpP,aHelpI,aHelpE )

	//#########################
	//RFY
	//#########################
		
   	aHelpP:= {	"Informe a filial do sistema. "}
	aHelpE:= {	"Informe la sucursal del Sistema." }
	aHelpI:= {	"Enter System Branch." }
	PutSX1Help( "P"+"RFY_FILIAL",aHelpP,aHelpI,aHelpE )

	aHelpP:= {	"Informe a matrícula do funcionário."}
	aHelpE:= {	"Informe la Matricula del Empleado." }
	aHelpI:= {	"Enter the Employee Registration." }
	PutSX1Help( "P"+"RFY_MAT",aHelpP,aHelpI,aHelpE )

	aHelpP:= {	"Informe a data em que o trabalhador ou o ",;
				"empregador recebeu o aviso de ",;
				"desligamento. Deve ser uma data ",;
				"posterior a data de admissão do ",;
				"vínculo empregatício."}
	aHelpE:= {	"Informe la fecha en que el trabajador o ",;
				"el empleador recibio el aviso de salida ",;
				"del empleado. Debe ser una fecha ",;
				"posterior a la fecha de ingreso del ",;
				"vinculo laboral." }
	aHelpI:= {	"Indicate the number of prior notice ",;
				"days. This number of days is used to ",;
				"calculate the estimated prior notice ",;
				"date." }
	PutSX1Help( "P"+"RFY_DTASVP",aHelpP,aHelpI,aHelpE )

	aHelpP:= {	"Informe a quantidade de dias de aviso ",;
				"prévio. Essa quantidade de dias será ",;
				"utilizada no calculo da data projetada ",;
				"do aviso prévio."}
	aHelpE:= {	"Informe la cantidad de dias de aviso ",;
				"previo. Esa cantidad de dias se ",;
				"utilizara en el calculo de la fecha ",;
				"proyectada del aviso previo.  " }
	aHelpI:= {	"Indicate the number of prior notice ",;
				"days. This number of days is used to ",;
				"calculate the estimated prior notice ",;
				"date." }
	PutSX1Help( "P"+"RFY_DIASAV",aHelpP,aHelpI,aHelpE )

	aHelpP:= {	"Informe a data projetada para o ",;
				"afastamento do trabalhador.  Deve ",;
				"ser uma data superior a data do ",;
				"aviso prévio."}
	aHelpE:= {	"Informe la fecha proyectada para la ",;
				"licencia del trabajador. Debe ser ",;
				"una fecha superior a la fecha del ",;
				"aviso previo." }
	aHelpI:= {	"Enter the estimated date of employer ",;
				"dismissal.  It must be a date after ",;
				"the date of prior notice." }
	PutSX1Help( "P"+"RFY_DTPJAV",aHelpP,aHelpI,aHelpE )

	aHelpP:= {	"Informe o tipo de aviso prévio. ",;
				"Indica quem avisou o desligamento."}
	aHelpE:= {	"Informe el tipo de aviso previo. ",;
				"Indica quien aviso la salida del ",;
				"empleado." }
	aHelpI:= {	"Enter the type of prior notice. ",;
				"It indicates who notified the ",;
				"dismissal." }
	PutSX1Help( "P"+"RFY_TPAVIS",aHelpP,aHelpI,aHelpE )

	aHelpP:= {	"Utilize esse campo para inserir ",;
				"observações sobre o aviso prévio."}
	aHelpE:= {	"Utilize ese campo para insertar ",;
				"observaciones sobre el aviso previo." }
	aHelpI:= {	"Use this field to add notes ",;
				"regarding the prior notice. " }
	PutSX1Help( "P"+"RFY_OBSAV",aHelpP,aHelpI,aHelpE ,.T.)

	aHelpP:= {	"Selecione o tipo relativo ao motivo  ",;
				"do cancelamento do aviso prévio. "}
	aHelpE:= {	"Seleccione el tipo relativo al motivo ",;
				"de la anulacion del aviso previo." }
	aHelpI:= {	"Select the type related to the reason ",;
				"of the prior notice cancellation." }
	PutSX1Help( "P"+"RFY_TPCAP",aHelpP,aHelpI,aHelpE ,.T.)

	aHelpP:= {	"Informe a data em que o trabalhador ",;
				"ou o empregador recebeu o cancelamento ",;
				"do aviso de desligamento comunicado ",;
				"anteriormente. Deve ser uma data ",;
				"posterior a comunicação do aviso ",;
				"prévio."}
	aHelpE:= {	"Informe la fecha en que el trabajador ",;
				"o el empleador recibio la anulacion ",;
				"del aviso de salida del empleado ",;
				"comunicado anteriormente.  Debe ser ",;
				"una fecha posterior a la comunicacion ",;
				"del aviso previo." }
	aHelpI:= {	"Enter the date when employee or ",;
				"employer received the cancellation ",;
				"of the termination notice previously ",;
				"communicated. The date must be later ",;
				"than the prior notice date." }
	PutSX1Help( "P"+"RFY_DTCAP",aHelpP,aHelpI,aHelpE ,.T.)

	aHelpP:= {	"Utilize esse campo para inserir ",;
				"observações relativas ao cancelamento ",;
				"do aviso prévio."}
	aHelpE:= {	"Utilice ese campo para insertar ",;
				"observaciones relativas a la anulacion ",;
				"del aviso previo." }
	aHelpI:= {	"Use this field to add notes related to ",;
				"the prior notice cancellation." }
	PutSX1Help( "P"+"RFY_OBSCAP",aHelpP,aHelpI,aHelpE ,.T.)
	
	//#########################
	//SRV
	//#########################
	
	aHelpP:= {	"Código de incidência tributária ",;
				"da rubrica para o FGTS conforme ",;
				"a eSocial." }
	aHelpE:= {	"Codigo de incidencia tributaria ",;
				"de la rubrica para el FGTS de ",;
				"acuerdo con la eSocial." }
	aHelpI:= {	"Code of tax incidence of the ",;
				"signature for the FGTS according ",;
				"to eSocial." }
	PutSX1Help( "P"+"RV_NATUREZ",aHelpP,aHelpI,aHelpE ,.T.)

	aHelpP:= {	"Indica o código de incidência ",;
				"tributária da rubrica para a ",;
				"Previdência Social utilizado ",;
				"na eSocial." }
	aHelpE:= {	"Indica el codigo de incidencia ",;
				"tributaria de la firma para ",;
				"la Seguridad Social, utilizado ",;
				"en la eSocial." }
	aHelpI:= {	"Indicates the tax incidence code ",;
				"of the signature for Social ",;
				"Security used in the eSocial." }
	PutSX1Help( "P"+"RV_INCCP",aHelpP,aHelpI,aHelpE ,.T.)

	aHelpP:= {	"Código de incidência tributária ",;
				"da rubrica para o IRRF conforme a ",;
				"eSocial." }
	aHelpE:= {	"Codigo de incidencia tributaria ",;
				"de la rubrica para el IRRF, de ",;
				"acuerdo con eSocial." }
	aHelpI:= {	"Code of tax incidence of the ",;
				"signature for the IRRF according ",;
				"to eSocial." }
	PutSX1Help( "P"+"RV_INCIRF",aHelpP,aHelpI,aHelpE ,.T.)

	aHelpP:= {	"Indica o código de incidência tributá- ",;
				"ria da rubrica para o FGTS utilizado na ",;
				"eSocial." }
	aHelpE:= {	"Indica el codigo de incidencia tribu-" ,;
				"taria de la firma para la Seguridad ",;
				"Social, utilizado en la eSocial." }
	aHelpI:= {	"Indicates the tax incidence code of ",;
				"the signature for FGTS used in the ",;
				"eSocial." }
	PutSX1Help( "P"+"RV_INCFGTS",aHelpP,aHelpI,aHelpE ,.T.)

	aHelpP:= {	"Indica o código de incidência tributá- ",;
				"ria da rubrica para a Contribuição ",;
				"Sindical Laboral utilizado na eSocial." }
	aHelpE:= {	"Indica el codigo de incidencia ",;
				"tributaria de la rubrica para la ",;
				"Contribucion Sindical Laboral utilizado ",;
				"en la eSocial." }
	aHelpI:= {	"Indicates the tax incidence code of ",;
				"the signature for Labor Social Security ",;
				"used in the eSocial." }
	PutSX1Help( "P"+"RV_INCSIND",aHelpP,aHelpI,aHelpE ,.T.)

	aHelpP:= {	"Selecione o tipo de processo ",;
				"correspondente caso a empresa possua ",;
				"processo judicial com decisão/sentença",;
				"favorável, determinando a não incidência",;
				"de contribuição previdenciária relativa",;
				"a rubrica identificada no evento. Uso eSocial." }
	aHelpE:= {	"Seleccione el tipo de proceso debido",;
				"si la empresa cuenta con un procedimiento",;
				"judicial com la decisión/resolución",;
				"favorable, la determinación de la no recaudación",;
				"de la contribuición  de la seguridad social para",;
				"el elemento identificado em el evento. Uso eSocial." }
	aHelpI:= {	"Select the type of due process if the company has",;
				"legal proceedings with favorable decision,",;
				"determining the non-levy of social security ",;
				"contribution for the item identified ",;
				"in the event. Use eSocial." }
	PutSX1Help( "P"+"RV_TPPROCP",aHelpP,aHelpI,aHelpE ,.T.)

	aHelpP:= {	"Informe o número do processo ",;
				"administrativo/judicial determinando ",;
				"a não incidência de contribuição ",;
				"previdenciária relativa a rubrica ",;
				"identificada no evento. Uso eSocial." }
	aHelpE:= {	"Informe el numero del proceso ",;
				"administrativo/judicial determinando ",;
				"la no incidencia de contribucion ",;
				"social relativa a rubrica identificada ",;
				"en el evento." }
	aHelpI:= {	"Enter the number of the ",;
				"administrative/legal process ",;
				"determining the non-incidence of social ",;
				"security payments regarding the ",;
				"signature identified in the event." }
	PutSX1Help( "P"+"RV_NRPROCP",aHelpP,aHelpI,aHelpE ,.T.)

	aHelpP:= {	"Selecione a extensão da decisão/sentença ",;
				"relativa ao processo administrativo/ ",;
				"judicial determinando a não ",;
				"incidência de contribuição previden- ",;
				"ciária relativa a rubrica identificada ",;
				"no evento. Uso eSocial." }
	aHelpE:= {	"Seleccione la extension de la decision/ ",;
				"sentencia relativa al proceso ",;
				"administrativo/judicial determinando ",;
				"la no incidencia de contribucion de ",;
				"seguridad social, relativa a rubrica  ",;
				"identificada en el evento." }
	aHelpI:= {	"Select the extent of the decision/ ",;
				"sentence related to the ",;
				"administrative/legal process ",;
				"determining the non-incidence of ",;
				"social security payments regarding ",;
				"the signature identified in the event. " }
	PutSX1Help( "P"+"RV_EXPROCP",aHelpP,aHelpI,aHelpE ,.T.)


	aHelpP:= {	"Informe o número do processo ",;
				"administrativo/judicial determinando ",;
				"a não incidência de imposto de renda ",;
				"relativa a rubrica identificada no ",;
				"evento. Uso eSocial." }
	aHelpE:= {	"Informe el numero del proceso ",;
				"administrativo/judicial determinando la ",;
				"no incidencia de impuesto de renta, ",;
				"relativo a rubrica identificada en ",;
				"el evento." }
	aHelpI:= {	"Enter the number of the ",;
				"administrative/legal process ",;
				"determining the non-incidence ",;
				"of income tax regarding the signature ",;
				"identified in the event." }
	PutSX1Help( "P"+"RV_NRPIRRF",aHelpP,aHelpI,aHelpE ,.T.)


	aHelpP:= {	"Informe o número do processo ",;
				"administrativo/judicial determinando ",;
				"a não incidência de FGTS relativa a ",;
				"rubrica identificada no evento.",;
				"Uso eSocial." }
	aHelpE:= {	"Informe el numero del proceso ",;
				"administrativo/judicial determinando ",;
				"la no incidencia de FGTS, relativa a ",;
				"rubrica identificada en el evento." }
	aHelpI:= {	"Enter the number of the ",;
				"administrative/legal process ",;
				"determining the non-incidence ",;
				"of FGTS regarding the signature ",;
				"identified in the event." }
	PutSX1Help( "P"+"RV_NRPFGTS",aHelpP,aHelpI,aHelpE ,.T.)


	aHelpP:= {	"Informe o número do processo ",;
				"administrativo/judicial determinando a ",;
				"não incidência de contribuição sindical ",;
				"relativa a rubrica identificada no ",;
				"evento. Uso eSocial." }
	aHelpE:= {	"Informe el numero del proceso ",;
				"administrativo/judicial determinando ",;
				"la no incidencia de contribucion ",;
				"sindical relativa a rubrica ",;
				"identificada en el evento." }
	aHelpI:= {	"Enter the number of the ",;
				"administrative/legal process ",;
				"determining the non-incidence of labor ",;
				"union payments regarding the signature ",;
				"identified in the event." }
	PutSX1Help( "P"+"RV_NRPSIND",aHelpP,aHelpI,aHelpE ,.T.)


	aHelpP:= {	"Informe se a Base é Dedutora",;
				"Uso eSocial.",;
				"Opções: Sim ou Não"}
				
	aHelpE:= {	"Informe se a Base é Dedutora",;
				"Uso eSocial.",;
				"Opções: Sim ou Não"}
				
	aHelpI:= {	"Informe se a Base é Dedutora",;
				"Uso eSocial.",;
				"Opções: Sim ou Não"}								
	PutSX1Help("P"+"RV_INFDED",aHelpP,aHelpI,aHelpE,.T.)
	//#########################
	//SR8
	//#########################
		aHelpP	:= 	{"Neste campo deve ser informado o tipo ",;
    			 "de orgão de classe:",;
    			 "1 = CRM",;
    			 "2 = CRO"}
		aHelpI	:= 	 {"In this field you must be informed the type",;
				     "Of class organ:" ,;
				     "1 = CRM",;
				     "2 = CRO"}
    	aHelpE	:= {"En este campo se debe informar el tipo",;
				     "De órgano de clase:" ,;
			     	 "1 = CRM",;
				     "2 = CRO"}
    PutSX1Help( "P"+"R8_IDEOC",aHelpP,aHelpI,aHelpE ,.T.)
	
	 aHelpP	:= 	{"Selecione o código do motivo ",;
    			 "de afastamento temporário.",;
    			 "Uso eSocial."}
    aHelpI  :=  {"Select the temporary leave  ",;
    			 "reason code."}
    aHelpE  :=  {"Seleccione el codigo del  ",;
    			 "motivo de licencia temporal."}
    PutSX1Help( "P"+"R8_TPEFD",aHelpP,aHelpI,aHelpE ,.T.)

    aHelpP	:= 	{"Se o afastamento médico for  ",;
    			 "decorrente de um acidente de  ",;
    			 "trânsito (seja por acidente de  ",;
    			 "trabalho ou por doença), será  ",;
    			 "necessário identificar o Tipo  ",;
    			 "de Acidente de Trânsito. ",;
    			 "1 - Atropelamento; ",;
    			 "2 - Colisão; ",;
    			 "3 - Outros.",;
    			 "Uso eSocial."}
    aHelpI  :=  {"If the medical leave is due to  ",;
    			 "traffic accident (work-related or  ",;
    			 "disease), you must identify the  ",;
    			 "Traffic Accident Type. ",;
    			 "1 - Running Over ",;
    			 "2 - Crash ",;
    			 "3 - Others"}
    aHelpE  :=  {"Si la licencia medica fue consecuencia  ",;
    			 "de un accidente de transito (sea por  ",;
    			 "accidente de trabajo o por enfermedad),  ",;
    			 "sera necesario identificar el Tipo de  ",;
    			 "Accidente de Transito. ",;
    			 "1 - Atropellamiento; ",;
    			 "2 - Choque ",;
    			 "3 - Otros"}
    PutSX1Help( "P"+"R8_TIPOAT",aHelpP,aHelpI,aHelpE ,.T.)

    aHelpP	:= 	{"Preencher com o nome do emitente        ",;
    			 "do atestado de afastamento. Uso eSocial."}
    aHelpI  :=  {"Fill out the name of the issuer in      ",;
    			 "charge of the service.                  "}
    aHelpE  :=  {"Completar con el nombre del emitente    ",;
    			 "encargado de la atencion.               "}
    PutSX1Help( "P"+"R8_NMMED",aHelpP,aHelpI,aHelpE, .T. )

    aHelpP	:= 	{"Número de inscrição do emitente  ",;
    			 "do atestado de afastamento ",;
    			 "no órgão de classe. Uso eSocial."}
    aHelpI  :=  {"Registration number of issuer in charge ",;
    			 "of bargaining unit exam."}
    aHelpE  :=  {"Número de inscrição do emitente  ",;
    			 "encarregado do exame no órgão de  ",;
    			 "classe. "}
    PutSX1Help( "P"+"R8_CRMMED",aHelpP,aHelpI,aHelpE, .T. )

    aHelpP	:= 	{"Preencher com a sigla da Unidade  ",;
    			 "da Federação relativa ao órgao de classe",;
    			 "do emitente do Atestado de afastamento.",;
    			 "Se o campo R8_CRMMED for preenchido,  ",;
    			 "este campo deverá ser preenchido com  ",;
    			 "uma UF válida. Uso eSocial."}
    aHelpI  :=  {"Preencher com a sigla da Unidade  ",;
    			 "da Federação relativa ao órgao de classe",;
    			 "do emitente do Atestado de  afastamento.",;
    			 "Se o campo R8_CRMMED for preenchido,  ",;
    			 "este campo deverá ser preenchido com  ",;
    			 "uma UF válida."}
    aHelpE  :=  {"Preencher com a sigla da Unidade  ",;
    			 "da Federação relativa ao órgao de classe",;
    			 "do emitente do Atestado de  afastamento.",;
    			 "Se o campo R8_CRMMED for preenchido,  ",;
    			 "este campo deverá ser preenchido com  ",;
    			 "uma UF válida."}
    PutSX1Help( "P"+"R8_UFCRM",aHelpP,aHelpI,aHelpE, .T. )

    aHelpP	:= 	{"Informar o CNPJ da empresa  ",;
    			 "Cessionária, para a qual o  ",;
    			 "funcionário foi cedido, o  ",;
    			 "qual deverá ser válido e  ",;
    			 "diferente do CNPJ do declarante.",;
    			 "Uso eSocial."}
    aHelpI  :=  {"Enter the CNPJ of Assignee company   ",;
    			 "to which the employee was assigned.   ",;
    			 "It must be different from the declarant   ",;
    			 "CNPJ."}
    aHelpE  :=  {"Informe el RFC de la empresa Cesionaria,   ",;
    			 "para la que el empleado fue cedido, que   ",;
    			 "debera ser valido y diferente del RFC   ",;
    			 "del declarante."}
    PutSX1Help( "P"+"R8_CNPJCES",aHelpP,aHelpI,aHelpE,.T.)

    aHelpP	:= 	{"Informar Tipo Ônus da Cessão  ",;
    			 "do trabalhador: ",;
    			 "1=Ônus do Cedente; ",;
    			 "2=Ônus do Cessionário;  ",;
    			 "3=Ônus do Cedente e Cessionário.",;
    			 "Uso eSocial."}
    aHelpI  :=  {"Informar Tipo Ônus da Cessão  ",;
    			 "do trabalhador: ",;
    			 "1=Ônus do Cedente ",;
    			 "2=Ônus do Cessionário  ",;
    			 "3=Ônus do Cedente e Cessionário,",;
    			 "Uso eSocial."}
    aHelpE  :=  {"Informar Tipo Ônus da Cessão  ",;
    			 "do trabalhador: ",;
    			 "1=Ônus do Cedente ",;
    			 "2=Ônus do Cessionário  ",;
    			 "3=Ônus do Cedente e Cessionário.",;
    			 "Uso eSocial."}
    PutSX1Help( "P"+"R8_TPCES",aHelpP,aHelpI,aHelpE,.T. )

    aHelpP	:= 	{"Informar o CNPJ do sindicato  ",;
    			 "no qual o trabalhador exercerá  ",;
    			 "o mandato. Uso eSocial."}
    aHelpI  :=  {"Enter the union CNPJ of the   ",;
    			 "worker tenure."}
    aHelpE  :=  {"Informe el RFC del sindicato   ",;
    			 "donde el trabajador  ejercera   ",;
    			 "el mandato."}
    PutSX1Help( "P"+"R8_CNPJSIN",aHelpP,aHelpI,aHelpE ,.T.)

    aHelpP	:= 	{"Informar Tipo Ônus da Remuneração  ",;
    			 "no Mandato Sindical do trabalhador: ",;
    			 "1=Ônus Empregador; ",;
    			 "2=Ônus Sindicato ",;
    			 "3=Dif.Salarial paga pelo Sindicato.",;
    			 "Uso eSocial."}
	aHelpI	:= 	{"Informar Tipo Ônus da Remuneração  ",;
    			 "no Mandato Sindical do trabalhador: ",;
    			 "1=Ônus Empregador; ",;
    			 "2=Ônus Sindicato ",;
    			 "3=Dif.Salarial paga pelo Sindicato.",;
    			 "Uso eSocial."}
	aHelpE  :=  {"Informar Tipo Ônus da Remuneração  ",;
    			 "no Mandato Sindical do trabalhador: ",;
    			 "1=Ônus Empregador; ",;
    			 "2=Ônus Sindicato; ",;
    			 "3=Dif.Salarial paga pelo Sindicato.",;
    			 "Uso eSocial."}
    PutSX1Help( "P"+"R8_TPSIND",aHelpP,aHelpI,aHelpE ,.T.)
	
	//#########################
	//RHH
	//#########################
	
	aHelpP:= {	"Informar a data referente ao acordo",;
				" coletivo. Uso eSocial"}
	aHelpE:= {	"Informe la fecha referente al acuerdo",;
			 	" colectivo."}
	aHelpI:= {	"Enter the date of collective ",;
			 	"agreement."}
	PutSX1Help("P"+"RHH_DTACOR",aHelpP,aHelpI,aHelpE,.T.)

	//##########################################################
	//Perguntas da rotina de calculo de dissidio retroativo
	//##########################################################
	
	aHelpP:= {	"Informar a data referente ao acordo",;
				" coletivo."}
	aHelpE:= {	"Informe la fecha referente al acuerdo ",;
			 	"colectivo.   "}
	aHelpI:= {	"Enter the date of collective agreement."}

	PutSX1Help("P"+".GPCR0716.",aHelpP,aHelpI,aHelpE,.T.)
	
	//#########################                             
	//RFZ
	//#########################
	

	aHelpP:= {	"Informe a filial do sistema. "}
	aHelpE:= {	"Informe la sucursal del Sistema." }
	aHelpI:= {	"Enter System Branch." }
	PutSX1Help( "P"+"RFZ_FILIAL",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe a matrícula do funcionário."}
	aHelpE:= {	"Informe la Matricula del Empleado." }
	aHelpI:= {	"Enter the Employee Registration." }
	PutSX1Help( "P"+"RFZ_MAT",aHelpP,aHelpI,aHelpE ,.T.)

	aHelpP	:= 	{"Selecione o tipo de admissão do ",;
    			 "trabalhador: ",;
    			 "1-Admissão; ",;
    			 "2-Transferência de empresa do ",;
    			 "mesmo grupo econômico; ",;
    			 "3-Admissão por sucessão, incorporação, ",;
    			 "cisão ou fusão; ",;
    			 "4-Trabalhador cedido;"}
	aHelpI  :=  {"Select worker admission type: ",;
    			 " 1-Admission; ",;
    			 " 2-Transfer from company of same  ",;
    			 "economic group; ",;
    			 " 3-Admission due to succession,  ",;
    			 "incorporation or merger;  ",;
    			 "4-Worker assigned;        "}
	aHelpE  :=  {"Seleccione el tipo de ingreso del ",;
    			 "trabajador: ",;
    			 "1-Ingreso; ",;
    			 "2-Transferencia de empresa del ",;
    			 "mismo grupo economico; ",;
    			 "3-Ingreso por sucesion, incorporacion, ",;
    			 "cision o fusion; ",;
    			 "4-Trabajador cedido;              "}
    PutSX1Help( "P"+"RFZ_TPADM",aHelpP,aHelpI,aHelpE ,.T.)

    aHelpP	:= 	{"Selecione o indicativo de admissão: ",;
    			 "1=Normal; ",;
    			 "2=Decorrente de ação fiscal; ",;
    			 "3=Decorrente de decisão judicial;"}
	aHelpI  :=  {"Select the admission indicative: ",;
    			 "1=Normal; ",;
    			 "2=Due to tax action; ",;
    			 "3=Due to legal decision;"}
	aHelpE  :=  {"Select the hiring indicative:",;
					"1=Regular;",;
					"2=Due to tax action;",;
					"3=Due to legal decision;"}
    PutSX1Help( "P"+"RFZ_INDADM",aHelpP,aHelpI,aHelpE ,.T.)

    aHelpP	:= 	{"Selecione entre S=Sim ou N=Não para ",;
    			 "indicar se este é o primeiro emprego ",;
    			 "do trabalhador."}
	aHelpI  :=  {"Select between S=Yes or N=No to indicate ",;
    			 "whether this is the worker first job."}
	aHelpE  :=  {"Select between Y=Yes or N=No to",;
 					"indicate whether it is the worker ",;
 					"first job."}
    PutSX1Help( "P"+"RFZ_INDPEM",aHelpP,aHelpI,aHelpE ,.T.)

    aHelpP	:= 	{"Selecione ou informe o CNPJ do ",;
    			 "empregador anterior"}
	aHelpI  :=  {"Select or enter the CNPJ of the ",;
    			 "previous employer"}
	aHelpE  :=  {"Select or enter the CNPJ of the ",;
					"previous employer."}
    PutSX1Help( "P"+"RFZ_CNPJAN",aHelpP,aHelpI,aHelpE ,.T.)

    aHelpP	:= 	{"Informe a matrícula do trabalhador ",;
    			 "na empresa anterior que deu origem ",;
    			 "ao vínculo trabalhista."}
	aHelpI  :=  {"Enter the worker registration that ",;
    			 "originated the employment relationship ",;
    			 "in the previous company."}
	aHelpE  :=  {"Enter the worker registration in ",;
					"the previous company that started",;
					" the work relationship."}
    PutSX1Help( "P"+"RFZ_MATANT",aHelpP,aHelpI,aHelpE ,.T.)

    aHelpP	:= 	{"Informe a data de admissão do ",;
    			 "trabalhador na empresa anterior ",;
    			 "que deu origem ao vínculo trabalhista. "}
	aHelpI  :=  {"Enter the worker admission date ",;
    			 "that originated the employment ",;
    			 "relationship in the previous company."}
	aHelpE  :=  {"Enter the worker hiring date in",;
					" the previous company that started ",;
					"the work relationship."}
    PutSX1Help( "P"+"RFZ_DTADAN",aHelpP,aHelpI,aHelpE ,.T.)

    aHelpP	:= 	{"Insira observações do trabalhador ",;
    			 "relativas ao vínculo trabalhista " ,;
    			 "anterior."}
	aHelpI  :=  {"Enter notes on the worker related to ",;
    			 "the previous employment relationship."}
	aHelpE  :=  {"Add worker notes related to the ",;
					"previous work relationship."}
    PutSX1Help( "P"+"RFZ_OBSVAN",aHelpP,aHelpI,aHelpE,.T.)

    aHelpP	:= 	{"Informe o CNPJ da empresa cedente."}
	aHelpI  :=  {"Enter the assignee company CNPJ."}
	aHelpE  :=  {"Enter the assigning company CNPJ."}
    PutSX1Help( "P"+"RFZ_CNPJCE",aHelpP,aHelpI,aHelpE,.T.)

    aHelpP	:= 	{"Informe a matrícula do trabalhador ",;
    			 "na empresa de origem (cedente)."}
	aHelpI  :=  {"Enter the worker registration in ",;
    			 "the origin company (assignee)."}
	aHelpE  :=  {"Enter the worker registration in ",;
					"the origin company (assignee)."}
    PutSX1Help( "P"+"RFZ_MATCED",aHelpP,aHelpI,aHelpE ,.T.)

    aHelpP	:= 	{"Informe a data de admissão do ",;
    			 "trabalhador na empresa cedente ",;
    			 "que deu origem ao vínculo trabalhista."}
	aHelpI  :=  {"Enter the worker admission date that ",;
    			 "originated the employment relationship ",;
    			 "in the assignee company."}
	aHelpE  :=  {"Enter the worker hiring",;
				" date in the assigning company that",;
				" started the work relationship."}
    PutSX1Help( "P"+"RFZ_DTADCE",aHelpP,aHelpI,aHelpE ,.T.)

    aHelpP:= {	"Informar ônus da cessão.",;
				"Uso eSocial.",;
				"Selecione entre as opções:",;
    			"1 - Ônus do Cedente; ",;
    			"2 - Ônus do Cessionário; ",;
    			"3 - Ônus do Cedente e Cessionário;"}
	aHelpE:= {	"Informar ônus da cessão.",;
				"Uso eSocial.",;
				"Selecione entre as opções:",;
    			"1 - Ônus do Cedente; ",;
    			"2 - Ônus do Cessionário; ",;
    			"3 - Ônus do Cedente e Cessionário;"}
	aHelpI:= {	"Informar ônus da cessão.",;
				"Uso eSocial.",;
				"Selecione entre as opções:",;
    			"1 - Ônus do Cedente; ",;
    			"2 - Ônus do Cessionário; ",;
    			"3 - Ônus do Cedente e Cessionário;"}    			
    PutSX1Help( "P"+"RFZ_INFONU",aHelpP,aHelpI,aHelpE, .T. )

	aHelpP:= {	"Informar com o código correspondente",;
			"a categoria de origem do dirigente ",;
			"sindical.",;
			"Regra: ",;
			"Este código deverá ser diferente de ",;
			"'Categoria Dirigente Sindical'",;
			"Uso eSocial."}
			
	aHelpE:= {	"Informar com o código correspondente",;
			"a categoria de origem do dirigente ",;
			"sindical.",;
			"Regra: ",;
			"Este código deverá ser diferente de ",;
			"'Categoria Dirigente Sindical'",;
			"Uso eSocial."}
			
	aHelpI:= {	"Informar com o código correspondente",;
			"a categoria de origem do dirigente ",;
			"sindical.",;
			"Regra: ",;
			"Este código deverá ser diferente de ",;
			"'Categoria Dirigente Sindical'",;
			"Uso eSocial."}    			
	PutSX1Help( "P"+"RFZ_CATODS",aHelpP,aHelpI,aHelpE, .T. )    

	//#########################
	//RE0
	//#########################
 			   
	aHelpP:= {	"Preencher com a identificação do  ",;
				"processo judicial ou administrativo.",;
				"Uso eSocial." }
	aHelpI:= {	"Preencher com a identificação do  ",;
				"processo judicial ou administrativo.",;
				"Uso eSocial." }
	aHelpE:= {	"Preencher com a identificação do  ",;
				"processo judicial ou administrativo.",;
				"Uso eSocial." }				
	PutSX1Help("P"+"RE0_PROJUD",aHelpP,aHelpI,aHelpE,.T.)


	aHelpP:= {	"Selecione entre os tipos de processos: ",;
				"A - Administrativo ou J - Judicial." ,;
				"Uso eSocial."}
	aHelpE:= {	"Seleccione entre los tipos de procesos: ",;
				"A - Administrativo o J - Judicial" }
	aHelpI:= {	"Select among the types of processes: ",;
				"A - Administrative of J - Legal" }

	PutSX1Help("P"+"RE0_TPPROC",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informar a data de descisão.",;
				"Uso eSocial." }
	aHelpE:= {	"Informar la fecha de la decision." }
	aHelpI:= {	"Enter the decision date." }

	PutSX1Help("P"+"RE0_DTDECI",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe S = Se o depósito foi integral ",;
				"ou N= Se o depósito não foi integral",;
				"Uso eSocial." }
	aHelpE:= {	"Informe S = Si el deposito fue integral ",;
				"o N= Si el deposito no es integral" }
	aHelpI:= {	"Enter S= If the deposit is integral, ",;
				"or N= if the deposit is not integral" }

	PutSX1Help("P"+"RE0_IDDEP",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe o Indicativo de Suspensao da",;
				"Exigibilidade. Campo Obrigatório para",;
				"utilização do eSocial." }
	aHelpE:= {	"Informe o Indicativo de Suspensao da",;
				"Exigibilidade. Campo Obrigatório para",;
				"utilização do eSocial." }
	aHelpI:= {	"Informe o Indicativo de Suspensao da",;
				"Exigibilidade. Campo Obrigatório para",;
				"utilização do eSocial." }

	PutSX1Help("P"+"RE0_INDSUS",aHelpP,aHelpI,aHelpE,.T.)



	//#########################
	//RE1
	//#########################
	           
	aHelpP:= {	"Preencher com o código de Identificação ",;
				"da Vara. Uso eSocial." }
	aHelpE:= {	"Completar con el código de ",;
				"Identificacion de la Jurisdiccion" }
	aHelpI:= {	"Fill out using the Court Identification ",;
				"code" }

	PutSX1Help("P"+"RE1_IDVARA",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Preencher com o código do município, ",;
				"conforme tabela do IBGE",;
				"Uso eSocial." }
	aHelpE:= {	"Completar con el codigo del municipio, ",;
				"de acuerdo con la tabla del IBGE" }
	aHelpI:= {	"Enter the municipality code according ",;
				"to IBGE table." }

	PutSX1Help("P"+"RE1_CODMUN",aHelpP,aHelpI,aHelpE,.T.)

	//#########################
	//SRG
	//#########################
	
	aHelpP:= {	"Número do Processo que originou a ",;
				"demissão a ser utilizado no eSocial"}
	aHelpE:= {	"Numero del proceso que origino el ",;
				"despido que se utilizara en el eSocial" }
	aHelpI:= {	"Process Number originating the ",;
				"dismissal. To be used in the eSocial" }
	PutSX1Help("P"+"RG_NPROC",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Número do atestado de óbito para motivo ",;
				"de desligamento - óbtio. Campo será ",;
				"utilizado no eSocial. " }
	aHelpE:= {	"Numero del certificado de defuncion ",;
				"para el motivo de despido - defuncion. ",;
				"El campo se utilizara en el eSocial." }
	aHelpI:= {	"Death certificate number for dismissal ",;
				"reason - death. Field used in eSocial." }
	PutSX1Help("P"+"RG_OBITO",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"CNPJ da empresa sucessora para ",;
				"afastamentos do tipo 11 ou 12 da ",;
				"Tabela S056" }
	aHelpE:= {	"RCPJ de la empresa sucesora para ",;
				"licencias del tipo 11 o 12 de la Tabla ",;
				"S056" }
	aHelpI:= {	"Successor company CNPJ for leaves type ",;
				"11 or 12 of S056 Table" }
	PutSX1Help("P"+"RG_SUCES",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe observações em relação ao ",;
				"desligamento. Uso eSocial." }
	aHelpE:= {	"Informe las observaciones con relacion ",;
				"al despido" }
	aHelpI:= {	"Enter notes on the dismissal" }
	PutSX1Help("P"+"RG_OBS",aHelpP,aHelpI,aHelpE,.T.)

	//#########################
	//RCE
	//#########################
	
	aHelpP:= {	"Informe o FPAS do Sindicato. ",;
			  	"Uso no eSocial para empresas",;
			  	"contratantes Trabalhador Avulso",;
			  	"por intermédio do Sindicato."}
	aHelpE:= {	"Informe el FPAS del Sindicato.",;
			  	"Uso en el eSocial para empresas",;
				"contratantes de Trabajador por hora",;
				"por intermedio del Sindicato.  "}
	aHelpI:= {	"Enter the Union FPAS.",;
				"Use in the eSocial for assigning",;
				"companies of Temporary Worker via",;
				"Union."}

	PutSX1Help("P"+"RCE_FPAS",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe cod. de Terceiros do Sindicato. ",;
			  	"Uso no eSocial para empresas",;
			  	"contratantes Trabalhador Avulso",;
			  	"por intermédio do Sindicato."}
	aHelpE:={	"Informe el codigo de Terceros del ",;
				"Sindicato. ",;
				"Uso en el eSocial para empresas ",;
				"contratantes de Trabajador por hora",;
				"por intermedio del Sindicato."}
	aHelpI:={	"Enter the Union Third Parties code.",;
				"Use in the eSocial for companies ",;
				"hiring the Temporary Worker via Union."}

	PutSX1Help("P"+"RCE_TERC",aHelpP,aHelpI,aHelpE,.T.)
	
	//#########################
	//RFU
	//#########################
		        
	aHelpP	:= 	{"Insira a filial do sistema              "}
	aHelpI  :=  {"Add system branch                       "}
	aHelpE  :=  {"Inserte la sucursal del sistema.        "}
	PutSX1Help( "P"+"RFU_FILIAL",aHelpP,aHelpI,aHelpE )
		        
	aHelpP	:= 	{"Insira o código do Evento no eSocial    "}
	aHelpI  :=  {"Add Event code on eSocial               "}
	aHelpE  :=  {"Inserte el codigo del Evento en el      ",;
				 "eSocial.                                "}
	PutSX1Help( "P"+"RFU_CODEVE",aHelpP,aHelpI,aHelpE ) 
		        
	aHelpP	:= 	{"Insira o nome do Evento no eSocial      "}
	aHelpI  :=  {"Add Event name on eSocial               "}
	aHelpE  :=  {"Inserte el nombre del Evento en el      ",;
				 "eSocial.                                "}
	PutSX1Help( "P"+"RFU_EVENTO",aHelpP,aHelpI,aHelpE ) 
		        
	aHelpP	:= 	{"Insira apenas a última data e hora em   ",;
				 "que o evento foi enviado para o TAF.    ",;
				 "No formato:                             ",;
				 "DD/MM/AAAA HH:MM:SS                     "}
	aHelpI  :=  {"Add only the last date and time the     ",;
	 			 "event was sent to TAF.                  ",;
	 			 "Format:                                 ",;
	 			 "DD/MM/AAAA HH:MM:SS                     "}
	aHelpE  :=  {"Inserte solamente la ultima fecha y hora",;
	 			 "en que se envio el evento al TAF.       ",;
	 			 "En el formato:						  ",;
	 			 "DD/MM/AAAA HH:MM:SS                     "}
	PutSX1Help( "P"+"RFU_ULDTEN",aHelpP,aHelpI,aHelpE ) 
		        
	aHelpP	:= 	{"Campo especifico de controle da rotina  ",;
			     "interna Markbrowse                      "}
	aHelpI  :=  {"Specific Markbrowse internal routine    ",;
	 			 "control field                           "}
	aHelpE  :=  {"Campo específico del control de la      ",;
	 			 "rutina interna Markbrowse.              "}
	PutSX1Help( "P"+"RFU_OK",aHelpP,aHelpI,aHelpE )		

	aHelpPor:={'Informar o código do motivo de ',;
				'desligamento conforme abaixo: ',;
				'01-Rescisão com justa causa, por ',; 
				'iniciativa do empregador; ',;
				'02-Rescisão sem justa causa, por ',;
				'iniciativa iniciativa do empregador',;
				'03-Rescisão antecipada do contrato a ',;
				'termo; ',;
				'04-Rescisão por culpa recíproca ou ',;
				'força maior; ',;
				'05-Rescisão por término do contrato ',; 
				'a termo; ',;
				'06-Rescisão sem justa causa do ',; 
				'contrato de trabalho do empregado ',; 
				'doméstico, por iniciativa do empregador; ',;
				'07-Rescisão do contrato de trabalho por ',; 
				'iniciativa do empregado; ',;
				'08-Rescisão a pedido do empregado ou por  ',;
				'iniciativa do empregador, com justa ',; 
				'causa, no caso de empregado não optante, ',; 
				'com menos de um ano de serviço; ',;
				'09-Rescisão do contrato de trabalho por ',; 
				'morte do empregado; ',;
				'10-Rescisão do contrato de trabalho por ',; 
				'morte do empregado por acidente do  ',;
				'trabalho; ',;
				'11-Transferência de empregado para ',; 
				'outra empresa do mesmo grupo ',;
				'empresarial que tenha assumido os ',; 
				'encargos trabalhistas, sem que tenha ',; 
				'havido rescisão de contrato de trabalho; ',;
				'12-Transferência de empregado para outra ',;
				'empresa que tenha assumido os encargos ',; 
				'trabalhistas por motivo de sucessão, ',; 
				'sem que tenha havido rescisão de ',;
				'contrato de trabalho; ',;
				'13-Rescisão por encerramento da empresa, ',; 
				'de seus estabelecimentos ou supressão ',; 
				'de parte de suas atividades; ',;
				'14-Rescisão por Término da Cessão; ',;
				'15-Declaração de nulidade do contrato de ',; 
				'trabalho por infringência ao inciso II ',; 
				'do art. 37 da Constituição Federal, ',;
				'quando mantido o direito ao salário; ',;
				'16-Reforma de Militar para Reserva; ',;
				'17-Rescisão Indireta do Contrato de ',; 
				'Trabalho, reconhecida pela Justiça ',; 
				'do Trabalho; ',;
				'18-Aposentadoria Compulsória.'}
	
	aHelpEsp:= {'Informar o código do motivo de ',;
				'desligamento conforme abaixo: ',;
				'01-Rescisão com justa causa, por ',; 
				'iniciativa do empregador; ',;
				'02-Rescisão sem justa causa, por ',;
				'iniciativa iniciativa do empregador',;
				'03-Rescisão antecipada do contrato a ',;
				'termo; ',;
				'04-Rescisão por culpa recíproca ou ',;
				'força maior; ',;
				'05-Rescisão por término do contrato ',; 
				'a termo; ',;
				'06-Rescisão sem justa causa do ',; 
				'contrato de trabalho do empregado ',; 
				'doméstico, por iniciativa do empregador; ',;
				'07-Rescisão do contrato de trabalho por ',; 
				'iniciativa do empregado; ',;
				'08-Rescisão a pedido do empregado ou por  ',;
				'iniciativa do empregador, com justa ',; 
				'causa, no caso de empregado não optante, ',; 
				'com menos de um ano de serviço; ',;
				'09-Rescisão do contrato de trabalho por ',; 
				'morte do empregado; ',;
				'10-Rescisão do contrato de trabalho por ',; 
				'morte do empregado por acidente do  ',;
				'trabalho; ',;
				'11-Transferência de empregado para ',; 
				'outra empresa do mesmo grupo ',;
				'empresarial que tenha assumido os ',; 
				'encargos trabalhistas, sem que tenha ',; 
				'havido rescisão de contrato de trabalho; ',;
				'12-Transferência de empregado para outra ',;
				'empresa que tenha assumido os encargos ',; 
				'trabalhistas por motivo de sucessão, ',; 
				'sem que tenha havido rescisão de ',;
				'contrato de trabalho; ',;
				'13-Rescisão por encerramento da empresa, ',; 
				'de seus estabelecimentos ou supressão ',; 
				'de parte de suas atividades; ',;
				'14-Rescisão por Término da Cessão; ',;
				'15-Declaração de nulidade do contrato de ',; 
				'trabalho por infringência ao inciso II ',; 
				'do art. 37 da Constituição Federal, ',;
				'quando mantido o direito ao salário; ',;
				'16-Reforma de Militar para Reserva; ',;
				'17-Rescisão Indireta do Contrato de ',; 
				'Trabalho, reconhecida pela Justiça ',; 
				'do Trabalho; ',;
				'18-Aposentadoria Compulsória.'}

	aHelpIng:= {'Informar o código do motivo de ',;
				'desligamento conforme abaixo: ',;
				'01-Rescisão com justa causa, por ',; 
				'iniciativa do empregador; ',;
				'02-Rescisão sem justa causa, por ',;
				'iniciativa iniciativa do empregador',;
				'03-Rescisão antecipada do contrato a ',;
				'termo; ',;
				'04-Rescisão por culpa recíproca ou ',;
				'força maior; ',;
				'05-Rescisão por término do contrato ',; 
				'a termo; ',;
				'06-Rescisão sem justa causa do ',; 
				'contrato de trabalho do empregado ',; 
				'doméstico, por iniciativa do empregador; ',;
				'07-Rescisão do contrato de trabalho por ',; 
				'iniciativa do empregado; ',;
				'08-Rescisão a pedido do empregado ou por  ',;
				'iniciativa do empregador, com justa ',; 
				'causa, no caso de empregado não optante, ',; 
				'com menos de um ano de serviço; ',;
				'09-Rescisão do contrato de trabalho por ',; 
				'morte do empregado; ',;
				'10-Rescisão do contrato de trabalho por ',; 
				'morte do empregado por acidente do  ',;
				'trabalho; ',;
				'11-Transferência de empregado para ',; 
				'outra empresa do mesmo grupo ',;
				'empresarial que tenha assumido os ',; 
				'encargos trabalhistas, sem que tenha ',; 
				'havido rescisão de contrato de trabalho; ',;
				'12-Transferência de empregado para outra ',;
				'empresa que tenha assumido os encargos ',; 
				'trabalhistas por motivo de sucessão, ',; 
				'sem que tenha havido rescisão de ',;
				'contrato de trabalho; ',;
				'13-Rescisão por encerramento da empresa, ',; 
				'de seus estabelecimentos ou supressão ',; 
				'de parte de suas atividades; ',;
				'14-Rescisão por Término da Cessão; ',;
				'15-Declaração de nulidade do contrato de ',; 
				'trabalho por infringência ao inciso II ',; 
				'do art. 37 da Constituição Federal, ',;
				'quando mantido o direito ao salário; ',;
				'16-Reforma de Militar para Reserva; ',;
				'17-Rescisão Indireta do Contrato de ',; 
				'Trabalho, reconhecida pela Justiça ',; 
				'do Trabalho; ',;
				'18-Aposentadoria Compulsória.'}	
	PutSX1Help("P"+"X32_MOTDES",aHelpPor,aHelpIng,aHelpEsp,.T.)
	//#########################
	//RBW
	//#########################
	
	aHelpP:= {	"Informe a Filial."}
	aHelpE:= {	"Informe el codigo de la Sucursal."}
	aHelpI:= {	"Enter branch code."}
	PutSX1Help("P"+"RBW_FILIAL",aHelpP,aHelpI,aHelpE,.T.)
	
	aHelpP:= {	"Informe a matrícula do funcionário."}
	aHelpE:= {	"Informe la matricula del empleado."}
	aHelpI:= {	"Enter employee registration number."}
	PutSX1Help("P"+"RBW_MAT",aHelpP,aHelpI,aHelpE,.T.)
	
	aHelpP:= {	"Informe o Motivo da contratação: ",;
				"1= Necessidade transitória de ",;
				"substituição de seu pessoal regular; ",;
				"2=Acréscimo extraordinário de serviços.",;				
				"Uso eSocial."}
	aHelpE:= {	"Introduzca el motivo de la contratación ",;
				"de: 1= Necesidad temporal para el ",;
				"reemplazo su personal de plantilla; ",;
				"2= Aumento extraordinario en los ",;				
				"servicios.",;
				"Uso eSocial."}
	aHelpI:= {	"Enter the reason for hiring the: ",;
				"1= Temporary need for replacement ",;
				"its regular staff;",;
				"2= Extraordinary increase in services. ",;
				"eSocial Usage. "}								
	PutSX1Help("P"+"RBW_MOTIVO",aHelpP,aHelpI,aHelpE,.T.)  
	
	aHelpP:= {	"Informe a matrícula do funcionário ",;
				"substituído.",;
				"Uso eSocial."}
	aHelpE:= {	"Informe la matricula del empleado ",;
				"substituido.",;
				"Uso eSocial."}
	aHelpI:= {	"Enter employee registration number ",;
				"substituted.",;
			    "eSocial Usage. "}
	PutSX1Help("P"+"RBW_MATSUB",aHelpP,aHelpI,aHelpE,.T.)         
	
	aHelpP:= {	"Informe o cpf do funcionário ",;
				"substituído.",;
				"Uso eSocial."}
	aHelpE:= {	"Informe el cpf del empleado ",;
				"substituido.",;
				"Uso eSocial."}
	aHelpI:= {	"Enter employee cpf number substituted.",;
			    "eSocial Usage. "}
	PutSX1Help("P"+"RBW_CPFSUB",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Neste campo descreva o fato determinado",;
				" que , no caso concreto, justifica a hi",;
				"pótese legal para a contratação de trab",;
				"alho temporário",;
				"Uso eSocial."}

	aHelpE:= {	"En este campo se describe el hecho part",;
				"icular de que, en este caso justifica l",;
				"a hipótesis legal para. el contrato de ",;
				"trabajo temporal",;
				", Uso eSocial."}

	aHelpI:= {	"In this field, describe the determined ",;
				"fact that, in the specific case, justif",;
				"ies the legal hypothesis for hiring tem",;
				"porary work.",;
			    "eSocial Usage. "}
	PutSX1Help("P"+"RBW_JUST",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe o tipo de inclusão do contrato ",;
				"de trabalho.",;
				"Uso eSocial."}

	aHelpE:= {	"Dinos que tipo de inclusión del contrat",;
				"o de trabajo.",;
				"Uso eSocial."}

	aHelpI:= {	"Please state the type of employment con",;
			    "tract.,eSocial Usage. "}
	PutSX1Help("P"+"RBW_TPCONT",aHelpP,aHelpI,aHelpE,.T.)

	//#########################
	//RAW
	//#########################
	aHelpP:= {	"Informe a Filial."}
	aHelpE:= {	"Informe el codigo de la Sucursal."}
	aHelpI:= {	"Enter branch code. "}
	PutSX1Help("P"+"RAW_FILIAL",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe a matrícula do funcionário."}
	aHelpE:= {	"Informe la matricula del empleado."}
	aHelpI:= {	"Enter employee registration number."}
	PutSX1Help("P"+"RAW_MAT",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"O período de apuração do Múltiplo",;
				"Vínculo do funcionário. Este campo",;
				"será auto preenchido a partir do",;
				"conteúdo do parâmetro MV_FOLMES",;
				"(AAAAMM). Uso eSocial."}
	aHelpE:= {	"El periodo de calculo de Multiple ",;
				"Vinculo de empleado. Este campo se ",;
				"rellena con el contenido del ",;
				"parametro MV_FOLMES (AAAAMM). ",;
				"Uso eSocial. "}
	aHelpI:= {	"The calculation period of the ",;
				"employee multiple link. This field ",;
				"will be automatically completed ",;
				"with the content of parameter ",;
				"MV_FOLMES (AAAAMM). ",;
				"eSocial Usage."}
	PutSX1Help("P"+"RAW_FOLMES",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe o tipo de recolhimento do ",;
				"funcionário. Uso eSocial ",;
				"                             ",;
				"Opções disponíveis:",;
				"1 - Contribuição Descontada pelo ",;
				"empregador declarante;",;
				"                             ",;
				"2 - Contribuição descontada por outra",;
				"empresa ou recolhida pelo próprio ",;
				"trabalhador sobre  valor inferior ao",;
				"limite máximo do salário de ",;
				"contribuição;",;
				"                             ",;
				"3 - Contribuição sobre o limite máximo",;
				"de salário de contribuição  já ",;
				"descontada/recolhida em outras ",;
				"empresas."}

	aHelpE:= {	"Informe el tipo de cobro del empleado.",;
				"Uso eSocial.",;
				"Opciones disponibles:",;
				"1=Contribucion descontada por el ",;
				"empleador declarante ",;
				"2=Contribucion descontada por otra(s) ",;
				"empresa(s) o recogida por el propio ",;
				"trabajador sobre valor inferior al ",;
				"limite maximo del sueldo de ",;
				"contribucion ",;
				"3= Contribucion sobre limite maximo ",;
				"de sueldo de contribucion ya ",;
				"descontada/recogida en otra(s) ",;
				"empresa(s)."}
	aHelpI:= {	"Enter employee collection type. ",;
				"eSocial Usage. ",;
				"Available options: ",;
				"1=Contribution discounted by the ",;
				"declarant employer ",;
				"2=Contribution discounter by other ",;
				"company or collected by the employee ",;
				"on value lower than the contribution ",;
				"salary maximum limit ",;
				"3= Contribution on the maximum limit ",;
				"of the contribution salary already ",;
				"discounted/collected in other ",;
				"company(ies). "}
	PutSX1Help("P"+"RAW_TPREC",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe o Tipo de Folha de Pagamento",;
				"que o Múltiplo Vínculo será informado.",;
				"Uso eSocial.",;
				"1-Folha de Pagamento Mensal",;
				"2-Folha do Décimo Terceiro Salário"}
	aHelpE:= {	"Informe el Tipo de Planilla de ",;
				"haberes que el Multiple Vinculo ",;
				"se considerara. ",;
				"Uso eSocial.",;
				"1= Planilla de haberes Mensual ",;
				"2= Planilla de Aguinaldo "}
	aHelpI:= {	"Enter the type of payroll that the ",;
				"multiple link will be entered. ",;
				"eSocial Usage. ",;
				"1= Monthly Payroll ",;
				"2= Year-end Bonus Payroll "}
	PutSX1Help("P"+"RAW_TPFOL",aHelpP,aHelpI,aHelpE,.T.)
	
	//#########################
	//RAZ
	//#########################
	
	aHelpP:= {	"Informe a Filial."}
	aHelpE:= {	"Informe el codigo de la Sucursal."}
	aHelpI:= {	"Enter branch code. "}
	PutSX1Help("P"+"RAZ_FILIAL",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe a matrícula do funcionário."}
	aHelpE:= {	"Informe la matricula del empleado."}
	aHelpI:= {	"Enter employee registration number."}
	PutSX1Help("P"+"RAZ_MAT",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"O período de apuração do Múltiplo",;
				"Vínculo do funcionário. Este campo",;
				"será auto preenchido a partir do",;
				"conteúdo do parâmetro MV_FOLMES",;
				"(AAAAMM). Uso eSocial."}
	aHelpE:= {	"El periodo de calculo de Multiple ",;
				"Vinculo de empleado. Este campo se ",;
				"rellena automaticamente, con el ",;
				"contenido del parametro MV_FOLMES ",;
				"(AAAAMM). ",;
				"Uso eSocial."}
	aHelpI:= {	"The calculation period of the ",;
				"employee multiple link. This ",;
				"field will be automatically ",;
				"completed with the content of ",;
				"parameter MV_FOLMES (AAAAMM). ",;
				"eSocial Usage."}
	PutSX1Help("P"+"RAZ_FOLMES",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe o Tipo de Folha de Pagamento",;
				"que o Múltiplo Vínculo será informado.",;
				"Uso eSocial.",;
				"1-Folha de Pagamento Mensal",;
				"2-Folha do Décimo Terceiro Salário"}
	aHelpE:= {	"Informe el Tipo de Planilla de ",;
				"haberes que el Multiple Vinculo ",;
				"se considerara. ",;
				"Uso eSocial. "}
	aHelpI:= {	"Enter the type of payroll that ",;
				"the multiple link will be entered. ",;
				"eSocial Usage."}
	PutSX1Help("P"+"RAZ_TPFOL",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe o tipo de inscrição da ",;
				"empresa referente ao Múltiplo ",;
				"Vínculo. Uso eSocial.",;
				"Tipos de incrições permitidas:",;
				"1 - CNPJ",;
				"2 - CPF"}
	aHelpE:= {	"Informe el tipo de inscripcion de la",;
				"empresa referente al Multiple Vínculo.",;
				"Uso eSocial.",;
				"Tipos de incripciones permitidas:",;
				"1-RCPJ",;
				"2-RCPF"}
	aHelpI:= {	"Enter the type of company ",;
				"registration with reference to ",;
				"Multiple Link. ",;
				"eSocial Usage: ",;
				"Types of allowed registrations: ",;
				"1 - CNPJ ",;
				"2 - CPF "}
	PutSX1Help("P"+"RAZ_TPINS",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe o número da  inscrição da ",;
				"outra empresa sendo, caso seja CNPJ ",;
				"a raiz do mesmo não deve ser igual ",;
				"ao CNPJ do empregador, caso seja CPF ",;
				"deve ser igual ao CPF do funcionário.",;
				"Uso eSocial."}
	aHelpE:= {	"Informe el numero de inscripcion de ",;
				"otra empresa siendo, cuando sea RFC ",;
				"la raiz del mismo no debe ser igual ",;
				"al RFC del empleador (SIGAMAT.EMP), ",;
				"cuando sea CPF debe ser igual al RFC ",;
				"del empleado.",;
				"Uso eSocial."}
	aHelpI:= {	"Enter the registration number of ",;
				"other company, in case it is CNPJ,",;
				"its root cannot be equal to the ",;
				"employer CNPJ (SIGAMAT.EMP), if it is ",;
				"CPF, it must be equal to the employee ",;
				"CPF.",;
				"Use eSocial."}
	PutSX1Help("P"+"RAZ_INSCR",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe o valor da remuneração ",;
				"recebida pelo trabalhador na outra ",;
				"empresa/atividade, sobre a qual houve ",;
				"desconto/recolhimento da contribuição ",;
				"do segurado. ",;
				"Regra eSocial: Só será permito valor ",;
				"igual a ZERO, somente quando Tipo de ",;
				"Recolhimento igual a 3."}
	aHelpE:= {	"Informe el valor de remuneracion ",;
				"recibida por el trabajador en la otra ",;
				"empresa/actividad, sobre la que hubo ",;
				"descuento/cobro de contribucion del ",;
				"asegurado. ",;
				"Regla eSocial: Solo se permite valor ",;
				"igual a CERO, solo cuando Tipo de ",;
				"Cobro sea igual a 3."}
	aHelpI:= {	"Enter the amount of remuneration ",;
				"received by the worker on the other ",;
				"company/activity on which there was ",;
				"discount/collection of employee ",;
				"contribution. ",;
				"eSocial Rule: It will only be allowed ",;
				"value equal to ZERO when the type of ",;
				"collection equals 3."}
	PutSX1Help("P"+"RAZ_VALOR",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe a categoria do eSocial ",;
				"do trabalhador na outra empresa."}
	aHelpE:= {	"Informe el valor de remuneracion ",;
				"recibida por el trabajador en la otra ",;
				"empresa/actividad, sobre la que hubo ",;
				"descuento/cobro de contribucion del ",;
				"asegurado. ",;
				"Regla eSocial: Solo se permite valor ",;
				"igual a CERO, solo cuando Tipo de ",;
				"Cobro sea igual a 3."}
	aHelpI:= {	"Enter the amount of remuneration ",;
				"received by the worker on the other ",;
				"company/activity on which there was ",;
				"discount/collection of employee ",;
				"contribution. ",;
				"eSocial Rule: It will only be allowed ",;
				"value equal to ZERO when the type of ",;
				"collection equals 3."}
	PutSX1Help("P"+"RAZ_CATEG",aHelpP,aHelpI,aHelpE,.T.)
	
	
	
	//#########################
	//CTT
	//#########################
	
	aHelpP:= {	"Informe o código correspondente ao ",;
				"tipo de lotação, conforme tabela ",;
				"eSocial.",;
				"Uso eSocial."}
	aHelpE:= {	"Informe el codigo que corresponde al",;
				"tipo de lugar de asignacion, segun la",;
				"tabla eSocial.",;
				"Uso eSocial."}
	aHelpI:= {	"Enter the corresponding code to the ",;
				"type of assignment, according to the",;
				"eSocial Table.",;
				"eSocial usage."}
	PutSX1Help("P"+"CTT_TPLOT",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Descrição do código correspondente ",;
				"ao tipo de lotação, conforme tabela ",;
				"eSocial.",;
				"Uso eSocial." }
	aHelpE:= {	"Descripcion del codigo que ",;
				"corresponde al tipo de lugar de ",;
				"asignacion, de acuerdo con la tabla ",;
				"eSocial.",;
				"Uso eSocial."}
	aHelpI:= {	"Description of the code corresponding ",;
				"the capacity type, according to the ",;
				"eSocial table.",;
				"eSocial usage."}
	PutSX1Help("P"+"CTT_DTPLO",aHelpP,aHelpI,aHelpE,.T.)

    

	aHelpP:= {"Informe o tipo de inscrição do ",;
			"estabelecimento ao qual está ",;
			"vinculada a lotação, conforme tabela ",;
			"eSocial.",;
			"Regra: ",;
			"Este campo não deverá ser preenchido ",;
			"se Tipo de Lotação for igual a 07,",;
			"10, 24 ou 90."}

	aHelpE:= {"Informe el tipo de inscripcion del ",;
			"establecimiento a que se vincula el ",;
			"lugar de asignacion, de acuerdo con ",;
			"la tabla eSocial.",;
			"Regla:",;
			"No se debera completar este campo si ",;
			"el Tipo de lugar de asignacion es ",;
			"igual a 07, 10, 24 o 90."}

	aHelpI:= {"Enter the type of registration of ",;
			"the establishment to which the ",;
			"capacity is connected to, according ",;
			"to the eSocial table. ",;
			"Rule:",;
			"This field cannot be filled out if ",;
			"Capacity Type equals 07, 10, 24 or 90."}

	PutSX1Help("P"+"CTT_TIPO2",aHelpP,aHelpI,aHelpE,.T.)



	aHelpP:= {	"Informe o número de Inscrição do ",;
				"Estabelecimento (CNPJ, CNO, CAEPF) ",;
				"associado a lotação. ",;
				"Uso eSocial."}
	aHelpE:= {	"Informe el numero de Inscripcion del ",;
				"Establecimiento (RCPJ, CNO, CAEPF) ",;
				"asociado al lugar de asignacion.  ",;
				"Uso eSocial. "}
	aHelpI:= {	"Enter the Site Registration number",;
				"(CNPJ, CNO, CAEPF) associated to ",;
				"the capacity.",;
				"eSocial usage."}
	PutSX1Help("P"+"CTT_CEI2",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe o tipo de logradouro da ",;
				"lotação, conforme tabela eSocial. ",;
				"Uso eSocial.",;
				"Regra: ",;
				"Não precisa ser preenchido para ",;
				"lotações localizadas em ",;
				"estabelecimento da própria empresa ",;
				"(matriz ou filial), nem para ",;
				"embarcações e lotações fora do país, ",;
				"ou seja, quando o tipo da Lotação for ",;
				"igual a 01, 07, 10, 90."}
	aHelpE:= {	"Informe el tipo de direccion del ",;
				"lugar de asignacion, de acuerdo ",;
				"con la tabla eSocial. ",;
				"Uso eSocial.",;
				"Regla:",;
				"No es necesario completar para ",;
				"lugares de asignacion ubicados en ",;
				"establecimiento de la propia empresa ",;
				"(matriz o sucursal), tampoco para ",;
				"embarcaciones y lugares de asignacion ",;
				"fuera del pais, es decir, cuando el ",;
				"tipo de Lugar de asignacion es igual ",;
				"a 01, 07, 10, 90. "}
	aHelpI:= {	"Enter the type of public area of the ",;
				"capacity, according to eSocial table.",;
				"eSocial usage.",;
				"Rule:",;
				"Does not need to be filled out for ",;
				"locations located in own company ",;
				"sites (headquarters or branch), or ",;
				"in boats and capacities out of the ",;
				"country, i.e. when type of capacity ",;
				"is equal to 01, 07, 10, 90."}
	PutSX1Help("P"+"CTT_LOGRTP",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Descrição do tipo de logradouro da ",;
				"lotação, conforme tabela eSocial.",;
				"Uso eSocial."}
	aHelpE:= {	"Descripcion del tipo de direccion ",;
				"del lugar de asignacion, de acuerdo ",;
				"con la tabla eSocial.",;
				"Uso eSocial."}
	aHelpI:= {	"Description of the type of public ",;
				"addres of the assignment, according ",;
				"to eSocial table.",;
				"eSocial usage."}
	PutSX1Help("P"+"CTT_LOGRTD",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe a descrição do logradouro da ",;
				"lotação.",;
				"Uso eSocial."}
	aHelpE:= {	"Informe la descripcion de la ",;
				"direccion del lugar de asignacion.",;
				"Uso eSocial."}
	aHelpI:= {	"Enter the description of the public ",;
				"area assignment.",;
				"eSocial usage."}
	PutSX1Help("P"+"CTT_LOGRDS",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe o número do logradouro da ",;
				"lotação.",;
				"Uso eSocial."}
	aHelpE:= {	"Informe el numero de la direccion del ",;
				"lugar de asignacion.",;
				"Uso eSocial."}
	aHelpI:= {	"Enter public area number of the ",;
				"assignment.",;
				"eSocial usage"}
	PutSX1Help("P"+"CTT_LOGRNR",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe o complemento do logradouro ",;
				"da lotação.",;
				"Uso eSocial."}
	aHelpE:= {	"Informe el complemento de la direccion",;
				"del lugar de asignacion.",;
				"Uso eSocial."}
	aHelpI:= {	"Enter public area complement of the ",;
				"assignment.",;
				"eSocial usage."}
	PutSX1Help("P"+"CTT_COMPL",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Nome do município do logradouro da ",;
				"Lotação.",;
				"Uso eSocial."}
	aHelpE:= {	"Nombre del municipio de la direccion ",;
				"del lugar de asignacion.",;
				"Uso eSocial. "}
	aHelpI:= {	"Public area city name of the ",;
				"assignment.",;
				"eSocial usage."}
	PutSX1Help("P"+"CTT_DCODMU",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe o código relativo ao FPAS ",;
				"da lotação, conforme tabela eSocial."}
	aHelpE:= {	"Informe el codigo relativo al FPAS ",;
				"del lugar de asignacion de acuerdo ",;
				"con la tabla eSocial."}
	aHelpI:= {	"Enter the code related to assignment ",;
				"FPAS according to eSocial table."}
	PutSX1Help("P"+"CTT_FPAS",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Descrição do código FPAS.",;
				"Uso eSocial."}
	aHelpE:= {	"Descripcion del codigo FPAS.",;
				"Uso eSocial."}
	aHelpI:= {	"FPAS code description.",;
				"eSocial usage."}
	PutSX1Help("P"+"CTT_DFPAS",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe o código de terceiros, ",;
				"conforme tabela eSocial."}
	aHelpE:= {	"Informe el codigo de terceros, de ",;
				"acuerdo con la tabla eSocial."}
	aHelpI:= {	"Enter third party code, according ",;
				"to eSocial table."}
	PutSX1Help("P"+"CTT_CODTER",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe o tipo de inscrição do ",;
				"contratante. Uso eSocial.",;
				"Regra: ",;
				"Preenchimento exclusivo para lotação ",;
				"com tipo igual a '03' Obra de ",;
				"Construção Civil (Empreitada Parcial ",;
				"ou Subempreitada).",;
				"Tipos Permitidos:",;
				"1-CNPJ",;
				"2-CPF"}
	aHelpE:= {	"Informe el tipo de inscripcion del ",;
				"contratante.",;
				"Uso eSocial.",;
				"Regla:",;
				"Rellenado exclusivo para lugar de ",;
				"asignacion con tipo igual a '03' ",;
				"Obra de Construccion Civil (Contrato de ",;
				"Obras Parcial o Subcontrato de obras).",;
				"Tipos permitidos:",;
				"1-RCPJ",;
				"2-RPF"}
	aHelpI:= {	"Enter type of registration from ",;
				"contracting party.",;
				"eSocial usage.",;
				"Rule:",;
				"Fill out exclusive for assignment ",;
				"with type equal to '03' Civil Construction ",;
				"Work (Partial Contract or Subcontract).",;
				"Allowed Types:",;
				"1-CNPJ",;
				"2-CPF  "}
	PutSX1Help("P"+"CTT_TPINCT",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe inscrição válida do ",;
				"contratante.",;
				"Uso eSocial."}
	aHelpE:= {	"Informe la inscripcion valida del ",;
				"contratante.",;
				"Uso eSocial."}
	aHelpI:= {	"Enter valid contracting party ",;
				"registration.",;
				"eSocial usage."}
	PutSX1Help("P"+"CTT_NRINCT",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe o tipo de inscrição do ",;
				"proprietário do CNO.",;
				"Uso eSocial.",;
				"Regra: ",;
				"Preenchimento exclusivo para lotação ",;
				"com tipo igual a '03' Obra de ",;
				"Construção Civil (Empreitada Parcial ",;
				"ou Subempreitada).",;
				"Tipos Permitidos:",;
				"1-CNPJ",;
				"2-CPF"}
	aHelpE:= {	"Informe el tipo de inscripcion del ",;
				"propietario del RNO (Registro ",;
				"Nacional de Obras).",;
				"Uso eSocial.",;
				"Regla:",;
				"Rellenado exclusivo para lugar de ",;
				"asignacion con tipo igual a '03' Obra ",;
				"de Construccion Civil (Contrato de ",;
				"Obras da Parcial o Subcontrato de ",;
				"obras).",;
				"Tipos permitidos:",;
				"1-RCPJ",;
				"2-RPF"}
	aHelpI:= {	"Enter type of registration from the ",;
				"CNO owner.",;
				"eSocial usage.",;
				"Rule:",;
				"Fill out exclusively fro assignment ",;
				"with type equal to '03' Civil ",;
				"Construction Work (Partial Contract ",;
				"or Subcontract).",;
				"Allowed Types:",;
				"1-CNPJ",;
				"2-CPF"}
	PutSX1Help("P"+"CTT_TPINPR",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe inscrição válida do ",;
				"proprietário do CNO.",;
				"Uso eSocial."}
	aHelpE:= {	"Informe la inscripcion valida del ",;
				"propietario del  RNO (Registro ",;
				"Nacional de Obras).",;
				"Uso eSocial."}
	aHelpI:= {	"Enter valid registration from CNO ",;
				"owner.",;
				"eSocial usage."}
	PutSX1Help("P"+"CTT_NRINPR",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Cadastro Nacional de Atividades ",;
				"Economicas ",;
				"Uso eSocial."}
	aHelpE:= {	"Registro Nacional de Actividades ",;
				"Economicas ",;
				"Uso eSocial."}
	aHelpI:= {	"National Register of Economic ",;
				"Activities ",;
				"eSocial usage."}
	PutSX1Help("P"+"CTT_CNAE",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Deve representar neste campo o valor ",;
				"do fator acidentário de prevenção. ",;
				"Uso eSocial."}
	aHelpE:= {	"En este campo, se debe representar el ",;
				"valor del factor accidentario de ",;
				"prevencion. ",;
				"Uso eSocial."}
	aHelpI:= {	"It indicates the value of the accident ",;
				"prevention factor. ",;
				"eSocial usage."}
	PutSX1Help("P"+"CTT_FAP",aHelpP,aHelpI,aHelpE,.T.)
	
	aHelpP:= {	"Deve representar neste campo o valor ",;
				"do Indice de Controle Patronal ",;
				"Uso eSocial."}
	aHelpE:= {	"En este campo, se debe representar el ",;
				"valor del Control de Empleador Índice ",;
				"Uso eSocial."}				
	aHelpI:= {	"It indicates the value of the Index ",;
				"Employer Control ",;
				"eSocial usage."}
	PutSX1Help("P"+"CTT_ICTPAT",aHelpP,aHelpI,aHelpE,.T.)
	
	aHelpP:= {	"Deve representar neste campo o percentual ",;
				"dos Riscos Ambientais de Trabalho ",;
				"Uso eSocial."}
	aHelpE:= {	"En este campo, se debe representar el ",;
				"porcentaje de los riesgos de trabajar ",;
				"Uso eSocial."}				
	aHelpI:= {	"It indicates the value of the percentage ",;
				"of the risks of working ",;
				"eSocial usage."}
	PutSX1Help("P"+"CTT_PERRAT",aHelpP,aHelpI,aHelpE,.T.)	


//#########################
//SR6
//#########################	
	aHelpP:= {	"Informe Tipo de Jornada.",;
				"Uso eSocial.",;
				"Opções disponíveis: ",;
				"00-Normal ",;
				"01-Escala 12x36",;
				"02-Escala 24x72",;
				"03-Turno de Revezamento",;
				"99-Outros"}
	
	aHelpE:= {	"Informe Tipo de Jornada.",;
				"Uso eSocial.",;
				"Opções disponíveis: ",;
				"00-Normal ",;
				"01-Escala 12x36",;
				"02-Escala 24x72",;
				"03-Turno de Revezamento",;
				"99-Outros"}
	
	aHelpI:= {	"Informe Tipo de Jornada.",;
				"Uso eSocial.",;
				"Opções disponíveis: ",;
				"00-Normal ",;
				"01-Escala 12x36",;
				"02-Escala 24x72",;
				"03-Turno de Revezamento",;
				"99-Outros"}
				
	PutSX1Help("P"+"R6_TPJORN",aHelpP,aHelpI,aHelpE,.T.)
	
	aHelpP:= {	"Informe a descrição do Tipo de Jornada.",;
				"Uso eSocial.",;
				"Regra: O preenchimento deste campo será ",;
				" obrigatório se o Tipo de Jornada for ",;
				"igual a 99."}
	
	aHelpE:= {	"Informe a descrição do Tipo de Jornada.",;
				"Uso eSocial.",;
				"Regra: O preenchimento deste campo será ",;
				" obrigatório se o Tipo de Jornada for ",;
				"igual a 99."}
	
	aHelpI:= {	"Informe a descrição do Tipo de Jornada.",;
				"Uso eSocial.",;
				"Regra: O preenchimento deste campo será ",;
				" obrigatório se o Tipo de Jornada for ",;
				"igual a 99."}
	PutSX1Help("P"+"R6_DTPJOR",aHelpP,aHelpI,aHelpE,.T.)

//SRG
aHelpP := {"Tipo de rescisão do diretor",;
			"Uso eSocial."}
aHelpE := {"Tipo de rescisão do diretor",;
			"Uso eSocial."}
aHelpI := {"Tipo de rescisão do diretor",;
			"Uso eSocial."}

PutSX1Help("P"+"RG_TPDIR",aHelpP,aHelpI,aHelpE,.T.)


aHelpP:= {	"Informar se o contrato de trabalho é a  ",;
			"tempo parcial (jornada de trabalho).    ",;
			"Campo Utilizado no Homolognet."}
aHelpE:= {	"Informar se o contrato de trabalho é a  ",;
			"tempo parcial (jornada de trabalho).    ",;
			"Campo Utilizado no Homolognet."}
aHelpI:= {	"Informar se o contrato de trabalho é a  ",;
			"tempo parcial (jornada de trabalho).    ",;
			"Campo Utilizado no Homolognet."}
PutSX1Help("P"+"RA_HOPARC",aHelpP,aHelpI,aHelpE)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³fHlpFas1_1³ Autor ³ Glaucia Messina       ³ Data ³ 31/01/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Atualizacao de help de tabelas especificas Fase 1.1        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ eSocial - Uso Exclusivo Pais Brasil                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function fHlpFas1_1()

	//#########################
	//RAE
	//#########################

	aHelpP:= {	"Informe a filial do sistema. "}
	aHelpE:= {	"Informe la sucursal del Sistema." }
	aHelpI:= {	"Enter System Branch." }
	PutSX1Help("P"+"RAE_FILIAL",aHelpP,aHelpI,aHelpE)

	aHelpP:= {	"Informe a matrícula do funcionário."}
	aHelpE:= {	"Informe la Matricula del Empleado." }
	aHelpI:= {	"Enter the Employee Registration." }
	PutSX1Help("P"+"RAE_MAT",aHelpP,aHelpI,aHelpE)

	aHelpP:= {	"Sequencia por data e tipo do fato ",;
				"relevante da vida laboral do  ",;
				"funcionário."}

	aHelpE:= {	"Secuencia por fecha y tipo de ",;
			 	"hecho relevante de la vida" ,;
			  	"laboral del empleado." }

	aHelpI:= {	"Sequence per date and type of ",;
			 	"relevant fact of employee ",;
			 	"working life." }

	PutSX1Help("P"+"RAE_SEQ",aHelpP,aHelpI,aHelpE)

	aHelpP:= {	"Informe a data de ocorrência e ",;
				"registro do fato relevante da vida ",;
				"laboral do funcionário."}
	aHelpE:= {	"Informe la fecha de ocurrencia ",;
			 	"y registro del hecho relevante de ",;
			  	"la vida laboral del empleado." }

	aHelpI:= {	"Enter the event date and register ",;
			 	"of the relevant fact of employee ",;
			 	"working life." }
	PutSX1Help("P"+"RAE_DATA",aHelpP,aHelpI,aHelpE)

	aHelpP:= {	"Informe o código do tipo do fato ",;
				"relevante da vida laboral do ",;
				"funcionário, conforme conteúdo ",;
				"da tabela S051 - TIPOS FATOS ",;
				"RELEVANTES"}

	aHelpE:= {	"Informe el codigo del tipo del hecho ",;
			 	"relevante de la vida laboral del empleado, ",;
			 	"de acuerdo con el contenido de la tabla ",;
			 	"S051 - TIPOS HECHOS RELEVANTES."}

	aHelpI:= {	"Enter the type code of the relevant fact ",;
			 	"of the employee working life, according to ",;
			 	"content from table S051 ? RELEVANT FACT TYPES."}

	PutSX1Help("P"+"RAE_COD",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Descrição do código do tipo do fato ",;
				"relevante da vida laboral do ",;
				"funcionário, conforme conteúdo ",;
				"da tabela S051 - TIPOS FATOS ",;
				"RELEVANTES"}

	aHelpE:= {	"Descripcion del codigo del tipo de ",;
			 	"hecho relevante de la vida laboral ",;
			 	"del empleado, de acuerdo con el ",;
			 	"contenido de la tabla S051 - TIPOS",;
			 	"DE HECHOS RELEVANTES."}

	aHelpI:= {	"Description of the code of relevant ",;
			 	"fact type of employee working life, ",;
			 	"according to the content of the ",;
			 	"table S051 - RELEVANT FACT TYPES."}

	PutSX1Help("P"+"RAE_CDESCR",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Esta descrição é de preenchimento ",;
				"obrigatório e deverá possuir mais de",;
				"dez (10) caracteres." }
	aHelpE:= {	"Esta descripcion es de rellenado",;
				"obligatorio y debera tener mas de",;
				"diez (10) caracteres."}
	aHelpI:= {	"The completion of this description",;
				"is mandatory and must have 10 ",;
				"characters."}

	PutSX1Help("S"+"RAE_DESC",aHelpP,aHelpI,aHelpE,.T.)

	//#########################
	//RFU
	//#########################
		        
	aHelpP	:= 	{"Insira a filial do sistema              "}
	aHelpI  :=  {"Add system branch                       "}
	aHelpE  :=  {"Inserte la sucursal del sistema.        "}
	PutSX1Help( "P"+"RFU_FILIAL",aHelpP,aHelpI,aHelpE )
		        
	aHelpP	:= 	{"Insira o código do Evento no eSocial    "}
	aHelpI  :=  {"Add Event code on eSocial               "}
	aHelpE  :=  {"Inserte el codigo del Evento en el      ",;
				 "eSocial.                                "}
	PutSX1Help( "P"+"RFU_CODEVE",aHelpP,aHelpI,aHelpE ) 
		        
	aHelpP	:= 	{"Insira o nome do Evento no eSocial      "}
	aHelpI  :=  {"Add Event name on eSocial               "}
	aHelpE  :=  {"Inserte el nombre del Evento en el      ",;
				 "eSocial.                                "}
	PutSX1Help( "P"+"RFU_EVENTO",aHelpP,aHelpI,aHelpE ) 
		        
	aHelpP	:= 	{"Insira apenas a última data e hora em   ",;
				 "que o evento foi enviado para o TAF.    ",;
				 "No formato:                             ",;
				 "DD/MM/AAAA HH:MM:SS                     "}
	aHelpI  :=  {"Add only the last date and time the     ",;
	 			 "event was sent to TAF.                  ",;
	 			 "Format:                                 ",;
	 			 "DD/MM/AAAA HH:MM:SS                     "}
	aHelpE  :=  {"Inserte solamente la ultima fecha y hora",;
	 			 "en que se envio el evento al TAF.       ",;
	 			 "En el formato:						  ",;
	 			 "DD/MM/AAAA HH:MM:SS                     "}
	PutSX1Help( "P"+"RFU_ULDTEN",aHelpP,aHelpI,aHelpE ) 
		        
	aHelpP	:= 	{"Campo especifico de controle da rotina  ",;
			     "interna Markbrowse                      "}
	aHelpI  :=  {"Specific Markbrowse internal routine    ",;
	 			 "control field                           "}
	aHelpE  :=  {"Campo específico del control de la      ",;
	 			 "rutina interna Markbrowse.              "}
	PutSX1Help( "P"+"RFU_OK",aHelpP,aHelpI,aHelpE )	
		        

	
	//#########################
	//RFZ
	//#########################
	
   	aHelpP:= {	"Informe a filial do sistema. "}
	aHelpE:= {	"Informe la sucursal del Sistema." }
	aHelpI:= {	"Enter System Branch." }
	PutSX1Help( "P"+"RFZ_FILIAL",aHelpP,aHelpI,aHelpE, .T. )
	
	aHelpP:= {	"Informe a matrícula do funcionário."}
	aHelpE:= {	"Informe la Matricula del Empleado." }
	aHelpI:= {	"Enter the Employee Registration." }
	PutSX1Help( "P"+"RFZ_MAT",aHelpP,aHelpI,aHelpE, .T. )	
	
	//#########################
	//RC6
	//#########################	
	aHelpP:= {	"Informe Tipo de Jornada.",;
				"Uso eSocial.",;
				"Opções disponíveis: ",;
				"00-Normal ",;
				"01-Escala 12x36",;
				"02-Escala 24x72",;
				"03-Turno de Revezamento",;
				"99-Outros"}
	
	aHelpE:= {	"Informe Tipo de Jornada.",;
				"Uso eSocial.",;
				"Opções disponíveis: ",;
				"00-Normal ",;
				"01-Escala 12x36",;
				"02-Escala 24x72",;
				"03-Turno de Revezamento",;
				"99-Outros"}
	
	aHelpI:= {	"Informe Tipo de Jornada.",;
				"Uso eSocial.",;
				"Opções disponíveis: ",;
				"00-Normal ",;
				"01-Escala 12x36",;
				"02-Escala 24x72",;
				"03-Turno de Revezamento",;
				"99-Outros"}
				
	PutSX1Help("P"+"R6_TPJORN",aHelpP,aHelpI,aHelpE,.T.)
	
	aHelpP:= {	"Informe a descrição do Tipo de Jornada.",;
				"Uso eSocial.",;
				"Regra: O preenchimento deste campo será ",;
				" obrigatório se o Tipo de Jornada for ",;
				"igual a 99."}
	
	aHelpE:= {	"Informe a descrição do Tipo de Jornada.",;
				"Uso eSocial.",;
				"Regra: O preenchimento deste campo será ",;
				" obrigatório se o Tipo de Jornada for ",;
				"igual a 99."}
	
	aHelpI:= {	"Informe a descrição do Tipo de Jornada.",;
				"Uso eSocial.",;
				"Regra: O preenchimento deste campo será ",;
				" obrigatório se o Tipo de Jornada for ",;
				"igual a 99."}
	PutSX1Help("P"+"R6_DTPJOR",aHelpP,aHelpI,aHelpE,.T.)
	
	//#########################
	//CTT
	//#########################
	
	aHelpP:= {	"Informe o código correspondente ao ",;
				"tipo de lotação, conforme tabela ",;
				"eSocial.",;
				"Uso eSocial."}
	aHelpE:= {	"Informe el codigo que corresponde al",;
				"tipo de lugar de asignacion, segun la",;
				"tabla eSocial.",;
				"Uso eSocial."}
	aHelpI:= {	"Enter the corresponding code to the ",;
				"type of assignment, according to the",;
				"eSocial Table.",;
				"eSocial usage."}
	PutSX1Help("P"+"CTT_TPLOT",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Descrição do código correspondente ",;
				"ao tipo de lotação, conforme tabela ",;
				"eSocial.",;
				"Uso eSocial." }
	aHelpE:= {	"Descripcion del codigo que ",;
				"corresponde al tipo de lugar de ",;
				"asignacion, de acuerdo con la tabla ",;
				"eSocial.",;
				"Uso eSocial."}
	aHelpI:= {	"Description of the code corresponding ",;
				"the capacity type, according to the ",;
				"eSocial table.",;
				"eSocial usage."}
	PutSX1Help("P"+"CTT_DTPLO",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe o tipo de inscrição do ",;
				"estabelecimento ao qual está ",;
				"vinculada a lotação, conforme tabela ",;
				"eSocial.",;
				"Regra: ",;
				"Este campo não deverá ser preenchido ",;
				"se Tipo de Lotação for igual a 07,",;
				"10 ou 90."}
	aHelpE:= {	"Informe el tipo de inscripcion del ",;
				"establecimiento a que se vincula el ",;
				"lugar de asignacion, de acuerdo con ",;
				"la tabla eSocial.",;
				"Regla:",;
				"No se debera completar este campo si ",;
				"el Tipo de lugar de asignacion es ",;
				"igual a 07, 10 o 90."}
	aHelpI:= {	"Enter the type of registration of ",;
				"the establishment to which the ",;
				"capacity is connected to, according ",;
				"to the eSocial table. ",;
				"Rule:",;
				"This field cannot be filled out if ",;
				"Capacity Type equals 07, 10 or 90."}
	PutSX1Help("P"+"CTT_TIPO2",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe o número de Inscrição do ",;
				"Estabelecimento (CNPJ, CNO, CAEPF) ",;
				"associado a lotação. ",;
				"Uso eSocial."}
	aHelpE:= {	"Informe el numero de Inscripcion del ",;
				"Establecimiento (RCPJ, CNO, CAEPF) ",;
				"asociado al lugar de asignacion.  ",;
				"Uso eSocial. "}
	aHelpI:= {	"Enter the Site Registration number",;
				"(CNPJ, CNO, CAEPF) associated to ",;
				"the capacity.",;
				"eSocial usage."}
	PutSX1Help("P"+"CTT_CEI2",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe o tipo de logradouro da ",;
				"lotação, conforme tabela eSocial. ",;
				"Uso eSocial.",;
				"Regra: ",;
				"Não precisa ser preenchido para ",;
				"lotações localizadas em ",;
				"estabelecimento da própria empresa ",;
				"(matriz ou filial), nem para ",;
				"embarcações e lotações fora do país, ",;
				"ou seja, quando o tipo da Lotação for ",;
				"igual a 01, 07, 10, 90."}
	aHelpE:= {	"Informe el tipo de direccion del ",;
				"lugar de asignacion, de acuerdo ",;
				"con la tabla eSocial. ",;
				"Uso eSocial.",;
				"Regla:",;
				"No es necesario completar para ",;
				"lugares de asignacion ubicados en ",;
				"establecimiento de la propia empresa ",;
				"(matriz o sucursal), tampoco para ",;
				"embarcaciones y lugares de asignacion ",;
				"fuera del pais, es decir, cuando el ",;
				"tipo de Lugar de asignacion es igual ",;
				"a 01, 07, 10, 90. "}
	aHelpI:= {	"Enter the type of public area of the ",;
				"capacity, according to eSocial table.",;
				"eSocial usage.",;
				"Rule:",;
				"Does not need to be filled out for ",;
				"locations located in own company ",;
				"sites (headquarters or branch), or ",;
				"in boats and capacities out of the ",;
				"country, i.e. when type of capacity ",;
				"is equal to 01, 07, 10, 90."}
	PutSX1Help("P"+"CTT_LOGRTP",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Descrição do tipo de logradouro da ",;
				"lotação, conforme tabela eSocial.",;
				"Uso eSocial."}
	aHelpE:= {	"Descripcion del tipo de direccion ",;
				"del lugar de asignacion, de acuerdo ",;
				"con la tabla eSocial.",;
				"Uso eSocial."}
	aHelpI:= {	"Description of the type of public ",;
				"addres of the assignment, according ",;
				"to eSocial table.",;
				"eSocial usage."}
	PutSX1Help("P"+"CTT_LOGRTD",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe a descrição do logradouro da ",;
				"lotação.",;
				"Uso eSocial."}
	aHelpE:= {	"Informe la descripcion de la ",;
				"direccion del lugar de asignacion.",;
				"Uso eSocial."}
	aHelpI:= {	"Enter the description of the public ",;
				"area assignment.",;
				"eSocial usage."}
	PutSX1Help("P"+"CTT_LOGRDS",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe o número do logradouro da ",;
				"lotação.",;
				"Uso eSocial."}
	aHelpE:= {	"Informe el numero de la direccion del ",;
				"lugar de asignacion.",;
				"Uso eSocial."}
	aHelpI:= {	"Enter public area number of the ",;
				"assignment.",;
				"eSocial usage"}
	PutSX1Help("P"+"CTT_LOGRNR",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe o complemento do logradouro ",;
				"da lotação.",;
				"Uso eSocial."}
	aHelpE:= {	"Informe el complemento de la direccion",;
				"del lugar de asignacion.",;
				"Uso eSocial."}
	aHelpI:= {	"Enter public area complement of the ",;
				"assignment.",;
				"eSocial usage."}
	PutSX1Help("P"+"CTT_COMPL",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Nome do município do logradouro da ",;
				"Lotação.",;
				"Uso eSocial."}
	aHelpE:= {	"Nombre del municipio de la direccion ",;
				"del lugar de asignacion.",;
				"Uso eSocial. "}
	aHelpI:= {	"Public area city name of the ",;
				"assignment.",;
				"eSocial usage."}
	PutSX1Help("P"+"CTT_DCODMU",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe o código relativo ao FPAS ",;
				"da lotação, conforme tabela eSocial."}
	aHelpE:= {	"Informe el codigo relativo al FPAS ",;
				"del lugar de asignacion de acuerdo ",;
				"con la tabla eSocial."}
	aHelpI:= {	"Enter the code related to assignment ",;
				"FPAS according to eSocial table."}
	PutSX1Help("P"+"CTT_FPAS",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Descrição do código FPAS.",;
				"Uso eSocial."}
	aHelpE:= {	"Descripcion del codigo FPAS.",;
				"Uso eSocial."}
	aHelpI:= {	"FPAS code description.",;
				"eSocial usage."}
	PutSX1Help("P"+"CTT_DFPAS",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe o código de terceiros, ",;
				"conforme tabela eSocial."}
	aHelpE:= {	"Informe el codigo de terceros, de ",;
				"acuerdo con la tabla eSocial."}
	aHelpI:= {	"Enter third party code, according ",;
				"to eSocial table."}
	PutSX1Help("P"+"CTT_CODTER",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe o tipo de inscrição do ",;
				"contratante. Uso eSocial.",;
				"Regra: ",;
				"Preenchimento exclusivo para lotação ",;
				"com tipo igual a '03' Obra de ",;
				"Construção Civil (Empreitada Parcial ",;
				"ou Subempreitada).",;
				"Tipos Permitidos:",;
				"1-CNPJ",;
				"2-CPF"}
	aHelpE:= {	"Informe el tipo de inscripcion del ",;
				"contratante.",;
				"Uso eSocial.",;
				"Regla:",;
				"Rellenado exclusivo para lugar de ",;
				"asignacion con tipo igual a '03' ",;
				"Obra de Construccion Civil (Contrato de ",;
				"Obras Parcial o Subcontrato de obras).",;
				"Tipos permitidos:",;
				"1-RCPJ",;
				"2-RPF"}
	aHelpI:= {	"Enter type of registration from ",;
				"contracting party.",;
				"eSocial usage.",;
				"Rule:",;
				"Fill out exclusive for assignment ",;
				"with type equal to '03' Civil Construction ",;
				"Work (Partial Contract or Subcontract).",;
				"Allowed Types:",;
				"1-CNPJ",;
				"2-CPF  "}
	PutSX1Help("P"+"CTT_TPINCT",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe inscrição válida do ",;
				"contratante.",;
				"Uso eSocial."}
	aHelpE:= {	"Informe la inscripcion valida del ",;
				"contratante.",;
				"Uso eSocial."}
	aHelpI:= {	"Enter valid contracting party ",;
				"registration.",;
				"eSocial usage."}
	PutSX1Help("P"+"CTT_NRINCT",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe o tipo de inscrição do ",;
				"proprietário do CNO.",;
				"Uso eSocial.",;
				"Regra: ",;
				"Preenchimento exclusivo para lotação ",;
				"com tipo igual a '03' Obra de ",;
				"Construção Civil (Empreitada Parcial ",;
				"ou Subempreitada).",;
				"Tipos Permitidos:",;
				"1-CNPJ",;
				"2-CPF"}
	aHelpE:= {	"Informe el tipo de inscripcion del ",;
				"propietario del RNO (Registro ",;
				"Nacional de Obras).",;
				"Uso eSocial.",;
				"Regla:",;
				"Rellenado exclusivo para lugar de ",;
				"asignacion con tipo igual a '03' Obra ",;
				"de Construccion Civil (Contrato de ",;
				"Obras da Parcial o Subcontrato de ",;
				"obras).",;
				"Tipos permitidos:",;
				"1-RCPJ",;
				"2-RPF"}
	aHelpI:= {	"Enter type of registration from the ",;
				"CNO owner.",;
				"eSocial usage.",;
				"Rule:",;
				"Fill out exclusively fro assignment ",;
				"with type equal to '03' Civil ",;
				"Construction Work (Partial Contract ",;
				"or Subcontract).",;
				"Allowed Types:",;
				"1-CNPJ",;
				"2-CPF"}
	PutSX1Help("P"+"CTT_TPINPR",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe inscrição válida do ",;
				"proprietário do CNO.",;
				"Uso eSocial."}
	aHelpE:= {	"Informe la inscripcion valida del ",;
				"propietario del  RNO (Registro ",;
				"Nacional de Obras).",;
				"Uso eSocial."}
	aHelpI:= {	"Enter valid registration from CNO ",;
				"owner.",;
				"eSocial usage."}
	PutSX1Help("P"+"CTT_NRINPR",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Cadastro Nacional de Atividades ",;
				"Economicas ",;
				"Uso eSocial."}
	aHelpE:= {	"Registro Nacional de Actividades ",;
				"Economicas ",;
				"Uso eSocial."}
	aHelpI:= {	"National Register of Economic ",;
				"Activities ",;
				"eSocial usage."}
	PutSX1Help("P"+"CTT_CNAE",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Deve representar neste campo o valor ",;
				"do fator acidentário de prevenção. ",;
				"Uso eSocial."}
	aHelpE:= {	"En este campo, se debe representar el ",;
				"valor del factor accidentario de ",;
				"prevencion. ",;
				"Uso eSocial."}
	aHelpI:= {	"It indicates the value of the accident ",;
				"prevention factor. ",;
				"eSocial usage."}
	PutSX1Help("P"+"CTT_FAP",aHelpP,aHelpI,aHelpE,.T.)
	
	aHelpP:= {	"Deve representar neste campo o valor ",;
				"do Indice de Controle Patronal ",;
				"Uso eSocial."}
	aHelpE:= {	"En este campo, se debe representar el ",;
				"valor del Control de Empleador Índice ",;
				"Uso eSocial."}				
	aHelpI:= {	"It indicates the value of the Index ",;
				"Employer Control ",;
				"eSocial usage."}
	PutSX1Help("P"+"CTT_ICTPAT",aHelpP,aHelpI,aHelpE,.T.)
	
	aHelpP:= {	"Deve representar neste campo o percentual ",;
				"dos Riscos Ambientais de Trabalho ",;
				"Uso eSocial."}
	aHelpE:= {	"En este campo, se debe representar el ",;
				"porcentaje de los riesgos de trabajar ",;
				"Uso eSocial."}				
	aHelpI:= {	"It indicates the value of the percentage ",;
				"of the risks of working ",;
				"eSocial usage."}
	PutSX1Help("P"+"CTT_PERRAT",aHelpP,aHelpI,aHelpE,.T.)	
	
	//#########################
	//RAW
	//#########################
	aHelpP:= {	"Informe a Filial."}
	aHelpE:= {	"Informe el codigo de la Sucursal."}
	aHelpI:= {	"Enter branch code. "}
	PutSX1Help("P"+"RAW_FILIAL",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe a matrícula do funcionário."}
	aHelpE:= {	"Informe la matricula del empleado."}
	aHelpI:= {	"Enter employee registration number."}
	PutSX1Help("P"+"RAW_MAT",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"O período de apuração do Múltiplo",;
				"Vínculo do funcionário. Este campo",;
				"será auto preenchido a partir do",;
				"conteúdo do parâmetro MV_FOLMES",;
				"(AAAAMM). Uso eSocial."}
	aHelpE:= {	"El periodo de calculo de Multiple ",;
				"Vinculo de empleado. Este campo se ",;
				"rellena con el contenido del ",;
				"parametro MV_FOLMES (AAAAMM). ",;
				"Uso eSocial. "}
	aHelpI:= {	"The calculation period of the ",;
				"employee multiple link. This field ",;
				"will be automatically completed ",;
				"with the content of parameter ",;
				"MV_FOLMES (AAAAMM). ",;
				"eSocial Usage."}
	PutSX1Help("P"+"RAW_FOLMES",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe o tipo de recolhimento do ",;
				"funcionário. Uso eSocial ",;
				"                             ",;
				"Opções disponíveis:",;
				"1 - Contribuição Descontada pelo ",;
				"empregador declarante;",;
				"                             ",;
				"2 - Contribuição descontada por outra",;
				"empresa ou recolhida pelo próprio ",;
				"trabalhador sobre  valor inferior ao",;
				"limite máximo do salário de ",;
				"contribuição;",;
				"                             ",;
				"3 - Contribuição sobre o limite máximo",;
				"de salário de contribuição  já ",;
				"descontada/recolhida em outras ",;
				"empresas."}

	aHelpE:= {	"Informe el tipo de cobro del empleado.",;
				"Uso eSocial.",;
				"Opciones disponibles:",;
				"1=Contribucion descontada por el ",;
				"empleador declarante ",;
				"2=Contribucion descontada por otra(s) ",;
				"empresa(s) o recogida por el propio ",;
				"trabajador sobre valor inferior al ",;
				"limite maximo del sueldo de ",;
				"contribucion ",;
				"3= Contribucion sobre limite maximo ",;
				"de sueldo de contribucion ya ",;
				"descontada/recogida en otra(s) ",;
				"empresa(s)."}
	aHelpI:= {	"Enter employee collection type. ",;
				"eSocial Usage. ",;
				"Available options: ",;
				"1=Contribution discounted by the ",;
				"declarant employer ",;
				"2=Contribution discounter by other ",;
				"company or collected by the employee ",;
				"on value lower than the contribution ",;
				"salary maximum limit ",;
				"3= Contribution on the maximum limit ",;
				"of the contribution salary already ",;
				"discounted/collected in other ",;
				"company(ies). "}
	PutSX1Help("P"+"RAW_TPREC",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe o Tipo de Folha de Pagamento",;
				"que o Múltiplo Vínculo será informado.",;
				"Uso eSocial.",;
				"1-Folha de Pagamento Mensal",;
				"2-Folha do Décimo Terceiro Salário"}
	aHelpE:= {	"Informe el Tipo de Planilla de ",;
				"haberes que el Multiple Vinculo ",;
				"se considerara. ",;
				"Uso eSocial.",;
				"1= Planilla de haberes Mensual ",;
				"2= Planilla de Aguinaldo "}
	aHelpI:= {	"Enter the type of payroll that the ",;
				"multiple link will be entered. ",;
				"eSocial Usage. ",;
				"1= Monthly Payroll ",;
				"2= Year-end Bonus Payroll "}
	PutSX1Help("P"+"RAW_TPFOL",aHelpP,aHelpI,aHelpE,.T.)
	
	//#########################
	//RAZ
	//#########################
	
	aHelpP:= {	"Informe a Filial."}
	aHelpE:= {	"Informe el codigo de la Sucursal."}
	aHelpI:= {	"Enter branch code. "}
	PutSX1Help("P"+"RAZ_FILIAL",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe a matrícula do funcionário."}
	aHelpE:= {	"Informe la matricula del empleado."}
	aHelpI:= {	"Enter employee registration number."}
	PutSX1Help("P"+"RAZ_MAT",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"O período de apuração do Múltiplo",;
				"Vínculo do funcionário. Este campo",;
				"será auto preenchido a partir do",;
				"conteúdo do parâmetro MV_FOLMES",;
				"(AAAAMM). Uso eSocial."}
	aHelpE:= {	"El periodo de calculo de Multiple ",;
				"Vinculo de empleado. Este campo se ",;
				"rellena automaticamente, con el ",;
				"contenido del parametro MV_FOLMES ",;
				"(AAAAMM). ",;
				"Uso eSocial."}
	aHelpI:= {	"The calculation period of the ",;
				"employee multiple link. This ",;
				"field will be automatically ",;
				"completed with the content of ",;
				"parameter MV_FOLMES (AAAAMM). ",;
				"eSocial Usage."}
	PutSX1Help("P"+"RAZ_FOLMES",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe o Tipo de Folha de Pagamento",;
				"que o Múltiplo Vínculo será informado.",;
				"Uso eSocial.",;
				"1-Folha de Pagamento Mensal",;
				"2-Folha do Décimo Terceiro Salário"}
	aHelpE:= {	"Informe el Tipo de Planilla de ",;
				"haberes que el Multiple Vinculo ",;
				"se considerara. ",;
				"Uso eSocial. "}
	aHelpI:= {	"Enter the type of payroll that ",;
				"the multiple link will be entered. ",;
				"eSocial Usage."}
	PutSX1Help("P"+"RAZ_TPFOL",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe o tipo de inscrição da ",;
				"empresa referente ao Múltiplo ",;
				"Vínculo. Uso eSocial.",;
				"Tipos de incrições permitidas:",;
				"1 - CNPJ",;
				"2 - CPF"}
	aHelpE:= {	"Informe el tipo de inscripcion de la",;
				"empresa referente al Multiple Vínculo.",;
				"Uso eSocial.",;
				"Tipos de incripciones permitidas:",;
				"1-RCPJ",;
				"2-RCPF"}
	aHelpI:= {	"Enter the type of company ",;
				"registration with reference to ",;
				"Multiple Link. ",;
				"eSocial Usage: ",;
				"Types of allowed registrations: ",;
				"1 - CNPJ ",;
				"2 - CPF "}
	PutSX1Help("P"+"RAZ_TPINS",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe o número da  inscrição da ",;
				"outra empresa sendo, caso seja CNPJ ",;
				"a raiz do mesmo não deve ser igual ",;
				"ao CNPJ do empregador, caso seja CPF ",;
				"deve ser igual ao CPF do funcionário.",;
				"Uso eSocial."}
	aHelpE:= {	"Informe el numero de inscripcion de ",;
				"otra empresa siendo, cuando sea RFC ",;
				"la raiz del mismo no debe ser igual ",;
				"al RFC del empleador (SIGAMAT.EMP), ",;
				"cuando sea CPF debe ser igual al RFC ",;
				"del empleado.",;
				"Uso eSocial."}
	aHelpI:= {	"Enter the registration number of ",;
				"other company, in case it is CNPJ,",;
				"its root cannot be equal to the ",;
				"employer CNPJ (SIGAMAT.EMP), if it is ",;
				"CPF, it must be equal to the employee ",;
				"CPF.",;
				"Use eSocial."}
	PutSX1Help("P"+"RAZ_INSCR",aHelpP,aHelpI,aHelpE,.T.)

	aHelpP:= {	"Informe o valor da remuneração ",;
				"recebida pelo trabalhador na outra ",;
				"empresa/atividade, sobre a qual houve ",;
				"desconto/recolhimento da contribuição ",;
				"do segurado. ",;
				"Regra eSocial: Só será permito valor ",;
				"igual a ZERO, somente quando Tipo de ",;
				"Recolhimento igual a 3."}
	aHelpE:= {	"Informe el valor de remuneracion ",;
				"recibida por el trabajador en la otra ",;
				"empresa/actividad, sobre la que hubo ",;
				"descuento/cobro de contribucion del ",;
				"asegurado. ",;
				"Regla eSocial: Solo se permite valor ",;
				"igual a CERO, solo cuando Tipo de ",;
				"Cobro sea igual a 3."}
	aHelpI:= {	"Enter the amount of remuneration ",;
				"received by the worker on the other ",;
				"company/activity on which there was ",;
				"discount/collection of employee ",;
				"contribution. ",;
				"eSocial Rule: It will only be allowed ",;
				"value equal to ZERO when the type of ",;
				"collection equals 3."}
	PutSX1Help("P"+"RAZ_VALOR",aHelpP,aHelpI,aHelpE,.T.)
	
	//#########################
	//RBW
	//#########################
	
	aHelpP:= {	"Informe a Filial."}
	aHelpE:= {	"Informe el codigo de la Sucursal."}
	aHelpI:= {	"Enter branch code."}
	PutSX1Help("P"+"RBW_FILIAL",aHelpP,aHelpI,aHelpE,.T.)
	
	aHelpP:= {	"Informe a matrícula do funcionário."}
	aHelpE:= {	"Informe la matricula del empleado."}
	aHelpI:= {	"Enter employee registration number."}
	PutSX1Help("P"+"RBW_MAT",aHelpP,aHelpI,aHelpE,.T.)
	
	aHelpP:= {	"Informe o Motivo da contratação: ",;
				"1= Necessidade transitória de ",;
				"substituição de seu pessoal regular; ",;
				"2=Acréscimo extraordinário de serviços.",;				
				"Uso eSocial."}
	aHelpE:= {	"Introduzca el motivo de la contratación ",;
				"de: 1= Necesidad temporal para el ",;
				"reemplazo su personal de plantilla; ",;
				"2= Aumento extraordinario en los ",;				
				"servicios.",;
				"Uso eSocial."}
	aHelpI:= {	"Enter the reason for hiring the: ",;
				"1= Temporary need for replacement ",;
				"its regular staff;",;
				"2= Extraordinary increase in services. ",;
				"eSocial Usage. "}								
	PutSX1Help("P"+"RBW_MOTIVO",aHelpP,aHelpI,aHelpE,.T.)  
	
	aHelpP:= {	"Informe a matrícula do funcionário ",;
				"substituído.",;
				"Uso eSocial."}
	aHelpE:= {	"Informe la matricula del empleado ",;
				"substituido.",;
				"Uso eSocial."}
	aHelpI:= {	"Enter employee registration number ",;
				"substituted.",;
			    "eSocial Usage. "}
	PutSX1Help("P"+"RBW_MATSUB",aHelpP,aHelpI,aHelpE,.T.)         
	
	aHelpP:= {	"Informe o cpf do funcionário ",;
				"substituído.",;
				"Uso eSocial."}
	aHelpE:= {	"Informe el cpf del empleado ",;
				"substituido.",;
				"Uso eSocial."}
	aHelpI:= {	"Enter employee cpf number substituted.",;
			    "eSocial Usage. "}
	PutSX1Help("P"+"RBW_CPFSUB",aHelpP,aHelpI,aHelpE,.T.)
	
	aHelpP	:= 	{"Informar Tipo Ônus da Remuneração  ",;
    			 "no Mandato Sindical do trabalhador: ",;
    			 "1=Ônus Empregador; ",;
    			 "2=Ônus Sindicato ",;
    			 "3=Dif.Salarial paga pelo Sindicato.",;
    			 "Uso eSocial."}
	aHelpI	:= 	{"Informar Tipo Ônus da Remuneração  ",;
    			 "no Mandato Sindical do trabalhador: ",;
    			 "1=Ônus Empregador; ",;
    			 "2=Ônus Sindicato ",;
    			 "3=Dif.Salarial paga pelo Sindicato.",;
    			 "Uso eSocial."}
	aHelpE  :=  {"Informar Tipo Ônus da Remuneração  ",;
    			 "no Mandato Sindical do trabalhador: ",;
    			 "1=Ônus Empregador; ",;
    			 "2=Ônus Sindicato ",;
    			 "3=Dif.Salarial paga pelo Sindicato.",;
    			 "Uso eSocial."}
    PutSX1Help( "P"+"R8_TPSIND",aHelpP,aHelpI,aHelpE ,.T.)

    aHelpP	:= 	{"Informar Tipo Ônus da Cessão  ",;
    			 "do trabalhador: ",;
    			 "1=ônus do Cedente; ",;
    			 "2=ônus do Cessionário;  ",;
    			 "3=ônus do Cedente e Cessionário.",;
    			 "Uso eSocial."}
    aHelpI  :=  {"Informar Tipo Ônus da Cessão  ",;
    			 "do trabalhador: ",;
    			 "1=ônus do Cedente ",;
    			 "2=ônus do Cessionário  ",;
    			 "3=ônus do Cedente e Cessionário,",;
    			 "Uso eSocial."}
    aHelpE  :=  {"Informar Tipo Ônus da Cessão  ",;
    			 "do trabalhador: ",;
    			 "1=ônus do Cedente ",;
    			 "2=ônus do Cessionário  ",;
    			 "3=ônus do Cedente e Cessionário.",;
    			 "Uso eSocial."}
    PutSX1Help( "P"+"R8_TPCES",aHelpP,aHelpI,aHelpE,.T. )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³fHlF11Cor ³ Autor ³ Glaucia Messina       ³ Data ³ 17/02/14  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Atualizacao de help de tabelas especificas Fase 1.1 Correcao³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ eSocial - Uso Exclusivo Pais Brasil                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function fHlF11Cor()
Local aHelpPor:= {}
Local aHelpIng:= {}
Local aHelpEsp:= {}

	aHelpP	:= 	{"Selecione o Tipo de Classificação ",;
    			 "do Estrangeiro ",;
    			 "Uso eSocial."}
	aHelpI	:= 	{"Selecione o Tipo de Classificação ",;
    			 "do Estrangeiro ",;
    			 "Uso eSocial."}
	aHelpE	:= 	{"Selecione o Tipo de Classificação ",;
    			 "do Estrangeiro ",;
    			 "Uso eSocial."}
    PutSX1Help( "P"+"RA_CLASEST",aHelpP,aHelpI,aHelpE )


	aHelpPor:={'Informar o código do motivo de ',;
				'desligamento conforme abaixo: ',;
				'01-Rescisão com justa causa, por ',; 
				'iniciativa do empregador; ',;
				'02-Rescisão sem justa causa, por ',;
				'iniciativa iniciativa do empregador',;
				'03-Rescisão antecipada do contrato a ',;
				'termo; ',;
				'04-Rescisão por culpa recíproca ou ',;
				'força maior; ',;
				'05-Rescisão por término do contrato ',; 
				'a termo; ',;
				'06-Rescisão sem justa causa do ',; 
				'contrato de trabalho do empregado ',; 
				'doméstico, por iniciativa do empregador; ',;
				'07-Rescisão do contrato de trabalho por ',; 
				'iniciativa do empregado; ',;
				'08-Rescisão a pedido do empregado ou por  ',;
				'iniciativa do empregador, com justa ',; 
				'causa, no caso de empregado não optante, ',; 
				'com menos de um ano de serviço; ',;
				'09-Rescisão do contrato de trabalho por ',; 
				'morte do empregado; ',;
				'10-Rescisão do contrato de trabalho por ',; 
				'morte do empregado por acidente do  ',;
				'trabalho; ',;
				'11-Transferência de empregado para ',; 
				'outra empresa do mesmo grupo ',;
				'empresarial que tenha assumido os ',; 
				'encargos trabalhistas, sem que tenha ',; 
				'havido rescisão de contrato de trabalho; ',;
				'12-Transferência de empregado para outra ',;
				'empresa que tenha assumido os encargos ',; 
				'trabalhistas por motivo de sucessão, ',; 
				'sem que tenha havido rescisão de ',;
				'contrato de trabalho; ',;
				'13-Rescisão por encerramento da empresa, ',; 
				'de seus estabelecimentos ou supressão ',; 
				'de parte de suas atividades; ',;
				'14-Rescisão por Término da Cessão; ',;
				'15-Declaração de nulidade do contrato de ',; 
				'trabalho por infringência ao inciso II ',; 
				'do art. 37 da Constituição Federal, ',;
				'quando mantido o direito ao salário; ',;
				'16-Reforma de Militar para Reserva; ',;
				'17-Rescisão Indireta do Contrato de ',; 
				'Trabalho, reconhecida pela Justiça ',; 
				'do Trabalho; ',;
				'18-Aposentadoria Compulsória.'}
	
	aHelpEsp:= {'Informar o código do motivo de ',;
				'desligamento conforme abaixo: ',;
				'01-Rescisão com justa causa, por ',; 
				'iniciativa do empregador; ',;
				'02-Rescisão sem justa causa, por ',;
				'iniciativa iniciativa do empregador',;
				'03-Rescisão antecipada do contrato a ',;
				'termo; ',;
				'04-Rescisão por culpa recíproca ou ',;
				'força maior; ',;
				'05-Rescisão por término do contrato ',; 
				'a termo; ',;
				'06-Rescisão sem justa causa do ',; 
				'contrato de trabalho do empregado ',; 
				'doméstico, por iniciativa do empregador; ',;
				'07-Rescisão do contrato de trabalho por ',; 
				'iniciativa do empregado; ',;
				'08-Rescisão a pedido do empregado ou por  ',;
				'iniciativa do empregador, com justa ',; 
				'causa, no caso de empregado não optante, ',; 
				'com menos de um ano de serviço; ',;
				'09-Rescisão do contrato de trabalho por ',; 
				'morte do empregado; ',;
				'10-Rescisão do contrato de trabalho por ',; 
				'morte do empregado por acidente do  ',;
				'trabalho; ',;
				'11-Transferência de empregado para ',; 
				'outra empresa do mesmo grupo ',;
				'empresarial que tenha assumido os ',; 
				'encargos trabalhistas, sem que tenha ',; 
				'havido rescisão de contrato de trabalho; ',;
				'12-Transferência de empregado para outra ',;
				'empresa que tenha assumido os encargos ',; 
				'trabalhistas por motivo de sucessão, ',; 
				'sem que tenha havido rescisão de ',;
				'contrato de trabalho; ',;
				'13-Rescisão por encerramento da empresa, ',; 
				'de seus estabelecimentos ou supressão ',; 
				'de parte de suas atividades; ',;
				'14-Rescisão por Término da Cessão; ',;
				'15-Declaração de nulidade do contrato de ',; 
				'trabalho por infringência ao inciso II ',; 
				'do art. 37 da Constituição Federal, ',;
				'quando mantido o direito ao salário; ',;
				'16-Reforma de Militar para Reserva; ',;
				'17-Rescisão Indireta do Contrato de ',; 
				'Trabalho, reconhecida pela Justiça ',; 
				'do Trabalho; ',;
				'18-Aposentadoria Compulsória.'}

	aHelpIng:= {'Informar o código do motivo de ',;
				'desligamento conforme abaixo: ',;
				'01-Rescisão com justa causa, por ',; 
				'iniciativa do empregador; ',;
				'02-Rescisão sem justa causa, por ',;
				'iniciativa iniciativa do empregador',;
				'03-Rescisão antecipada do contrato a ',;
				'termo; ',;
				'04-Rescisão por culpa recíproca ou ',;
				'força maior; ',;
				'05-Rescisão por término do contrato ',; 
				'a termo; ',;
				'06-Rescisão sem justa causa do ',; 
				'contrato de trabalho do empregado ',; 
				'doméstico, por iniciativa do empregador; ',;
				'07-Rescisão do contrato de trabalho por ',; 
				'iniciativa do empregado; ',;
				'08-Rescisão a pedido do empregado ou por  ',;
				'iniciativa do empregador, com justa ',; 
				'causa, no caso de empregado não optante, ',; 
				'com menos de um ano de serviço; ',;
				'09-Rescisão do contrato de trabalho por ',; 
				'morte do empregado; ',;
				'10-Rescisão do contrato de trabalho por ',; 
				'morte do empregado por acidente do  ',;
				'trabalho; ',;
				'11-Transferência de empregado para ',; 
				'outra empresa do mesmo grupo ',;
				'empresarial que tenha assumido os ',; 
				'encargos trabalhistas, sem que tenha ',; 
				'havido rescisão de contrato de trabalho; ',;
				'12-Transferência de empregado para outra ',;
				'empresa que tenha assumido os encargos ',; 
				'trabalhistas por motivo de sucessão, ',; 
				'sem que tenha havido rescisão de ',;
				'contrato de trabalho; ',;
				'13-Rescisão por encerramento da empresa, ',; 
				'de seus estabelecimentos ou supressão ',; 
				'de parte de suas atividades; ',;
				'14-Rescisão por Término da Cessão; ',;
				'15-Declaração de nulidade do contrato de ',; 
				'trabalho por infringência ao inciso II ',; 
				'do art. 37 da Constituição Federal, ',;
				'quando mantido o direito ao salário; ',;
				'16-Reforma de Militar para Reserva; ',;
				'17-Rescisão Indireta do Contrato de ',; 
				'Trabalho, reconhecida pela Justiça ',; 
				'do Trabalho; ',;
				'18-Aposentadoria Compulsória.'}	
	PutSX1Help("P"+"X32_MOTDES",aHelpPor,aHelpIng,aHelpEsp,.T.)
	
	aHelpP	:= 	{"Informar Tipo Ônus da Remuneração  ",;
    			 "no Mandato Sindical do trabalhador: ",;
    			 "1=Ônus Empregador; ",;
    			 "2=Ônus Sindicato ",;
    			 "3=Dif.Salarial paga pelo Sindicato.",;
    			 "Uso eSocial."}
	aHelpI	:= 	{"Informar Tipo Ônus da Remuneração  ",;
    			 "no Mandato Sindical do trabalhador: ",;
    			 "1=Ônus Empregador; ",;
    			 "2=Ônus Sindicato ",;
    			 "3=Dif.Salarial paga pelo Sindicato.",;
    			 "Uso eSocial."}
	aHelpE  :=  {"Informar Tipo Ônus da Remuneração  ",;
    			 "no Mandato Sindical do trabalhador: ",;
    			 "1=Ônus Empregador; ",;
    			 "2=Ônus Sindicato ",;
    			 "3=Dif.Salarial paga pelo Sindicato.",;
    			 "Uso eSocial."}
    PutSX1Help( "P"+"R8_TPSIND",aHelpP,aHelpI,aHelpE ,.T.)


    aHelpP	:= 	{"Informar Tipo Ônus da Cessão  ",;
    			 "do trabalhador: ",;
    			 "1=ônus do Cedente; ",;
    			 "2=ônus do Cessionário;  ",;
    			 "3=ônus do Cedente e Cessionário.",;
    			 "Uso eSocial."}
    aHelpI  :=  {"Informar Tipo Ônus da Cessão  ",;
    			 "do trabalhador: ",;
    			 "1=ônus do Cedente ",;
    			 "2=ônus do Cessionário  ",;
    			 "3=ônus do Cedente e Cessionário,",;
    			 "Uso eSocial."}
    aHelpE  :=  {"Informar Tipo Ônus da Cessão  ",;
    			 "do trabalhador: ",;
    			 "1=ônus do Cedente ",;
    			 "2=ônus do Cessionário  ",;
    			 "3=ônus do Cedente e Cessionário.",;
    			 "Uso eSocial."}
    PutSX1Help( "P"+"R8_TPCES",aHelpP,aHelpI,aHelpE,.T. )
    
    
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fDeleteInd³ Autor ³Equipe RH              ³ Data ³ 09/02/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Elimina Indices alterados do Alias passado                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fDeleteInd( cAlias )

Local cOldAlias	:= Alias()
Local lRet		:= .T.
Local cIndice	:= ''
Local cTopArq	:= ''
Local cQuery	:= ''
Local nOrdem	:= 0
Local cDriver	:= __cRDD
Local cNameDB := Upper(TcGetDb())

If ( Select(cAlias) > 0 )
	DbSelectArea(cAlias)
	DbCloseArea()
	If ( cAlias == cOldAlias )
		cOldAlias := ''
	EndIf
EndIf

DbSelectArea('SX2')
DbSetOrder(1)
If ( ! DbSeek(cAlias) )
	If ( ! Empty( cOldAlias ) )
		DbSelectArea(cOldAlias)
	EndIf
	Return(.F.)
EndIf

cIndice	 := RetArq( cDriver, AllTrim(SX2->X2_PATH) + AllTrim( SX2->X2_ARQUIVO ), .F. )

If ( cDriver == 'DBFCDX' )
	If ('CTREE' $ RealRdd() ) 
		If ( File( cIndice ) )
			lRet := CTDelFileIdxs( cIndice )
		EndIf
	Else 
		If ( File( cIndice ) )
			lRet:= MsErase( cIndice )	
		Endif	
	Endif
ElseIf ( cDriver == 'DBFCDX' .And. 'CTREE' $ RealRdd() ) .Or. ( cDriver == 'CTREECDX' )
	If ( File( cIndice ) )
		lRet := CTDelFileIdxs( cIndice )
	EndIf
ElseIf ( cDriver == 'BTVCDX' )
	If ( File( cIndice ) )
		lRet := BTVDropFileIdxs( cIndice ) 	
	EndIf
ElseIf ( cDriver == 'TOPCONN' )
	cTopArq	:= Upper(AllTrim(SX2->X2_ARQUIVO))
    
	DbSelectArea('SIX')
	DbSetOrder(1)
	DbSeek( cAlias )
    
	While ( ! Eof() ) .And. ( cAlias == SIX->INDICE )
		
        cIndice := cTopArq + AllTrim(Str(nOrdem))
		
		If ( TCCanOpen( cTopArq, cIndice ) )
        
			If ( TcSrvType() != 'AS/400' )
				If ( AllTrim( cNameDB ) == 'ORACLE' )
					cQuery := 'DROP INDEX ' + cIndice
				ElseIf ( AllTrim( cNameDB ) == 'POSTGRES' )
					cQuery := 'DROP INDEX ' + cIndice
				ElseIf ( AllTrim( cNameDB ) == 'DB2' )
					cQuery := 'DROP INDEX ' + cIndice					
				Else				
					cQuery := 'DROP INDEX ' + cTopArq + '.' + cIndice
				EndIf
				TcSqlExec( cQuery )  
			Else
				 lRet:=MsErase( cIndice )	
		    Endif
		Else
            lRet := .F.
		EndIf
		nOrdem ++
		DbSkip()
	End
	
	TcRefresh( cTopArq )
Else
	If ( File(cIndice) )
		lRet := ( FErase( cIndice ) == 0 )
	EndIf
EndIf

If ( ! Empty( cOldAlias ) )
	DbSelectArea(cOldAlias)
EndIf

Return( lRet )
