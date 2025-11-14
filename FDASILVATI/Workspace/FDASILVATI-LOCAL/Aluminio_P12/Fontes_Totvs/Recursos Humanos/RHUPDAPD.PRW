#include "rwmake.ch"
#include "protheus.ch"
#include "RhUpdApd.ch"

//#define CMP_LAST_UPDATED "12/01/2011"	//-01-"Criação do parâmetro MV_APDVDAT"
//#define CMP_LAST_UPDATED "20/07/2011"	//-02-"Atualização da tabela RD6"
//#define CMP_LAST_UPDATED "10/08/2011"	//-03-"Ajuste da Tabela Itens Agenda de Avaliações (RDP)"      
//#define CMP_LAST_UPDATED "29/11/2011"	//-04-"Criacao do parametro MV_SQODISS"
//#define CMP_LAST_UPDATED "22/03/2012"	//-05-"Criacao do parametro MV_APDMULT"
//#define CMP_LAST_UPDATED "17/05/2012"	//-06-"Criação dos novos campos 'Justificativa' e 'Descrição de Competência"
//#define CMP_LAST_UPDATED "11/10/2013"	//-07-"Criacao do parametro MV_APDASSM"
//#define CMP_LAST_UPDATED "28/04/2015"	//-08-"Criacao do campo RD0_TPDEFF 'PCD - pessoa com deficiencia' "
//#define CMP_LAST_UPDATED "22/05/2015"	//-09-"Criacao do campo RD0_PIS referente ao campo RA_PIS "
//#define CMP_LAST_UPDATED "04/08/2015"	//-10-"Criação dos campos RD6_AGDSCH e RD6_AGDENV"
//#define CMP_LAST_UPDATED "01/02/2016"	//-11-"Criacao do parametro MV_TCFQHOL"
//#define CMP_LAST_UPDATED "10/10/2016"     //-12-"Criacao do parametro MV_CTRLCUR"
//#define CMP_LAST_UPDATED "17/04/2017" // -13- "Ajuste mascara RD0_SENHA " DRHPONTP98
#define CMP_LAST_UPDATED "24/05/2017"		//-14 - Criação de novo filtro no relatório APD30R

/*/
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³RHUPDAPD  ³Autor³Equipe RH                ³ Data ³12/01/11  ³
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
³Allyson M.  | 12/01/11 ³000760/2011³Update 01 para criar o MV_APDVDAT  ³
³            |          ³           ³para verificar as datas da avalia- ³  
³            |          ³           ³cao no Portal.                     ³
³Allyson M.  | 20/07/11 ³017809/2011³Update 02 para criar campos na ta- ³
³            |          ³           ³bela RD6 que controlam o envio de  ³  
³            |          ³           ³email ao finalizar avaliacao  no   ³
³            |          ³           ³Portal.   							³
³Glaucia C.  |10/08/11  ³019834     ³TDLYXE Adicao de averiguacao do    ³
³            |          ³ 2011      ³campo RDP_RSPADO.                  ³
³Gustavo M.  | 29/11/11 ³028495/2011³Update 04 para parametro MV_SQODISS³
³            |          ³           ³e sua respectiva validacao			³
³Emerson Camp| 17/05/12 ³     REQ165³Update 06 Criação dos novos campos ³
³            |          ³       2012³'Justificativa' e 'Desc Competência³    
³Fabio G.    | 11/10/13 ³THWOAB		³Update 07 para criar o MV_APDASSM  ³
³            |          ³           ³para permitir edicao do Assunto no ³  
³            |          ³           ³email de resposta concluidas nas   ³
³            |          ³           ³avaliacoes.		                ³
³Cícero Alves| 29/04/15 ³TSG480		³Update 08 para criar o campo	    ³
³            |          ³           ³RD0_TPDEFF  						³  
³Cícero Alves| 22/05/15 ³TRZQRO		³Update 09 para criar o campo	    ³
³            |          ³           ³RD0_PIS 							³
³Renan Borges| 29/09/15 ³TRJZWE 	³Update 10 para criar os campos	    ³
³            |          ³           ³RD6_AGDSCH e RD6_AGDENV			³    
³Marcelo F.  | 02/02/16 ³TUCZCE 	³Update 11 para criar o parametro   ³
³            |          ³           ³MV_TCFQHOL que controle a qtde     ³    
³            |          ³           ³de holerites no portal GCH         ³    
³Marcelo F.  | 10/10/16 ³TWFLB0 	³Update 11 para criar o parametro   ³
³            |          ³           ³MV_CTRLCUR que controle a liberacao³    
³            |          ³           ³do mentor no curriculo eletronico  ³ 
³Oswaldo L.  | 18/04/17 ³DRHPONTP-98³Tratar mascara senha RD0_SENHA     ³   
³Oswaldo L   | 24/05/17 ³DRHPONTP-  ³Criação de novo filtro em tela,    ³
³            |          ³219        ³relatório APD30R                   ³ 
ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/   

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³LoadListTrm³ Autor ³Equipe RH   		   ³ Data ³12/01/2011³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Carrega a lista de atualizacoes do SIGAAPD					 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³LoadListApd													 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³ 															 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³ RHUPDMOD												 	 ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function LoadListApd()

aAdd(aLista, { .F., "01", OemToAnsi(STR0001), Ctod("12/01/2011"), Ctod("//") }) //"Criação do parâmetro MV_APDVDAT"
aAdd(aLista, { .F., "02", OemToAnsi(STR0002), Ctod("20/07/2011"), Ctod("//") }) //"Atualização da tabela RD6"
aAdd(aLista, { .F., "03", OemToAnsi(STR0003), Ctod("10/08/2011"), Ctod("//") }) //"Ajuste do Cadastro Itens Agenda de Avaliacoes (RDP)"   
aAdd(aLista, { .F., "04", OemToAnsi(STR0004), Ctod("29/11/2011"), Ctod("//") }) //"Adicao do Parametro MV_SQO"
aAdd(aLista, { .F., "05", OemToAnsi(STR0005), Ctod("22/03/2012"), Ctod("//") }) //"Criaçao do parâmetro MV_APDMULT"
aAdd(aLista, { .F., "06", OemToAnsi(STR0006), Ctod("17/05/2012"), Ctod("//") }) //"Criação dos novos campos 'Justificativa' e 'Descrição de Competência"
aAdd(aLista, { .F., "07", OemToAnsi(STR0007), Ctod("11/10/2013"), Ctod("//") }) //"Criacao do parametro MV_APDASSM"
aAdd(aLista, { .F., "08", OemToAnsi(STR0008), Ctod("28/04/2015"), Ctod("//") }) //"Criacao do campo RD0_TPDEFF 'PCD - pessoa com deficiencia'" 
aAdd(aLista, { .F., "09", OemToAnsi(STR0009), Ctod("21/05/2015"), Ctod("//") }) //"Criacao do campo RD0_PIS" 
aAdd(aLista, { .F., "10", OemToAnsi(STR0010), Ctod("04/08/2015"), Ctod("//") }) //"Criação do campo Cod. Agend de Schedule (RD6_AGDSCH) e Cod. Agend. De Envio (RD6_AGDENV) na tabela RD6"
aAdd(aLista, { .F., "11", OemToAnsi(STR0011), Ctod("01/02/2016"), Ctod("//") }) //"Criação do parâmetro MV_TCFQHOL"
aAdd(aLista, { .F., "12", OemToAnsi(STR0012), Ctod("10/10/2016"), Ctod("//") }) //"Criação do parâmetro MV_CTRLCUR"
aAdd(aLista, { .F., "13", OemToAnsi(STR0013), Ctod("17/04/2017"), Ctod("//") })//mascara no campo RD0_SENHA
aAdd(aLista, { .F., "14", OemToAnsi(STR0014), Ctod("24/05/2017"), Ctod("//") })//Criar Filtro Somente Consenso no APDR030

aSort( aLista, , , { | x, y | x[2] < y[2] } )

Return (Nil)

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³LoadUpdApd ³ Autor ³Equipe RH   		   ³ Data ³12/01/2011³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Carrega as atualizacoes do SIGAAPD							 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³LoadUpdApd													 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³ 															 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³ RHUPDMOD												 	 ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function LoadUpdApd( cAtu ) 

Local aArea	    := GetArea()
DEFAULT cAtu 	:= ""

If ( cAtu == "01" ) //"Criação do parâmetro MV_APDVDAT"
	aAdd(aSX6Cpos,{xFilial("SX6"),'MV_APDVDAT','L','Verificar data de inicio e datas limite de',	'Verificar data de inicio e datas limite de',	'Verificar data de inicio e datas limite de', 'resposta para so permitir que a avaliacao seja', 'resposta para so permitir que a avaliacao seja', 'resposta para so permitir que a avaliacao seja', 'preenchida caso esteja dentro do prazo.', 'preenchida caso esteja dentro do prazo.', 'preenchida caso esteja dentro do prazo.', '.F.', '.F.', '.F.', 'S', 'S',"__lAtualiza" } )

ElseIf ( cAtu == "02" ) //"Atualização da tabela RD6"
	aAdd(aSX3Cpos,{"RD6","29","RD6_MENSAG" ,"C"   ,1    ,0    ,"Envia Mens." ,"Envia Mens."	 ,"Envia Mens."  ,"Envia email de mensagem?"    ,"Envia email de mensagem?","Envia email de mensagem?"	    , "@!"	   	,'Pertence("SN")' ,"€€€€€€€€€€€€€€ ",'"N"'       ,""  , 1     ,"şA"    ,""     ,""       ,"S"     ,"S"     ,"A"      ,"R"      ,""        ,""       ,"S=Sim;N=Nao","S=Si;N=No","S=Yes;N=No",""     ,""    ,""      ,""      ,""      ,"S"  ,""		 ,""})
	aAdd(aSX3Cpos,{"RD6","30","RD6_MAUTO" ,"C"   ,6    ,0    ,"Men.AutoAval" ,"Men.AutoAval"	 ,"Men.AutoAval"  ,"Cod mens.auto-avaliacao"    ,"Cod mens.auto-avaliacao","Cod mens.auto-avaliacao"	    , "@!"	   	,'Vazio() .or. ExistCpo( "RDG" )' ,"€€€€€€€€€€€€€€ ",""       ,"RDG"  , 1     ,"şA"    ,""     ,""       ,"S"     ,"S"     ,"A"      ,"R"      ,""        ,""       ,"","","",""     ,""    ,""      ,""      ,""      ,"S"  ,""		 ,""})
	aAdd(aSX3Cpos,{"RD6","31","RD6_MAVAL" ,"C"   ,6    ,0    ,"Men. Aval" ,"Men. Aval"	 ,"Men. Aval"  ,"Cod mens. avaliacao"    ,"Cod mens. avaliacao","Cod mens. avaliacao"	    , "@!"	   	,'Vazio() .or. ExistCpo( "RDG" )' ,"€€€€€€€€€€€€€€ ",""       ,"RDG"  , 1     ,"şA"    ,""     ,""       ,"S"     ,"S"     ,"A"      ,"R"      ,""        ,""       ,"","","",""     ,""    ,""      ,""      ,""      ,"S"  ,""		 ,""})
	aAdd(aSX3Cpos,{"RD6","32","RD6_MCONS" ,"C"   ,6    ,0    ,"Men.Consenso" ,"Men.Consenso"	 ,"Men.Consenso"  ,"Cod mens. consenso"    ,"Cod mens. consenso","Cod mens. consenso"	    , "@!"	   	,'Vazio() .or. ExistCpo( "RDG" )' ,"€€€€€€€€€€€€€€ ",""       ,"RDG"  , 1     ,"şA"    ,""     ,""       ,"S"     ,"S"     ,"A"      ,"R"      ,""        ,""       ,"","","",""     ,""    ,""      ,""      ,""      ,"S"  ,""		 ,""})

	AjustHlp("02")

ElseIf ( cAtu == "03" ) //"Ajuste da Tabela Itens Agenda de Avaliações (RDP)"
	CMPUpdField("SX3",2,"RDP_RSPADO","X3_DESCRIC", "Limite Resposta Avaliado") 
	CMPUpdField("SX3",2,"RDP_RSPADO","X3_TAMANHO", 8) 	   
	
ElseIf (cAtu == "04" )
	aAdd(aSX6Cpos,{xFilial("SX6"),'MV_SQODISS','C','Se valor = 0. é obrigatório o preenchimento' ,'Se valor = 0. é obrigatório o preenchimento','Se valor = 0. é obrigatório o preenchimento',' da pontuacao em questoes dissertativas.',' da pontuacao em questoes dissertativas.',' da pontuacao em questoes dissertativas.','Se valor = 1, campo não obrigatório.','Se valor = 1, campo não obrigatório.','Se valor = 1, campo não obrigatório.', '1', '1', '1', 'S', 'S',"" } )
ElseIf (cAtu == "05" )
	aAdd(aSX6Cpos,{xFilial("SX6"),'MV_APDMULT','N','Quantidade de Threads que devem ser utilizadas no ' ,'Quantidade de Threads que devem ser utilizadas no ','Quantidade de Threads que devem ser utilizadas no ','SIGAAPD, nas rotinas que possuam Multi-Thread. Se ','SIGAAPD, nas rotinas que possuam Multi-Thread. Se ','SIGAAPD, nas rotinas que possuam Multi-Thread. Se ','menor ou igual a 1, não utiliza multi-thread.','menor ou igual a 1, não utiliza multi-thread.','menor ou igual a 1, não utiliza multi-thread.', '0', '0', '0', 'S', 'S',"" } )		
ElseIf (cAtu == "06" ) //"Criação dos novos campos 'Justificativa' e 'Descrição de Competência"
	//             "ARQ",  "ORD",	     "CAMPO","TIPO","TAM",	"DEC", 			 "TITULO",       "TITSPA",		 "TITENG",		            "DESCRIC",					 "DESCSPA",					     "DESCENG","PICTURE",	"VALID",	          "USADO",			                      "RELACAO",  "F3",	"NIVEL",	"RESERV",  "CHECK",  "TRIGGER",	  "PROPRI",	   "BROWSE",   "VISUAL",  "CONTEXT", "OBRIGAT",	 "VLDUSER",	    "CBOX",	"CBOXSPA",	"CBOXENG",   "PICTVAR",	"WHEN",	  "INIBRW",	  "GRPSXG",   "FOLDER",	 "PYME", "CONDSQL",	  "CHKSQL"}
	aAdd(aSX3Cpos,{"RDB",	"22",	"RDB_CODJUS",	"C",	6,		0,	   "Cod. Justif.", "Cod. Justif.",	 "Just. Code",	"Codigo da Justificativa",	"Codigo de justificacion  ",	"Justification Code       ",	"@!",		 "",	"€€€€€€€€€€€€€€ ",	                                     "",	"",		  1,		"„€",		"",			"",			"",			"N",		"V",		"R",		"",			"",			"",		   "",	       "",			"",		"",   		"",			"",			"",		"S",		"",			""})
	aAdd(aSX3Cpos,{"RDB",	"23",	"RDB_JUSMEM",	"M",   80,		0,	     	"Justif.",	    "Justif.",	  "Justific.",	          "Justificativa",	"Justificacion            ",	"Justification            ",	"@!",	     "",	"€€€€€€€€€€€€€€ ",	                     "RdbJusMemoInit()",	"",	      1,		"„€",		"",			"",			"",			"N",		"V",		"V",		"",			"",			"",		   "",		   "",			"",		"",			"",			"",			"",		"S",		"",			""})
	aAdd(aSX3Cpos,{"SQO",	"14",	 "QO_CODMEM",	"C",	6,		0,	   "Cod.Desc.Det", "Cod.Desc.Det", "Det. Desc.Cd", "Cod. Descricao Detalhada",	"Cod. descrip. detallada  ",	"Detailed Description Code",	"@!",		 "",	"€€€€€€€€€€€€€€ ",	                                     "",	"",		  1,		"„€",		"",			"",			"",			"N",		"V",		"R",		"",			"",			"",		   "",		   "",			"",		"",			"",			"",			"",		"S",		"",			""})
	aAdd(aSX3Cpos,{"SQO",	"15",	   "QO_MEMO",	"M",   80,		0,	       "Desc.Det",	   "Desc.Det", "Det. Descrip",	    "Descricao Detalhada",	"Descripcion detallada    ",	"Detailed Description     ",	"@!",		 "",	"€€€€€€€€€€€€€€ ",	"If(inclui,'',MSMM(SQO->QO_CODMEM,80))",	"",		  1,		"„€",		"",			"",			"",			"N",		"A",		"V",		"",			"",			"",		   "",		   "",			"",		"",			"",			"",			"",		"S",		"",			""})
    
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
		
	Aadd( aHelpPor, "Insira o código da descrição detalhada")
	Aadd( aHelpPor, " da justificativa.")
				
	Aadd( aHelpEng, "Enter the code of the detailed")
	Aadd( aHelpEng, " description of justification.")

	Aadd( aHelpSpa, "Incluya el codigo de la descripcion")
	Aadd( aHelpSpa, " detallada de la justificacion.   ")
	
	PutSX1Help("P"+"RDB_CODJUS",aHelpPor,aHelpEng,aHelpSpa)
	
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
		
	Aadd( aHelpPor, "Informe a justificativa para a resposta")
	Aadd( aHelpPor, " dada para a questão.")
				
	Aadd( aHelpEng, "Enter the justification for the answer")
	Aadd( aHelpEng, " given to the question.")

	Aadd( aHelpSpa, "Informe la justificacion para la")
	Aadd( aHelpSpa, " respuesta dada para la pregunta.")
	
	PutSX1Help("P"+"RDB_JUSMEM",aHelpPor,aHelpEng,aHelpSpa)
	
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
		
	Aadd( aHelpPor, "Insira o código da descrição detalhada")
	Aadd( aHelpPor, " da questão")
				
	Aadd( aHelpEng, "Enter the code of the detailed")
	Aadd( aHelpEng, " description of question.")

	Aadd( aHelpSpa, "Incluya el codigo de la descripcion")
	Aadd( aHelpSpa, " detallada de la pregunta.")
	
	PutSX1Help("P"+"QO_CODMEM",aHelpPor,aHelpEng,aHelpSpa)
		
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
		
	Aadd( aHelpPor, "Explicação detalhada da questão ")
				
	Aadd( aHelpEng, "Detailed explanation for the question.")

	Aadd( aHelpSpa, "Explicacion detallada de la pregunta.")
	
	PutSX1Help("P"+"QO_MEMO",aHelpPor,aHelpEng,aHelpSpa)

ElseIf (cAtu == "07" )
	aAdd(aSX6Cpos,{xFilial("SX6"),'MV_APDASSM','C','Permite edição do Assunto no e-mail que é enviado ' ,'Permite edição do Assunto no e-mail que é enviado ','Permite edição do Assunto no e-mail que é enviado ','ao término das respostas das avaliacoes.  ','ao término das respostas das avaliacoes.  ','ao término das respostas das avaliacoes.  ','','','', '', '', '', '', 'S','S' } )
ElseIf (cAtu == "08")
	//             "ARQ",  "ORD",	     "CAMPO","TIPO","TAM",	"DEC", 			 "TITULO",       "TITSPA",		 "TITENG",		            "DESCRIC",					 "DESCSPA",					     "DESCENG", "PICTURE",				 				"VALID",	          "USADO",			                      "RELACAO",  "F3",	"NIVEL",	"RESERV",  "CHECK",  "TRIGGER",	  "PROPRI",	   "BROWSE",   "VISUAL",  "CONTEXT", "OBRIGAT",	 "VLDUSER",	    																"CBOX",																			   "CBOXSPA",																			 "CBOXENG",   "PICTVAR",	"WHEN",	  "INIBRW",	  "GRPSXG",   "FOLDER",	 "PYME", "CONDSQL",	  "CHKSQL"}
	aAdd(aSX3Cpos,{"RD0",	"53",	"RD0_TPDEFF",	"C",	1,		0,	  			"PcD", 			"PcD",	 		 "PwD",	 "Pessoa com deficiência",	"persona con discapacidad",	    "person with a disability",		 "@!",	"Vazio() .OR. Pertence('0123456') ",	"€€€€€€€€€€€€€€ ",	                                     "",	"",		  1,		"„€",		"",			"",			"",			"N",		"A",		"R",		"",			"",		"0=Não é Pessoa com Deficiencia; 1=Física;2=Auditiva;3=Visual;4=Intelectual (Mental); 5=Multipla; 6=Reabilitado",		   "0 = no, 1 = Sí - Física, 2 = Sí - Audición; 3 = Sí - Visual, 4 = Sí - Otros",	"0 = no, 1 = Yes - Physical, 2 = Yes - Hearing; 3 = Yes - Visual, 4 = Yes - Other",			"",		"",   		"",			"",			"",		"S",		"",			""})
	
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
		
	Aadd( aHelpPor, "PCD - Pessoa com Deficiência.")
	Aadd( aHelpPor, "Informe se o participante/pessoa")
	Aadd( aHelpPor, " é portador de deficiência:")
	Aadd( aHelpPor, "0 = Não;")
	Aadd( aHelpPor, "1 = Sim - Físico")
	Aadd( aHelpPor, "2 = Sim - Auditivo")
	Aadd( aHelpPor, "3 = Sim - Visual")
	Aadd( aHelpPor, "4 = Sim - Intelectual (Mental)")
	Aadd( aHelpPor, "5 = Sim - Multipla")
	Aadd( aHelpPor, "6 = Sim - Reabilitado")
			
	Aadd( aHelpEng, "PwD person with a disability")
	Aadd( aHelpEng, "Enter if the candidate is ")
	Aadd( aHelpEng, "one person with a disability:")
	Aadd( aHelpEng, "0 = no")
	Aadd( aHelpEng, "1 = Yes - Physical")
	Aadd( aHelpEng, "2 = Yes - Hearing")
	Aadd( aHelpEng, "3 = Yes - Visual")
	Aadd( aHelpEng, "4 = Yes - Intellectual")
	Aadd( aHelpEng, "5 = Yes - multi")
	Aadd( aHelpEng, "6 = Yes - rehabilitated")

	Aadd( aHelpSpa, "PcD - persona con discapacidad.")
	Aadd( aHelpSpa, "Indique si el participante/persona")
	Aadd( aHelpSpa, "es una persona con discapacidad:")
	Aadd( aHelpSpa, "0 = no")
	Aadd( aHelpSpa, "1 = Sí - Física")
	Aadd( aHelpSpa, "2 = Sí - Audición")
	Aadd( aHelpSpa, "3 = Sí - Visual")
	Aadd( aHelpSpa, "4 = Sí - intelectual")
	Aadd( aHelpSpa, "5 = Sí - Multipla")
	Aadd( aHelpSpa, "6 = Sí - rehabilitado")
	
	PutSX1Help("P"+"RD0_TPDEFF",aHelpPor,aHelpEng,aHelpSpa)
	
ElseIf (cAtu == "09")
	//             "ARQ","ORD" ,"CAMPO"    ,"TIPO"  ,"TAM" ,"DEC"   ,"TITULO"        ,"TITSPA"      ,"TITENG"   ,"DESCRIC"                      ,"DESCSPA"           		        ,"DESCENG"              ,"PICTURE"    			,"VALID"               																,"USADO"           	,"RELACAO"   	,"F3"     ,NIVEL	,RESERV ,CHECK  ,TRIGGER,PROPRI,BROWSE  ,VISUAL	,CONTEXT,OBRIGAT,VLDUSER,CBOX   ,"CBOXSPA"     	,CBOXENG  	,PICTVAR,WHEN	,INIBRW ,GRPSXG	,FOLDER ,PYME   ,"CONDSQL"   ,"CHKSQL"}
	aAdd(aSX3Cpos,{"RD0","54" ,"RD0_PIS"    ,"C"		,12		,0		,"P.I.S"		,"P.I.S."		,"PIS"		,"PIS do participante"			,"PIS do participante"				,"Participant PIS"		,"999999999999"			,"If(Empty(M->RD0_PIS),.T.,ChkPIS(M->RD0_PIS)).AND. FHIST()"							,"€€€€€€€€€€€€€€ "	,""				,""		  ,1		,"†A"	,""		,""		,""		,"N"	,""		,""		,""		,""		,""		,""				,""	 		,""		,""		,""		,""		,"1"	,"S"    } )
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	
	aAdd(aHelpPor, "Informe o número do  P.I.S. do")
	aAdd(aHelpPor, " Participante." )
	aAdd(aHelpPor, " Esta informação será utilizada na" )
	aAdd(aHelpPor, " emissão de relatórios e geração de")
	aAdd(aHelpPor, " arquivos magnéticos de carater legal.")
	
	aAdd(aHelpEng, "Enter the employee's PIS number.")
	aAdd(aHelpEng, " This information will be used")
	aAdd(aHelpEng, " during the issue of reports and")
	aAdd(aHelpEng, " generation of legal magnetic files")
	
	
	aAdd(aHelpSpa, "Infome el numero de PIS del empleado.")
	aAdd(aHelpSpa, " Esta informacion sera utilizada")
	aAdd(aHelpSpa, " en la emision de informes y generacion")
	aAdd(aHelpSpa, " de archivos magneticos de caracter legal.")
	
	PutSX1Help("P"+"RD0_PIS",aHelpPor,aHelpEng,aHelpSpa)

ElseIf ( cAtu == "10" )
 	//				 "ARQ","ORD" ,"CAMPO"    ,"TIPO" ,"TAM" ,"DEC"   ,"TITULO"       ,"TITSPA"        ,"TITENG"        ,"DESCRIC"                 ,"DESCSPA"           	 ,"DESCENG"                    ,"PICTURE"  ,"VALID"   ,"USADO"         ,"RELACAO","F3",NIVEL	,RESERV ,CHECK  ,TRIGGER,PROPRI,BROWSE  ,VISUAL	,CONTEXT,OBRIGAT,VLDUSER,CBOX,"CBOXSPA",CBOXENG,PICTVAR,WHEN  ,INIBRW  ,GRPSXG  ,FOLDER  ,PYME ,"CONDSQL" ,"CHKSQL"}
	aAdd(aSX3Cpos,{"RD6","39","RD6_AGDSCH","C"     ,6     ,0       ,"Cod.Agen.Sch" ,"Cod.Agen.Sch"	 ,"Cod.Agen.Sch"  ,"Cod. Agend. de Schedule" ,"Cod. Agend. de Schedule","Cod. Agend. de Schedule"  , "@!"	   	,""			,"€€€€€€€€€€€€€€€",""       ,""  , 1     ,"şA"    ,""     ,""     ,"S"   ,"N"     ,"V"     ,"R"    ,""     ,""     ,""  ,""       ,""     ,""     ,""    ,""      ,""      ,""      ,"S"  ,""		 ,""})
	aAdd(aSX3Cpos,{"RD6","40","RD6_AGDENV","C"     ,6     ,0       ,"Cod.Agen.Env" ,"Cod.Agen.Env"	 ,"Cod.Agen.Env"  ,"Cod.Agend de Envio"      ,"Cod.Agend de Envio"     ,"Cod.Agend de Envio"       , "@!"	   	,""			,"€€€€€€€€€€€€€€€",""       ,""  , 1     ,"şA"    ,""     ,""     ,"S"   ,"N"     ,"V"     ,"R"    ,""     ,""     ,""  ,""       ,""     ,""     ,""    ,""      ,""      ,""      ,"S"  ,""		 ,""})
	
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	
	aAdd(aHelpPor, "Número que identifica o código")
	aAdd(aHelpPor, " do agendamento de Schedule " )
	aAdd(aHelpPor, "para a Geracao de Avaliacoes " )
	aAdd(aHelpPor, "Automaticas.")
	
	PutSX1Help("P"+"RD6_AGDSCH",aHelpPor,aHelpEng,aHelpSpa)
	
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	
	aAdd(aHelpPor, "Número que identifica o código")
	aAdd(aHelpPor, " do agendamento para verificar" )
	aAdd(aHelpPor, "se as avaliacoes foram Enviadas." )
	
	PutSX1Help("P"+"RD6_AGDENV",aHelpPor,aHelpEng,aHelpSpa)

ElseIf (cAtu == "11" )
	aAdd(aSX6Cpos,{xFilial("SX6"),'MV_TCFQHOL','N','Indica a quantidade de demonstrativos de pagamento ' ,'Indica a quantidade de demonstrativos de pagamento ','Indica a quantidade de demonstrativos de pagamento ','a serem disponibilizados no Portal Protheus RH. Ma ','a serem disponibilizados no Portal Protheus RH. Ma ','a serem disponibilizados no Portal Protheus RH. Ma ','ntenha o conteudo zero(0) para liberar todos!','ntenha o conteudo zero(0) para liberar todos!','ntenha o conteudo zero(0) para liberar todos!', '0', '0', '0', 'S', 'S',"" } )		

ElseIf (cAtu == "12" )
	aAdd(aSX6Cpos,{xFilial("SX6"),'MV_CTRLCUR','C','Controles genéricos para o curriculum eletrônico ' ,'Controles genéricos para o curriculum eletrônico ','Controles genéricos para o curriculum eletrônico ','do portal web gestão do capital humano. ','do portal web gestão do capital humano. ','do portal web gestão do capital humano. ','','','', '0;', '0;', '0;', 'S', 'S',"" } )		
ElseIf (cAtu == "13" )
	CMPUpdField("SX3", 2, "RD0_SENHA" ,"X3_PICTURE" , "@*" ) 		
ElseIf ( cAtu == "14" )
 	Aadd( aSX1Cpos,{"APD30R" , "06" 	,"Somente Consenso?" 		, "?Somente Consenso?" 			, "Somente Consenso?" 	, "MV_CH6" , "N" 	, 1 		, 0 		, 1 		, "C" 	, "", "mv_par06" , "1-Sim" 	, "1-Si" 	, "1-Yes" 	, "" 		, "" 		, "2-Nao" 		, "2-No" 		, "2-No" 	, "" 		, ""	 , "" 		, "" 			, "" 		, "" 	 , ""	  , ""	   , ""		  , "" 		 , ""	  , ""	   , "" 	, ""  		, ""  		, "" 	 , ""	, "S" 	, ""	  , "" , "" 	  } )
	//release 3
	Aadd( aSX1Cpos,{"APR030" , "11" 	,"Somente Consenso?" 		, "?Somente Consenso?" 			, "Somente Consenso?" 	, "MV_CHB" , "N" 	, 1 		, 0 		, 1 		, "C" 	, "", "mv_par11" , "1-Sim" 	, "1-Si" 	, "1-Yes" 	, "" 		, "" 		, "2-Nao" 		, "2-No" 		, "2-No" 	, "" 		, ""	 , "" 		, "" 			, "" 		, "" 	 , ""	  , ""	   , ""		  , "" 		 , ""	  , ""	   , "" 	, ""  		, ""  		, "" 	 , ""	, "S" 	, ""	  , "" , "" 	  } )
Endif

RestArea(aArea)
	
Return (Nil)
	
/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³AjustHlp   ³ Autor ³Equipe RH   		   ³ Data ³10/01/2011³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Ajusta Help de Campos							 			 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³AjustHlp													 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³ 															 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³ Processamento do Compatibilizador						 	 ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/


Static Function AjustHlp(cStrOPC, cSTRPaisLoc)
//Atualiza Help do campo MOTIVRG
Local	aHelpPor	:= {}
Local	aHelpEng	:= {}
Local	aHelpSpa	:= {}
Local 	aRegs       := {}

Default	cSTRPaisLoc	:= ""

IF ( cSTROPC == '02')
	AADD(aHelpPor,'Selecione S=SIM para indicar que o')
	AADD(aHelpPor,'sistema deve enviar email para o')
	AADD(aHelpPor,'participante após ele finalizar a')
	AADD(aHelpPor,'avaliação no Portal.')
	PutSX1Help("P"+"RD6_MENSAG"	,aHelpPor,aHelpPor,aHelpPor)	

	aHelpPor	:= {}
	AADD(aHelpPor,'Selecione o código da mensagem')
	AADD(aHelpPor,'que será enviada no email após o')
	AADD(aHelpPor,'participante finalizar uma')
	AADD(aHelpPor,'auto avaliação no Portal.')
	PutSX1Help("P"+"RD6_MAUTO"	,aHelpPor,aHelpPor,aHelpPor)		

	aHelpPor	:= {}
	AADD(aHelpPor,'Selecione o código da mensagem')
	AADD(aHelpPor,'que será enviada no email após o')
	AADD(aHelpPor,'participante finalizar uma')
	AADD(aHelpPor,'avaliação de avaliador no Portal.')
	PutSX1Help("P"+"RD6_MAVAL"	,aHelpPor,aHelpPor,aHelpPor)		

	aHelpPor	:= {}
	AADD(aHelpPor,'Selecione o código da mensagem')
	AADD(aHelpPor,'que será enviada no email após o')
	AADD(aHelpPor,'participante finalizar um')
	AADD(aHelpPor,'consenso no Portal.')
	PutSX1Help("P"+"RD6_MCONS"	,aHelpPor,aHelpPor,aHelpPor)		

EndIf

Return


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CMPUpdFIELD³ Autor ³ Generico              ³ Data ³  / /     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza um determinado campo de uma tabela                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias      - alias da tabela a ser atualizada              ³±±
±±|          ³ cIndexKey   - índice de pesquisa utilizado                  ³±±
±±|          ³ cField      - campo a ser atualizado                        ³±±
±±|          ³ uNewValue   - novo valor a ser gravado                      ³±±
±±|          ³ uTestValue  - valor de teste                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T., se a gravação foi bem sucedida                         ³±±
±±³          ³ .F., caso contrário                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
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
