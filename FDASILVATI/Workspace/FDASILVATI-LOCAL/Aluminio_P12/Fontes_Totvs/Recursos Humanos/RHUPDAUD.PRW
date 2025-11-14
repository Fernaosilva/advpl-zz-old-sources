#INCLUDE "PROTHEUS.CH"
#INCLUDE "RHUPDGPE.CH"

Static oProcess

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao        ³RHURPAUD³ Autor ³ Marcia Moura                                 ³ Data ³ 26/10/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao   ³ Rotina compatibilizadore integracao AUDESP                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe     ³ RHUPDAUD()                                                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                  ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista      ³ Data     ³ FNC/Requisito  ³ Chamado ³  Motivo da Alteracao                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marcia Moura  ³26/10/2016³                ³   TVTJ74³Ajustes tratamento para integracao AUDESP    ³±±
±±³Marcia Moura  ³26/10/2016³                ³   RRH-19³Ajustes tratamento para integracao AUDESP    ³±±
±±³Oswaldo Leite ³23-03-17  ³                ³ MRH-8761³As tabelas antigas ja existiam na V12.       ³±±
±±³              ³23-03-17  ³                ³         ³Substituir os nomes delas para S121,122 e 123³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function RhUpdAud()
Local aArea			:= GetArea()                            
Local i	:= 0

//Preparo para uso enconding CP1252
STATIC X3_nU		:= REPLICATE(CHAR(128),15)				//X3_USADO - Nao usado - Nao obrigatorio - Nao Browse
STATIC X3_nU_R		:= REPLICATE(CHAR(128),2)				//X3_RESERV -Nao usado - Nao obrigatorio - Nao Browse
STATIC X3_iUOB		:= REPLICATE(CHAR(128),14)+ CHAR(176)	//X3_USADO - campo parte indice -Usado - Obrigatorio - Browse
STATIC X3_iUOB_R	:= CHAR(131)+ CHAR(128)					//X3_RESERV -campo parte indice -Usado - Obrigatorio - Browse
STATIC X3_UOB		:= REPLICATE(CHAR(128),14)+ CHAR(160)	//X3_USADO
STATIC X3_UOB_R		:= CHAR(251) + CHAR(128)				//X3_RESERV-Usado - Obrigatorio     - Browse
STATIC X3_UnOnB_R	:= CHAR(254) + CHAR(192) 				//X3_RESERV-Usado - Nao Obrigatorio - Nao Browse
STATIC X3_UnOB_R	:= CHAR(198) + CHAR(128) 				//X3_RESERV-Usado - Nao Obrigatorio - Browse

	// Criacao das pastas para campos do arquivo SRL do Funcionario referentes a Residente Exterior
				  //{"XA_ALIAS","XA_ORDEM","XA_DESCRIC"			,"XA_DESCSPA"	,"XA_DESCENG"	,"XA_PROPRI"}
	aAdd( aSXACpos ,{"SQ3"     ,    "1"  ,"Dados Cargo"			, ""			,""    			,"S"        })
	aAdd( aSXACpos ,{"SQ3"     ,    "2"  ,"Agente Publico"	, ""			,""    			,"S"        })

				  //{"XB_ALIAS"	,XB_TIPO,XB_SEQ	,XB_COLUNA	,XB_DESCRI"				,"XB_DESCSPA",			"XB_DESCENG",			"XB_CONTEM"}

	Aadd(aSXBCpos,{"S66"       ,"1"     ,"01"    ,"RE"       ,"Tab Cargos"        		,"Tab. Cargo"					,"Cargo	"           			,"RCC"   		   				})
	Aadd(aSXBCpos,{"S66"       ,"2"     ,"01"    ,"01"       ,""             				,""             					,""             					,"GP310SXB('S066','AUDESP')"   	})
	Aadd(aSXBCpos,{"S66"       ,"5"     ,"01"    ,""         ,""                            ,""                 				,""             					,"VAR_IXB"  					})

	Aadd(aSXBCpos,{"S67"       ,"1"     ,"01"    ,"RE"       ,"Escolaridade"        		,"Escolaridade"					,"Escolaridade"          		,"RCC"   		   				})
	Aadd(aSXBCpos,{"S67"       ,"2"     ,"01"    ,"01"       ,""             				,""             					,""             					,"GP310SXB('S067','AUDESP')"   	})
	Aadd(aSXBCpos,{"S67"       ,"5"     ,"01"    ,""         ,""                            ,""                 				,""             					,"VAR_IXB"  					})

	Aadd(aSXBCpos,{"S68"       ,"1"     ,"01"    ,"RE"       ,"Exerc. Atividade"    		,"Exerc. Atividade"				,"Exerc. Atividade"          		,"RCC"   		   				})
	Aadd(aSXBCpos,{"S68"       ,"2"     ,"01"    ,"01"       ,""             				,""             					,""             					,"GP310SXB('S068','AUDESP')"   	})
	Aadd(aSXBCpos,{"S68"       ,"5"     ,"01"    ,""         ,""                            ,""                 				,""             					,"VAR_IXB"  					})

	Aadd(aSXBCpos,{"S69"       ,"1"     ,"01"    ,"RE"       ,"Provimento"    			,"Provimento"						,"Provimento"          		,"RCC"   		   				})
	Aadd(aSXBCpos,{"S69"       ,"2"     ,"01"    ,"01"       ,""             				,""             					,""             					,"GP310SXB('S069','AUDESP')"   	})
	Aadd(aSXBCpos,{"S69"       ,"5"     ,"01"    ,""         ,""                            ,""                 				,""             					,"VAR_IXB"  					})


	Aadd(aSXBCpos,{"S121"       ,"1"     ,"01"    ,"RE"       ,"Tp Alteracao"  			,"Tp Alteracao"					,"Tp Alteracao"          		,"RCC"   		   				})
	Aadd(aSXBCpos,{"S121"       ,"2"     ,"01"    ,"01"       ,""             				,""             					,""             					,"GP310SXB('S121','AUDESP')"   	})
	Aadd(aSXBCpos,{"S121"       ,"5"     ,"01"    ,""         ,""                            ,""                 				,""             					,"VAR_IXB"  					})

	Aadd(aSXBCpos,{"S122"       ,"1"     ,"01"    ,"RE"       ,"Tp Norma"  				,"Tp Norma"						,"Tp Norma"          		,"RCC"   		   				})
	Aadd(aSXBCpos,{"S122"       ,"2"     ,"01"    ,"01"       ,""             				,""             					,""             					,"GP310SXB('S122','AUDESP')"   	})
	Aadd(aSXBCpos,{"S122"       ,"5"     ,"01"    ,""         ,""                            ,""                 				,""             					,"VAR_IXB"  					})

	Aadd(aSXBCpos,{"S123"       ,"1"     ,"01"    ,"RE"       ,"Funcao Gov"  				,"Funcao Gov"						,"Funcao Gov"          		,"RCC"   		   				})
	Aadd(aSXBCpos,{"S123"       ,"2"     ,"01"    ,"01"       ,""             				,""             					,""             					,"GP310SXB('S123','AUDESP')"   	})
	Aadd(aSXBCpos,{"S123"       ,"5"     ,"01"    ,""         ,""                            ,""                 				,""             					,"VAR_IXB"  					})

	Aadd(aSXBCpos,{"S100"       ,"1"     ,"01"    ,"RE"       ,"Tp Docto"  				,"Tp Docto"						,"Tp Docto"          		,"RCC"   		   				})
	Aadd(aSXBCpos,{"S100"       ,"2"     ,"01"    ,"01"       ,""             				,""             					,""             					,"GP310SXB('S100','BR1_S10001')"   	})
	Aadd(aSXBCpos,{"S100"       ,"5"     ,"01"    ,""         ,""                            ,""                 				,""             					,"VAR_IXB"  					})

				  //{"XB_ALIAS"	,XB_TIPO,XB_SEQ	,XB_COLUNA	,XB_DESCRI"				,"XB_DESCSPA",			"XB_DESCENG",				"XB_CONTEM"}
	Aadd(aSXBCpos,{"S100BR"     ,"1"     ,"01"    ,"DB"     ,"Tipo de Documento"		,"Tipo de Documento"		,"Tipo de Documento" 	,"RCC"   							})
	Aadd(aSXBCpos,{"S100BR"     ,"2"     ,"01"    ,"01"     ,"Codigo + Rcc_fil+mes"	,"Codigo + Rcc_fil+mes"	,"Codigo + Rcc_fil+mes"	,""   								})
	Aadd(aSXBCpos,{"S100BR"     ,"4"     ,"01"    ,"01"     ,"Codigo"					,"Codigo"					,"Codigo"					,"SUBSTR(RCC->RCC_CONTEU,1,3)"  })
	Aadd(aSXBCpos,{"S100BR"     ,"4"     ,"01"    ,"02"     ,"Descrição"				,"Descrição"				,"Descrição"				,"SUBSTR(RCC->RCC_CONTEU,4,30)" })
	Aadd(aSXBCpos,{"S100BR"     ,"5"     ,"01"    ,""       ,""                     ,""                 		,""             			,"SUBSTR(RCC->RCC_CONTEU,1,3)"	})
	Aadd(aSXBCpos,{"S100BR"     ,"6"     ,"01"    ,""       ,""                     ,""                 		,""             			,"RCC->RCC_CODIGO = 'S100'"		})

	Aadd(aSXBCpos,{"S101"       ,"1"     ,"01"    ,"RE"     ,"Clas.Docto"  			,"Clas.Docto"				,"Clas.Docto"   		    ,"RCC"   			})
	Aadd(aSXBCpos,{"S101"       ,"2"     ,"01"    ,"01"     ,""             			,""             			,""             			,"VDFS101()"   	})
	Aadd(aSXBCpos,{"S101"       ,"5"     ,"01"    ,""       ,""                     ,""                 		,""             			,"VAR_IXB" 		})


	       	// "ARQ" ,"ORD" ,"CAMPO"		,"TIPO","TAM" ,"DEC" ,"TITULO"		     	,"TITSPA"	     		,"TITENG"		    	,"DESCRIC"								,"DESCSPA"							   ,"DESCENG"						 ,"PICTURE"	,"VALID"					,"USADO"			,"RELACAO"		,"F3"			,NIVEL  ,RESERV ,CH ,TRIGGER,PROPRI,BROWSE,VISUAL,CONTEXT,OBRIGAT  ,VLDUSER	,CBOX								                         	,"CBOXSPA"									                   ,CBOXENG															,PICTVAR ,WHEN														,INIBRW ,GRPSXG	,FOLDER ,PYME   ,"CONDSQL"   ,"CHKSQL"}
	aAdd(aSX3Cpos,{"SQ3","25" ,"Q3_ADTPCAR" ,"C"	,1		,0		,"Tipo de Cargo"		,"Tipo de Cargo"		,"Tipo de Cargo"		,"Tipo de Cargo"						,"Tipo de Cargo"						,"Tipo de Cargo"				,"@!"			,''							,"€€€€€€€€€€€€€€"	,""				 ,"S66"			,1		,"†À"	,""		,""		,""		,"N"	,"A"	,"R"	,""			,""			,""	,"",""	,""	     ,""						,""		,""		,"2"		,"S"} )
	aAdd(aSX3Cpos,{"SRJ","22" ,"RJ_ADTPFUN" ,"C"	,1		,0		,"Tp.de Funcao"		,"Tipo de Funcao"		,"Tipo de Funcao"		,"Tipo de Funcao"						,"Tipo de Funcao"						,"Tipo de Funcao"				,"@!"			,''							,"€€€€€€€€€€€€€€"	,""			  	 ,"S66"			,1		,"†À"	,""		,""		,""		,"N"	,"A"	,"R"	,""			,""			,""	,"",""	,""		  ,""						,""		,""		,""		,"S"} )
	
	aAdd(aSX3Cpos,{"SQ3","26" ,"Q3_ADTPJU"  ,"C"	,1		,0		,"Tp.Reg.Jurid."		,"Tp.Reg.Jurid."		,"Tp.Reg.Jurid."		,"Tipo de Regime Juridico"			,"Tipo de Regime Juridico"			,"Tipo de Regime Juridico"	,"@!"			,'Pertence("12")'			,"€€€€€€€€€€€€€€"	,""				 ,""			,1		,"†À"	,""		,""		,""		,"N"	,"A"	,"R"	,""			,""			,"1=CLT;2=Estatutário"											,"1=CLT;2=Estatutário"										 ,"1=CLT;2=Estatutário"											,""		 ,""						,""		,""		,"2"		,"S"} )
	aAdd(aSX3Cpos,{"SRJ","23" ,"RJ_ADTPJU"  ,"C"	,1		,0		,"Tp.Reg.Jurid."		,"Tp.Reg.Jurid."		,"Tp.Reg.Jurid."		,"Tipo de Regime Juridico"			,"Tipo de Regime Juridico"			,"Tipo de Regime Juridico"	,"@!"			,'Pertence("12")'			,"€€€€€€€€€€€€€€"	,""				,""				,1		,"†À"	,""		,""		,""		,"N"	,"A"	,"R"	,""			,""			,"1=CLT;2=Estatutário"											,"1=CLT;2=Estatutário"										 ,"1=CLT;2=Estatutário"											,""		 ,""						,""		,""		,""		,"S"} )

	aAdd(aSX3Cpos,{"SQ3","27" ,"Q3_ADTPESC" ,"C"	,2		,0		,"Tp.Escolar."		,"Tp.Escolar."		,"Tp.Escolar."		,"Tipo de Escolaridade"				,"Tipo de Escolaridade"				,"Tipo de Escolaridade"		,"@!"			,''							,"€€€€€€€€€€€€€€"	,""			    ,"S67"		,1		,"†À"	,""		,""		,""		,"N"	,"A"	,"R"	,""			,""			,""																	,""																 ,""																,""		 ,""						,""		,""		,"2"		,"S"} )
	aAdd(aSX3Cpos,{"SRJ","24" ,"RJ_ADTPESC" ,"C"	,2		,0		,"Tp.Escolar."		,"Tp.Escolar."		,"Tp.Escolar."		,"Tipo de Escolaridade"				,"Tipo de Escolaridade"				,"Tipo de Escolaridade"		,"@!"			,''							,"€€€€€€€€€€€€€€"	,""				,"S67"		,1		,"†À"	,""		,""		,""		,"N"	,"A"	,"R"	,""			,""			,""																	,""																 ,""																,""		 ,""						,""		,""		,""		,"S"} )
	
	aAdd(aSX3Cpos,{"SQ3","28" ,"Q3_ADATIV"  ,"C"	,1		,0		,"Exerc.Ativ."		,"Exerc.Ativ."		,"Exerc.Ativ."		,"Exercicio da Atividade"			,"Exercicio da Atividade"			,"Exercicio da Atividade"	,"@!"			,''							,"€€€€€€€€€€€€€€"	,""				,"S68"			,1		,"†À"	,""		,""		,""		,"N"	,"A"	,"R"	,""			,""			,""	,"",""	,""		,""						,""		,""		,"2"		,"S"} )
	aAdd(aSX3Cpos,{"SRJ","25" ,"RJ_ADATIV"  ,"C"	,1		,0		,"Exerc.Ativ."		,"Exerc.Ativ."		,"Exerc.Ativ."		,"Exercicio da Atividade"			,"Exercicio da Atividade"			,"Exercicio da Atividade"	,"@!"			,''							,"€€€€€€€€€€€€€€"	,""				,"S68"			,1	,"†À"	,""		,""		,""		,"N"	,"A"	,"R"	,""		,""		,""	,"",""	,""		,""						,""		,""		,""		,"S"} )
	
	aAdd(aSX3Cpos,{"SQ3","29" ,"Q3_ADTPROV" ,"C"	,1		,0		,"Tp.Prov."			,"Tp.Prov."	 		,"Tp.Prov."			,"Tipo Provimento"					,"Tipo Provimento"					,"Tipo Provimento"			,"@!"		 	,''                 		,"€€€€€€€€€€€€€€"	,""			   ,"S69"			,1		,"†À"	,""		,""		,""		,"N"	,"A"	,"R"	,""			,""			,""	,"",""																	,""		,""						,""		,""		,"2"		,"S"} )
	aAdd(aSX3Cpos,{"SRJ","26" ,"RJ_ADTPROV" ,"C"	,1		,0		,"Tp.Prov."			,"Tp.Prov."	 		,"Tp.Prov."			,"Tipo Provimento"					,"Tipo Provimento"					,"Tipo Provimento"			,"@!"		 	,''                		,"€€€€€€€€€€€€€€"	,""				,"S69"			,1		,"†À"	,""		,""		,""		,"N"	,"A"	,"R"	,""			,""			,""	,""	,""					    											,""		,""						,""		,""		,""		,"S"} )

	aAdd(aSX3Cpos,{"SQ3","30" ,"Q3_ADHORAS" ,"N"	,6		,2		,"Tot.Hrs Trab."		,"Tot.Hrs Trab."		,"Tot.Hrs Trab."		,"Total Horas Trabalhadas"			,"Total Horas Trabalhadas"			,"Total Horas Trabalhadas"  ,"@E 9999.9"	,'NaoVazio()'				,"€€€€€€€€€€€€€€"	,""			     ,""			,1		,"†À"	,""		,""		,""		,"N"	,"A"	,"R"	,""		   ,""			,""																	,""																,""																	,""		,""						,""		,""		,"2"		,"S"} )
	aAdd(aSX3Cpos,{"SRJ","27" ,"RJ_ADHORAS" ,"N"	,6		,2		,"Tot.Hrs Trab."		,"Tot.Hrs Trab."		,"Tot.Hrs Trab."		,"Total Horas Trabalhadas"			,"Total Horas Trabalhadas"			,"Total Horas Trabalhadas"  ,"@E 9999.9"	,'NaoVazio()'				,"€€€€€€€€€€€€€€"	,""				 ,""			,1	    ,"†À"	,""		,""		,""		,"N"	,"A"	,"R"	,""		   ,""		   ,""	,"",""	,""		,""						,""		,""		,""		,"S"} )
	aAdd(aSX3Cpos,{"SRJ","28" ,"RJ_ADDATA"  ,"D"	,8		,0		,"Dt. Criação"	    	,"Dt. Criação"	 		,"Dt. Criação"			,"Data de Criação"					,"Data de Criação"					,"Data de Criação"			,""		 		,''				,"€€€€€€€€€€€€€€"	,""				 ,""			,1		,"†À"	,""  	,""		,""		,"S"	,"A"	,"R"	,""		   ,""		   ,""	,"",""					    											,""		,""						,""		,""		,""		,"S"} )
	
	
	aAdd(aSX3Cpos,{"SQ3","31" ,"Q3_ADCP"    ,"C"	,1		,0		,"Cargo Polit."		,"Cargo Polit."		,"Cargo Polit."		,"Cargo Politico"						,"Cargo Politico"						,"Cargo Politico"				,"@!"			,'Pertence("12")'			,"€€€€€€€€€€€€€€"	,""				  ,""			,1		,"†À"	,""		,""		,""		,"N"	,"A"	,"R"	,""			,""			,"1=Sim;2=Nao"													,"1=Sim;2=Nao"												 ,"1=Sim;2=Nao"													,""		,""						,""		,""		,"2"		,"S"} )
	aAdd(aSX3Cpos,{"SQ3","32" ,"Q3_ADRESP"  ,"D"	,8		,0		,"Dt.Ini.Resp."		,"Dt.Ini.Resp."		,"Dt.Ini.Resp."		,"Dt Inicio Responsavel Entidade"	,"Dt Inicio Responsavel Entidade"	,"Dt Inicio Resp. Entidade"	,"@D"			,''							,"€€€€€€€€€€€€€€"	,'Ctod(" / / ")',""			,1		,"†À"	,""		,""		,""		,"N"	,"A"	,"R"	,""			,""			,""																	,""																 ,""																,""		,""						,""		,""		,"2"		,"S"} )
	
	
	CMPUpdField( "SX3",		2		, "Q3_FILIAL "	, "X3_FOLDER"		, "1"			)
	CMPUpdField( "SX3",		2		, "Q3_CARGO  "	, "X3_FOLDER"		, "1"			)
	CMPUpdField( "SX3",		2		, "Q3_DESCSUM"	, "X3_FOLDER"		, "1"			)
	CMPUpdField( "SX3",		2		, "Q3_CC"			, "X3_FOLDER"		, "1"			)
	CMPUpdField( "SX3",		2		, "Q3_DESCCC"		, "X3_FOLDER"		, "1"			)
	CMPUpdField( "SX3",		2		, "Q3_MEMO1"		, "X3_FOLDER"		, "1"			)
	CMPUpdField( "SX3",		2		, "Q3_DESCDET"	, "X3_FOLDER"		, "1"			)
	CMPUpdField( "SX3",		2		, "Q3_DRESP"		, "X3_FOLDER"		, "1"			)
	CMPUpdField( "SX3",		2		, "Q3_MEMO2"		, "X3_FOLDER"		, "1"			)
	CMPUpdField( "SX3",		2		, "Q3_MEMO3"		, "X3_FOLDER"		, "1"			)
	CMPUpdField( "SX3",		2		, "Q3_DHABILI"	, "X3_FOLDER"		, "1"			)
	CMPUpdField( "SX3",		2		, "Q3_MEMO4"		, "X3_FOLDER"		, "1"			)
	CMPUpdField( "SX3",		2		, "Q3_GRUPO"		, "X3_FOLDER"		, "1"			)
	CMPUpdField( "SX3",		2		, "Q3_DGRUPO"		, "X3_FOLDER"		, "1"			)
	CMPUpdField( "SX3",		2		, "Q3_DEPTO"		, "X3_FOLDER"		, "1"			)
	CMPUpdField( "SX3",		2		, "Q3_DDEPTO"		, "X3_FOLDER"		, "1"			)
	CMPUpdField( "SX3",		2		, "Q3_TIPO"		, "X3_FOLDER"		, "1"			)
	CMPUpdField( "SX3",		2		, "Q3_DESCTIP"	, "X3_FOLDER"		, "1"			)
	CMPUpdField( "SX3",		2		, "Q3_PONTOSI"	, "X3_FOLDER"		, "1"			)
	CMPUpdField( "SX3",		2		, "Q3_TABELA"		, "X3_FOLDER"		, "1"			)
	CMPUpdField( "SX3",		2		, "Q3_TABNIVE"	, "X3_FOLDER"		, "1"			)
	CMPUpdField( "SX3",		2		, "Q3_CLASSE"		, "X3_FOLDER"		, "1"			)
	CMPUpdField( "SX3",		2		, "Q3_DESCLAS"	, "X3_FOLDER"		, "1"			)
	
	
		//Atualiza Help
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,"Informe o Tipo de Cargo conforme")
	AADD(aHelpPor,"escolhendo uma das opcoes de    ")
	AADD(aHelpPor,"acordo com sistema Audesp        ")
	PutSX1Help("P"+"Q3_ADTPCAR"	,aHelpPor,aHelpEng,aHelpSpa)
	
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,"Informe o Tipo de Regime Juridico")
	AADD(aHelpPor,"referente ao Cargo, conforme  as ")
	AADD(aHelpPor,"opções do Sistema Audesp         ")
	PutSX1Help("P"+"Q3_ADTPJU"	,aHelpPor,aHelpEng,aHelpSpa)
	
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,"Informe a Escolaridade do Cargo.")
	AADD(aHelpPor,"Conforme as opções do Sistema")
	AADD(aHelpPor,"Audesp         ")
	PutSX1Help("P"+"Q3_ADTPESC"	,aHelpPor,aHelpEng,aHelpSpa)
	
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,"Informe o Exercicio da Atividade")
	AADD(aHelpPor,"Conforme opções do Sistema Audesp")
	PutSX1Help("P"+"Q3_ADATIV"	,aHelpPor,aHelpEng,aHelpSpa)
	
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,"Informe o Forma e Provimento do ")
	AADD(aHelpPor,"Cargo, conforme as opções do ")
	AADD(aHelpPor,"Sistema Audesp         ")
	PutSX1Help("P"+"Q3_ADTPROV"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,"Informe o Total de Horas ")
	AADD(aHelpPor,"semanais ref. ao Cargo   ")
	PutSX1Help("P"+"Q3_ADHORAS"	,aHelpPor,aHelpEng,aHelpSpa)


	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,"Informe se o Cargo é de")
	AADD(aHelpPor,"Político ")
	PutSX1Help("P"+"Q3_ADCP"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,"Caso o Cargo se refira a ")
	AADD(aHelpPor,"responsavel pela Entidade")
	AADD(aHelpPor,"informe a Data de Inicio ")
	AADD(aHelpPor,"dessa responsabilidade    ")
	PutSX1Help("P"+"Q3_ADRESP"	,aHelpPor,aHelpEng,aHelpSpa)


		//Atualiza Help
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,"Informe o Tipo de Função conforme")
	AADD(aHelpPor,"escolhendo uma das opcoes de    ")
	AADD(aHelpPor,"acordo com sistema Audesp        ")
	PutSX1Help("P"+"RJ_ADTPFUN"	,aHelpPor,aHelpEng,aHelpSpa)
	
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,"Informe o Tipo de Regime Juridico")
	AADD(aHelpPor,"referente a Função, conforme  as ")
	AADD(aHelpPor,"opções do Sistema Audesp         ")
	PutSX1Help("P"+"RJ_ADTPJU"	,aHelpPor,aHelpEng,aHelpSpa)
	
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,"Informe a Escolaridade da Função")
	AADD(aHelpPor,"Conforme as opções do Sistema")
	AADD(aHelpPor,"Audesp         ")
	PutSX1Help("P"+"RJ_ADTPESC"	,aHelpPor,aHelpEng,aHelpSpa)
	
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,"Informe o Exercicio da Atividade")
	AADD(aHelpPor,"Conforme opções do Sistema Audesp")
	PutSX1Help("P"+"RJ_ADATIV"	,aHelpPor,aHelpEng,aHelpSpa)
	
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,"Informe o Forma e Provimento da ")
	AADD(aHelpPor,"Função, conforme as opções do ")
	AADD(aHelpPor,"Sistema Audesp         ")
	PutSX1Help("P"+"RJ_ADTPROV"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	aHelpEng	:= {} 
	aHelpSpa	:= {}
	AADD(aHelpPor,"Informe o Total de Horas ")
	AADD(aHelpPor,"semanais referente a Função")
	PutSX1Help("P"+"RJ_ADHORAS"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	aHelpEng	:= {} 
	aHelpSpa	:= {}
	AADD(aHelpPor,"Informe a Data de criação ")
	AADD(aHelpPor,"da função.")
	PutSX1Help("P"+"RJ_ADDATA"	,aHelpPor,aHelpEng,aHelpSpa)
	
	
	aHelpPor	:= {}
	aHelpEng	:= {} 
	aHelpSpa	:= {}
	AADD(aHelpPor,"Data da movimentacao: ")
	AADD(aHelpPor,"Criacao/Alteracao/Extinção")
	AADD(aHelpPor,"do cargo em questao")
	PutSX1Help("P"+"RS8_ADDTMV"	,aHelpPor,aHelpEng,aHelpSpa)
	

	aHelpPor	:= {}
	aHelpEng	:= {} 
	aHelpSpa	:= {}
	AADD(aHelpPor,"Tipo de Movimentação ")
	AADD(aHelpPor,"do cargo em questao")
	PutSX1Help("P"+"RS8_ADDTMO"	,aHelpPor,aHelpEng,aHelpSpa)
	
	aHelpPor	:= {}
	aHelpEng	:= {} 
	aHelpSpa	:= {}
	AADD(aHelpPor,"Informe a quantidade de")
	AADD(aHelpPor,"vagas, exceto para extinção")
	PutSX1Help("P"+"RS8_ADQTDE"	,aHelpPor,aHelpEng,aHelpSpa)
	
	aHelpPor	:= {}
	aHelpEng	:= {} 
	aHelpSpa	:= {}
	AADD(aHelpPor,"Docto que originou ")
	AADD(aHelpPor,"movimentação")
	PutSX1Help("P"+"RS8_ADATO"	,aHelpPor,aHelpEng,aHelpSpa)
	
	aHelpPor	:= {}
	aHelpEng	:= {} 
	aHelpSpa	:= {}
	AADD(aHelpPor,"Ano do docto que ")
	AADD(aHelpPor,"originou a movimentação")
	PutSX1Help("P"+"RS8_ADANO"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	aHelpEng	:= {} 
	aHelpSpa	:= {}
	AADD(aHelpPor,"Tipo do Docto que ")
	AADD(aHelpPor,"originou a movimentação")
	PutSX1Help("P"+"RS8_ADTPNO"	,aHelpPor,aHelpEng,aHelpSpa)
	

	aHelpPor	:= {}
	aHelpEng	:= {} 
	aHelpSpa	:= {}
	AADD(aHelpPor,"Tipo do Docto que ")
	AADD(aHelpPor,"originou a movimentação")
	PutSX1Help("P"+"RS8_ADTPNO"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	aHelpEng	:= {} 
	aHelpSpa	:= {}
	AADD(aHelpPor,"Informe a Escolaridade ")
	AADD(aHelpPor,"do Funcionario Publico")
	PutSX1Help("P"+"RS9_APESC"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	aHelpEng	:= {} 
	aHelpSpa	:= {}
	AADD(aHelpPor,"Informe, caso haja, a")
	AADD(aHelpPor,"especilidade do Funcionario")
	PutSX1Help("P"+"RS9_APESP"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	aHelpEng	:= {} 
	aHelpSpa	:= {}
	AADD(aHelpPor,"Informe, Forma de Provimento")
	AADD(aHelpPor,"que Funcionario foi contrado")
	PutSX1Help("P"+"RS9_APFPRO"	,aHelpPor,aHelpEng,aHelpSpa)


	aHelpPor	:= {}
	aHelpEng	:= {} 
	aHelpSpa	:= {}
	AADD(aHelpPor,"Informe, o exercicio que se")
	AADD(aHelpPor,"refere a informacao DDMMAAAA")
	PutSX1Help("P"+"RS9_APEXER"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	aHelpEng	:= {} 
	aHelpSpa	:= {}
	AADD(aHelpPor,"Informe, o Tipo de Atividade")
	AADD(aHelpPor,"do exercicio")
	PutSX1Help("P"+"RS9_APATIV"	,aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	aHelpEng	:= {} 
	aHelpSpa	:= {}
	AADD(aHelpPor,"Informe, o Tipo de Funcao")
	AADD(aHelpPor,"no Governo que se refere o Func.")
	PutSX1Help("P"+"RS9_APFUN"	,aHelpPor,aHelpEng,aHelpSpa)




	aAdd(aSiXCpos,{"RS8","1","RS8_FILIAL+RS8_ADCCAR+DTOS(RS8_ADDTMV)","Filial+Cargo.+Dt.Alteracao","Filial+Cargo.+Dt.Alteracao","Filial+Cargo.+Dt.Alteracao"  ,"S"	 ,""	,""			,"S"})

	aAdd(aSiXCpos,{"RCL","5","RCL_FILIAL+RCL_CARGO+RCL_POSTO","Filial+Cargo+Departamento","Filial+Cargo+Departamento","Filial+Cargo+Departamento"  ,"S"	 ,""	,""			,"S"})

	aAdd(aSX2Cpos,{"RS8","",'RS8'+cEmpAnt+"0","Historico de Cargo","Historico de Cargo","Historico de Cargo","","E",0,"","RS8_FILIAL+RS8_ADCCAR+DTOS(RS8_ADDTMV)","S"})

	            // "ARQ" ,"ORD" ,"CAMPO"		,"TIPO","TAM" 			,"DEC" ,"TITULO"		   	,"TITSPA"	     		,"TITENG"		    	,"DESCRIC"								,"DESCSPA"							   ,"DESCENG"						 ,"PICTURE"	,"VALID"					,"USADO"			    ,"RELACAO"		,"F3"			,NIVEL  ,RESERV ,CH ,TRIGGER,PROPRI,BROWSE,VISUAL,CONTEXT,OBRIGAT  ,VLDUSER	,CBOX								                         	,"CBOXSPA"									                   ,CBOXENG															,PICTVAR ,WHEN														,INIBRW ,GRPSXG	,FOLDER ,PYME   ,"CONDSQL"   ,"CHKSQL"}
	aAdd(aSX3Cpos,{"RS8","01" ,"RS8_FILIAL"	,"C"    ,FWGETTAMFILIAL ,0		,"Filial      "	,"Sucursal    "	    ,"Branch	   "       ,"Filial                   "      ,"Sucursal                 "       ,"System Branch            "  ,"" 		   	,""							,"€€€€€€€€€€€€€€€"	,""		   	        ,""		    ,1     ,"€€"   ,"" ,""      ,"S"   ,"N"   ,"A" 	,"R"   ,""        ,""	    ,""		,""			,""			,""         ,""       ,""        ,"033"       ,""     ,"S"   ,""        ,""})
	aAdd(aSX3Cpos,{"RS8","02" ,"RS8_ADCCAR"   ,"C"	 ,5					,0		,"Cargo"			,"Cargo"	    		,"Cargo"		        ,"Cargo"					          ,"Cargo"					          ,"Cargo"			            ,"@!"		 	,''		                  ,"€€€€€€€€€€€€€€"	,""			   		 ,"SQ3GPE"		,1		,"†À"	 ,""  ,""		,""		,"S"	,"A"	,"R"	,""			,""			,""	,"",""																	,""		,""						,""		,""		,""		,"S"} )
	aAdd(aSX3Cpos,{"RS8","03" ,"RS8_ADDTMV"   ,"D"	 ,8					,0		,"Data Movto"		,"Data Movto"	 		,"Data Movto"			,"Data Movimentação"					,"Data Movimentação"					,"Data Movimentação"			 ,""		 	,'NAOVAZIO()'				,"€€€€€€€€€€€€€€"		,""					 ,""			,1		,"†À"	 ,""  ,""		,""		,"S"	,"A"	,"R"	,""			,""			,""	,"",""					    											,""		,""						,""		,""		,""		,"S"} )
	aAdd(aSX3Cpos,{"RS8","04" ,"RS8_ADDTMOV"  ,"C"	 ,1	           	,0		,"Tp Alteração"	,"Tp Alteração"		,"Tp Alteração"		,"Tipo de Alteração"					,"Tipo de Alteração"					,"Tipo de Alteração"			 ,"@!"			,'NAOVAZIO()'							,"€€€€€€€€€€€€€€"	   ,""				    ,"S121"			,1	    ,"†À"	 ,"" ,""		,""		,"S"	,"A"	,"R"	,""		    ,""		,""	,"",""	,""		,""						,""		,""		,""		,"S"} )
	aAdd(aSX3Cpos,{"RS8","05" ,"RS8_ADQTDE"   ,"N"	 ,3	           	,0		,"Qtde Vagas"		,"Qtde Vagas"			,"Qtde Vagas"		    ,"Quantidade de Vagas"				,"Quantidade de Vagas"				,"Quantidade de Vagas"		 ,"999"		,''						 	,"€€€€€€€€€€€€€€"	   ,""				    ,""			,1	    ,"†À"	 ,"" ,""		,""		,"S"	,"A"	,"R"	,""		    ,""		,""	,"",""	,""		,""						,""		,""		,""		,"S"} )
	aAdd(aSX3Cpos,{"RS8","06" ,"RS8_ADATO"    ,"C"	 ,4	           	,0		,"Numero Ato"		,"Numero Ato"			,"Numero Ato"			,"Numero Ato"							,"Numero Ato"							,"Numero Ato"			 		,"9999"		,'NaoVazio()'				,"€€€€€€€€€€€€€€"	   ,""				    ,""			,1	    ,"†À"	 ,"" ,""		,""		,"S"	,"A"	,"R"	,""		    ,""		,""	,"",""	,""		,""						,""		,""		,""		,"S"} )
	aAdd(aSX3Cpos,{"RS8","07" ,"RS8_ADANO"    ,"C"	 ,4	           	,0		,"Ano do Ato"		,"Ano do Ato"			,"Ano do Ato"			,"Ano do Ato"							,"Ano do Ato"							,"Ano do Ato"					,"9999"		,'NaoVazio()'				,"€€€€€€€€€€€€€€"	   ,""				    ,""			,1	    ,"†À"	 ,"" ,""		,""		,"S"	,"A"	,"R"	,""		    ,""		,""	,"",""	,""		,""						,""		,""		,""		,"S"} )
	aAdd(aSX3Cpos,{"RS8","08" ,"RS8_ADTPNOR"  ,"C"	 ,2	           	,0		,"Tp da Norma"	,"Tp da Norma"		,"Tp da Norma"		,"Tipo de Norma"						,"Tipo de Norma"						,"Tipo de Norma"			 	,"@!"			,'NaoVazio()'				,"€€€€€€€€€€€€€€"	   ,""				    ,"S122"			,1	    ,"†À"	 ,"" ,""		,""		,"S"	,"A"	,"R"	,""		    ,""		,""	,"",""	,""		,""						,""		,""		,""		,"S"} )
	

	aAdd(aSiXCpos,{"RS9","1","RS9_FILIAL+RS9_MAT","Filial+Funcionario","Filial+Funcionario","Filial+Funcionario"  ,"S"	 ,""	,""			,"S"})

	aAdd(aSX2Cpos,{"RS9","",'RS9'+cEmpAnt+"0","Dados Agente Publico","Dados Agente Publico","Dados Agente Publico","","E",0,"","RS9_FILIAL+RS9_MAT","S"})

	            // "ARQ" ,"ORD" ,"CAMPO"		,"TIPO","TAM" 			,"DEC" ,"TITULO"		   	,"TITSPA"	     		,"TITENG"		    	,"DESCRIC"								,"DESCSPA"							   ,"DESCENG"						 ,"PICTURE"	,"VALID"									,"USADO"			    ,"RELACAO"		,"F3"			,NIVEL  ,RESERV ,CH ,TRIGGER,PROPRI,BROWSE,VISUAL,CONTEXT,OBRIGAT  ,VLDUSER	,CBOX								                         	,"CBOXSPA"									                   ,CBOXENG															,PICTVAR ,WHEN														,INIBRW ,GRPSXG	,FOLDER ,PYME   ,"CONDSQL"   ,"CHKSQL"}
	aAdd(aSX3Cpos,{"RS9","01" ,"RS9_FILIAL"	,"C"    ,FWGETTAMFILIAL  ,0		,"Filial      "	,"Sucursal    "	    ,"Branch"       ,"Filial"   								,"Sucursal"                        ,"System Branch            "  ,"" 		   	,""											,"€€€€€€€€€€€€€€€"	,""		   	        ,""		    ,1     ,"€€"   ,"" ,""      ,"S"   ,"N"   ,"A" 	,"R"   ,""        ,""	    ,""		,""			,""			,""         ,""       ,""        ,"033"       ,""     ,"S"   ,""        ,""})
	aAdd(aSX3Cpos,{"RS9","02" ,"RS9_MAT"      ,"C"	 ,6					,0		,"Matricula"		,"Matricula"	    	,"Matricula"		    ,"Matricula"					       ,"Matricula"					       ,"Matricula"			        ,"999999"	 	,'NaoVazio() .And. EXISTCHAV("SRA")'	,"€€€€€€€€€€€€€€"		,""			   		 ,""			,1		,"†À"	 ,""  ,""		,""		,"N"	,"A"	,"R"	,""			,""			,""	,"",""																	,""		,""						,""		,""		,""		,"S"} )
	aAdd(aSX3Cpos,{"RS9","03" ,"RS9_APESC"    ,"C"	 ,2					,0		,"Escolar."	    ,"Escolar."	 		,"Escolar."			,"Escolaridade"					   ,"Escolaridade"				    	,"Escolaridade"				 ,""		 	,'NAOVAZIO()'								,"€€€€€€€€€€€€€€"		,""					 ,"S67"		,1		,"†À"	 ,""  ,""		,""		,"S"	,"A"	,"R"	,""			,""			,""	,"",""					    											,""		,""						,""		,""		,""		,"S"} )
	aAdd(aSX3Cpos,{"RS9","04" ,"RS9_APESP"    ,"C"	 ,255           	,0		,"Espec."	       ,"Espec"		        ,"Espec"		       ,"Especialidade"					   ,"Especialdiade"					   ,"Especialidade"				 ,"@!"			,''											,"€€€€€€€€€€€€€€"	   ,""				    ,""			,1	    ,"†À"	 ,"" ,""		,""		,"S"	,"A"	,"R"	,""		    ,""		,""	,"",""	,""		,""						,""		,""		,""		,"S"} )
	aAdd(aSX3Cpos,{"RS9","05" ,"RS9_APFPRO"   ,"C"	 ,1	           	,0		,"Forma Prov."	,"Forma Prov."		,"Forma Prov."		,"Forma de Provimento"				,"Forma de Provimento"				,"Forma de Provimento"		 ,"9"		    ,'NAOVAZIO()'										,"€€€€€€€€€€€€€€"	   ,""				    ,"S69"			,1	    ,"†À"	 ,"" ,""		,""		,"S"	,"A"	,"R"	,""		    ,""		,""	,"",""	,""		,""						,""		,""		,""		,"S"} )
	aAdd(aSX3Cpos,{"RS9","06" ,"RS9_APEXER"   ,"D"	 ,8	           	,0		,"Exercicio"		,"Exercicio"			,"Exercicio"			,"Exercicio"				       	,"Exercicio"					       ,"Exercicio"			 		,"9999"		,'NaoVazio()'								,"€€€€€€€€€€€€€€"	   ,""				    ,""			,1	    ,"†À"	 ,"" ,""		,""		,"S"	,"A"	,"R"	,""		    ,""		,""	,"",""	,""		,""						,""		,""		,""		,"S"} )
	aAdd(aSX3Cpos,{"RS9","07" ,"RS9_APATIV"   ,"C"	 ,1	           	,0		,"Exer. Ativ."	,"Exer. Ativ."		,"Exer. Ativ."		,"Exercicio da Atividade"			,"Exercicio da Atividade"			,"Exercicio da Atividade"	 ,"@!"			,'NAOVAZIO()'											,"€€€€€€€€€€€€€€"	   ,""				    ,"S68"			,1	    ,"†À"	 ,"" ,""		,""		,"S"	,"A"	,"R"	,""		    ,""		,"","","" ,""		,""						,""		,""		,""		,"S"} )
	aAdd(aSX3Cpos,{"RS9","08" ,"RS9_APFUN"    ,"C"	 ,2	           	,0		,"Fun. Gov."	    ,"Fun. Gov."		   ,"Fun. Gov."		    ,"Função do Governo"					,"Função do Governo"					,"Função do Governo"			 ,"@!"			,'NaoVazio()'								,"€€€€€€€€€€€€€€"	   ,""				    ,"S123"			,1	    ,"†À"	 ,"" ,""		,""		,"S"	,"A"	,"R"	,""		    ,""		,""	,"",""	,""		,""						,""		,""		,""		,"S"} )
	

	//         		    Grupo  		Ordem Pergunta Portugues 		Pergunta Espanhol 			Pergunta Ingles 		Variavel  Tipo  Tamanho 		Decimal Presel GSC   Valid       												Var01      Def01 DefSPA1 DefEng1 Cnt01 Var02 Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03 DefSpa3 DefEng3 Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04 Var05 Def05 DefSpa5 DefEng5 Cnt05 XF3   Pyme GrgSxg  X1_Help     X1_PICTURE
	aAdd(aSX1Cpos,{"GPM920    ","01" ,"Filial De?"       		,"¿De sucursal ?"			,"From Branch?" 		,"MV_CH1" ,"C"  ,FWGETTAMFILIAL	,0      ,0     ,"G"  ,""		 							,				    "MV_PAR01",""   ,""     ,""     ,""    ,""  ,""   ,""      ,""    ,""   ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""  ,"XM0" ,"S" ,"033" ,".RHFILDE." ,"" })
	aAdd(aSX1Cpos,{"GPM920    ","02" ,"Filial Ate?"     		,"¿A sucursal ?"   			,"To Branch?"  			,"MV_CH2" ,"C"  ,FWGETTAMFILIAL	,0      ,0     ,"G"  ,"NaoVazio()"	 						,					"MV_PAR02",""   ,""     ,""     ,""    ,""  ,""   ,""      ,""    ,""   ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""  ,"XM0" ,"S" ,"033" ,".RHFILAT." ,"" })
	aAdd(aSX1Cpos,{"GPM920    ","03" ,"Tipo de Processamento"     		,""   				,""  			,		"MV_CH3" ,	  "C"  ,1				,0      ,0    ,"C"  ,""	 								,		 			"MV_PAR03","1=Carga Inicial"   ,""     ,""     ,""    ,""  ,"2=Periodico"   ,""      ,""    ,""   ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""  ,"" ,"S" ,"" ,"" ,"" })
	aAdd(aSX1Cpos,{"GPM920    ","04" ,"Local de Gravacao"     			,""   			,""  			,"MV_CH4" ,"C"  ,15				,0      ,0     ,"G"  ,"FDAudesp()"	 									,		 			"MV_PAR04",""   ,""     ,""     ,""    ,""  ,""   ,""      ,""    ,""   ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""  ,"" ,"S" ,"" ,"" ,"" })
	aAdd(aSX1Cpos,{"GPM920    ","05" ,"Codigo da Entidade"     		,""   			,""  			,"MV_CH5" ,"C"  ,6				,0      ,0     ,"G"  ,"NaoVazio()"	 									,		 				"MV_PAR05",""   ,""     ,""     ,""    ,""  ,""   ,""      ,""    ,""   ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""  ,"" ,"S" ,"" ,"" ,"" })
	aAdd(aSX1Cpos,{"GPM920    ","06" ,"Codigo do Municipio"     		,""   			,""  			,"MV_CH6" ,"C"  ,4				,0      ,0     ,"G"  ,"NaoVazio()"	 									,		 			"MV_PAR06",""   ,""     ,""     ,""    ,""  ,""   ,""      ,""    ,""   ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""  ,"" ,"S" ,"" ,"" ,"" })
	
	aAdd(aSX1Cpos,{"GPM920    ","07" ,"Exercicio (Ano)"     			,""   			,""  			,"MV_CH7" ,"C"  ,4				,0      ,0     ,"G"  ,""	 											,		 			"MV_PAR07",""   ,""     ,""     ,""    ,""  ,""   ,""      ,""    ,""   ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""  ,"" ,"S" ,"" ,"" ,"" })
	aAdd(aSX1Cpos,{"GPM920    ","08" ,"Mes e Ano de Competencia"     	,""   			,""  			,"MV_CH8" ,"C"  ,6				,0      ,0     ,"G"  ,""	 											,		 			"MV_PAR08",""   ,""     ,""     ,""    ,""  ,""   ,""      ,""    ,""   ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""  ,"" ,"S" ,"" ,"" ,"" })
	aAdd(aSX1Cpos,{"GPM920    ","09" ,"Dt. de Competência De?"    		,""   			,""  			,"MV_CH9" ,"D"  ,8				,0      ,0     ,"G"  ,"NaoVazio()"	 											,		 	"MV_PAR09",""   ,""     ,""     ,""    ,""  ,""   ,""      ,""    ,""   ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""  ,"" ,"S" ,"" ,"" ,"" })
	aAdd(aSX1Cpos,{"GPM920    ","10" ,"Dt. de Competência Ate?"     	,""   			,""  			,"MV_CH10" ,"D"  ,8				,0      ,0     ,"G"  ,"NaoVazio() .And. VldDtComp(MV_PAR09, MV_PAR10)"	 											,		 	"MV_PAR10",""   ,""     ,""     ,""    ,""  ,""   ,""      ,""    ,""   ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""  ,"" ,"S" ,"" ,"" ,"" })
	
	aAdd(aSX1Cpos,{"GPM920    ","11" ,"Data de Geracao"     			,""   			,""  			,"MV_CH11" ,"D"  ,8				,0      ,0     ,"G"  ,""	 											,		 			"MV_PAR11",""   ,""     ,""     ,""    ,""  ,""   ,""      ,""    ,""   ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""  ,"" ,"S" ,"" ,"" ,"" })
	aAdd(aSX1Cpos,{"GPM920    ","12" ,"Situacoes"		     			,""   			,""  			,"MV_CH12","C"  ,15				,0      ,0     ,"G"  ,"fSituacao()"	 									,		 			"MV_PAR12",""   ,""     ,""     ,""    ,""  ,""   ,""      ,""    ,""   ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""  ,"" ,"S" ,"" ,"" ,"" })
	aAdd(aSX1Cpos,{"GPM920    ","13" ,"Categorias"		     			,""   			,""  			,"MV_CH13" ,"C" ,15				,0      ,0     ,"G"  ,"fCategoria()"	 								,		 			"MV_PAR13",""   ,""     ,""     ,""    ,""  ,""   ,""      ,""    ,""   ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""  ,"" ,"S" ,"" ,"" ,"" })
	aAdd(aSX1Cpos,{"GPM920    ","14" ,"Tipos de XML"		     		,""   			,""  			,"MV_CH14" ,"C" ,15				,0      ,0     ,"G"  ,"AudXML()"	 									,		 			"MV_PAR14",""   ,""     ,""     ,""    ,""  ,""   ,""      ,""    ,""   ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""  ,"" ,"S" ,"" ,"" ,"" })

	aHelpP := {}
	AAdd(aHelpP,"Carga Inicial - Dados existentes em geral.")
	AAdd(aHelpP," Periodico - Informações referente a determonado período")
	AAdd(aHelpP," como filtro dos dados.")
	PutSX1Help( "P"+".GPM92003.", aHelpP, aHelpP, aHelpP )

	aHelpP := {}  
	AAdd(aHelpP,"Informe o local e o nome do arquivo para,")
	AAdd(aHelpP," a gravação, ex: C:\Audesp\audesp")
	PutSX1Help( "P"+".GPM92004.", aHelpP, aHelpP, aHelpP )

	aHelpP := {}
	AAdd(aHelpP,"Mês e Ano de competência no formato: ")
	AAdd(aHelpP," MMAAAA, competencia de referencia ")
	AAdd(aHelpP," para Entrega periodica de todos os ")
	AAdd(aHelpP," XML´s, exceto Quadro de Pessoal ")
	
	
	PutSX1Help( "P"+".GPM92008.", aHelpP, aHelpP, aHelpP )
	
	aHelpP := {}
	AAdd(aHelpP," Data Inicial do Período de ")
	AAdd(aHelpP," Referência para entrega  ")
	AAdd(aHelpP," Periódica do XML Quadro Pessoal.")
	PutSX1Help( "P"+".GPM92009.", aHelpP, aHelpP, aHelpP )
	
	aHelpP := {}
	AAdd(aHelpP," Data Final do Período de ")
	AAdd(aHelpP," Referência para entrega  ")
	AAdd(aHelpP," Periódica do XML Quadro Pessoal.")
	PutSX1Help( "P"+".GPM92010.", aHelpP, aHelpP, aHelpP )
	
	aHelpP := {}
	AAdd(aHelpP,"Registra a Data de geração dos arquivos.")
	PutSX1Help( "P"+".GPM92011.", aHelpP, aHelpP, aHelpP )

	aHelpP := {}
	AAdd(aHelpP,"Filtre as situações contratuais que")
	AAdd(aHelpP," deseja utilizar")
	PutSX1Help( "P"+".GPM92012.", aHelpP, aHelpP, aHelpP )
	
	aHelpP := {}
	AAdd(aHelpP,"Filtre as categorias que deseja utilizar.")
	PutSX1Help( "P"+".GPM92013.", aHelpP, aHelpP, aHelpP )
	
	aHelpP := {}
	AAdd(aHelpP,"Tipos de processamento para geração ")
	AAdd(aHelpP," do arquivo.")
	PutSX1Help( "P"+".GPM92014.", aHelpP, aHelpP, aHelpP )

	AtuDic()
	
Return	
	
/*/{Protheus.doc} AtuDic()
- Realiza atualização do dicionário de dados.
@author: 	Inovação RH
@since:		
/*/	
Static Function AtuDic()
	
	// Executa o processamento dos arquivos
	oProcess:=	MsNewProcess():New( {|lEnd| AtuDicSX(oProcess) } , OemToAnsi('Processando') , OemToAnsi('Atualizando novas tabelas') )     //"Efetuando Conversão da Base"
	oProcess:Activate()
		
Return(Nil)	


Static Function AtuDicSX(oProcess)
	
	FSAtuSX2() 
	FSAtuSX3()
	FSAtuSIX()
	FSAtuSXB()
	
Return(Nil)	

//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX2
Função de processamento da gravação do SX2 - Arquivos

@author TOTVS Protheus
@since  25/10/2016
@obs    Gerado por EXPORDIC - V.5.2.1.0 EFS / Upd. V.4.20.15 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX2()
Local aEstrut   := {}
Local aSX2      := {}
Local cAlias    := ""
Local cCpoUpd   := "X2_ROTINA /X2_UNICO  /X2_DISPLAY/X2_SYSOBJ /X2_USROBJ /X2_POSLGT /"
Local cEmpr     := ""
Local cPath     := ""
Local nI        := 0
Local nJ        := 0

AutoGrLog( "Ínicio da Atualização" + " SX2" + CRLF )

aEstrut := { "X2_CHAVE"  , "X2_PATH"   , "X2_ARQUIVO", "X2_NOME"   , "X2_NOMESPA", "X2_NOMEENG", "X2_MODO"   , ;
             "X2_TTS"    , "X2_ROTINA" , "X2_PYME"   , "X2_UNICO"  , "X2_DISPLAY", "X2_SYSOBJ" , "X2_USROBJ" , ;
             "X2_POSLGT" , "X2_MODOEMP", "X2_MODOUN" , "X2_MODULO" }


dbSelectArea( "SX2" )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cPath := IIf( Right( AllTrim( cPath ), 1 ) <> "\", PadR( AllTrim( cPath ) + "\", Len( cPath ) ), cPath )
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

//
// Tabela RI5
//
aAdd( aSX2, { ;
	'RI5'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'RI5'+cEmpr																, ; //X2_ARQUIVO
	'Documentos'															, ; //X2_NOME
	'Documentos'															, ; //X2_NOMESPA
	'Documents'																, ; //X2_NOMEENG
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'RI5_FILIAL+RI5_ANO+RI5_NUMDOC+RI5_TIPDOC'								, ; //X2_UNICO
	''																		, ; //X2_DISPLAY
	'VDFM200'																, ; //X2_SYSOBJ
	''																		, ; //X2_USROBJ
	'1'																		, ; //X2_POSLGT
	'C'																		, ; //X2_MODOEMP
	'C'																		, ; //X2_MODOUN
	7																		} ) //X2_MODULO

//
// Tabela RI6
//
aAdd( aSX2, { ;
	'RI6'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'RI6'+cEmpr																, ; //X2_ARQUIVO
	'Itens de Documentos'													, ; //X2_NOME
	'Items de Documentos'													, ; //X2_NOMESPA
	'Document items'														, ; //X2_NOMEENG
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'RI6_FILIAL+RI6_CODITE'													, ; //X2_UNICO
	''																		, ; //X2_DISPLAY
	'VDM210F'																, ; //X2_SYSOBJ
	''																		, ; //X2_USROBJ
	'1'																		, ; //X2_POSLGT
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	7																		} ) //X2_MODULO

//
// Tabela RS8
//
aAdd( aSX2, { ;
	'RS8'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'RS8'+cEmpr															, ; //X2_ARQUIVO
	'Historico de Vagas Audesp'											, ; //X2_NOME
	'Historico de Vagas Audesp'											, ; //X2_NOMESPA
	'Historico de Vagas Audesp'											, ; //X2_NOMEENG
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'RS8_FILIAL+RS8_ADCAR+RS8_ADDTMV'									, ; //X2_UNICO
	''																		, ; //X2_DISPLAY
	''																, ; //X2_SYSOBJ
	''																		, ; //X2_USROBJ
	'1'																		, ; //X2_POSLGT
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	7																		} ) //X2_MODULO


//
// Tabela RS9
//
aAdd( aSX2, { ;
	'RS9'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'RS8'+cEmpr															, ; //X2_ARQUIVO
	'Dados de Agentes Publicos'											, ; //X2_NOME
	'Dados de Agentes Publicos'											, ; //X2_NOMESPA
	'Dados de Agentes Publicos'											, ; //X2_NOMEENG
	'E'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'RS9_FILIAL+RS9_APMAT'												, ; //X2_UNICO
	''																		, ; //X2_DISPLAY
	''																		, ; //X2_SYSOBJ
	''																		, ; //X2_USROBJ
	'1'																		, ; //X2_POSLGT
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	7																		} ) //X2_MODULO


//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSX2 ) )

dbSelectArea( "SX2" )
dbSetOrder( 1 )

For nI := 1 To Len( aSX2 )

	oProcess:IncRegua2( "Atualizando Arquivos (SX2)..." )

	If !SX2->( dbSeek( aSX2[nI][1] ) )

		If !( aSX2[nI][1] $ cAlias )
			cAlias += aSX2[nI][1] + "/"
			AutoGrLog( "Foi incluída a tabela " + aSX2[nI][1] )
		EndIf

		RecLock( "SX2", .T. )
		For nJ := 1 To Len( aSX2[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				If AllTrim( aEstrut[nJ] ) == "X2_ARQUIVO"
					FieldPut( FieldPos( aEstrut[nJ] ), SubStr( aSX2[nI][nJ], 1, 3 ) + cEmpAnt +  "0" )
				Else
					FieldPut( FieldPos( aEstrut[nJ] ), aSX2[nI][nJ] )
				EndIf
			EndIf
		Next nJ
		MsUnLock()

	Else

		If  !( StrTran( Upper( AllTrim( SX2->X2_UNICO ) ), " ", "" ) == StrTran( Upper( AllTrim( aSX2[nI][12]  ) ), " ", "" ) )
			RecLock( "SX2", .F. )
			SX2->X2_UNICO := aSX2[nI][12]
			MsUnlock()

			If MSFILE( RetSqlName( aSX2[nI][1] ),RetSqlName( aSX2[nI][1] ) + "_UNQ"  )
				TcInternal( 60, RetSqlName( aSX2[nI][1] ) + "|" + RetSqlName( aSX2[nI][1] ) + "_UNQ" )
			EndIf

			AutoGrLog( "Foi alterada a chave única da tabela " + aSX2[nI][1] )
		EndIf
 
		RecLock( "SX2", .F. )
		For nJ := 1 To Len( aSX2[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				If PadR( aEstrut[nJ], 10 ) $ cCpoUpd
					FieldPut( FieldPos( aEstrut[nJ] ), aSX2[nI][nJ] )
				EndIf

			EndIf
		Next nJ
		MsUnLock()

	EndIf

Next nI

AutoGrLog( CRLF + "Final da Atualização" + " SX2" + CRLF + Replicate( "-", 128 ) + CRLF )

Return NIL



//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX3
Função de processamento da gravação do SX3 - Campos

@author TOTVS Protheus
@since  25/10/2016
@obs    Gerado por EXPORDIC - V.5.2.1.0 EFS / Upd. V.4.20.15 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX3()
Local aEstrut   := {}
Local aSX3      := {}
Local cAlias    := ""
Local cAliasAtu := ""
Local cMsg      := ""
Local cSeqAtu   := ""
Local cX3Campo  := ""
Local cX3Dado   := ""
Local lTodosNao := .F.
Local lTodosSim := .F.
Local nI        := 0
Local nJ        := 0
Local nOpcA     := 0
Local nPosArq   := 0
Local nPosCpo   := 0
Local nPosOrd   := 0
Local nPosSXG   := 0
Local nPosTam   := 0
Local nPosVld   := 0
Local nSeqAtu   := 0
Local nTamSeek  := Len( SX3->X3_CAMPO )

AutoGrLog( "Ínicio da Atualização" + " SX3" + CRLF )

aEstrut := { { "X3_ARQUIVO", 0 }, { "X3_ORDEM"  , 0 }, { "X3_CAMPO"  , 0 }, { "X3_TIPO"   , 0 }, { "X3_TAMANHO", 0 }, { "X3_DECIMAL", 0 }, { "X3_TITULO" , 0 }, ;
             { "X3_TITSPA" , 0 }, { "X3_TITENG" , 0 }, { "X3_DESCRIC", 0 }, { "X3_DESCSPA", 0 }, { "X3_DESCENG", 0 }, { "X3_PICTURE", 0 }, { "X3_VALID"  , 0 }, ;
             { "X3_USADO"  , 0 }, { "X3_RELACAO", 0 }, { "X3_F3"     , 0 }, { "X3_NIVEL"  , 0 }, { "X3_RESERV" , 0 }, { "X3_CHECK"  , 0 }, { "X3_TRIGGER", 0 }, ;
             { "X3_PROPRI" , 0 }, { "X3_BROWSE" , 0 }, { "X3_VISUAL" , 0 }, { "X3_CONTEXT", 0 }, { "X3_OBRIGAT", 0 }, { "X3_VLDUSER", 0 }, { "X3_CBOX"   , 0 }, ;
             { "X3_CBOXSPA", 0 }, { "X3_CBOXENG", 0 }, { "X3_PICTVAR", 0 }, { "X3_WHEN"   , 0 }, { "X3_INIBRW" , 0 }, { "X3_GRPSXG" , 0 }, { "X3_FOLDER" , 0 }, ;
             { "X3_CONDSQL", 0 }, { "X3_CHKSQL" , 0 }, { "X3_IDXSRV" , 0 }, { "X3_ORTOGRA", 0 }, { "X3_TELA"   , 0 }, { "X3_POSLGT" , 0 }, { "X3_IDXFLD" , 0 }, ;
             { "X3_AGRUP"  , 0 }, { "X3_PYME"   , 0 } }

aEval( aEstrut, { |x| x[2] := SX3->( FieldPos( x[1] ) ) } )

//
// Campos Tabela RI5
//
aAdd( aSX3, { ;
	'RI5'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'RI5_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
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
	Chr(128) + Chr(128)														, ; //X3_RESERV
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
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'RI5'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'RI5_OK'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Marca'																	, ; //X3_TITULO
	'Marca'																	, ; //X3_TITSPA
	'Brand'																	, ; //X3_TITENG
	'Marca'																	, ; //X3_DESCRIC
	'Marca'																	, ; //X3_DESCSPA
	'Brand'																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'RI5'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'RI5_ANO'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Ano do Docum'															, ; //X3_TITULO
	'Ano Docum.'															, ; //X3_TITSPA
	'Year Doc'																, ; //X3_TITENG
	'Ano do Documento'														, ; //X3_DESCRIC
	'Ano del Documento'														, ; //X3_DESCSPA
	'Year of Document'														, ; //X3_DESCENG
	'9999'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'RI5'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'RI5_NUMDOC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nro. Docum.'															, ; //X3_TITULO
	'Nº Docum.'																, ; //X3_TITSPA
	'Doc Number'															, ; //X3_TITENG
	'Nro. Do Documento'														, ; //X3_DESCRIC
	'Nº del Documento'														, ; //X3_DESCSPA
	'Document Number'														, ; //X3_DESCENG
	'9999'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'RI5'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'RI5_TIPDOC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo Docum.'															, ; //X3_TITULO
	'Tipo Docum.'															, ; //X3_TITSPA
	'Doc Type'																, ; //X3_TITENG
	'Tipo Documento'														, ; //X3_DESCRIC
	'Tipo Documento'														, ; //X3_DESCSPA
	'Document Type'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'VALIDRCC("S100",M->RI5_TIPDOC,1,3)'									, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'S100'																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'RI5'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'RI5_DESTIP'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc.Tp.Docu'															, ; //X3_TITULO
	'Desc.Tp.Docu'															, ; //X3_TITSPA
	'Doc Tp Desc'															, ; //X3_TITENG
	'Desc.Tp.Docum.'														, ; //X3_DESCRIC
	'Desc.Tp.Docum.'														, ; //X3_DESCSPA
	'Document Type Description'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'FDESCRCC("S100",RI5_TIPDOC,1,3,4,30)'									, ; //X3_RELACAO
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
	'FDESCRCC("S100",RI5_TIPDOC,1,3,4,30)'									, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'RI5'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'RI5_DTATPO'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Data Docum.'															, ; //X3_TITULO
	'Fecha Docum'															, ; //X3_TITSPA
	'Document Dt'															, ; //X3_TITENG
	'Data do Documento'														, ; //X3_DESCRIC
	'Fecha de Documento'													, ; //X3_DESCSPA
	'Document Date'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'Database()'															, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'RI5'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'RI5_DTAPUB'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Data Public.'															, ; //X3_TITULO
	'Fecha Public'															, ; //X3_TITSPA
	'Publ Date'																, ; //X3_TITENG
	'Data da Publicação'													, ; //X3_DESCRIC
	'Fecha de Publicacion'													, ; //X3_DESCSPA
	'Publication Date'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'RI5'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'RI5_TXTCAB'															, ; //X3_CAMPO
	'M'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Texto Cabec.'															, ; //X3_TITULO
	'Texto Encab'															, ; //X3_TITSPA
	'Header Text'															, ; //X3_TITENG
	'Texto Cabeç. Publicação'												, ; //X3_DESCRIC
	'Texto Encab. Publicacion'												, ; //X3_DESCSPA
	'Publishing Header Text'												, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'RI5'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'RI5_TXTROD'															, ; //X3_CAMPO
	'M'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Texto Rodape'															, ; //X3_TITULO
	'Texto Nota'															, ; //X3_TITSPA
	'Footer Text'															, ; //X3_TITENG
	'Texto Rodap.Publicação'												, ; //X3_DESCRIC
	'Texto Nota pie Publicacio'												, ; //X3_DESCSPA
	'Footer Text to be Publish'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'RI5'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'RI5_STATUS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Status Docum'															, ; //X3_TITULO
	'Estatus Doc'															, ; //X3_TITSPA
	'Doc Status'															, ; //X3_TITENG
	'Status do Documento'													, ; //X3_DESCRIC
	'Estatus de documento'													, ; //X3_DESCSPA
	'Document Status'														, ; //X3_DESCENG
	'9'																		, ; //X3_PICTURE
	'Pertence("123")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"2"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Automatico;2=Manual;3=Reservado'										, ; //X3_CBOX
	'1=Automatico;2=Manual;3=Reservado'										, ; //X3_CBOXSPA
	'1=Automatic;2=Manual;3=Reserved'										, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'RI5'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'RI5_TPARQ'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo Arquivo'															, ; //X3_TITULO
	'Tipo Archivo'															, ; //X3_TITSPA
	'File Type'																, ; //X3_TITENG
	'Tipo do Arquivo'														, ; //X3_DESCRIC
	'Tipo de Archivo'														, ; //X3_DESCSPA
	'File Type'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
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
	'1=Lista;2=Paragrafo'													, ; //X3_CBOX
	'1=Lista;2=Parrafo'														, ; //X3_CBOXSPA
	'1=List;2=Paragraph'													, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'RI5'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'RI5_SOLRES'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	20																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Lot.Sol.Res.'															, ; //X3_TITULO
	'Asig.Sol.Res'															, ; //X3_TITSPA
	'Res.Req.Cap.'															, ; //X3_TITENG
	'Lotac. Solicitante Reserv'												, ; //X3_DESCRIC
	'Asign. Solicitante Reserv'												, ; //X3_DESCSPA
	'Reserv. Requester Capac.'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Existcpo("SQB")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SQB'																	, ; //X3_F3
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
	'025'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'RI5'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'RI5_DESSOL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Des.Lot.Sol.'															, ; //X3_TITULO
	'Des.Asig.Sol'															, ; //X3_TITSPA
	'Req.Cap.Desc'															, ; //X3_TITENG
	'Descr.Lotac.Solicitante'												, ; //X3_DESCRIC
	'Descr.Asign.Solicitante'												, ; //X3_DESCSPA
	'Requester Capacity Desc.'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'Iif(!INCLUI,Posicione("SQB",1,xFilial("SQB")+RI5->RI5_SOLRES,"QB_DESCRIC"),"")', ; //X3_RELACAO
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
	'Posicione("SQB",1,xFilial("SQB")+RI5->RI5_SOLRES,"QB_DESCRIC")'		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'RI5'																	, ; //X3_ARQUIVO
	'15'																	, ; //X3_ORDEM
	'RI5_DTCANC'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Data Canc'																, ; //X3_TITULO
	'Fch Anul'																, ; //X3_TITSPA
	'Cancell.Date'															, ; //X3_TITENG
	'Data Cancel'															, ; //X3_DESCRIC
	'Fecha anulacion'														, ; //X3_DESCSPA
	'Cancel Date'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'2'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'RI5'																	, ; //X3_ARQUIVO
	'16'																	, ; //X3_ORDEM
	'RI5_MOTCAN'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	50																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Motivo Canc.'															, ; //X3_TITULO
	'Motivo Canc.'															, ; //X3_TITSPA
	'Motivo Canc.'															, ; //X3_TITENG
	'Motivo Cancelamento'													, ; //X3_DESCRIC
	'Motivo Cancelamento'													, ; //X3_DESCSPA
	'Motivo Cancelamento'													, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

//
// Campos Tabela RI6
//
aAdd( aSX3, { ;
	'RI6'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'RI6_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'RI6'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'RI6_CODITE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Codigo Item'															, ; //X3_TITULO
	'Codigo Item'															, ; //X3_TITSPA
	'Item Code'																, ; //X3_TITENG
	'Código do Item'														, ; //X3_DESCRIC
	'Codigo de Item'														, ; //X3_DESCSPA
	'Item Code'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'GetSXENum("RI6","RI6_CODITE")'											, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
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
	'Empty(M->RI6_CODITE)'													, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'RI6'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'RI6_TABORI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tab. Origem'															, ; //X3_TITULO
	'Tab. Origen'															, ; //X3_TITSPA
	'Source Tab'															, ; //X3_TITENG
	'Tabela Origem'															, ; //X3_DESCRIC
	'Tabela Origen'															, ; //X3_DESCSPA
	'Source Table'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'RI6'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'RI6_CPF'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	11																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'CPF'																	, ; //X3_TITULO
	'RPF'																	, ; //X3_TITSPA
	'CPF'																	, ; //X3_TITENG
	'CPF'																	, ; //X3_DESCRIC
	'RPF'																	, ; //X3_DESCSPA
	'CPF'																	, ; //X3_DESCENG
	'@R 999.999.999-99'														, ; //X3_PICTURE
	'ExistCpo("SQG",M->RI6_CPF,3)'											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'RI6'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'RI6_FILMAT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial SRA'															, ; //X3_TITULO
	'Sucursal SRA'															, ; //X3_TITSPA
	'SRA Branch'															, ; //X3_TITENG
	'Filial da SRA'															, ; //X3_DESCRIC
	'Sucursal de la SRA'													, ; //X3_DESCSPA
	'SRA Branch'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'ExistCpo("SM0",cEmpAnt+M-> RI6_FILMAT)'								, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'XM0'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'RI6'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'RI6_MAT'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Matricula'																, ; //X3_TITULO
	'Matricula'																, ; //X3_TITSPA
	'Registration'															, ; //X3_TITENG
	'Matricula'																, ; //X3_DESCRIC
	'Matricula'																, ; //X3_DESCSPA
	'Registration'															, ; //X3_DESCENG
	'999999'																, ; //X3_PICTURE
	'Vazio () .Or.ExistCpoRh("SRA",M->RI6_MAT,1,M->RI6_FILMAT)'				, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SRA'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'RI6'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'RI6_NOME'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nome'																	, ; //X3_TITULO
	'Nombre'																, ; //X3_TITSPA
	'Name'																	, ; //X3_TITENG
	'Nome Servidor/Membro'													, ; //X3_DESCRIC
	'Nombre Servidor/Miembro'												, ; //X3_DESCSPA
	'Server/Member Name'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'RI6NOMERLC()'															, ; //X3_RELACAO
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
	'RI6NOMERLC()'															, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'RI6'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'RI6_CHAVE'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	200																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Chave'																	, ; //X3_TITULO
	'Clave'																	, ; //X3_TITSPA
	'Key'																	, ; //X3_TITENG
	'Chave da Tabela Origem'												, ; //X3_DESCRIC
	'Clave de Tabla Orgien'													, ; //X3_DESCSPA
	'Source Table Key'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'RI6'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'RI6_CHVIDX'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Indice Chave'															, ; //X3_TITULO
	'Indice Clave'															, ; //X3_TITSPA
	'Key Index'																, ; //X3_TITENG
	'Indice Chave'															, ; //X3_DESCRIC
	'Indice Clave'															, ; //X3_DESCSPA
	'Key Index'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'RI6'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'RI6_TIPDOC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo Documen'															, ; //X3_TITULO
	'Tipo Documen'															, ; //X3_TITSPA
	'Doc Type'																, ; //X3_TITENG
	'Tipo Documento'														, ; //X3_DESCRIC
	'Tipo Documento'														, ; //X3_DESCSPA
	'Document Type'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'VALIDRCC("S100", RI6_TIPDOC, 1, 3)'									, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'S100'																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'RI6'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'RI6_DESTIP'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc.Tp.Docu'															, ; //X3_TITULO
	'Desc.Tp.Docu'															, ; //X3_TITSPA
	'Doc Tp Desc'															, ; //X3_TITENG
	'Desc.Tp.Docu'															, ; //X3_DESCRIC
	'Desc.Tp.Docu'															, ; //X3_DESCSPA
	'Document Type Description'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'fDescRCC("S100",RI6_TIPDOC,1,3,4,30)'									, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'fDescRCC("S100",RI6_TIPDOC,1,3,4,30)'									, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'RI6'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'RI6_CLASTP'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Classif.Tp.D'															, ; //X3_TITULO
	'Clasif.Tp.D'															, ; //X3_TITSPA
	'Classif.Tp.D'															, ; //X3_TITENG
	'Classif.Tp.Docum.'														, ; //X3_DESCRIC
	'Clasif.Tp.Docum.'														, ; //X3_DESCSPA
	'Classif.Tp.Document'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'VALIDRCC("S101", RI6_CLASTP, 1,2)'										, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'S101'																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'RI6'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'RI6_DESCLA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc.Class.D'															, ; //X3_TITULO
	'Desc.Clas.D'															, ; //X3_TITSPA
	'Doc.Des.Clas'															, ; //X3_TITENG
	'Desc.Class.Docum.'														, ; //X3_DESCRIC
	'Desc.Clas.Docum.'														, ; //X3_DESCSPA
	'Document.Desc.Class.'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'FDESCRCC("S101", RI6_CLASTP, 1, 2, 3, 30)'								, ; //X3_RELACAO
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
	'FDESCRCC("S101", RI6_CLASTP, 1, 2, 3, 30)'								, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'RI6'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'RI6_DTATPO'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Data Disp.At'															, ; //X3_TITULO
	'Fecha Disp A'															, ; //X3_TITSPA
	'Disp.DateAct'															, ; //X3_TITENG
	'Data Disp.Ato/Portaria'												, ; //X3_DESCRIC
	'Fecha Disp. Acto/Resol'												, ; //X3_DESCSPA
	'Disp.Date Act/Ordinance'												, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'Database()'															, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'RI6'																	, ; //X3_ARQUIVO
	'15'																	, ; //X3_ORDEM
	'RI6_ANO'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Ano do Docum'															, ; //X3_TITULO
	'Ano de Docum'															, ; //X3_TITSPA
	'Year Doc'																, ; //X3_TITENG
	'Ano do Documento'														, ; //X3_DESCRIC
	'Ano de Documento'														, ; //X3_DESCSPA
	'Year of Document'														, ; //X3_DESCENG
	'9999'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'RI6'																	, ; //X3_ARQUIVO
	'16'																	, ; //X3_ORDEM
	'RI6_NUMDOC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nro. Do Docu'															, ; //X3_TITULO
	'Nº del Doc.'															, ; //X3_TITSPA
	'Doc Number'															, ; //X3_TITENG
	'Nro. Do Documento'														, ; //X3_DESCRIC
	'Nº del Documento'														, ; //X3_DESCSPA
	'Document Number'														, ; //X3_DESCENG
	'9999'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'RI6'																	, ; //X3_ARQUIVO
	'17'																	, ; //X3_ORDEM
	'RI6_TXTHIS'															, ; //X3_CAMPO
	'M'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Texto Hist'															, ; //X3_TITULO
	'Texto Hist'															, ; //X3_TITSPA
	'Hist Text'																, ; //X3_TITENG
	'Texto do Item Historico'												, ; //X3_DESCRIC
	'Texto del Item Historico'												, ; //X3_DESCSPA
	'Item Text History'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'RI6'																	, ; //X3_ARQUIVO
	'18'																	, ; //X3_ORDEM
	'RI6_TXTITE'															, ; //X3_CAMPO
	'M'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Texto do Ite'															, ; //X3_TITULO
	'Texto de Ite'															, ; //X3_TITSPA
	'Item Text'																, ; //X3_TITENG
	'Texto do Item a Publicar'												, ; //X3_DESCRIC
	'Texto de Item a Publicar'												, ; //X3_DESCSPA
	'Item Text to be Published'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'RI6'																	, ; //X3_ARQUIVO
	'19'																	, ; //X3_ORDEM
	'RI6_STATUS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Status Item'															, ; //X3_TITULO
	'Estatus Item'															, ; //X3_TITSPA
	'Item Status'															, ; //X3_TITENG
	'Status do Item'														, ; //X3_DESCRIC
	'Estatus de Item'														, ; //X3_DESCSPA
	'Item Status'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("1234")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"2"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(135) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Gerado pelo Sistema;2=Criado Manualmente;3=Alterado;4=Cancelado'		, ; //X3_CBOX
	'1=Generado por el Sistema;2=Creado Manualmente;3=Modificado;4=Anulado'		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'RI6'																	, ; //X3_ARQUIVO
	'20'																	, ; //X3_ORDEM
	'RI6_OK'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Marca'																	, ; //X3_TITULO
	'Marca'																	, ; //X3_TITSPA
	'Brand'																	, ; //X3_TITENG
	'Marca'																	, ; //X3_DESCRIC
	'Marca'																	, ; //X3_DESCSPA
	'Brand'																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'RI6'																	, ; //X3_ARQUIVO
	'21'																	, ; //X3_ORDEM
	'RI6_DTCANC'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Data Canc'																, ; //X3_TITULO
	'Fecha Anul'															, ; //X3_TITSPA
	'Cancell Date'															, ; //X3_TITENG
	'Data de Cancelamento'													, ; //X3_DESCRIC
	'Fecha de Anulacion'													, ; //X3_DESCSPA
	'Cancellation Date'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'RI6'																	, ; //X3_ARQUIVO
	'22'																	, ; //X3_ORDEM
	'RI6_USCANC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Usuario Canc'															, ; //X3_TITULO
	'Usuario Anul'															, ; //X3_TITSPA
	'User Canc'																, ; //X3_TITENG
	'Usuario que cancelou'													, ; //X3_DESCRIC
	'Usuario que anulo'														, ; //X3_DESCSPA
	'User that canceled'													, ; //X3_DESCENG
	'999999'																, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(128) + Chr(128)														, ; //X3_RESERV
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'RI6'																	, ; //X3_ARQUIVO
	'23'																	, ; //X3_ORDEM
	'RI6_DTEFEI'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Dt.Efeito'																, ; //X3_TITULO
	'Fch.Efecto'															, ; //X3_TITSPA
	'Effect Dt'																, ; //X3_TITENG
	'Data de Efeito'														, ; //X3_DESCRIC
	'Fecha de efecto'														, ; //X3_DESCSPA
	'Effect Date'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'RI6'																	, ; //X3_ARQUIVO
	'24'																	, ; //X3_ORDEM
	'RI6_FILSUB'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fil. Substit'															, ; //X3_TITULO
	'Suc.Sustit.'															, ; //X3_TITSPA
	'Repl Branch'															, ; //X3_TITENG
	'Filial do Substituto'													, ; //X3_DESCRIC
	'Sucursal del sustituto'												, ; //X3_DESCSPA
	'Replacement Branch'													, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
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
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'2'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'RI6'																	, ; //X3_ARQUIVO
	'25'																	, ; //X3_ORDEM
	'RI6_MATSUB'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Matr.Substit'															, ; //X3_TITULO
	'Matr.Substit'															, ; //X3_TITSPA
	'Repl Registe'															, ; //X3_TITENG
	'Matricula do Substituto'												, ; //X3_DESCRIC
	'Matricula del sustituto'												, ; //X3_DESCSPA
	'Replacement Register'													, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'2'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME


aAdd( aSX3, { ;
	'RI6'																	, ; //X3_ARQUIVO
	'26'																	, ; //X3_ORDEM
	'RI6_FILCRG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	FWGETTAMFILIAL														, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fil Cargo'															, ; //X3_TITULO
	'Fil Cargo'															, ; //X3_TITSPA
	'Fil Cargo'															, ; //X3_TITENG
	'Filial do Cargo'												, ; //X3_DESCRIC
	'Filial do Cargo'												, ; //X3_DESCSPA
	'Filial do Cargo'													, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'2'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
	'RI6'																	, ; //X3_ARQUIVO
	'27'																	, ; //X3_ORDEM
	'RI6_CARGO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cargo'															, ; //X3_TITULO
	'Cargo'															, ; //X3_TITSPA
	'Cargo'															, ; //X3_TITENG
	'Cargo'												, ; //X3_DESCRIC
	'Cargo'												, ; //X3_DESCSPA
	'Cargo'													, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'2'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME


aAdd( aSX3, { ;
	'RI6'																	, ; //X3_ARQUIVO
	'28'																	, ; //X3_ORDEM
	'RI6_DESCCA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc.Cargo'															, ; //X3_TITULO
	'Desc.Cargo'															, ; //X3_TITSPA
	'Desc.Cargo'															, ; //X3_TITENG
	'Descricao do Cargo'												, ; //X3_DESCRIC
	'Descricao do Cargo'												, ; //X3_DESCSPA
	'Descricao do Cargo'													, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'2'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

//
// Campos Tabela RS8
//
aAdd( aSX3, { ;
	'RS8'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'RS8_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	FWGETTAMFILIAL																		, ; //X3_TAMANHO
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
	Chr(128) + Chr(128)														, ; //X3_RESERV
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
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'RS8'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'RS8_ADCCAR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod.Cargo'															, ; //X3_TITULO
	'Cod.Cargo'															, ; //X3_TITSPA
	'Cod.Cargo'															, ; //X3_TITENG
	'Codigo do Cargo'															, ; //X3_DESCRIC
	'Codigo do Cargo'															, ; //X3_DESCSPA
	'Codigo do Cargo'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'RS8'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'RS8_ADDTMV'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Dt.Movimento'																, ; //X3_TITULO
	'Dt.Movimento'															, ; //X3_TITSPA
	'Dt.Movimento'																, ; //X3_TITENG
	'Data de Mvto'														, ; //X3_DESCRIC
	'Data de Mvto'														, ; //X3_DESCSPA
	'Data de Mvto'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'RS8'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'RS8_ADQTDE'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Qtde Vagas'															, ; //X3_TITULO
	'Qtde Vagas'									 						, ; //X3_TITSPA
	'Qtde Vagas'															, ; //X3_TITENG
	'Quantidade de Vagas'												, ; //X3_DESCRIC
	'Quantidade de Vagas'												, ; //X3_DESCSPA
	'Quantidade de Vagas'												, ; //X3_DESCENG
	'99999'																, ; //X3_PICTURE
	'NaoVAzio()'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'					 													, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'RS8'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'RS8_ADATO'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Num Docto'															, ; //X3_TITULO
	'Num Docto'															, ; //X3_TITSPA
	'Num Docto'															, ; //X3_TITENG
	'Numero do Documento'												, ; //X3_DESCRIC
	'Numero do Documento'												, ; //X3_DESCSPA
	'Numero do Documento'												, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME


aAdd( aSX3, { ;
	'RS8'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'RS8_ADTPNOR'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tp.Norma'																, ; //X3_TITULO
	'Tp.Norma'																, ; //X3_TITSPA
	'Tp.Norma'																, ; //X3_TITENG
	'Tipo de Norma'														, ; //X3_DESCRIC
	'Tipo de Norma'														, ; //X3_DESCSPA
	'Tipo de Nornma'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		} ) //X3_PYME




//
// Atualizando dicionário
//
nPosArq := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_ARQUIVO" } )
nPosOrd := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_ORDEM"   } )
nPosCpo := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_CAMPO"   } )
nPosTam := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_TAMANHO" } )
nPosSXG := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_GRPSXG"  } )
nPosVld := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_VALID"   } )

aSort( aSX3,,, { |x,y| x[nPosArq]+x[nPosOrd]+x[nPosCpo] < y[nPosArq]+y[nPosOrd]+y[nPosCpo] } )

oProcess:SetRegua2( Len( aSX3 ) )

dbSelectArea( "SX3" )
dbSetOrder( 2 )
cAliasAtu := ""

For nI := 1 To Len( aSX3 )

	//
	// Verifica se o campo faz parte de um grupo e ajusta tamanho
	//
	If !Empty( aSX3[nI][nPosSXG] )
		SXG->( dbSetOrder( 1 ) )
		If SXG->( MSSeek( aSX3[nI][nPosSXG] ) )
			If aSX3[nI][nPosTam] <> SXG->XG_SIZE
				aSX3[nI][nPosTam] := SXG->XG_SIZE
				AutoGrLog( "O tamanho do campo " + aSX3[nI][nPosCpo] + " NÃO atualizado e foi mantido em [" + ;
				AllTrim( Str( SXG->XG_SIZE ) ) + "]" + CRLF + ;
				" por pertencer ao grupo de campos [" + SXG->XG_GRUPO + "]" + CRLF )
			EndIf
		EndIf
	EndIf

	SX3->( dbSetOrder( 2 ) )

	If !( aSX3[nI][nPosArq] $ cAlias )
		cAlias += aSX3[nI][nPosArq] + "/"
		aAdd( aArqUpd, aSX3[nI][nPosArq] )
	EndIf

	If !SX3->( dbSeek( PadR( aSX3[nI][nPosCpo], nTamSeek ) ) )

		//
		// Busca ultima ocorrencia do alias
		//
		If ( aSX3[nI][nPosArq] <> cAliasAtu )
			cSeqAtu   := "00"
			cAliasAtu := aSX3[nI][nPosArq]

			dbSetOrder( 1 )
			SX3->( dbSeek( cAliasAtu + "ZZ", .T. ) )
			dbSkip( -1 )

			If ( SX3->X3_ARQUIVO == cAliasAtu )
				cSeqAtu := SX3->X3_ORDEM
			EndIf

			nSeqAtu := Val( RetAsc( cSeqAtu, 3, .F. ) )
		EndIf

		nSeqAtu++
		cSeqAtu := RetAsc( Str( nSeqAtu ), 2, .T. )

		RecLock( "SX3", .T. )
		For nJ := 1 To Len( aSX3[nI] )
			If     nJ == nPosOrd  // Ordem
				SX3->( FieldPut( FieldPos( aEstrut[nJ][1] ), cSeqAtu ) )

			ElseIf aEstrut[nJ][2] > 0
				SX3->( FieldPut( FieldPos( aEstrut[nJ][1] ), aSX3[nI][nJ] ) )

			EndIf
		Next nJ

		dbCommit()
		MsUnLock()

		AutoGrLog( "Criado campo " + aSX3[nI][nPosCpo] )

	EndIf

	oProcess:IncRegua2( "Atualizando Campos de Tabelas (SX3)..." )

Next nI

AutoGrLog( CRLF + "Final da Atualização" + " SX3" + CRLF + Replicate( "-", 128 ) + CRLF )

Return NIL

//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSIX
Função de processamento da gravação do SIX - Indices

@author TOTVS Protheus
@since  25/10/2016
@obs    Gerado por EXPORDIC - V.5.2.1.0 EFS / Upd. V.4.20.15 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSIX()
Local aEstrut   := {}
Local aSIX      := {}
Local lAlt      := .F.
Local lDelInd   := .F.
Local nI        := 0
Local nJ        := 0

AutoGrLog( "Ínicio da Atualização" + " SIX" + CRLF )

aEstrut := { "INDICE" , "ORDEM" , "CHAVE", "DESCRICAO", "DESCSPA"  , ;
             "DESCENG", "PROPRI", "F3"   , "NICKNAME" , "SHOWPESQ" }

//
// Tabela RI5
//
aAdd( aSIX, { ;
	'RI5'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'RI5_FILIAL+RI5_ANO+RI5_NUMDOC+RI5_TIPDOC'								, ; //CHAVE
	'Ano do Docum + Nro. Docum. + Tipo Docum.'								, ; //DESCRICAO
	'Ano Docum. + Nº Docum. + Tipo Docum.'									, ; //DESCSPA
	'Year Doc + Doc Number + Doc Type'										, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'RI5'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'RI5_FILIAL+RI5_NUMDOC+RI5_ANO+RI5_TIPDOC'								, ; //CHAVE
	'Nro. Docum. + Ano do Docum + Tipo Docum.'								, ; //DESCRICAO
	'Nº Docum. + Ano Docum. + Tipo Docum.'									, ; //DESCSPA
	'Doc Number + Year Doc + Doc Type'										, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'RI5'																	, ; //INDICE
	'3'																		, ; //ORDEM
	'RI5_FILIAL+RI5_TIPDOC+RI5_NUMDOC+RI5_ANO'								, ; //CHAVE
	'Tipo Docum. + Nro. Docum. + Ano do Docum'								, ; //DESCRICAO
	'Tipo Docum. + Nº Docum. + Ano Docum.'									, ; //DESCSPA
	'Doc Type + Doc Number + Year Doc'										, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'RI5'																	, ; //INDICE
	'4'																		, ; //ORDEM
	'RI5_FILIAL+DTOS(RI5_DTATPO)+RI5_NUMDOC+RI5_ANO+RI5_TIPDOC'				, ; //CHAVE
	'Data Docum. + Nro. Docum. + Ano do Docum + Tipo Docum.'				, ; //DESCRICAO
	'Fecha Docum + Nº Docum. + Ano Docum. + Tipo Docum.'					, ; //DESCSPA
	'Document Dt + Doc Number + Year Doc + Doc Type'						, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'RI5'																	, ; //INDICE
	'5'																		, ; //ORDEM
	'RI5_FILIAL+DTOS(RI5_DTAPUB)+RI5_NUMDOC+RI5_ANO+RI5_TIPDOC'				, ; //CHAVE
	'Data Public. + Nro. Docum. + Ano do Docum + Tipo Docum.'				, ; //DESCRICAO
	'Fecha Public + Nº Docum. + Ano Docum. + Tipo Docum.'					, ; //DESCSPA
	'Publ Date + Doc Number + Year Doc + Doc Type'							, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela RI6
//
aAdd( aSIX, { ;
	'RI6'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'RI6_FILIAL+RI6_TABORI+RI6_CPF+RI6_FILMAT+RI6_MAT'						, ; //CHAVE
	'Tab. Origem + CPF + Filial SRA + Matricula'							, ; //DESCRICAO
	'Tab. Origen + RPF + Sucursal SRA + Matricula'							, ; //DESCSPA
	'Source Tab + CPF + SRA Branch + Registration'							, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'RI6'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'RI6_FILIAL+RI6_ANO+RI6_NUMDOC+RI6_TIPDOC+RI6_CPF'						, ; //CHAVE
	'Ano do Docum + Nro. Do Docu + Tipo Documen + CPF'						, ; //DESCRICAO
	'Ano de Docum + Nº del Doc. + Tipo Documen + RPF'						, ; //DESCSPA
	'Year Doc + Doc Number + Doc Type + CPF'								, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'RI6'																	, ; //INDICE
	'3'																		, ; //ORDEM
	'RI6_FILIAL+RI6_CPF+RI6_FILMAT+RI6_MAT'									, ; //CHAVE
	'CPF + Filial SRA + Matricula'											, ; //DESCRICAO
	'RPF + Sucursal SRA + Matricula'										, ; //DESCSPA
	'CPF + SRA Branch + Registration'										, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'RI6'																	, ; //INDICE
	'4'																		, ; //ORDEM
	'RI6_FILIAL+RI6_FILMAT+RI6_MAT+RI6_TABORI+RI6_CHAVE'					, ; //CHAVE
	'Filial SRA + Matricula + Tab. Origem + Chave'							, ; //DESCRICAO
	'Sucursal SRA + Matricula + Tab. Origen + Clave'						, ; //DESCSPA
	'SRA Branch + Registration + Source Tab + Key'							, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'RI6'																	, ; //INDICE
	'5'																		, ; //ORDEM
	'RI6_FILIAL+RI6_CODITE'													, ; //CHAVE
	'Codigo Item'															, ; //DESCRICAO
	'Codigo Item'															, ; //DESCSPA
	'Item Code'																, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'RI6'																	, ; //INDICE
	'6'																		, ; //ORDEM
	'RI6_FILIAL+RI6_ANO+RI6_NUMDOC+RI6_TIPDOC+RI6_CARGO'				, ; //CHAVE
	'Ano+Numero+Tipo+Cargo'															, ; //DESCRICAO
	'Ano+Numero+Tipo+Cargo'															, ; //DESCSPA
	'Ano+Numero+Tipo+Cargo'																, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ


//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSIX ) )

dbSelectArea( "SIX" )
SIX->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSIX )

	lAlt    := .F.
	lDelInd := .F.

	If !SIX->( dbSeek( aSIX[nI][1] + aSIX[nI][2] ) )
		AutoGrLog( "Índice criado " + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] )
	Else
		lAlt := .T.
		aAdd( aArqUpd, aSIX[nI][1] )
		If !StrTran( Upper( AllTrim( CHAVE )       ), " ", "" ) == ;
		    StrTran( Upper( AllTrim( aSIX[nI][3] ) ), " ", "" )
			AutoGrLog( "Chave do índice alterado " + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] )
			lDelInd := .T. // Se for alteração precisa apagar o indice do banco
		EndIf
	EndIf

	RecLock( "SIX", !lAlt )
	For nJ := 1 To Len( aSIX[nI] )
		If FieldPos( aEstrut[nJ] ) > 0
			FieldPut( FieldPos( aEstrut[nJ] ), aSIX[nI][nJ] )
		EndIf
	Next nJ
	MsUnLock()

	dbCommit()

	If lDelInd
		TcInternal( 60, RetSqlName( aSIX[nI][1] ) + "|" + RetSqlName( aSIX[nI][1] ) + aSIX[nI][2] )
	EndIf

	oProcess:IncRegua2( "Atualizando índices..." )

Next nI

AutoGrLog( CRLF + "Final da Atualização" + " SIX" + CRLF + Replicate( "-", 128 ) + CRLF )

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSXB
Função de processamento da gravação do SXB - Consultas Padrao

@author TOTVS Protheus
@since  25/10/2016
@obs    Gerado por EXPORDIC - V.5.2.1.0 EFS / Upd. V.4.20.15 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSXB()
Local aEstrut   := {}
Local aSXB      := {}
Local cAlias    := ""
Local cMsg      := ""
Local lTodosNao := .F.
Local lTodosSim := .F.
Local nI        := 0
Local nJ        := 0
Local nOpcA     := 0

AutoGrLog( "Ínicio da Atualização" + " SXB" + CRLF )

aEstrut := { "XB_ALIAS"  , "XB_TIPO"   , "XB_SEQ"    , "XB_COLUNA" , "XB_DESCRI" , "XB_DESCSPA", "XB_DESCENG", ;
             "XB_WCONTEM", "XB_CONTEM" }


//
// Consulta RI6
//
aAdd( aSXB, { ;
	'RI6'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Documentos Servidor'													, ; //XB_DESCRI
	'Documentos Servidor'													, ; //XB_DESCSPA
	'Documentos Servidor'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RI6'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RI6'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Filial + Matricula'													, ; //XB_DESCRI
	'Filial + Matricula'													, ; //XB_DESCSPA
	'Filial + Matricula'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RI6'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Classificacao Tipo'													, ; //XB_DESCRI
	'Classificacao Tipo'													, ; //XB_DESCSPA
	'Classificacao Tipo'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RI6_CLASTP'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RI6'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Data Disp. Ato'														, ; //XB_DESCRI
	'Data Disp. Ato'														, ; //XB_DESCSPA
	'Data Disp. Ato'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RI6_DTATPO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RI6'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Data Efetivacao'														, ; //XB_DESCRI
	'Data Efetivacao'														, ; //XB_DESCSPA
	'Data Efetivacao'														, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RI6_DTEFEI'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RI6'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Ano'																	, ; //XB_DESCRI
	'Ano'																	, ; //XB_DESCSPA
	'Ano'																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RI6_ANO'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RI6'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Numero do Documento'													, ; //XB_DESCRI
	'Numero do Documento'													, ; //XB_DESCSPA
	'Numero do Documento'													, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RI6_NUMDOC'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RI6'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RI6->RI6_ANO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RI6'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RI6->RI6_NUMDOC'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'RI6'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'RI6_FILMAT == @#cFilAnt .And. RI6_MAT == @#M->RIL_MAT .And. RI6_TIPDOC == @#M->RIL_TIPDOC'} ) //XB_CONTEM

//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSXB ) )

dbSelectArea( "SXB" )
dbSetOrder( 1 )

For nI := 1 To Len( aSXB )

	If !Empty( aSXB[nI][1] )

		If !SXB->( dbSeek( PadR( aSXB[nI][1], Len( SXB->XB_ALIAS ) ) + aSXB[nI][2] + aSXB[nI][3] + aSXB[nI][4] ) )

			If !( aSXB[nI][1] $ cAlias )
				cAlias += aSXB[nI][1] + "/"
				AutoGrLog( "Foi incluída a consulta padrão " + aSXB[nI][1] )
			EndIf

			RecLock( "SXB", .T. )

			For nJ := 1 To Len( aSXB[nI] )
				If FieldPos( aEstrut[nJ] ) > 0
					FieldPut( FieldPos( aEstrut[nJ] ), aSXB[nI][nJ] )
				EndIf
			Next nJ

			dbCommit()
			MsUnLock()

		Else

			//
			// Verifica todos os campos
			//
			For nJ := 1 To Len( aSXB[nI] )

				//
				// Se o campo estiver diferente da estrutura
				//
				If aEstrut[nJ] == SXB->( FieldName( nJ ) ) .AND. ;
					!StrTran( AllToChar( SXB->( FieldGet( nJ ) ) ), " ", "" ) == ;
					 StrTran( AllToChar( aSXB[nI][nJ]            ), " ", "" )

					cMsg := "A consulta padrão " + aSXB[nI][1] + " está com o " + SXB->( FieldName( nJ ) ) + ;
					" com o conteúdo" + CRLF + ;
					"[" + RTrim( AllToChar( SXB->( FieldGet( nJ ) ) ) ) + "]" + CRLF + ;
					", e este é diferente do conteúdo" + CRLF + ;
					"[" + RTrim( AllToChar( aSXB[nI][nJ] ) ) + "]" + CRLF +;
					"Deseja substituir ? "

					If      lTodosSim
						nOpcA := 1
					ElseIf  lTodosNao
						nOpcA := 2
					Else
						nOpcA := Aviso( "ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS", cMsg, { "Sim", "Não", "Sim p/Todos", "Não p/Todos" }, 3, "Diferença de conteúdo - SXB" )
						lTodosSim := ( nOpcA == 3 )
						lTodosNao := ( nOpcA == 4 )

						If lTodosSim
							nOpcA := 1
							lTodosSim := MsgNoYes( "Foi selecionada a opção de REALIZAR TODAS alterações no SXB e NÃO MOSTRAR mais a tela de aviso." + CRLF + "Confirma a ação [Sim p/Todos] ?" )
						EndIf

						If lTodosNao
							nOpcA := 2
							lTodosNao := MsgNoYes( "Foi selecionada a opção de NÃO REALIZAR nenhuma alteração no SXB que esteja diferente da base e NÃO MOSTRAR mais a tela de aviso." + CRLF + "Confirma esta ação [Não p/Todos]?" )
						EndIf

					EndIf

					If nOpcA == 1
						RecLock( "SXB", .F. )
						FieldPut( FieldPos( aEstrut[nJ] ), aSXB[nI][nJ] )
						dbCommit()
						MsUnLock()

							If !( aSXB[nI][1] $ cAlias )
								cAlias += aSXB[nI][1] + "/"
								AutoGrLog( "Foi alterada a consulta padrão " + aSXB[nI][1] )
							EndIf

					EndIf

				EndIf

			Next

		EndIf

	EndIf

	oProcess:IncRegua2( "Atualizando Consultas Padrões (SXB)..." )

Next nI

AutoGrLog( CRLF + "Final da Atualização" + " SXB" + CRLF + Replicate( "-", 128 ) + CRLF )

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuHlp
Função de processamento da gravação dos Helps de Campos

@author TOTVS Protheus
@since  25/10/2016
@obs    Gerado por EXPORDIC - V.5.2.1.0 EFS / Upd. V.4.20.15 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuHlp()
Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {}

AutoGrLog( "Ínicio da Atualização" + " " + "Helps de Campos" + CRLF )


oProcess:IncRegua2( "Atualizando Helps de Campos ..." )

//
// Helps Tabela RI5
//
//
// Helps Tabela RI6
//
AutoGrLog( CRLF + "Final da Atualização" + " " + "Helps de Campos" + CRLF + Replicate( "-", 128 ) + CRLF )

Return {}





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
