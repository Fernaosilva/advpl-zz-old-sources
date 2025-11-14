#include "rwmake.ch"
#include "protheus.ch"
#include "RhUpdTrm.ch"

//#define CMP_LAST_UPDATED "11/02/2010"	//-01-"Ajuste no campo RA4_NOTA"
//#define CMP_LAST_UPDATED "25/05/2010"	//-02-"Criação de tabelas para integração com o EPM Datasul"
//#define CMP_LAST_UPDATED "08/10/2010"	//-03-"Alteração Consulta Padrão Entidades vs. Curso"
//#define CMP_LAST_UPDATED "08/08/2011"	//-04-"Criação do campo RA0_LOJA"    
//#define CMP_LAST_UPDATED "17/01/2012" //-05- "Ajuste nas perguntas relacionadas ao Departamento"
//#define CMP_LAST_UPDATED "28/08/2013" //-06- "Ajuste no tamanho do campo RA8_DEPTO"
//#define CMP_LAST_UPDATED "22/06/2014" //-07- "Novo Parametro MV_INTTREI e campos RA1_QTDMIN e RA3_MEMINT para interesse em treinamento"
//#define CMP_LAST_UPDATED "20/10/2015" //-08- "Alteração do tamanho do campo RA8_HORAS"
#define CMP_LAST_UPDATED "07/04/2017" //-09- "Ajuste nos campos RA_GRINRAI e RA_DESCGIN para serem apresentados nos módulos TRM e CSA"          

/*/
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³RHUPDTRM  ³Autor³Igor Franzoi             ³ Data ³11/02/10  ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Rotina para Update dos Dicionarios							³
³	       ³Este Update deve ser Executado atraves do REMOTE            ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Uso       ³RHUPDMOD                                                    ³
ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³            ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL           ³
ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Programador ³Data      ³FNC 	    ³Motivo da Alteracao                ³
ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Allyson M.  | 11/02/10 ³000781/2010³Update 01 para aumentar o tamanho  ³
³            |          ³           ³do campo RA4_NOTA.					³  
³Tiago Malta | 25/05/10 ³011725/2010³Criação de tabelas para integracao ³
³            |          ³           ³com o EPM Datasul.					³
³Marcelo Fari| 27/05/11 ³007252/2011³Ajuste na criacao de tabelas para  ³
³            |          ³           ³integracao com o EPM/AMS Datasul.  ³
³Alex Fagunde| 29/04/11 ³008958/2011³Inclusao do item 12 e 13 aSx2Cpos  ³
³            |          ³           ³"X2_MODOUN", "X2_MODOEMP"          ³
³Luciana S.  | 08/08/11 ³019504/2011³Criacao do campo RA0_LOJA no Cadas-³
³            |          ³           ³tro de Entidades.                  ³
³Gustavo M.  | 17/01/12 ³033331/2011³Ajuste no tamanho das perguntas    ³
³            |          ³           ³relacionadas ao depto.		        ³
³Fabio g.    | 28/08/13 ³	  THQNZL³Ajuste no tamanho do campo 		³
³            |          ³           ³RA8_DEPTO.					        ³
³Emerson Camp| 09/07/14 |	TPWQVJ  |Interesse em treinamento           ³
³Mariana M.  | 20/10/15 ³	  TTKQUO³Ajuste no tamanho do campo 		³
³            |          ³           ³RA8_HORAS (compatibilizador 08)    ³
³Isabel N.   | 07/04/17 ³DRHPONTP-50³09 - Inclusão dos módulos TRM e CSA³
³            |          ³           ³no X3_USADO dos campos RA_GRINRAI e³
³            |          ³           ³RA_DESCGIN.                        ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/   

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³LoadListTrm³ Autor ³Allyson M.   		   ³ Data ³11/02/2010³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Carrega a lista de atualizacoes do SIGATRM					 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³LoadListTrm													 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³ 															 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³ RHUPDMOD												 	 ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function LoadListTrm()

aAdd(aLista, { .F., "01", OemToAnsi(STR0001), Ctod("11/02/2010"), Ctod("//") }) //"Ajuste no campo RA4_NOTA"  
aAdd(aLista, { .F., "02", OemToAnsi(STR0002), Ctod("25/05/2011"), Ctod("//") }) //"Criação de tabelas para integração com o EPM Datasul"
aAdd(aLista, { .F., "03", OemToAnsi(STR0003), Ctod("08/10/2010"), Ctod("//") })
aAdd(aLista, { .F., "04", OemToAnsi(STR0004), Ctod("08/08/2011"), Ctod("//") })
aAdd(aLista, { .F., "05", OemToAnsi(STR0005), Ctod("17/01/2012"), Ctod("//") })
aAdd(aLista, { .F., "06", OemToAnsi(STR0006), Ctod("28/08/2013"), Ctod("//") }) //"Ajuste no tamanho do campo RA8_DEPTO" 
aAdd(aLista, { .F., "07", OemToAnsi(STR0007), Ctod("22/06/2014"), Ctod("//") }) //"Novo Parametro MV_INTTREI e campos RA1_QTDMIN e RA3_MEMINT para interesse em treinamento"
aAdd(aLista, { .F., "08", OemToAnsi(STR0008), Ctod("20/10/2015"), Ctod("//") }) //"Alteração do tamanho do campo RA8_HORAS"
aAdd(aLista, { .F., "09", OemToAnsi(STR0009), Ctod("07/04/2017"), Ctod("//") }) //"Ajuste nos campos RA_GRINRAI e RA_DESCGIN para serem apresentados nos módulos TRM e CSA"             
Return (Nil)

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³LoadUpdTrm ³ Autor ³Allyson M.   		   ³ Data ³11/02/2010³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Carrega as atualizacoes do SIGATRM							 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³LoadUpdTrm													 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³ 															 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³ RHUPDMOD												 	 ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function LoadUpdTRM( cAtu ) 

	Local aArea	    := GetArea()
	Local i         :=0
	Local cX7_Chave	:= "" 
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
	
	If ( cAtu == "01" ) //"Ajuste no campo RA4_NOTA"
		//             "ARQ" ,"ORD"	,"CAMPO"		,"TIPO"	,"TAM"	,"DEC"	,"TITULO"		    ,"TITSPA"      	 ,"TITENG"      	,"DESCRIC"			        ,"DESCSPA"			        ,"DESCENG"			        ,"PICTURE"	       ,"VALID"	,"USADO"			,"RELACAO"	,"F3"	,"NIVEL"	,"RESERV"	,"CHECK" ,"TRIGGER"	,"PROPRI" ,"BROWSE" ,"VISUAL"	,"CONTEXT"	,"OBRIGAT"	,"VLDUSER" ,"CBOX"   ,"CBOXSPA" ,"CBOXENG"	,"PICTVAR"	,"WHEN"	,"INIBRW" ,"GRPSXG" ,"FOLDER" ,"PYME","CONDSQL" ,"CHKSQL"}
		aAdd(aSX3Cpos,{"RA4","11",   "RA4_NOTA"		,"N"    ,12      ,2      ,"Nota"		 	,"Nota"	 		,"Grade"			,"Nota"		            	,"Nota"	    	   			,"Grade"	           	,"999,999,999.99"    ,""       ,"€«Ü€ä„€€‘€€€€€"	 ,""      	,""     , 1         ,"–A"       ,""      ,""         ,""      ,"N"      ,""       ,""         ,""         ,""       ,""       ,""        ,""        ,""        ,""       ,""        ,""          ,""      ,"S"   ,""       ,""})	
	
	ElseIf ( cAtu == "02" ) //"Criação de tabelas para integração com o EPM Datasul" 
	
			aAdd(aSiXCpos,{"RAT", "1", "RAT_FILIAL+RAT_CODIGO"           , "Código"           , "Codigo"           , "Code"             , "S", "", "", "S"})
			aAdd(aSiXCpos,{"RAT", "2", "RAT_FILIAL+RAT_DESC"             , "Descrição"        , "Descripcion"      , "Description"      , "S", "", "", "S"})
			aAdd(aSiXCpos,{"RAU", "1", "RAU_FILIAL+RAU_CURSO+RAU_SEQUEN" , "Curso + Sequencia", "Curso + Secuencia", "Course + Sequence", "S", "", "", "S"})
			aAdd(aSiXCpos,{"RAV", "1", "RAV_FILIAL+RAV_CODIGO"           , "Código"           , "Codigo"           , "Code"             , "S", "", "", "S"})
			aAdd(aSiXCpos,{"RAV", "2", "RAV_FILIAL+RAV_TITULO"           , "Titulo"           , "Titulo"           , "Titulo"           , "S", "", "", "S"})
			aAdd(aSiXCpos,{"RHG", "1", "RHG_FILIAL+RHG_CODIGO"		      , "Código"		   , "Codigo"          , "Code"            	 , "S", "", "", "N"})
			aAdd(aSiXCpos,{"RHG", "2", "RHG_FILIAL+RHG_DESC"             , "Descrição"        , "Descripcion"      , "Description"      , "S", "", "", "N"})
			aAdd(aSiXCpos,{"RAX", "1", "RAX_FILIAL+RAX_CODIGO+RAX_SEQUEN", "Código + Sequencia", "Codigo"          , "Code"             , "S", "", "", "N"})
			aAdd(aSiXCpos,{"RAY", "1", "RAY_FILIAL+RAY_CURSO"            , "Curso"            , "Curso"            , "Curso"            , "S", "", "", "N"})
	        
	        ///    "X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA",             "X2_NOMEENG","X2_ROTINA","X2_MODO","X2_DELET","X2_TTS" ,"X2_UNICO"           ,"X2_PYME", "X2_MODOUN", "X2_MODOEMP" 
	  		aAdd(aSX2Cpos,{"RAT", "", "", "Servidores de Conteudo", "Servidores de Contenido", "Content Server"   , "", "E", 0, "", "RAT_FILIAL+RAT_CODIGO"           , "N", "E", "E" })
	  		aAdd(aSX2Cpos,{"RAU", "", "", "Curso X Conteudo"      , "Curso X Conteudo"       , "Curso X Conteudo" , "", "E", 0, "", "RAU_FILIAL+RAU_CURSO+RAU_SEQUEN" , "N", "E", "E" })
	  		aAdd(aSX2Cpos,{"RAV", "", "", "Conteudo do Curso"     , "Conteudo do Curso"      , "Conteudo do Curso", "", "E", 0, "", "RAV_FILIAL+RAV_CODIGO"           , "N", "E", "E" })
	  		aAdd(aSX2Cpos,{"RHG", "", "", "Certificados"          , "Certificados"           , "Certify" 		  , "", "C", 0, "", "RHG_FILIAL+RHG_CODIGO"			, "N", "C", "C" })
	  		aAdd(aSX2Cpos,{"RAX", "", "", "Detalhe Certificado"   , "Detalhe Certificado"    , "Certify Detail"   , "", "C", 0, "", "RAX_FILIAL+RAX_CODIGO+RAX_SEQUEN", "N", "C", "C" })
		    aAdd(aSX2Cpos,{"RAY", "", "", "E-Learning"            , "E-Learning"             , "E-Learning"       , "", "C", 0, "", "RAY_FILIAL+RAY_CURSO"            , "N", "C", "C" })

		    //             "ARQ","ORD","CAMPO,	"TIPO","TAM","DEC","TITULO","TITSPA",     "TITENG"      	,"DESCRIC"           			,"DESCSPA"            ,"DESCENG"            	,"PICTURE"	,"VALID"                                                                                           ,"USADO"		        ,"RELACAO"                                                        	,"F3","NIVEL","RESERV","CHECK" ,"TRIGGER","PROPRI","BROWSE" ,"VISUAL" ,"CONTEXT","OBRIGAT","VLDUSER","CBOX"                                                                  ,"CBOXSPA"                                                                                                                     ,"CBOXENG"                                                                                       ,"PICTVAR","WHEN"     ,"INIBRW"                                         ,"GRPSXG","FOLDER" ,"PYME" ,"CONDSQL","CHKSQL"}
		    aAdd(aSX3Cpos,{"RAT","01","RAT_FILIAL","C",FWGETTAMFILIAL ,0,"Filial"      ,"Sucursal"    ,"Branch"      ,"Filial"                   ,"Sucursal"                 ,"Branch"                   ,""          ,""                                                                                           ,"€€€€€€€€€€€€€€€",""                                                                         ,""      ,1,"€€","","" ,"" ,"N","V","R","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,"033","","N",""                           } )
		    aAdd(aSX3Cpos,{"RAT","02","RAT_CODIGO","C",4  			  ,0,"Codigo"      ,"Codigo"      ,"Code"        ,"Codigo do Serv. Conteudo" ,"Codigo Serv. Contenido"   ,"Cont. serv. code"         ,""          ,"ExistChav('RAT') .AND. FreeForUse('RAT', M->RAT_CODIGO)"                                    ,"€€€€€€€€€€€€€€°","GetSx8Num('RAT', 'RAT_CODIGO')"                                           ,""      ,1,"O€","","" ,"" ,"S","A","R","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
		    aAdd(aSX3Cpos,{"RAT","03","RAT_DESC"  ,"C",30 			  ,0,"Descrição"   ,"Descripcion" ,""            ,"Descrição do Serv. Cont." ,"Descripcion Serv. Cont."  ,""                         ,""          ,""                                                                                           ,"€€€€€€€€€€€€€€ ",""                                                                         ,""      ,1,"O€","","" ,"" ,"S","A","R","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
		    aAdd(aSX3Cpos,{"RAT","04","RAT_PRETES","M",200			  ,0,"Pré-Teste"   ,"Prueba Prel.",""            ,"URL Serv. Pré-Teste"      ,"URL Serv Prueb Preliminar",""                         ,""          ,""                                                                                           ,"€€€€€€€€€€€€€€ ",""                                                                         ,""      ,1,"Ö€","","" ,"" ,"N","A","R","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
		    aAdd(aSX3Cpos,{"RAT","05","RAT_POSTES","M",200			  ,0,"Pós-Teste"   ,"Prueba Post.",""            ,"URL Serv. Pós-Teste"      ,"URL Serv. Prueb Posterior",""                         ,""          ,""                                                                                           ,"€€€€€€€€€€€€€€ ",""                                                                         ,""      ,1,"Ö€","","" ,"" ,"N","A","R","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
		    aAdd(aSX3Cpos,{"RAT","06","RAT_VIDEO" ,"M",200			  ,0,"Video"       ,"Video"       ,""            ,"URL Serv. Video"          ,"URL Serv. Video"          ,""                         ,""          ,""                                                                                           ,"€€€€€€€€€€€€€€ ",""                                                                         ,""      ,1,"Ö€","","" ,"" ,"N","A","R","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
		    aAdd(aSX3Cpos,{"RAT","07","RAT_SINCRO","M",200			  ,0,"Sincrono"    ,"Sincrono"    ,""            ,"URL Serv. Cont. Sincrono" ,"URL Serv. Cont. Sincrono" ,""                         ,""          ,""                                                                                           ,"€€€€€€€€€€€€€€ ",""                                                                         ,""      ,1,"Ö€","","" ,"" ,"N","A","R","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
		    aAdd(aSX3Cpos,{"RAT","08","RAT_OUTROS","M",200			  ,0,"Demais Cont.","Demas Cont." ,""            ,"URL Serv. Demais Cont."   ,"URL Serv. Demas Cont."    ,""                         ,""          ,""                                                                                           ,"€€€€€€€€€€€€€€ ",""                                                                         ,""      ,1,"Ö€","","" ,"" ,"N","A","R","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
		    
		    aAdd(aSX3Cpos,{"RAU","01","RAU_FILIAL","C",FWGETTAMFILIAL ,0,"Filial"      ,""            ,""            ,"Filial do Sistema"        ,""                         ,""                         ,""          ,""                                                                                           ,"€€€€€€€€€€€€€€€",""                                                                         ,""      ,1,"€€","","" ,"" ,"N","V","R","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,"033","","N",""                           } )
		    aAdd(aSX3Cpos,{"RAU","02","RAU_CURSO" ,"C",4  			  ,0,"Curso"       ,""            ,""            ,"Codigo do Curso"          ,""                         ,""                         ,""          ,"ExistCpo('RA1')"                                                                            ,"€€€€€€€€€€€€€€¸","M->RAY_CODIGO"                                                            ,""      ,1,"•€","","" ,"" ,"N","V","R","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
		    aAdd(aSX3Cpos,{"RAU","03","RAU_SEQUEN","C",2  			  ,0,"Sequencia"   ,""            ,""            ,"Sequencia"                ,""                         ,""                         ,""          ,""                                                                                           ,"€€€€€€€€€€€€€€°","STRZERO(N, 2)"                                                            ,""      ,1,"•€","","" ,"" ,"S","A","R","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
		    aAdd(aSX3Cpos,{"RAU","04","RAU_CONTEU","C",4  			  ,0,"Conteudo"    ,""            ,""            ,"Codigo do Conteúdo"       ,""                         ,""                         ,"@!"        ,"ExistCpo('RAV')"                                                                            ,"€€€€€€€€€€€€€€ ",""                                                                         ,"RAV_01",1,"•€","","S","" ,"N","A","R","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
		    aAdd(aSX3Cpos,{"RAU","05","RAU_DESC"  ,"C",30 			  ,0,"Descrição"   ,""            ,""            ,"Descrição do Conteúdo"    ,""                         ,""                         ,""          ,""                                                                                           ,"€€€€€€€€€€€€€€ ","IF(INCLUI, '' , FDESC('RAV', RAU->RAU_CONTEU, 'RAV_DESC'))"               ,""      ,1,"Ö€","","" ,"" ,"S","V","V","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
		    aAdd(aSX3Cpos,{"RAU","06","RAU_TIPO"  ,"C",1  			  ,0,"Tipo"        ,""            ,""            ,"Tipo do Conteúdo"         ,""                         ,""                         ,""          ,""                                                                                           ,"€€€€€€€€€€€€€€ ","IF(INCLUI, '' , FDESC('RAV', RAU->RAU_CONTEU, 'RAV_TIPO'))"               ,""      ,1,"Ö€","","" ,"" ,"S","V","V","" ,"","0=Pre-Teste;1=Video;2=Conteudo;3=Simulador;4=Scorm;5=Material de Apoio;6=Pos-Teste"                                ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
		    
		    aAdd(aSX3Cpos,{"RAV","01","RAV_FILIAL","C",FWGETTAMFILIAL ,0,"Filial"      ,""            ,""            ,"Filial"                   ,""                         ,""                         ,""          ,""                                                                                           ,"€€€€€€€€€€€€€€€",""                                                                         ,""      ,1,"€€","","" ,"" ,"N","V","R","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,"033","","N",""                           } )
		    aAdd(aSX3Cpos,{"RAV","02","RAV_CODIGO","C",4  			  ,0,"Código"      ,""            ,""            ,"Código do Conteúdo"       ,""                         ,""                         ,"@!"        ,"ExistChav('RAV') .AND. FreeForUse('RAV', M->RAV_CODIGO)"                                    ,"€€€€€€€€€€€€€€ ","GetSx8Num('RAV', 'RAV_CODIGO')"                                           ,""      ,1,"•€","","" ,"" ,"S","A","R","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
		    aAdd(aSX3Cpos,{"RAV","03","RAV_TITULO","C",30 			  ,0,"Titulo"      ,""            ,""            ,"Titulo do Conteudo"       ,""                         ,""                         ,""          ,""                                                                                           ,"€€€€€€€€€€€€€€ ",""                                                                         ,""      ,1,"…€","","" ,"S","S","A","R","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
		    aAdd(aSX3Cpos,{"RAV","04","RAV_DESC"  ,"M",30			  ,0,"Descrição"   ,""            ,""            ,"Descrição do Conteúdo"    ,""                         ,""                         ,""          ,""                                                                                           ,"€€€€€€€€€€€€€€ ",""                                                                         ,""      ,1,"•€","","" ,"" ,"S","A","R","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
		    aAdd(aSX3Cpos,{"RAV","05","RAV_URL"   ,"C",200			  ,0,"URL"         ,""            ,""            ,"URL do Conteúdo"          ,""                         ,""                         ,""          ,""                                                                                           ,"€€€€€€€€€€€€€€ ",""                                                                         ,""      ,1,"•€","","" ,"" ,"N","A","R","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
		    aAdd(aSX3Cpos,{"RAV","06","RAV_SRVCNT","C",4  			  ,0,"Serv. Cont." ,""            ,""            ,"Servidor de Conteudo"     ,""                         ,""                         ,"@!"        ,"ExistCpo('RAT')"                                                                            ,"€€€€€€€€€€€€€€ ",""                                                                         ,"RAT_01",1,"•€","","S","" ,"N","A","R","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
		    aAdd(aSX3Cpos,{"RAV","07","RAV_DSSRVC","C",30 			  ,0,"Desc. Serv." ,""            ,""            ,"Desc. do Serv. Conteudo"  ,""                         ,""                         ,""          ,""                                                                                           ,"€€€€€€€€€€€€€€ ","IF(INCLUI, '' , FDESC('RAT', RAV->RAV_SRVCNT, 'RAT_DESC'))"               ,""      ,1,"Ö€","","" ,"" ,"N","V","V","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
		    aAdd(aSX3Cpos,{"RAV","08","RAV_TIPO"  ,"C",1  			  ,0,"Tipo"        ,""            ,""            ,"Tipo do Conteúdo"         ,""                         ,""                         ,""          ,""                                                                                           ,"€€€€€€€€€€€€€€ ","2"                                                                        ,""      ,1,"•€","","" ,"" ,"S","A","R","" ,"","0=Pre-Teste;1=Video;2=Conteudo;3=Simulador;4=Scorm;5=Material de Apoio;6=Pos-Teste"                                ,"0=Pre-Teste;1=Video;2=Conteudo;3=Simulador;4=Scorm;5=Material de Apoio;6=Pos-Teste"                                 ,"0=Pre-Teste;1=Video;2=Conteudo;3=Simulador;4=Scorm;5=Material de Apoio;6=Pos-Teste"                                 ,"","",""                                                 ,""   ,"","N",""                           } )
			aAdd(aSX3Cpos,{"RAV","09","RAV_IDIOMA","C",1  			  ,0,"Idioma"      ,""            ,""            ,"Idioma do Conteudo"       ,""                         ,""                         ,""          ,""                                                                                           ,"€€€€€€€€€€€€€€ ","1"                                                                        ,""      ,1,"Ö€","","" ,"S","S","A","R","" ,"","1=Portugues (Brasil);2=Ingles;3=Espanhol"                                                                          ,"1=Portugues (Brasil);2=Ingles;3=Espanhol"                                                                           ,"1=Portugues (Brasil);2=Ingles;3=Espanhol"                                                                           ,"","",""                                                 ,""   ,"","N",""                           } )

		    aAdd(aSX3Cpos,{"RHG","01","RHG_FILIAL","C",FWGETTAMFILIAL ,0,"Filial"      ,"Sucursal"    ,"Branch"      ,"Filial do Sistema"        ,"Sucursal"                 ,"Branch of the System"     ,"@!"        ,""                                                                                           ,"€€€€€€€€€€€€€€€",""                                                                         ,""      ,1,"€€","","" ,"U","N","" ,"" ,"","",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,"033","","" ,""                           } )
		    aAdd(aSX3Cpos,{"RHG","02","RHG_CODIGO","C",4			  ,0,"Codigo"      ,"Codigo"      ,"Codigo"      ,"Codigo do Certificado"    ,"Codigo do Certificado"    ,"Codigo do Certificado"    ,""          ,""                                                                                           ,"€€€€€€€€€€€€€€ ","GETSX8NUM('RHG', 'RHG_CODIGO')"                                           ,""      ,0,"•€","","" ,"U","S","A","R","","",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","" ,""                           } )
		    aAdd(aSX3Cpos,{"RHG","03","RHG_DESC"  ,"C",60 			  ,0,"Descrição"   ,"Descricao"   ,"Descricao"   ,"Descricao do Certificado" ,"Descricao do Certificado" ,"Descricao do Certificado" ,""          ,""                                                                                           ,"€€€€€€€€€€€€€€°",""                                                                         ,""      ,0,"•€","","" ,"U","S","A","R","","",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","" ,""                           } )

		    aAdd(aSX3Cpos,{"RAX","01","RAX_FILIAL","C",FWGETTAMFILIAL ,0,"Filial"      ,"Sucursal"    ,"Branch"      ,"Filial do Sistema"        ,"Sucursal"                 ,"Branch of the System"     ,"@!"        ,""                                                                                           ,"€€€€€€€€€€€€€€€",""                                                                         ,""      ,1,"€€","","" ,"U","N","" ,"" ,"","",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,"033","","" ,""                           } )
		    aAdd(aSX3Cpos,{"RAX","02","RAX_CODIGO","C",4			  ,0,"Codigo"      ,"Codigo"      ,"Codigo"      ,"Codigo do Certificado"    ,"Codigo do Certificado"    ,"Codigo do Certificado"    ,""          ,"ExistCpo('RHG')"                                                                            ,"€€€€€€€€€€€€€€ ",""									                                         ,""      ,0,"•€","","" ,"U","S","A","R","","",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                ,"","",""                                                 ,""   ,"","" ,""                           } )
		    aAdd(aSX3Cpos,{"RAX","04","RAX_SEQUEN","C",2  			  ,0,"Sequencia"   ,"Sequencia"   ,"Sequencia"   ,"Sequencia"                ,"Sequencia"                ,"Sequencia"                ,""          ,""                                                                                           ,"€€€€€€€€€€€€€€°","STRZERO(N+1, 2)"                                                          ,""      ,0,"•€","","" ,"U","N","V","R","","",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","" ,""                           } )
		    aAdd(aSX3Cpos,{"RAX","05","RAX_ALIGNX","C",1			  ,0,"Alinhamento" ,"Alinhamento" ,"Alinhamento" ,"Alinhamento Horizontal"   ,"Alinhamento Horizontal"   ,"Alinhamento Horizontal"   ,""          ,""                                                                                           ,"€€€€€€€€€€€€€€ ","1"                                                                        ,""      ,0,"þA","","" ,"U","N","A","R","","","0=Esquerda;1=Centralizar;2=Direita"                                                                                ,"0=Esquerda;1=Centralizar;2=Direita"                                                                                 ,"0=Esquerda;1=Centralizar;2=Direita"                                                                                 ,"","",""                                                 ,""   ,"","" ,""                           } )
			aAdd(aSX3Cpos,{"RAX","06","RAX_POSICX","N",5			  ,0,"Posicao H."  ,"Posicao H."  ,"Posicao H."  ,"Posicao Horizontal"       ,"Posicao Horizontal"       ,"Posicao Horizontal"       ,"@E 99,999" ,""                                                                                           ,"€€€€€€€€€€€€€€ ",""                                                                         ,""      ,0,"þA","","" ,"U","N","A","R","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                  ,"","",""                                                 ,""   ,"","" ,""                           } )
		    aAdd(aSX3Cpos,{"RAX","07","RAX_POSICY","N",5			  ,0,"Posicao V."  ,"Posicao V."  ,"Posicao V."  ,"Posicao Vertical"         ,"Posicao Vertical"         ,"Posicao Vertical"         ,"@E 99,999" ,""                                                                                           ,"€€€€€€€€€€€€€€ ",""                                                                         ,""      ,0,"þA","","" ,"U","N","A","R","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                  ,"","",""                                                 ,""   ,"","" ,""                           } )
		    aAdd(aSX3Cpos,{"RAX","08","RAX_TEXTO" ,"M",1			  ,0,"Texto"       ,"Texto"       ,"Texto"       ,"Texto do Certificado"     ,"Texto do Certificado"     ,"Texto do Certificado"     ,""          ,""                                                                                           ,"€€€€€€€€€€€€€€ ",""                                                                         ,""      ,0,"þA","","" ,"U","N","A","R","","",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","" ,""                           } )	    
		    
		    aAdd(aSX3Cpos,{"RAY","01","RAY_FILIAL","C",FWGETTAMFILIAL ,0,"Filial"      ,"Sucursal"    ,"Branch"      ,"Filial"                   ,"Sucursal"                 ,"System Branch"            ,""          ,""                                                                                           ,"€€€€€€€€€€€€€€€",""                                                                         ,""      ,1,"€€","","" ,"S","N","V","R","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,"033","","N",""                           } )
			aAdd(aSX3Cpos,{"RAY","02","RAY_CURSO" ,"C",4  			  ,0,"Cod.Curso"   ,"Curso"       ,"Course Code" ,"Codigo do Curso"          ,"Codigo del Curso"         ,"Course Code"              ,"9999"      ,"ExistCpo('RA1')"                                                                            ,"€€€€€€€€€€€€€€°",""                                                                         ,""      ,1,"…€","","" ,"S","S","V","R","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N","","#RAY_CURSO <>'    ' "    } )
			aAdd(aSX3Cpos,{"RAY","03","RAY_DESCDT","M",30 			  ,0,"Desc. Detal.","Desc. Detal.","Desc. Detal.","Descricao Detalhada"      ,"Descricao Detalhada"      ,"Descricao Detalhada"      ,""          ,"NaoVazio()"                                                                                 ,"€€€€€€€€€€€€€€ ",""                                                                         ,""      ,1,"—€","","" ,"S","N","A","R","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N","","#RAY_DESCDT  <>'                              ' "   } )
		    aAdd(aSX3Cpos,{"RAY","04","RAY_AVREAC","C",3  			  ,0,"Av. Reacao"  ,"Av. Reacao"  ,"Av. Reacao"  ,"Cod. Avaliacao de Reacao" ,"Cod. Avaliacao de Reacao" ,"Cod. Avaliacao de Reacao" ,"@!"        ,"ExistCpo('SQQ')"                                                                            ,"€€€€€€€€€€€€€€ ",""                                                                         ,"SQQ"   ,1,"–A","","S","S","N","A","R","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
		    aAdd(aSX3Cpos,{"RAY","05","RAY_DSAVRE","C",30			  ,0,"Desc. Av. R.","Desc. Av. R.","Desc. Av. R.","Descrição Av. Reacao"     ,"Descricao Av. Reacao"     ,"Descricao Av. Reacao"     ,""          ,""                                                                                           ,"€€€€€€€€€€€€€€ ","IF(INCLUI, '' , FDESC('SQQ', RAY->RAY_AVREAC, 'QQ_DESCRIC'))"             ,""      ,1,"–A","","" ,"S","N","V","V","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","","FDESC('SQQ', RAY->RAY_AVREAC, 'QQ_DESCRIC')"      ,""   ,"","N",""                           } )
		    aAdd(aSX3Cpos,{"RAY","06","RAY_STATUS","C",1			  ,0,"Situacao"    ,"Situacao"    ,"Situacao"    ,"Situacao do Curso"        ,"Situacao do Curso"        ,"Situacao do Curso"        ,""          ,""                                                                                           ,"€€€€€€€€€€€€€€ ",""                                                                         ,""      ,1,"–A","","" ,"S","S","A","R","" ,"","0=Inativo;1=Ativo;2=Indisponivel"                                                                                  ,"0=Inativo;1=Ativo;2=Indisponivel"                                                                                   ,"0=Inativo;1=Ativo;2=Indisponivel"                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
		    aAdd(aSX3Cpos,{"RAY","07","RAY_CERTIF","C",4			  ,0,"Certificado" ,"Certificado" ,"Certificado" ,"Codigo do Certificado"    ,"Codigo do Certificado"    ,"Codigo do Certificado"    ,"@!"        ,"ExistCpo('RHG')"                                                                            ,"€€€€€€€€€€€€€€ ",""                                                                         ,"RHG"   ,1,"–A","","S","S","N","A","R","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
		    aAdd(aSX3Cpos,{"RAY","08","RAY_DSCERT","C",30			  ,0,"Desc. Cert." ,"Desc. Cert." ,"Desc. Cert." ,"Descrição do Certificado" ,"Descricao do Certificado" ,"Descricao do Certificado" ,""          ,""                                                                                           ,"€€€€€€€€€€€€€€ ","IF(INCLUI, '' , FDESC('RHG', RAY->RAY_CERTIF, 'RHG_DESC'))"               ,""      ,1,"–A","","" ,"S","N","V","V","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","","FDESC('RHG', RAY->RAY_CERTIF, 'RHG_DESC')"        ,""   ,"","N",""                           } )
		    aAdd(aSX3Cpos,{"RAY","09","RAY_OBJCUR","M",10			  ,0,"Objetivo"    ,"Objetivo"    ,"Objetivo"    ,"Objetivo do Curso"        ,"Objetivo do Curso"        ,"Objetivo do Curso"        ,""          ,""                                                                                           ,"€€€€€€€€€€€€€€ ",""                                                                         ,""      ,1,"–A","","" ,"S","N","A","R","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
		    aAdd(aSX3Cpos,{"RAY","10","RAY_PUBALV","M",10			  ,0,"Publico Alvo","Publico Alvo","Publico Alvo","Publico Alvo do Curso"    ,"Publico Alvo do Curso"    ,"Publico Alvo do Curso"    ,""          ,""                                                                                           ,"€€€€€€€€€€€€€€ ",""                                                                         ,""      ,1,"–A","","" ,"S","N","A","R","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
		    aAdd(aSX3Cpos,{"RAY","11","RAY_CNTPRG","M",10			  ,0,"Cont. Progr.","Cont. Progr.","Cont. Progr.","Conteudo Programatico"    ,"Conteudo Programatico"    ,"Conteudo Programatico"    ,""          ,""                                                                                           ,"€€€€€€€€€€€€€€ ",""                                                                         ,""      ,1,"–A","","" ,"S","N","A","R","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
		    aAdd(aSX3Cpos,{"RAY","12","RAY_SCRAPV","N",5			  ,2,"Pont. Aprov.","Pont. Aprov.","Pont. Aprov.","Pontuacao Aprov Pre-Teste","Pontuacao Aprov Pre-Teste","Pontuacao Aprov Pre-Teste","@R 999.99" ,""                                                                                           ,"€€€€€€€€€€€€€€ ",""                                                                         ,""      ,1,"–A","","" ,"S","N","A","R","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
		    aAdd(aSX3Cpos,{"RAY","13","RAY_CAPVSC","C",1			  ,0,"Crit. Aprov.","Crit. Aprov.","Crit. Aprov.","Criterio de Aprovacao"    ,"Criterio de Aprovacao"    ,"Criterio de Aprovacao"    ,""          ,""                                                                                           ,"€€€€€€€€€€€€€€ ",""                                                                         ,""      ,1,"–A","","" ,"S","N","A","R","" ,"","0=Criterio do Treinamento;1=Sem Exito;2=Sem Exito Expirado;3=Com Exito;4=Aprovacao Andamento;5=Aprovacao Conclusao","0=Criterio do Treinamento;1=Sem Exito;2=Sem Exito Expirado;3=Com Exito;4=Aprovacao Andamento;5=Aprovacao Conclusao" ,"0=Criterio do Treinamento;1=Sem Exito;2=Sem Exito Expirado;3=Com Exito;4=Aprovacao Andamento;5=Aprovacao Conclusao" ,"","",""                                                 ,""   ,"","N",""                           } )
		    aAdd(aSX3Cpos,{"RAY","14","RAY_PREOBG","C",1			  ,0,"Apv. Pre Obr","Apv. Pre Obr","Apv. Pre Obr","Aprov. Pre-Teste Obrig."  ,"Aprov. Pre-Teste Obrig."  ,"Aprov. Pre-Teste Obrig."  ,""          ,""                                                                                           ,"€€€€€€€€€€€€€€ ",""                                                                         ,""      ,1,"–A","","" ,"S","N","A","R","" ,"","1=Sim;2=Nao"                                                                                                       ,"1=Sim;2=Nao"                                                                                                        ,"1=Sim;2=Nao"                                                                                                        ,"","",""                                                 ,""   ,"","N",""                           } )

		    aAdd(aSX3Cpos,{"SQQ","10","QQ_SRVCNT" ,"C",4  			  ,0,"Serv. Cont." ,"Serv. Cont." ,"Serv. Cont." ,"Servidor de Conteudo"     ,"Servidor de Conteudo"     ,"Servidor de Conteudo"     ,"@!"        ,"Vazio() .or. ExistCpo('RAT')"                                                               ,"€€€€€€€€€€€€€€ ",""                                                                         ,"RAT_01",1,"•€","","S","" ,"N","A","R","" ,"",""                                                                                                                  ,""                                                                                                                   ,""                                                                                                                   ,"","",""                                                 ,""   ,"","N",""                           } )
			
			CMPUpdField("SX3",2,"RA1_TIPO","X3_VALID", "ExistCpo('SX5','R6'+M->RA1_TIPO) .AND. RA1TIPOVLD() ")

			//         "X5_FILIAL"      ,"X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"
			Aadd(aSX5Cpos,{xFilial("SX5"),"R6"      ,"L"        ,"e-Learning"             ,"e-Learning"              ,"e-Learning"                })
			Aadd(aSX5Cpos,{xFilial("SX5"),"RJ"      ,"ELE"      ,"AVALIACAO DE E-LEARNING","EVALUACION DE E-LEARNING","E-LEARNING EVALUATION"     })
			Aadd(aSX5Cpos,{xFilial("SX5"),"RJ"      ,"REA"      ,"AVALIACAO DE REACAO"    ,"EVALUACION DE REACCION"  ,"REACTION EVALUATION"       })
			
			//Atualiza o SX5
			dbSelectArea("SX5")  
			SX5->(dbSetOrder( 1 ))
			For i:=1 To Len(aSX5Cpos)
				If !( SX5->( dbseek( aSX5Cpos[i][1] + aSX5Cpos[i][2] + aSX5Cpos[i][3]  ) ) )
						lUpdSX5 := .T.  //Variavel utilizada para indicar que ocorreu atualizacao no SX5
						SX5->(RecLock("SX5", .T.))
						SX5->X5_FILIAL  := aSX5Cpos[i][1]
						SX5->X5_TABELA  := aSX5Cpos[i][2]
						SX5->X5_CHAVE   := aSX5Cpos[i][3]
						SX5->X5_DESCRI  := aSX5Cpos[i][4]
						SX5->X5_DESCSPA := aSX5Cpos[i][5]
						SX5->X5_DESCENG := aSX5Cpos[i][6]
						SX5->(msUnlock())
				EndIf
			Next
			
			//		 	   "X6_FIL"         ,"X6_VAR","X6_TIPO"  ,"X6_DESCRIC"                                   	,"X6_DSCSPA"                                         ,"X6_DSCENG"                                     ,"X6_DESC1"                                                     ,"X6_DSCSPA1"                                 ,"X6_DSCENG1"                                       ,"X6_DESC2"                                           ,"X6_DSCSPA2"                                             ,"X6_DSCENG2"                           ,"X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}
			Aadd(aSX6Cpos,{xFilial("SX6"),"MV_TRMINTG","L","Habilita a integracao do modulo de treinamento com","                                                  ","                                                  "," o EPM Datasul.                                   ","                                                  ","                                                  ","                                                  ","                                                  ","                                                  ",".F.",".F.",".F.","S","N" })
			Aadd(aSX6Cpos,{xFilial("SX6"),"MV_TRMEPMW","C","Endereco do webservice para integracao com EPM    ","Endereco do webservice para integracao com EPM    ","Endereco do webservice para integracao com EPM    ","                                                  ","                                                  ","                                                  ","                                                  ","                                                  ","                                                  ",""   ,""   ,""   ,"S","N" })
			Aadd(aSX6Cpos,{xFilial("SX6"),"MV_TRMAMSW","C","Endereco do webservice para integracao com AMS    ","Endereco do webservice para integracao com EPM    ","Endereco do webservice para integracao com EPM    ","                                                  ","                                                  ","                                                  ","                                                  ","                                                  ","                                                  ",""   ,""   ,""   ,"S","N" })
			
			//                {"X7_CAMPO","X7_SEQUENC","   X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM",	"X7_CHAVE",	"X7_CONDIC","X7_PROPRI"} 
		    aAdd(aSX7cPos ,{"RAU_CONTEU","001","RAV->RAV_DESC"  ,"RAU_DESC  ","P","S","RAV",1,"xFilial('RAV') + M->RAU_CONTEU     ","","S" })
			aAdd(aSX7cPos ,{"RAU_CONTEU","002","RAV->RAV_TIPO"  ,"RAU_TIPO  ","P","N","   ",0,""                                   ,"","S" })
			aAdd(aSX7cPos ,{"RAV_SRVCNT","001","RAT->RAT_DESC"  ,"RAV_DSSRVC","P","S","RAT",1,"xFilial('RAT') + M->RAV_SRVCNT"     ,"","S" })
			aAdd(aSX7cPos ,{"RAY_AVREAC","001","SQQ->QQ_DESCRIC","RAY_DSAVRE","P","S","SQQ",1,"xFilial('SQQ') + M->RAY_AVREAC     ","","S" })
			aAdd(aSX7cPos ,{"RAY_CERTIF","001","RHG->RHG_DESC"  ,"RAY_DSCERT","P","S","RHG",1,"xFilial('RHG') + M->RAY_CERTIF     ","","S" })

		             //{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA",		   "XB_DESCENG",	"XB_CONTEM"}
			Aadd(aSXBCpos,{"RAT"   ,"1","01","DB","Atendimento         "  ,"Atencion            "  ,"Servicing      ","GAD"                 } )
			Aadd(aSXBCpos,{"RAT"   ,"2","01","01","Registro Atendimento"  ,"Registro de Atencion"  ,"Medical Report ",""                    } )
			Aadd(aSXBCpos,{"RAT"   ,"2","02","03","Nome do Paciente    "  ,"Nome del Paciente   "  ,"Patient name   ",""                    } )
			Aadd(aSXBCpos,{"RAT"   ,"4","01","01","NO. Atendimento     "  ,"Nº Atencion         "  ,"Servicing nbr. ","GAD_REGATE"          } )
			Aadd(aSXBCpos,{"RAT"   ,"4","01","02","Nome do Paciente    "  ,"Nome del Paciente   "  ,"Patient name   ","GAD_NOME"            } )
			Aadd(aSXBCpos,{"RAT"   ,"4","01","03","Data do Atendimento "  ,"Fecha de Atencion   "  ,"Servicing date ","GAD_DATATE"          } )
			Aadd(aSXBCpos,{"RAT"   ,"4","02","04","NO. Atendimento     "  ,"Nº Atencion         "  ,"Servicing nbr. ","GAD_REGATE"          } )
			Aadd(aSXBCpos,{"RAT"   ,"4","02","05","Nome do Paciente    "  ,"Nome del Paciente   "  ,"Patient name   ","GAD_NOME"            } )
			Aadd(aSXBCpos,{"RAT"   ,"4","02","06","Data do Atendimento "  ,"Fecha de Atencion   "  ,"Servicing date ","GAD_DATATE"          } )
			Aadd(aSXBCpos,{"RAT"   ,"5","01","  "," "                     ,""                      ,"               ","GAD->GAD_REGATE"     } )
		  
			Aadd(aSXBCpos,{"RAT_01","1","01","DB","Servidor de Contúdo "  ,""                      ,"               ","RAT"                 } )
			Aadd(aSXBCpos,{"RAT_01","2","01","01","Código              "  ,""                      ,"               ",""                    } )
			Aadd(aSXBCpos,{"RAT_01","2","02","02","Descrição           "  ,""                      ,"               ",""                    } )
			Aadd(aSXBCpos,{"RAT_01","3","01","01","Cadastra Novo       "  ,"Incluye Nuevo       "  ,"Add New "       ,"01"                  } )
			Aadd(aSXBCpos,{"RAT_01","4","01","01","Código              "  ,""                      ,"               ","RAT_CODIGO"          } )
			Aadd(aSXBCpos,{"RAT_01","4","01","02","Descrição           "  ,""                      ,"               ","RAT_DESC"            } )
			Aadd(aSXBCpos,{"RAT_01","4","02","03","Código              "  ,""                      ,"               ","RAT_CODIGO"          } )
			Aadd(aSXBCpos,{"RAT_01","4","02","04","Descrição           "  ,""                      ,"               ","RAT_DESC"            } )
			Aadd(aSXBCpos,{"RAT_01","5","01","  ",""                      ,""                      ,"               ","RAT->RAT_CODIGO"     } )
			Aadd(aSXBCpos,{"RAT_01","5","02","  ",""                      ,""                      ,"               ","RAT->RAT_DESC"       } )
		   
			Aadd(aSXBCpos,{"RAV_01","1","01","DB","Conteúdo do Curso   "  ,""                      ,"               ","RAV"                 } )
			Aadd(aSXBCpos,{"RAV_01","2","01","01","Código              "  ,""                      ,"               ",""                    } )
			Aadd(aSXBCpos,{"RAV_01","2","02","02","Descrição           "  ,""                      ,"               ",""                    } )
			Aadd(aSXBCpos,{"RAV_01","3","01","01","Cadastra Novo       "  ,"Incluye Nuevo       "  ,"Add New"       ,"01"                   } )
			Aadd(aSXBCpos,{"RAV_01","4","01","01","Código              "  ,""                      ,"               ","RAV_CODIGO"          } )
			Aadd(aSXBCpos,{"RAV_01","4","01","02","Descrição           "  ,""                      ,"               ","RAV_DESC"            } )
			Aadd(aSXBCpos,{"RAV_01","4","02","03","Código              "  ,""                      ,"               ","RAV_CODIGO"          } )
			Aadd(aSXBCpos,{"RAV_01","4","02","04","Descrição           "  ,""                      ,"               ","RAV_DESC"            } )
			Aadd(aSXBCpos,{"RAV_01","5","01","  ",""                      ,""                      ,"               ","RAV->RAV_CODIGO"     } )
			Aadd(aSXBCpos,{"RAV_01","5","02","  ",""                      ,""                      ,"               ","RAV->RAV_DESC"       } )
		   
			Aadd(aSXBCpos,{"RHG"   ,"1","01","DB","Certificados        "  ,"Certificados        "  ,"Certificados   ","RHG"                 } )
			Aadd(aSXBCpos,{"RHG"   ,"2","01","01","Codigo              "  ,"Codigo              "  ,"Codigo         ",""                    } )
			Aadd(aSXBCpos,{"RHG"   ,"2","02","02","Descricao           "  ,"Descricao           "  ,"Descricao      ",""                    } )
			Aadd(aSXBCpos,{"RHG"   ,"3","01","01","Cadastra Novo       "  ,"Incluye Nuevo       "  ,"Add New        ","01"                  } )
			Aadd(aSXBCpos,{"RHG"   ,"4","01","01","Codigo              "  ,"Codigo              "  ,"Codigo         ","RHG_CODIGO"          } )
			Aadd(aSXBCpos,{"RHG"   ,"4","01","02","Descricao           "  ,"Descricao           "  ,"Descricao      ","RHG_DESC"            } )
			Aadd(aSXBCpos,{"RHG"   ,"4","02","01","Codigo              "  ,"Codigo              "  ,"Codigo         ","RHG_CODIGO"          } )
			Aadd(aSXBCpos,{"RHG"   ,"4","02","02","Descricao           "  ,"Descricao           "  ,"Descricao      ","RHG_DESC"            } )
			Aadd(aSXBCpos,{"RHG"   ,"5","01","  ",""                      ,""                      ,"               ","RHG->RHG_CODIGO"     } )
	
	ElseIf( cAtu == "03" )
	
			aAdd(aSX3Cpos,{"RA2","07","RA2_ENTIDA","C",4  ,0, "Cod.Entidade", "Entidad", "Entity Code", "Codigo da Entidade", "Codigo de la Entidad", "Entity Code", "9999", "NaoVazio() .And. Tr050Curso(.F.,2)", "€€€€€€€€€€€€€€ ","","RA0"      ,1,"þA","","" ,"","S","A" ,"R" ,"" ,"","" ,"","","","Ra2EntidWhen()","","","","S" ,""} )
			
			Aadd(aSXBCpos,{"RA0"   ,"1","01","DB","Entidade            "  ,"Entidad             "  ,"Entity         ","RA0"                 } )
			Aadd(aSXBCpos,{"RA0"   ,"2","01","01","Codigo              "  ,"Codigo              "  ,"Code           ",""                    } )
			Aadd(aSXBCpos,{"RA0"   ,"2","02","02","Descricao           "  ,"Descripcion         "  ,"Description    ",""                    } )
			Aadd(aSXBCpos,{"RA0"   ,"3","01","01","Cadastra Novo       "  ,"Incluye Nuevo       "  ,"Add New        ","01"                  } )
			Aadd(aSXBCpos,{"RA0"   ,"4","01","01","Codigo              "  ,"Codigo              "  ,"Code           ","RA0->RA0_ENTIDA"     } )
			Aadd(aSXBCpos,{"RA0"   ,"4","01","02","Descricao           "  ,"Descripcion         "  ,"Description    ","RA0->RA0_DESC"       } )
			Aadd(aSXBCpos,{"RA0"   ,"4","02","01","Descricao           "  ,"Descripcion         "  ,"Description    ","RA0->RA0_DESC"       } )
			Aadd(aSXBCpos,{"RA0"   ,"4","02","02","Codigo              "  ,"Codigo              "  ,"Code           ","RA0->RA0_ENTIDA"     } )
			Aadd(aSXBCpos,{"RA0"   ,"5","01","  ",""                      ,""                      ,"               ","RA0->RA0_ENTIDA"     } )
			Aadd(aSXBCpos,{"RA0"   ,"6","01","  ",""                      ,""                      ,"               ","@#Tr050EntCur()"     } )
	Elseif ( cAtu == "04" ) //"Ajuste Cadastro de Entidades - RA0_LOJA - Brasil"
//                        "ARQ", "ORD" , "CAMPO"        ,"TIPO" ,"TAM" ,"DEC","TITULO"      	,"TITSPA"        ,"TITENG"      	,"DESCRIC"                   ,"DESCSPA"    ,"DESCENG"               ,"PICTURE"	,"VALID"  			   ,"USADO"		       ,"RELACAO"  ,"F3" ,"NIVEL"  ,  "RESERV" ,"CHECK" ,"TRIGGER" ,"PROPRI" ,"BROWSE" ,"VISUAL" ,"CONTEXT"  ,"OBRIGAT","VLDUSER" ,"CBOX"                 , "CBOXSPA"           ,"CBOXENG" 					,"PICTVAR" ,"WHEN"  ,"INIBRW" ,"GRPSXG" ,"FOLDER" ,"PYME" ,"CONDSQL"   ,"CHKSQL"}
	 	aAdd( aSX3Cpos, { "RA0", "05" , "RA0_LOJA"    ,"C"   , 2	  ,0    ,"Loja Fornec."     ,"Loja Fornec."  ,"Loja Fornec."    ,"Cod.Loja do Fornecedor"  ,"Cod.Loja do Fornecedor"  ,"Cod.Loja do Fornecedor"    ,"@!"       ,"Vazio() .Or. ExistCpo('SA2',M->RA0_FORNEC+M->RA0_LOJA)"      ,"€€€€€€€€€€€€€€"  ,""         ,""   ,1        ,  "€"       ,""      ,""        ,""       ,"N"      ,""      ,""        ,""       ,""        ,""      ,""  ,""       ,""        ,""      ,""       ,"002"       ,""       ,"S"  ,""          ,"" } )
   		
   		aHelpPor	:= {}
   		aHelpEng	:= {}
		aHelpSpa	:= {}		 	
		
						
		AADD(aHelpPor,"Campo  que identifica cada uma das  ") 
		AADD(aHelpPor,"lojas dos fornecedores.            ")
					
		PutSX1Help("P"+"RA0_LOJA",aHelpPor,aHelpEng,aHelpSpa)
		
		
	 	
	 		 		 	
	//    Atualiza SX3
		dbSelectArea("SX3")
		SX3->( dbSetOrder(2)) 
		If SX3->( dbSeek("RA0_FORNEC") )
			If SX3->X3_F3 <> "FOR"
				Reclock( "SX3", .F.)
			   	SX3->X3_F3	:= "FOR"
		   		MsUnlock()
			EndIf
			If SX3-> X3_ORDEM <> '04'
				Reclock( "SX3", .F.)
				SX3->X3_ORDEM	:= '04'
			  	MsUnlock()
			Endif
			If SX3-> X3_RESERV <> '€'
				Reclock( "SX3", .F.)
				SX3->X3_RESERV	:= '€'
			  	MsUnlock()
			Endif		
			 
		Endif 
		
		
		If SX3->( dbSeek("RA0_ENTIDA") ) .And. X3_ORDEM <> '02'
			Reclock( "SX3", .F.)
			SX3->X3_ORDEM	:= '02'
		  	MsUnlock()
		Endif
		
		If SX3->( dbSeek("RA0_DESC") ) .And. X3_ORDEM <> '03'
			Reclock( "SX3", .F.)
			SX3->X3_ORDEM	:= '03'
		  	MsUnlock()
		Endif
		
		
		If SX3->( dbSeek("RA0_ENDERE") ) .And. X3_ORDEM <> '06'
			Reclock( "SX3", .F.)
			SX3->X3_ORDEM	:= '06'
		  	MsUnlock()
		Endif
		
		If SX3->( dbSeek("RA0_BAIRRO") ) .and. SX3->X3_ORDEM <> '07'
			RecLock("SX3",.F.)
			SX3->X3_ORDEM := '07'
			SX3->( msUnlock() )
		Endif
	
		If SX3->( dbSeek("RA0_CIDADE") ) .and. SX3->X3_ORDEM <> '08'
			RecLock("SX3",.F.)
			SX3->X3_ORDEM := '08'
			SX3->( msUnlock() )
		Endif
		
		If SX3->( dbSeek("RA0_ESTADO") ) .and. SX3->X3_ORDEM <> '09'
			RecLock("SX3",.F.)
			SX3->X3_ORDEM := '09'
			SX3->( msUnlock() )
		Endif 
		
		If SX3->( dbSeek("RA0_CEP") ) .and. SX3->X3_ORDEM <> '10
			RecLock("SX3",.F.)
			SX3->X3_ORDEM := '10'
			SX3->( msUnlock() )
		Endif 
		
		If SX3->( dbSeek("RA0_FONE") ) .and. SX3->X3_ORDEM <> '11
			RecLock("SX3",.F.)
			SX3->X3_ORDEM := '11'
			SX3->( msUnlock() )
		Endif
		
		If SX3->( dbSeek("RA0_CONTAT") ) .and. SX3->X3_ORDEM <> '12'
			RecLock("SX3",.F.)
			SX3->X3_ORDEM := '12'
			SX3->( msUnlock() )
		Endif
		
		If SX3->( dbSeek("RA0_CGC") ) .and. SX3->X3_ORDEM <> '13'
			RecLock("SX3",.F.)
			SX3->X3_ORDEM := '13'
			SX3->( msUnlock() )
		Endif
		
		If SX3->( dbSeek("RA0_UTIL") ) .and. SX3->X3_ORDEM <> '14'
			RecLock("SX3",.F.)
			SX3->X3_ORDEM := '14'
			SX3->( msUnlock() )
		Endif
		
		If SX3->( dbSeek("RA0_TIPO") ) .and. SX3->X3_ORDEM <> '15'
			RecLock("SX3",.F.)
			SX3->X3_ORDEM := '15'
			SX3->( msUnlock() )
		Endif
		
		If SX3->( dbSeek("RA0_DESTIP") ) .and. SX3->X3_ORDEM <> '16'
			RecLock("SX3",.F.)
			SX3->X3_ORDEM := '16'
			SX3->( msUnlock() )
		Endif
		
			                 
	
	//Atualiza SX7
	
	dbSelectArea("SX7")
	dbSetOrder(1)
	
	If dbSeek("RA0_FORNEC"+"001")   	                  
		cX7_Chave := 'xFilial("SA2")+M->RA0_FORNEC+RA0_LOJA'
		If Alltrim(SX7->X7_CHAVE) <> cX7_Chave
			RecLock("SX7",.F.) 
				SX7->X7_CHAVE := cX7_Chave
			MsUnlock()                
		EndIf
	EndIf
	If dbSeek("RA0_FORNEC"+"002")   	                  
		cX7_Chave := 'xFilial("SA2")+M->RA0_FORNEC+RA0_LOJA'
		If Alltrim(SX7->X7_CHAVE) <> cX7_Chave
			RecLock("SX7",.F.) 
				SX7->X7_CHAVE := cX7_Chave
			MsUnlock()                
		EndIf
	EndIf
	  
	If dbSeek("RA0_FORNEC"+"003")   	                  
		cX7_Chave := 'xFilial("SA2")+M->RA0_FORNEC+RA0_LOJA'
		If Alltrim(SX7->X7_CHAVE) <> cX7_Chave
			RecLock("SX7",.F.) 
				SX7->X7_CHAVE := cX7_Chave
			MsUnlock()                
		EndIf
	EndIf
	  
	If dbSeek("RA0_FORNEC"+"004")   	                  
		cX7_Chave := 'xFilial("SA2")+M->RA0_FORNEC+RA0_LOJA'
		If Alltrim(SX7->X7_CHAVE) <> cX7_Chave
			RecLock("SX7",.F.) 
				SX7->X7_CHAVE := cX7_Chave
			MsUnlock()                
		EndIf
	EndIf 
	 
	If dbSeek("RA0_FORNEC"+"005")   	                  
		cX7_Chave := 'xFilial("SA2")+M->RA0_FORNEC+RA0_LOJA'
		If Alltrim(SX7->X7_CHAVE) <> cX7_Chave
			RecLock("SX7",.F.) 
				SX7->X7_CHAVE := cX7_Chave
			MsUnlock()                
		EndIf
	EndIf 
	 
	If dbSeek("RA0_FORNEC"+"006")   	                  
		cX7_Chave := 'xFilial("SA2")+M->RA0_FORNEC+RA0_LOJA'
		If Alltrim(SX7->X7_CHAVE) <> cX7_Chave
			RecLock("SX7",.F.) 
				SX7->X7_CHAVE := cX7_Chave
			MsUnlock()                
		EndIf
	EndIf 
	 
	If dbSeek("RA0_FORNEC"+"007")   	                  
		cX7_Chave := 'xFilial("SA2")+M->RA0_FORNEC+RA0_LOJA'
		If Alltrim(SX7->X7_CHAVE) <> cX7_Chave
			RecLock("SX7",.F.) 
				SX7->X7_CHAVE := cX7_Chave
			MsUnlock()                
		EndIf
	EndIf
	  
	If dbSeek("RA0_FORNEC"+"008")   	                  
		cX7_Chave := 'xFilial("SA2")+M->RA0_FORNEC+RA0_LOJA'
		If Alltrim(SX7->X7_CHAVE) <> cX7_Chave
			RecLock("SX7",.F.) 
				SX7->X7_CHAVE := cX7_Chave
			MsUnlock()                
		EndIf
	EndIf 
	 
	If dbSeek("RA0_FORNEC"+"009")   	                  
		cX7_Chave := 'xFilial("SA2")+M->RA0_FORNEC+RA0_LOJA'
		If Alltrim(SX7->X7_CHAVE) <> cX7_Chave
			RecLock("SX7",.F.) 
				SX7->X7_CHAVE := cX7_Chave
			MsUnlock()                
		EndIf
	EndIf 
 	Elseif ( cAtu == "05" )//Ajuste no tamanho das perguntas relacionadas ao depto
	    	
   	   	FDelSX1("TRM060    " ,"Departamento De ? ","12","12",.T.)
   	    //         		Grupo  		Ordem Pergunta Portugues 		Pergunta Espanhol 			Pergunta Ingles 		Variavel  Tipo  Tamanho Decimal Presel GSC   Valid 					Var01      Def01 DefSPA1 DefEng1 Cnt01 Var02 Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03 DefSpa3 DefEng3 Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04 Var05 Def05 DefSpa5 DefEng5 Cnt05 XF3   Pyme GrgSxg  X1_Help     X1_PICTURE 
 		aAdd(aSX1Cpos,{"TRM060    ","12" ,"Departamento De ? "       		,"¿De Sector ?"			,"From Department ?   " 		,"MV_CHC" ,"C"  ,9      ,0      ,0     ,"G"  ,"" ,"MV_PAR12",""   ,""     ,""     ,""    ,""  ,""   ,""      ,""    ,""   ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""  ,"SQB" ,"S" ,"025" ,".RHDPTDE." ,"" })                   
   		CMPUpdField("SX1", 1, "TRM060    13","X1_TAMANHO",TAMSX3('RA_DEPTO')[1] )
  		CMPUpdField("SX1", 1, "TRM060    13","X1_GRPSXG","025" )
  		CMPUpdField("SX1", 1, "TRM030    12","X1_TAMANHO",TAMSX3('RA_DEPTO')[1] )
  		CMPUpdField("SX1", 1, "TRM030    12","X1_GRPSXG","025" )
  		CMPUpdField("SX1", 1, "TRM030    13","X1_TAMANHO",TAMSX3('RA_DEPTO')[1] )
  		CMPUpdField("SX1", 1, "TRM030    13","X1_GRPSXG","025" )
  		CMPUpdField("SX1", 1, "TRM020    12","X1_TAMANHO",TAMSX3('RA_DEPTO')[1] )
  		CMPUpdField("SX1", 1, "TRM020    12","X1_GRPSXG","025" )
  		CMPUpdField("SX1", 1, "TRM020    13","X1_TAMANHO",TAMSX3('RA_DEPTO')[1] )
  		CMPUpdField("SX1", 1, "TRM020    13","X1_GRPSXG","025" )
  		CMPUpdField("SX1", 1, "TR020E    11","X1_TAMANHO",TAMSX3('RA_DEPTO')[1] )
  		CMPUpdField("SX1", 1, "TR020E    11","X1_GRPSXG","025" )
  		CMPUpdField("SX1", 1, "TR020E    12","X1_TAMANHO",TAMSX3('RA_DEPTO')[1] )
  		CMPUpdField("SX1", 1, "TR020E    12","X1_GRPSXG","025" )
  		CMPUpdField("SX1", 1, "TRR60A    14","X1_TAMANHO",TAMSX3('RA_DEPTO')[1] )
  		CMPUpdField("SX1", 1, "TRR60A    14","X1_GRPSXG","025" )
  		CMPUpdField("SX1", 1, "TRR60A    13","X1_TAMANHO",TAMSX3('RA_DEPTO')[1] )
  		CMPUpdField("SX1", 1, "TRR60A    13","X1_GRPSXG","025" )
  		CMPUpdField("SX1", 1, "TRX040    09","X1_TAMANHO",TAMSX3('RA_DEPTO')[1] )
  		CMPUpdField("SX1", 1, "TRX040    09","X1_GRPSXG","025" )
  		CMPUpdField("SX1", 1, "TRX040    10","X1_TAMANHO",TAMSX3('RA_DEPTO')[1] )
  		CMPUpdField("SX1", 1, "TRX040    10","X1_GRPSXG","025" )
  		CMPUpdField("SX1", 1, "TR030E    11","X1_TAMANHO",TAMSX3('RA_DEPTO')[1] )
  		CMPUpdField("SX1", 1, "TR030E    11","X1_GRPSXG","025" )
  		CMPUpdField("SX1", 1, "TR030E    12","X1_TAMANHO",TAMSX3('RA_DEPTO')[1] )
  		CMPUpdField("SX1", 1, "TR030E    12","X1_GRPSXG","025" )
   		CMPUpdField("SX1", 1, "TRM06001  10","X1_TAMANHO",TAMSX3('RA_DEPTO')[1] )
  		CMPUpdField("SX1", 1, "TRM06001  10","X1_GRPSXG","025" )
  		CMPUpdField("SX1", 1, "TRM06001  11","X1_TAMANHO",TAMSX3('RA_DEPTO')[1] )
  		CMPUpdField("SX1", 1, "TRM06001  11","X1_GRPSXG","025" )
  	 	CMPUpdField("SX1", 1, "TRR060    13","X1_TAMANHO",TAMSX3('RA_DEPTO')[1] )
  		CMPUpdField("SX1", 1, "TRR060    13","X1_GRPSXG","025" )
  		CMPUpdField("SX1", 1, "TRR060    14","X1_TAMANHO",TAMSX3('RA_DEPTO')[1] )
  		CMPUpdField("SX1", 1, "TRR060    14","X1_GRPSXG","025" )
  		CMPUpdField("SX1", 1, "TRR050    13","X1_TAMANHO",TAMSX3('RA_DEPTO')[1] )
  		CMPUpdField("SX1", 1, "TRR050    13","X1_GRPSXG","025" )
  		CMPUpdField("SX1", 1, "TRR050    14","X1_TAMANHO",TAMSX3('RA_DEPTO')[1] )
  		CMPUpdField("SX1", 1, "TRR050    14","X1_GRPSXG","025" )
  		CMPUpdField("SX1", 1, "TRR030    15","X1_TAMANHO",TAMSX3('RA_DEPTO')[1] )
  		CMPUpdField("SX1", 1, "TRR030    15","X1_GRPSXG","025" ) 
  		CMPUpdField("SX1", 1, "TRR030    16","X1_TAMANHO",TAMSX3('RA_DEPTO')[1] )
  		CMPUpdField("SX1", 1, "TRR030    16","X1_GRPSXG","025" )
  		CMPUpdField("SX1", 1, "TRX030    14","X1_TAMANHO",TAMSX3('RA_DEPTO')[1] )
  		CMPUpdField("SX1", 1, "TRX030    14","X1_GRPSXG","025" )
  		CMPUpdField("SX1", 1, "TRX030    13","X1_TAMANHO",TAMSX3('RA_DEPTO')[1] )
  		CMPUpdField("SX1", 1, "TRX030    13","X1_GRPSXG","025" )
        
	Elseif ( cAtu == "06" ) //"Ajuste no tamanho do campo RA8_DEPTO."

  		CMPUpdField("SX3", 2, "RA8_DEPTO" ,"X3_TAMANHO" ,TAMSX3('QB_DEPTO')[1] )
		CMPUpdField("SX3", 2, "RA8_DEPTO" ,"X3_PICTURE" ,"@!")
		CMPUpdField("SX3", 2, "RA8_DEPTO" ,"X3_GRPSXG"  ,"025" )
	
	Elseif ( cAtu == "07" ) //"Novo Parametro MV_INTTREI e campos RA1_QTDMIN e RA3_MEMINT para interesse em treinamento"
	
		//		 	   "X6_FIL",		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",                                   		"X6_DSCSPA",                                       			"X6_DSCENG",                           	      			"X6_DESC1",                       						"X6_DSCSPA1",    								"X6_DSCENG1",  										"X6_DESC2",												"X6_DSCSPA2",									"X6_DSCENG2",								"X6_CONTEUD",	"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"}
   		AAdd(aSX6Cpos,{xFilial("SX6"),	"MV_INTTREI",	'L',		"Este parametro define se o funcionario podera se ",	"Este parametro define si el empleado podra inscrib ",		"This parameter defines whether the employee can",		"inscrever em cursos que nao estao disponiveis.    ",	"irse en cursos que no estan disponibles.    ",	"register in courses that are not available.    ",	"Neste caso ficara no aguardo de disponibilidade.  ",	"en este caso esperara la disponibilidad.  ", 	"In this case, it waits availability.  ",	".T.",			".T.",			".T.",			"S", 			'S' 	  } )
		
		//              "ARQ", "ORD",	"CAMPO",		"TP",	"TAM",	"Dec",	"TITULO",	  		"TITSPA",    		"TITENG",     	"DESCRIC",             		 "DESCSPA",            		  "DESCENG"    	   				"PIC"  ,	"VALID" ,  	"USADO",   "RELACAO"  "F3",	NL,		RESERV   ,	CHK ,	TRG,	PRP , BRW,	VISL ,	CTXT ,	OBR,	VUSER,	CBOX,	"CBOXSPA",	CBOXENG ,	PC,			WHEN,		IBW,	SXG,	Fd,		PYME   ,"CONDSQL"   ,"CHKSQL"}
		aAdd(aSX3Cpos,{"RA1",  "14",	"RA1_QTDMIN",	"C" ,     3,	0, 		"Qtde Minima",		"Qtd Minima",   	"Minim Qty",  "Qtde min p formar turma  ", "Qtd min para hacer grupo ", "Minim Qty to make team  ", 	"999",     	""	,    	X3_UOB,    "'0'",       "",  1,    	X3_UnOB_R,  "",  	"",     "S",  "S",   "A",   "R",   "",	  	"",    "",  	"",   		"",   		"",      	"",   		"",     "",    	"1",    "S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
        
       	       
	   			   //1.......10........20........30........40
	   	aHelpP:= {	"Informe neste campo a quantidade minima ",;
	   				"de participantes para se formar uma ",;
	   				"turma para este curso. "}
		aHelpE:= {	"Informe en este campo la cantidad minima ",;
	   				"de participantes para formar un grupo ",;
	   				"para este curso. "}
		aHelpI:= {	"Enter in this field the minimum number ",;
					"of participants for a group in this ",;
	   				"course. "}
		PutSX1Help("P"+"RA1_QTDMIN",aHelpP,aHelpI,aHelpE)
       
		//              "ARQ", "ORD",	"CAMPO",		"TP",	"TAM",	"Dec",	"TITULO",	  		"TITSPA",    		"TITENG",     	"DESCRIC",             	"DESCSPA",            "DESCENG"         ,	   		"PIC"  ,	"VALID" ,  	"USADO",   "RELACAO"  "F3",	NL,		RESERV   ,	CHK ,	TRG,	PRP , BRW,	VISL ,	CTXT ,	OBR,	VUSER,	CBOX,	"CBOXSPA",	CBOXENG ,	PC,			WHEN,		IBW,	SXG,	Fd,		PYME   ,"CONDSQL"   ,"CHKSQL"}
		aAdd(aSX3Cpos,{"RA3",  "12",	"RA3_MEMINT",	"M" ,     255,	0, 		"Observação",		"Observacion",   	"Note",    		"Obeservação       ",   "Observacion     ",   "Note                  ", 	"@!",     	""	,    	X3_UOB,    "",        "",  1,    	X3_UnOnB_R,  "",  	"",     "S",  "N",   "A",   "R",   "",	  	"",    "",  	"",   		"",   		"",      	"",   		"",     "",    	"1",    "S",  	"",      	"",        	"N",       	"N",        	"N",       	""      } )
       
	       
	   			   //1.......10........20........30........40
	   	aHelpP:= {	"Observação justificando o interesse    ",;
	   				"por um determinado curso.  "}
		aHelpE:= {	"Observacion justificando el interes por ",;
	   				"un determinado curso."}
		aHelpI:= {	"Note explaining the interest for a ",;
	   				"specific course. "}
		PutSX1Help("P"+"RA3_MEMINT",aHelpP,aHelpI,aHelpE)
    
	Elseif ( cAtu == "08" ) //"Ajuste no tamanho do campo RA8_HORAS."
  	
		CMPUpdField("SX3", 2, "RA8_HORAS" ,"X3_TAMANHO" , 15 )
  		CMPUpdField("SX3", 2, "RA8_HORAS" ,"X3_PICTURE" ,"@E 999999999999.99")    
	
 	Elseif ( cAtu == "09" ) //"Ajuste nos campos RA_GRINRAI e RA_DESCGIN para serem apresentados nos módulos TRM e CSA"
 	
 		CMPUpdField("SX3", 2, "RA_GRINRAI" ,"X3_USADO" , "ÿÿú¤€ñÀ€€€€€ƒ€" )
 		CMPUpdField("SX3", 2, "RA_DESCGIN" ,"X3_USADO" , "ÿÿú¤€ñÀ€€€€€ƒ€" )

 	EndIf
	RestArea(aArea)
	
Return (Nil)
	
//-------------------------------------------------------------------
//Static Function CMPSXField(cAlias, cIndexKey, cField, uNewValue, uTestValue)
//Return CMPUpdField(cAlias, 1, cIndexKey, cField, uNewValue, uTestValue)
	
//-------------------------------------------------------------------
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
			
			IF Alltrim(cField) == "X3_TAMANHO"  // Se Alterar o Tamanho do campo atualiza a estrutura da Tabela
				X31UpdTable(SX3->X3_ARQUIVO)
				If __GetX31Error()
					Alert(__GetX31Trace())
				Endif		
			Endif 
			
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