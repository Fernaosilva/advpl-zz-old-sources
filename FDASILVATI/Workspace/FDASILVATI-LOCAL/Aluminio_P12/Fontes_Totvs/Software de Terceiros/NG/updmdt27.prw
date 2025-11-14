#Include "Protheus.ch"
#INCLUDE "UPDNGCH.CH"
#define UPDVERSAO 2

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ UPDMDT27 ³ Autor ³Jackson Machado        ³ Data ³17/02/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Update que cria campos na tabela TL6 e Cria as Tabelas TKF, ³±±
±±³          ³TKG, TKH					                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAMDT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDMDT27()
	Local cModulo := "MDT" 
	Local bPrepar := {|| fInicio() }
	Local nVersao := UPDVERSAO
	Local bFinish := {|| fMDT83FIM() }
	
	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fInicio   ³Autor ³Jackson Machado        ³ Data ³17/02/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao que carrega variaveis para alteracao do dicionario.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³UPDMDT27                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fInicio()	

	aSX2		 := {}
	aSX3 		 := {}
	aSIX 		 := {}
	aHelp		 := {}
	aSXB		 := {}	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX2 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼

	aAdd(aSX2, {"TL6",Nil,Nil,Nil,Nil,Nil,Nil})
	aAdd(aSX2, {"TKF",Nil,"Centro Custo x Vacina","","","E","TKF_FILIAL+TKF_CODVAC+TKF_CODCC"})
	aAdd(aSX2, {"TKG",Nil,"Função x Vacina","","","E","TKG_FILIAL+TKG_CODVAC+TKG_CODFUN"})
	aAdd(aSX2, {"TKH",Nil,"Funcionário x Vacina","","","E","TKH_FILIAL+TKH_CODVAC+TKH_MATFUN"})
   
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SIX º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aAdd(aSix,{"TKF","1","TKF_FILIAL+TKF_CODVAC+TKF_CODCC",;
				"Vacina + Centro de Custo",;
				"Vacina + Centro de Custo",;
				"Vacina + Centro de Custo","S","   "," ","S"})
				
	aAdd(aSix,{"TKG","1","TKG_FILIAL+TKG_CODVAC+TKG_CODFUN",;
				"Vacina + Função",;
				"Vacina + Função",;
				"Vacina + Função","S","   "," ","S"})
	aAdd(aSix,{"TKH","1","TKH_FILIAL+TKH_CODVAC+TKH_MATFUN",;
				"Vacina + Funcionário",;
				"Vacina + Funcionário",;
				"Vacina + Funcionário","S","   "," ","S"})
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX7 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼	
	aAdd(aSx7,{"TKF_CODCC","001","CTT->CTT_DESC01","TKF_NOMCC","P","S","CTT",1,'xFILIAL("CTT")+M->TKF_CODCC',"","S"})
	aAdd(aSx7,{"TKG_CODFUN","001","SRJ->RJ_DESC","TKG_DESFUN","P","S","SRJ",1,'xFILIAL("SRJ")+M->TKG_CODFUN',"","S"})
	aAdd(aSx7,{"TKH_MATFUN","001","SRA->RA_NOME","TKH_NOMFUN","P","S","SRA",1,'xFilial("SRA")+M->TKH_MATFUN',"","S"})
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX3 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	Aadd(aSX3,{"TL6",Nil,"TL6_SEXO","C",1,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,"Sexo","Sexo","Sexo",;  		//Decimal//Titulo//Titulo SPA//Titulo 
			"Vac. para deter. sexo","Vac. para deter. sexo","Vac. para deter. sexo",;//DESC//DESC//DESC
			"@!","PERTENCE('123')",X3_EMUSO_USADO,"'3'",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"1=Masculino;2=Feminino;3=Ambos"," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ",""," ",""," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TL6",Nil,"TL6_CC","C",1,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,"Centro Custo","Centro Custo","Centro Custo",;  		//Decimal//Titulo//Titulo SPA//Titulo 
			"Filtro por Centro de Custo","Filtro por Centro de Custo","Filtro por Centro de Custo",;//DESC//DESC//DESC
			"@!","PERTENCE('12') .And. VLDCC520()",X3_EMUSO_USADO,"'2'",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"1=Sim;2=Não"," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ",""," ",""," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TL6",Nil,"TL6_FUNC","C",1,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,"Função","Função","Função",;  		//Decimal//Titulo//Titulo SPA//Titulo 
			"Filtro por Função","Filtro por Função","Filtro por Função",;//DESC//DESC//DESC
			"@!","PERTENCE('12') .And. VLDFUNC520()",X3_EMUSO_USADO,"'2'",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"1=Sim;2=Não"," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ",""," ",""," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TL6",Nil,"TL6_FNCR","C",1,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,"Funcionário","Funcionário","Funcionário",;  		//Decimal//Titulo//Titulo SPA//Titulo 
			"Filtro por Funcionário","Filtro por Funcionário","Filtro por Funcionário",;//DESC//DESC//DESC
			"@!","PERTENCE('12') .And. VLDFNCR520()",X3_EMUSO_USADO,"'2'",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"1=Sim;2=Não"," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ",""," ",""," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKF","01","TKF_FILIAL","C",2,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,"Filial","Filial","Filial",;  		//Decimal//Titulo//Titulo SPA//Titulo ***** "Filial"###"Filial"###"Filial"
			"Filial","Filial","Filial",;        	//Decimal//Titulo//Titulo SPA//Titulo ***** "Filial"###"Filial"###"Filial"
			"@!","",X3_NAOUSADO_RESERV," ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_NAOUSADO_USADO,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N"," "," ","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","033","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKF","02","TKF_CODVAC","C",10,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,"Cod. Vacina","Cod. Vacina","Cod. Vacina",;  		//Decimal//Titulo//Titulo SPA//Titulo ***** "Cod. Vacina"###"Cod. Vacina"###"Cod. Vacina"
			"Codigo da Vacina","Codigo da Vacina","Codigo da Vacina",;        	//Decimal//Titulo//Titulo SPA//Titulo ***** "Codigo da Vacina"###"Codigo da Vacina"###"Codigo da Vacina"
			"@!","EXISTCPO('TL6',M->TKF_CODVAC)",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"TL6",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKF","03","TKF_NOMVAC","C",30,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,"Nome Vacina","Nome Vacina","Nome Vacina",;  		//Decimal//Titulo//Titulo SPA//Titulo ***** "Nome Vacina"###"Nome Vacina"###"Nome Vacina"
			"Nome Vacina","Nome Vacina","Nome Vacina",;        	//Decimal//Titulo//Titulo SPA//Titulo ***** "Nome Vacina"###"Nome Vacina"###"Nome Vacina"
			"@!","",X3_EMUSO_USADO,"IF(INCLUI,' ',POSICIONE( 'TL6', 1, xFilial('TL6') + TKF->TKF_CODVAC, 'TL6_NOMVAC') ) ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","V","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKF","04","TKF_CODCC","C",9,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,"Código","Código","Código",;  		//Decimal//Titulo//Titulo SPA//Titulo ***** "Código CC"###"Código CC"###"Código CC"
			"Codigo do Centro de Custo","Codigo do Centro de Custo","Codigo do Centro de Custo",;        	//Decimal//Titulo//Titulo SPA//Titulo ***** "Codigo do Centro de Custo"###"Codigo do Centro de Custo"###"Codigo do Centro de Custo"
			"@!","EXISTCPO('CTT',M->TKF_CODCC)",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"CTT",1,X3_OBRIGAT_RESERV,"","S","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","004","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKF","05","TKF_NOMCC","C",40,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,"Nome","Nome","Nome",;  		//Decimal//Titulo//Titulo SPA//Titulo ***** "Nome CC"###"Nome CC"###"Nome CC"
			"Nome do Centro de Custo","Nome do Centro de Custo","Nome do Centro de Custo",;        	//Decimal//Titulo//Titulo SPA//Titulo ***** "Nome do Centro de Custo"###"Nome do Centro de Custo"###"Nome do Centro de Custo"
			"@!","",X3_EMUSO_USADO,"IF(INCLUI,' ',POSICIONE( 'CTT', 1, xFilial('CTT') + TKF->TKF_CODCC, 'CTT_DESC01') ) ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","V","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKG","01","TKG_FILIAL","C",2,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,"Filial","Filial","Filial",;  		//Decimal//Titulo//Titulo SPA//Titulo ***** "Filial"###"Filial"###"Filial"
			"Filial","Filial","Filial",;        	//Decimal//Titulo//Titulo SPA//Titulo ***** "Filial"###"Filial"###"Filial"
			"@!","",X3_NAOUSADO_RESERV," ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_NAOUSADO_USADO,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N"," "," ","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","033","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKG","02","TKG_CODVAC","C",10,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,"Cod. Vacina","Cod. Vacina","Cod. Vacina",;  		//Decimal//Titulo//Titulo SPA//Titulo ***** "Cod. Vacina"###"Cod. Vacina"###"Cod. Vacina"
			"Codigo da Vacina","Codigo da Vacina","Codigo da Vacina",;        	//Decimal//Titulo//Titulo SPA//Titulo ***** "Codigo da Vacina"###"Codigo da Vacina"###"Codigo da Vacina"
			"@!","EXISTCPO('TL6',M->TKG_CODVAC)",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"TL6",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKG","03","TKG_NOMVAC","C",30,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,"Nome Vacina","Nome Vacina","Nome Vacina",;  		//Decimal//Titulo//Titulo SPA//Titulo ***** "Nome Vacina"###"Nome Vacina"###"Nome Vacina"
			"Nome Vacina","Nome Vacina","Nome Vacina",;        	//Decimal//Titulo//Titulo SPA//Titulo ***** "Nome Vacina"###"Nome Vacina"###"Nome Vacina"
			"@!","",X3_EMUSO_USADO,"IF(INCLUI,' ',POSICIONE( 'TL6', 1, xFilial('TL6') + TKG->TKG_CODVAC, 'TL6_NOMVAC') ) ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","V","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKG","04","TKG_CODFUN","C",5,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,"Código","Código","Código",;  		//Decimal//Titulo//Titulo SPA//Titulo ***** "Código Função"###"Código Função"###"Código Função"
			"Codigo da Função","Codigo da Função","Codigo da Função",;        	//Decimal//Titulo//Titulo SPA//Titulo ***** "Codigo da Função"###"Codigo da Função"###"Codigo da Função"
			"@!","EXISTCPO('SRJ',M->TKG_CODFUN)",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"SRJ",1,X3_OBRIGAT_RESERV,"","S","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKG","05","TKG_DESFUN","C",20,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,"Descrição","Descrição","Descrição",;  		//Decimal//Titulo//Titulo SPA//Titulo ***** "Desc. Função"###"Desc. Função"###"Desc. Função"
			"Descrição da Função","Descrição da Função","Descrição da Função",;        	//Decimal//Titulo//Titulo SPA//Titulo ***** "Descrição da Função"###"Descrição da Função"###"Descrição da Função"
			"@!","",X3_EMUSO_USADO,"IF(INCLUI,' ',POSICIONE( 'SRJ', 1, xFilial('SRJ') + TKG->TKG_CODFUN, 'RJ_DESC') ) ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","V","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKH","01","TKH_FILIAL","C",2,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,"Filial","Filial","Filial",;  		//Decimal//Titulo//Titulo SPA//Titulo ***** "Filial"###"Filial"###"Filial"
			"Filial","Filial","Filial",;        	//Decimal//Titulo//Titulo SPA//Titulo ***** "Filial"###"Filial"###"Filial"
			"@!","",X3_NAOUSADO_RESERV," ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_NAOUSADO_USADO,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N"," "," ","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","033","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKH","02","TKH_CODVAC","C",10,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,"Cod. Vacina","Cod. Vacina","Cod. Vacina",;  		//Decimal//Titulo//Titulo SPA//Titulo ***** "Cod. Vacina"###"Cod. Vacina"###"Cod. Vacina"
			"Codigo da Vacina","Codigo da Vacina","Codigo da Vacina",;        	//Decimal//Titulo//Titulo SPA//Titulo ***** "Codigo da Vacina"###"Codigo da Vacina"###"Codigo da Vacina"
			"@!","EXISTCPO('TL6',M->TKH_CODVAC)",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"TL6",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKH","03","TKH_NOMVAC","C",30,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,"Nome Vacina","Nome Vacina","Nome Vacina",;  		//Decimal//Titulo//Titulo SPA//Titulo ***** "Nome Vacina"###"Nome Vacina"###"Nome Vacina"
			"Nome Vacina","Nome Vacina","Nome Vacina",;        	//Decimal//Titulo//Titulo SPA//Titulo ***** "Nome Vacina"###"Nome Vacina"###"Nome Vacina"
			"@!","",X3_EMUSO_USADO,"IF(INCLUI,' ',POSICIONE( 'TL6', 1, xFilial('TL6') + TKH->TKH_CODVAC, 'TL6_NOMVAC') ) ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","V","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKH","04","TKH_MATFUN","C",6,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,"Matrícula","Matrícula","Matrícula",;  		//Decimal//Titulo//Titulo SPA//Titulo ***** "Mat. Fun."###"Mat. Fun."###"Mat. Fun."
			"Matrícula do Funcionário","Matrícula do Funcionário","Matrícula do Funcionário",;        	//Decimal//Titulo//Titulo SPA//Titulo ***** "Matrícula do Funcionário"###"Matrícula do Funcionário"###"Matrícula do Funcionário"
			"@!","EXISTCPO('SRA',M->TKH_MATFUN)",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"SRAVAC",1,X3_OBRIGAT_RESERV,"","S","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TKH","05","TKH_NOMFUN","C",30,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,"Nome","Nome","Nome",;  		//Decimal//Titulo//Titulo SPA//Titulo ***** "Nom. Fun."###"Nom. Fun."###"Nom. Fun."
			"Nome do Funcionário","Nome do Funcionário","Nome do Funcionário",;        	//Decimal//Titulo//Titulo SPA//Titulo ***** "Nome do Funcionário"###"Nome do Funcionário"###"Nome do Funcionário"
			"@!","",X3_EMUSO_USADO,"IF(INCLUI,' ',POSICIONE( 'SRA', 1, xFilial('SRA') + TKH->TKH_MATFUN, 'RA_NOME') ) ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","V","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SXB º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aADD(aSXB,{"SRAVAC","1","01","DB","Funcionário"	,"Funcionário"	,"Funcionário"	,"SRA"			})//"Funcionário"#"Funcionário"#"Funcionário"
	aADD(aSXB,{"SRAVAC","2","01","01","Matricula"	,"Matricula"	,"Matricula"	,"   "			})//"Matricula"#"Matricula"#"Matricula"
	aADD(aSXB,{"SRAVAC","4","01","01","Matricula"	,"Matricula"	,"Matricula"	,"SRA->RA_MAT"	})//"Matricula"#"Matricula"#"Matricula"
	aADD(aSXB,{"SRAVAC","4","01","02","Nome"	,"Nome"	,"Nome"	,"SRA->RA_NOME"	})//"Nome"#"Nome"#"Nome"
	aADD(aSXB,{"SRAVAC","5","01","  "," "		," "		," "		,"SRA->RA_MAT"})
	aADD(aSXB,{"SRAVAC","6","01","  "," "		," "		," "		,"SRA->RA_SEXO $ If(M->TL6_SEXO=='1','M',If(M->TL6_SEXO=='2','F','MF'))"})
		
	aAdd(aHelp,{"TL6_SEXO","Informe se a Vacina é determinada por Sexo ou para Ambos",,," "})
	aAdd(aHelp,{"TL6_CC","Informe se deseja filtrar por Centro de Custo",,," "}) 
	aAdd(aHelp,{"TL6_FUNC","Informe se deseja filtrar por Função",,," "}) 
	aAdd(aHelp,{"TL6_FNCR","Informe se deseja filtrar por Funcionário",,," "})  
	aAdd(aHelp,{"TKF_FILIAL","Filial do Sistema",,," "})
	aAdd(aHelp,{"TKF_CODVAC","Informe Código da Vacina",,," "})
	aAdd(aHelp,{"TKF_NOMVAC","Nome da Vacina",,," "})
	aAdd(aHelp,{"TKF_CODCC","Informe Código do Centro de Custo",,," "})
	aAdd(aHelp,{"TKF_NOMCC","Nome do Centro de Custo",,," "})
	aAdd(aHelp,{"TKG_FILIAL","Filial do Sistema",,," "})
	aAdd(aHelp,{"TKG_CODVAC","Informe Código da Vacina",,," "})
	aAdd(aHelp,{"TKG_NOMVAC","Nome da Vacina",,," "})
	aAdd(aHelp,{"TKG_CODFUN","Informe Codigo da Função",,," "})
	aAdd(aHelp,{"TKG_DESFUN","Descrição da Função",,," "})
	aAdd(aHelp,{"TKH_FILIAL","Filial do Sistema",,," "})
	aAdd(aHelp,{"TKH_CODVAC","Informe Código da Vacina",,," "})
	aAdd(aHelp,{"TKH_NOMVAC","Nome da Vacina",,," "})
	aAdd(aHelp,{"TKH_MATFUN","Informe Matrícula do Funcionário",,," "})
	aAdd(aHelp,{"TKH_NOMFUN","Nome do Funcionário",,," "})
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³fMDT83FIM ºAutor  ³Jackson Machado     º Data ³  03/03/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Define as mudancas a serem apos o termino do update.       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAMDT                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fMDT83FIM()

dbSelectArea("TL6")
dbSetOrder(1)
dbGoTop()
While !Eof()
	If Empty(TL6->TL6_SEXO)
		RecLock("TL6",.F.)
		TL6->TL6_SEXO := "3"
		TL6->(MsUnlock())
	EndIf
	If Empty(TL6->TL6_CC)
		RecLock("TL6",.F.)
		TL6->TL6_CC := "2"
		TL6->(MsUnlock())
	EndIf
	If Empty(TL6->TL6_FUNC)
		RecLock("TL6",.F.)
		TL6->TL6_FUNC := "2"
		TL6->(MsUnlock())
	EndIf
	If Empty(TL6->TL6_FNCR)
		RecLock("TL6",.F.)
		TL6->TL6_FNCR := "2"
		TL6->(MsUnlock())
	EndIf
	dbSelectArea("TL6")
	dbSkip()			
End	
Return .T.
