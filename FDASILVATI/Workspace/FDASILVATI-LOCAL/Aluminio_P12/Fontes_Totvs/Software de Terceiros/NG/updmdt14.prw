#INCLUDE "UPDNGCH.CH"
#Include "Protheus.ch"
#define UPDVERSAO 1

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UPDMDT14 ³ Autor ³ Denis Hyroshi de Souza³ Data ³03/07/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Inclusao das tabelas                                        ³±±
±±³          ³   TK9 - Intervalo CID                                      ³±±
±±³          ³   TKA - CNAE x Intervalo CID                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAMDT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Protheus10³ UPDMDT55                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ F.O  ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function UPDMDT14()

	Local cModulo := "MDT"
	Local bPrepar := {|| fUpdIni() }
	Local nVersao := UPDVERSAO
	Local bFinish := {|| }

	NGCriaUpd(cModulo,bPrepar,nVersao)

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fUpdIni   ³Autor ³ Denis Hyroshi de Souza³ Data ³03/07/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao que carrega variaveis para alteracao do dicionario.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³UPDMDT14                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fUpdIni()

	nTamFil := 2
	
	dbSelectArea("SX3")
	dbSetOrder(2)
	If dbSeek("B1_FILIAL")
		nTamFil := SX3->X3_TAMANHO
	Endif

	aSX2 := {}
	aSIX := {}
	aSX3 := {}
	aSX6 := {}
	aSX7 := {}
	aSXB := {}
	aSx3Alter := {}

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX2 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼	
	aAdd(aSX2,{"TK9",Nil,"INTERVALO CID","INTERVALO CID","INTERVALO CID","C","TK9_FILIAL+TK9_INTERV"})
	aAdd(aSX2,{"TKA",Nil,"CNAE X INTERVALO CID","CNAE X INTERVALO CID","CNAE X INTERVALO CID","C","TKA_FILIAL+TKA_INTERV+TKA_CNAE"})

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SIX º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aAdd(aSix,{"TK9","1","TK9_FILIAL+TK9_INTERV",;
				"Intervalo CID",;
				"Intervalo CID",;
				"Intervalo CID","S","   "," ","S"})

	aAdd(aSix,{"TK9","2","TK9_FILIAL+TK9_CIDINI",;
				"CID Inicio",;
				"CID Inicio",;
				"CID Inicio","S","   "," ","S"})

	aAdd(aSix,{"TK9","3","TK9_FILIAL+TK9_CIDFIM",;
				"CID Fim",;
				"CID Fim",;
				"CID Fim","S","   "," ","S"})

	aAdd(aSix,{"TKA","1","TKA_FILIAL+TKA_INTERV+TKA_CNAE",;
				"Intervalo CID + CNAE",;
				"Intervalo CID + CNAE",;
				"Intervalo CID + CNAE","S","   "," ","S"})

	aAdd(aSix,{"TKA","2","TKA_FILIAL+TKA_CNAE+TKA_INTERV",;
				"CNAE + Intervalo CID",;
				"CNAE + Intervalo CID",;
				"CNAE + Intervalo CID","S","   "," ","S"})

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX3 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼

	Aadd(aSX3,{"TK9","01","TK9_FILIAL","C",nTamFil,;//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,"Filial","Filial","Filial",;  	//Decimal//Titulo//Titulo SPA//Titulo 
			"Filial","Filial","Filial",;        //Decimal//Titulo//Titulo SPA//Titulo 
			"@!","",X3_NAOUSADO_USADO," ",; 	//Picture//VALID//USADO//RELACAO
			"",1,X3_NAOUSADO_RESERV,"","","S",; //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N"," "," ","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","033","","N"," ",; 		//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra

	Aadd(aSX3,{"TK9","02","TK9_CIDINI","C",8,; 	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,"CID Inicio","CID Inicio","CID Inicio",;  //Decimal//Titulo//Titulo SPA//Titulo ENG
			"CID Inicio","CID Inicio","CID Inicio",;  //Decimal//Titulo//Titulo SPA//Titulo ENG
			"@!","Mdt82VCid(1)",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"TMR",1,X3_USADO_RESERV,"","","S",;            //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N","",;			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra

	Aadd(aSX3,{"TK9","03","TK9_DESINI","C",20,; 	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,"Descricao I.","Descricao I.","Descricao I.",;  //Decimal//Titulo//Titulo SPA//Titulo ENG
			"Descricao I.","Descricao I.","Descricao I.",;  //Decimal//Titulo//Titulo SPA//Titulo ENG
			"@!"," ",X3_EMUSO_USADO,'TMR->(VDISP(TK9->TK9_CIDINI,"TMR_DOENCA"))',;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;            //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","V","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","",'Alltrim(Posicione("TMR",1,xFilial("TMR")+TK9->TK9_CIDINI,"TMR_DOENCA"))',"","","N","",; //PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra

	Aadd(aSX3,{"TK9","04","TK9_CIDFIM","C",8,; 	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,"CID Fim","CID Fim","CID Fim",;  //Decimal//Titulo//Titulo SPA//Titulo ENG
			"CID Fim","CID Fim","CID Fim",;  //Decimal//Titulo//Titulo SPA//Titulo ENG
			"@!","Mdt82VCid(2)",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"TMR",1,X3_USADO_RESERV,"","","S",;            //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N","",;			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra

	Aadd(aSX3,{"TK9","05","TK9_DESFIM","C",20,; 	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,"Descricao F.","Descricao F.","Descricao F.",;  //Decimal//Titulo//Titulo SPA//Titulo ENG
			"Descricao F.","Descricao F.","Descricao F.",;  //Decimal//Titulo//Titulo SPA//Titulo ENG
			"@!"," ",X3_EMUSO_USADO,'TMR->(VDISP(TK9->TK9_CIDFIM,"TMR_DOENCA"))',;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;            //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","V","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","",'Alltrim(Posicione("TMR",1,xFilial("TMR")+TK9->TK9_CIDFIM,"TMR_DOENCA"))',"","","N","",; //PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra

	Aadd(aSX3,{"TK9","06","TK9_INTERV","C",6,; 	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,"Intervalo","Intervalo","Intervalo",; //Decimal//Titulo//Titulo SPA//Titulo ENG
			"Intervalo","Intervalo","Intervalo",; //Decimal//Titulo//Titulo SPA//Titulo ENG
			"@!"," ",X3_EMUSO_USADO,"GetSxeNum('TK9','TK9_INTERV')",;//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,"","","S",;            //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","",""," ","","N","",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra

	Aadd(aSX3,{"TK9","07","TK9_MARCA","C",1,; 	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,"Marca Todos?","Marca Todos?","Marca Todos?",; //Decimal//Titulo//Titulo SPA//Titulo ENG
			"Marca Todos?","Marca Todos?","Marca Todos?",; //Decimal//Titulo//Titulo SPA//Titulo ENG
			"@!"," ",X3_NAOUSADO_USADO," ",;//Picture//VALID//USADO//RELACAO
			" ",1,X3_NAOUSADO_RESERV,"","","S",;            //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","",""," ","","N","",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra

	Aadd(aSX3,{"TKA","01","TKA_FILIAL","C",nTamFil,;//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,"Filial","Filial","Filial",;  	//Decimal//Titulo//Titulo SPA//Titulo 
			"Filial","Filial","Filial",;        //Decimal//Titulo//Titulo SPA//Titulo 
			"@!","",X3_NAOUSADO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_NAOUSADO_RESERV,"","","S",; //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N"," "," ","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","033","","N"," ",; 		//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra

	Aadd(aSX3,{"TKA","02","TKA_INTERV","C",6,; 	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,"Intervalo","Intervalo","Intervalo",; //Decimal//Titulo//Titulo SPA//Titulo ENG
			"Intervalo","Intervalo","Intervalo",; //Decimal//Titulo//Titulo SPA//Titulo ENG
			"@!"," ",X3_NAOUSADO_USADO," ",;//Picture//VALID//USADO//RELACAO
			" ",1,X3_NAOUSADO_RESERV,"","","S",;            //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","V","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","",""," ","","N","",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra

	Aadd(aSX3,{"TKA","03","TKA_CNAE","C",7,; 	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,"CNAE","CNAE","CNAE",;  //Decimal//Titulo//Titulo SPA//Titulo ENG
			"CNAE","CNAE","CNAE",;  //Decimal//Titulo//Titulo SPA//Titulo ENG
			"@!","Mdt82VCnae(1)",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"TOE",1,X3_USADO_RESERV,"","","S",;            //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N","",;			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra

	Aadd(aSX3,{"TKA","04","TKA_ATIVID","C",20,; 	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,"Descricao","Descricao","Descricao",;  //Decimal//Titulo//Titulo SPA//Titulo ENG
			"Descricao","Descricao","Descricao",;  //Decimal//Titulo//Titulo SPA//Titulo ENG
			"@!"," ",X3_EMUSO_USADO," ",; 		 	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",;           //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","V","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N","",;			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra

	//Help de campos
	aAdd(aHelp,{"TK9_FILIAL","Filial do Sistema.",,," "})
	aAdd(aHelp,{"TK9_CIDINI","Código do primeiro CID do intervalo.",,," "})
	aAdd(aHelp,{"TK9_DESINI","Descrição do primeiro CID do intervalo.",,," "})
	aAdd(aHelp,{"TK9_CIDFIM","Código do último CID do intervalo.",,," "})
	aAdd(aHelp,{"TK9_DESFIM","Descrição do último CID do intervalo.",,," "})
	aAdd(aHelp,{"TK9_INTERV","Número sequencial do intervalo.",,," "})
	aAdd(aHelp,{"TK9_MARCA" ,"Indica se seleciona automaticamente os outros códigos CNAE da mesma classe.",,," "})
	aAdd(aHelp,{"TKA_FILIAL","Filial do Sistema.",,," "})
	aAdd(aHelp,{"TKA_INTERV","Número sequencial do intervalo.",,," "})
	aAdd(aHelp,{"TKA_CNAE","Código da Atividade (CNAE).",,," "})
	aAdd(aHelp,{"TKA_ATIVID","Descrição da Atividade (CNAE).",,," "})

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SXB º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aADD(aSXB,{"TOE   ","1","01","DB","Atividade (CNAE)","Atividade (CNAE)"	,"Atividade (CNAE)"	,"TOE"							})
	aADD(aSXB,{"TOE   ","2","01","01","Codigo"			,"Codigo"			,"Codigo"			,"  "							})
	aADD(aSXB,{"TOE   ","2","02","02","Descricao"		,"Descricao"		,"Descricao"		,"  "							})
	aADD(aSXB,{"TOE   ","3","01","01","Cadastra Novo"	,"Cadastra Novo"	,"Cadastra Novo"	,"01"							})
	aADD(aSXB,{"TOE   ","4","01","01","Codigo"			,"Codigo"			,"Codigo"			,"TOE_CNAE"	 					})
	aADD(aSXB,{"TOE   ","4","01","02","Descricao"		,"Descricao"		,"Descricao"		,"TOE_DESCRI"	 				})
	aADD(aSXB,{"TOE   ","4","02","01","Descricao"	    ,"Descricao"	    ,"Descricao"	    ,"TOE_DESCRI"	 				})
	aADD(aSXB,{"TOE   ","4","02","02","Codigo"			,"Codigo"			,"Codigo"			,"TOE_CNAE"			  			})
	aADD(aSXB,{"TOE   ","5","01"," " ," "	            ," "	            ," "	            ,"TOE->TOE_CNAE"	     		})

Return
