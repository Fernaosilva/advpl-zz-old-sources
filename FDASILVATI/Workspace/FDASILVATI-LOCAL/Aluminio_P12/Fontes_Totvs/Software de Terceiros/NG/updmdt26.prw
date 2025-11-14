#Include "Protheus.ch"
#INCLUDE "UPDNGCH.CH"
#define UPDVERSAO 1

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ UPDMDT26 ³ Autor ³Denis                  ³ Data ³04/11/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Update que cria a tabela de Digitais (Biometria)            ³±±
±±³          ³UPDMDT26 (VER11)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAMDT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDMDT26()
	Local cModulo := "MDT" 
	Local bPrepar := {|| fInicio() }
	Local nVersao := UPDVERSAO
	Local bFinish := nil
	
	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fInicio   ³Autor ³Denis                  ³ Data ³05/11/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao que carrega variaveis para alteracao do dicionario.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³UPDMDT26                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fInicio()	

	aSX2		 := {}
	aSX3 		 := {}
	aSIX 		 := {}
	aHelp		 := {}
	aSx3Alter    := {}
	aSX3 		 := {}
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX2 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼

	aAdd(aSX2, {"TM0",Nil,Nil,Nil,Nil,Nil,Nil})
	aAdd(aSX2, {"TNF",Nil,Nil,Nil,Nil,Nil,Nil})
	aAdd(aSX2, {"TKE",Nil,"DIGITAIS (BIOMETRIA)","","","E","TKE_FILIAL+TKE_TABELA+TKE_CODIGO+TKE_DIG"})

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SIX º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aAdd(aSix,{"TKE","1","TKE_FILIAL+TKE_TABELA+TKE_CODIGO+TKE_DIG",;
				"Tabela + Codigo + Dedo",;
				"Tabela + Codigo + Dedo",;
				"Tabela + Codigo + Dedo","S","   "," ","S"})

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX3 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	Aadd(aSX3,{"TKE","01","TKE_FILIAL","C",2,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0123,STR0123,STR0123,;  		//Decimal//Titulo//Titulo SPA//Titulo ***** "Filial"###"Filial"###"Filial"
			STR0123,STR0123,STR0123,;        	//Decimal//Titulo//Titulo SPA//Titulo ***** "Filial"###"Filial"###"Filial"
			"@!","",X3_NAOUSADO_RESERV," ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_NAOUSADO_USADO,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N"," "," ","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra

	Aadd(aSX3,{"TKE","02","TKE_TABELA","C",3,; 	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0247,STR0247,STR0247,; 		//Decimal//Titulo//Titulo SPA//Titulo ENG ***** "Tabela"
			STR0247,STR0247,STR0247,; 	   		//Decimal//Titulo//Titulo SPA//Titulo ENG ***** "Tabela"
			"@!","",X3_EMUSO_USADO,"",;			//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,"","","S",;   //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","",""," ","","N","",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra

	Aadd(aSX3,{"TKE","03","TKE_CODIGO","C",9,; 	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,"Codigo","Codigo","Codigo",; 		//Decimal//Titulo//Titulo SPA//Titulo ENG ***** "Codigo"
			"Codigo","Codigo","Codigo",; 		//Decimal//Titulo//Titulo SPA//Titulo ENG ***** "Codigo"
			"@!","",X3_EMUSO_USADO,"",;			//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,"","","S",;   //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","",""," ","","N","",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra

 	Aadd(aSX3,{"TKE","04","TKE_DIG","C",2,; 	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,"Dedo","Dedo","Dedo",;  			//Decimal//Titulo//Titulo SPA//Titulo ENG **** "Descricao"###"Descricao"###"Descricao"
			"Dedo","Dedo","Dedo",;  			//Decimal//Titulo//Titulo SPA//Titulo ENG **** "Descricao"###"Descricao"###"Descricao"
			"@!","",X3_EMUSO_USADO," ",;  		//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;    //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N","",;			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra

 	Aadd(aSX3,{"TKE","05","TKE_DIG1","C",200,; 	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,"Dig. Part. 1","Dig. Part. 1","Dig. Part. 1",;//Decimal//Titulo//Titulo SPA//Titulo ENG **** "Descricao"###"Descricao"###"Descricao"
			"Dig. Part. 1","Dig. Part. 1","Dig. Part. 1",;//Decimal//Titulo//Titulo SPA//Titulo ENG **** "Descricao"###"Descricao"###"Descricao"
			"@!","",X3_EMUSO_USADO," ",;  		//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;    //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N","",;			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra

 	Aadd(aSX3,{"TKE","06","TKE_DIG2","C",200,; 	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,"Dig. Part. 2","Dig. Part. 2","Dig. Part. 2",;//Decimal//Titulo//Titulo SPA//Titulo ENG **** "Descricao"###"Descricao"###"Descricao"
			"Dig. Part. 2","Dig. Part. 2","Dig. Part. 2",;//Decimal//Titulo//Titulo SPA//Titulo ENG **** "Descricao"###"Descricao"###"Descricao"
			"@!","",X3_EMUSO_USADO," ",;  		//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;    //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N","",;			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra

 	Aadd(aSX3,{"TKE","07","TKE_DIG3","C",200,; 	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,"Dig. Conf. 1","Dig. Conf. 1","Dig. Conf. 1",;//Decimal//Titulo//Titulo SPA//Titulo ENG **** "Descricao"###"Descricao"###"Descricao"
			"Dig. Conf. 1","Dig. Conf. 1","Dig. Conf. 1",; //Decimal//Titulo//Titulo SPA//Titulo ENG **** "Descricao"###"Descricao"###"Descricao"
			"@!","",X3_EMUSO_USADO," ",;  		//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;    //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N","",;			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra

 	Aadd(aSX3,{"TKE","08","TKE_DIG4","C",200,; 	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,"Dig. Conf. 2","Dig. Conf. 2","Dig. Conf. 2",;//Decimal//Titulo//Titulo SPA//Titulo ENG **** "Descricao"###"Descricao"###"Descricao"
			"Dig. Conf. 2","Dig. Conf. 2","Dig. Conf. 2",;//Decimal//Titulo//Titulo SPA//Titulo ENG **** "Descricao"###"Descricao"###"Descricao"
			"@!","",X3_EMUSO_USADO," ",;  		//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;    //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N","",;			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra

 	Aadd(aSX3,{"TM0",nil,"TM0_INDBIO","C",1,; 	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,"Biometria","Biometria","Biometria",;//Decimal//Titulo//Titulo SPA//Titulo ENG **** "Descricao"###"Descricao"###"Descricao"
			"Biometria","Biometria","Biometria",;//Decimal//Titulo//Titulo SPA//Titulo ENG **** "Descricao"###"Descricao"###"Descricao"
			"@!","",X3_EMUSO_USADO,"'2'",; 		//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;    //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"1=Sim;2=Não","1=Sim;2=Não","1=Sim;2=Não",;//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N","",;			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra

 	Aadd(aSX3,{"TNF",nil,"TNF_DIGIT1","C",200,; 	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,"Dig. Part. 1","Dig. Part. 1","Dig. Part. 1",;//Decimal//Titulo//Titulo SPA//Titulo ENG **** "Descricao"###"Descricao"###"Descricao"
			"Dig. Part. 1","Dig. Part. 1","Dig. Part. 1",;//Decimal//Titulo//Titulo SPA//Titulo ENG **** "Descricao"###"Descricao"###"Descricao"
			"@!","",X3_NAOUSADO_RESERV,"",; 		//Picture//VALID//USADO//RELACAO
			"",1,X3_NAOUSADO_USADO,"","","S",;    //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","V","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N","",;			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra

 	Aadd(aSX3,{"TNF",nil,"TNF_DIGIT2","C",200,; 	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,"Dig. Part. 2","Dig. Part. 2","Dig. Part. 2",;//Decimal//Titulo//Titulo SPA//Titulo ENG **** "Descricao"###"Descricao"###"Descricao"
			"Dig. Part. 2","Dig. Part. 2","Dig. Part. 2",;//Decimal//Titulo//Titulo SPA//Titulo ENG **** "Descricao"###"Descricao"###"Descricao"
			"@!","",X3_NAOUSADO_RESERV,"",; 		//Picture//VALID//USADO//RELACAO
			"",1,X3_NAOUSADO_USADO,"","","S",;    //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","V","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			"","","",;//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N","",;			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra

	aAdd(aHelp,{"TKE_FILIAL",STR0143,,," "}) //"Filial do Sistema"
	aAdd(aHelp,{"TKE_TABELA",STR0247,,," "}) //"Tabela"
	aAdd(aHelp,{"TKE_CODIGO","Codigo do registro da tabela.",,," "})
	aAdd(aHelp,{"TKE_DIG"	,"Dedo da leitura da digital.",,," "})
	aAdd(aHelp,{"TKE_DIG1"	,"1ª parte da digital.",,," "})
	aAdd(aHelp,{"TKE_DIG2"	,"2ª parte da digital.",,," "})
	aAdd(aHelp,{"TKE_DIG3"	,"1ª parte da confirmação da digital.",,," "})
	aAdd(aHelp,{"TKE_DIG4"	,"2ª parte da confirmação da digital.",,," "})
	aAdd(aHelp,{"TM0_INDBIO","Indica se o funcionário terá cadastro de Biometria.",,," "})
	aAdd(aHelp,{"TNF_DIGIT1","1ª parte da digital na entrega do Epi.",,," "})
	aAdd(aHelp,{"TNF_DIGIT2","2ª parte da digital na entrega do Epi.",,," "})

aSX6 := {}
aAdd(aSX6, {"MV_NG2BIOM","C",	"Indica se utiliza Biometria na Entrega de EPI.",;
					 			"Indica se utiliza Biometria na Entrega de EPI.",;
								"Indica se utiliza Biometria na Entrega de EPI.",;
							 	"1=Sim ou 2=Não.",;
							 	"1=Sim ou 2=Não.",;
							 	"1=Sim ou 2=Não.",;
					 			" ",;
					 			" ",;
							 	" ",;
							 	"2","2","2","S"}) 

Return
