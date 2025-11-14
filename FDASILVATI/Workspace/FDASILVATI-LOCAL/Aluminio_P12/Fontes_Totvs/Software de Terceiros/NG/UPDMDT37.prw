#INCLUDE "UPDNGCH.CH"
#Include "Protheus.ch"
#define UPDVERSAO 5
#define X3_USADO_EMUSO "€€€€€€€€€€€€€€ "
#define X3_RESERV_USADO "þÀ"
#define X3_NAOUSADO_USADO "€€€€€€€€€€€€€€€"

/*±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdMDT37  ³ Autor ³Taina Alberto Cardoso  ³ Data ³ 11/04/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cria tabelas para CID complementares       				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaMDT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function UPDMDT37()

	Local cModulo := "MDT"
	Local bPrepar := {|| fMDT37INI() }
	Local nVersao := UPDVERSAO
	Local bFinish := {|| fFinal() }
	
	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fMDT37INI ³Autor ³ Taina Açberto Carodos ³ Data ³11/04/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao que carrega variaveis para alteracao do dicionario.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³UPDMDT88                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fMDT37INI()

Local cModoTKI := "E"
Local cModoTKJ := "E"
Local cModoTKK := "E"

aSX2 := {}
aSIX := {}
aSXB := {}
aSx7 := {}

	aArea := GetArea()
	dbSelectArea("SX2")
	dbSetOrder(1)
	If dbSeek("TNY")
		cModoTKI := X2_MODO
	EndIf
	
	dbSelectArea("SX2")
	dbSetOrder(1)
	If dbSeek("TMT")
		cModoTKJ := X2_MODO
	EndIf
	
	dbSelectArea("SX2")
	dbSetOrder(1)
	If dbSeek("TNC")
		cModoTKK := X2_MODO
	EndIf
	RestArea(aArea)

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX2 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼

	aAdd (aSX2, {"TKI",Nil,STR0898,STR0898,STR0898,cModoTKI,"TKI_FILIAL+TKI_NATEST+TKI_GRPCID+TKI_CID"}) //"CID's complementares"##"CID's complementares"##"CID's complementares"
	aAdd (aSX2, {"TKJ",Nil,STR0903,STR0903,STR0906,cModoTKJ,"TKJ_FILIAL+TKJ_NUMFIC+DTOS(TKJ_DTCONS)+TKJ_HRCONS+TKJ_GRPCID+TKJ_CID"}) //"CID complementar diagnostico"##"CID comprementar diagnostico"##"CID comprementar diagnostico"
	aAdd (aSX2, {"TKK",Nil,STR0906,STR0906,STR0906,cModoTKK,"TKK_FILIAL+TKK_ACIDEN+TKK_GRPCID+TKK_CID"})	//"CID complementar para Acidente"##"CID complementar para Acidente"##"CID complementar para Acidente"
	aAdd (aSX2, {"TMT",Nil,Nil,Nil,Nil,Nil,Nil,})
	aAdd (aSX2, {"TNY",Nil,Nil,Nil,Nil,Nil,Nil,})
	aAdd (aSX2, {"TNC",Nil,Nil,Nil,Nil,Nil,Nil,})
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SIX º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	
	aAdd(aSix,{"TKI","1","TKI_FILIAL+TKI_NATEST+TKI_GRPCID+TKI_CID",;
					STR0907,; //"Código do atestado + C.I.D."
					STR0907,; //"Código do atestado + C.I.D."
					STR0907,"S","S"}) //"Código do atestado + C.I.D."

	aAdd(aSix,{"TKJ","1","TKJ_FILIAL+TKJ_NUMFIC+DTOS(TKJ_DTCONS)+TKJ_HRCONS+TKJ_GRPCID+TKJ_CID",;
					STR0908,; //"Numero da ficha + Data da consulta +Hora da consulta + C.I.D."
					STR0908,; //"Numero da ficha + Data da consulta +Hora da consulta + C.I.D."
					STR0908,"S","S"}) //"Numero da ficha + Data da consulta +Hora da consulta + C.I.D."

	aAdd(aSix,{"TKK","1","TKK_FILIAL+TKK_ACIDEN+TKK_GRPCID+TKK_CID",;
					STR0909,; //"Código do acidente + C.I.D."
					STR0909,; //"Código do acidente + C.I.D."
					STR0909,"S","S"}) //"Código do acidente + C.I.D."                                     '
										
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX3 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aAdd(aSx3Alter,{"TMT","TMT_CID"   ,"X3_USADO"  ,X3_USADO_EMUSO})	
	aAdd(aSx3Alter,{"TMT","TMT_CID2"  ,"X3_USADO"  ,X3_NAOUSADO_USADO})
	aAdd(aSx3Alter,{"TMT","TMT_GRPCI2","X3_USADO"  ,X3_NAOUSADO_USADO})
	aAdd(aSx3Alter,{"TMT","TMT_GRPCI2","X3_USADO"  ,X3_NAOUSADO_USADO})
	aAdd(aSx3Alter,{"TMT","TMT_DOENC2","X3_USADO"  ,X3_NAOUSADO_USADO})
	aAdd(aSx3Alter,{"TMT","TMT_GRPCID","X3_TRIGGER","S"})
	aAdd(aSx3Alter,{"TNY","TNY_GRPCID","X3_TRIGGER","S"})
	aAdd(aSx3Alter,{"TNC","TNC_CID"   ,"X3_WHEN"   ,"WhenTNCCID()"})
	
	Aadd(aSX3,{"TNC","84","TNC_GRPCID","C",3,; //Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0900,STR0900,STR0900,;  	         //Decimal//Titulo//Titulo SPA//Titulo ***** "Grupo C.I.D."###"Grupo C.I.D."###"Grupo C.I.D."
			STR0900,STR0900,STR0900,;             //Decimal//Titulo//Titulo SPA//Titulo ***** "Grupo C.I.D."###"Grupo C.I.D."###"Grupo C.I.D."
			"@!","MDT640PrGrp()",X3_USADO_EMUSO,'',;  //Picture//VALID//USADO//RELACAO
			"TLG",1,X3_RESERV_USADO,"","S","S",;     //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R","","",;	                  //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	      //CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			   //PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 
	
	Aadd(aSX3,{"TNC","85","TNC_DESGRP","C",80,; //Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0938,STR0938,STR0938,;  	         //Decimal//Titulo//Titulo SPA//Titulo ***** "Grupo C.I.D."###"Grupo C.I.D."###"Grupo C.I.D."
			STR0938,STR0938,STR0938,;             //Decimal//Titulo//Titulo SPA//Titulo ***** "Grupo C.I.D."###"Grupo C.I.D."###"Grupo C.I.D."
			"@!","",X3_USADO_EMUSO,'TLG->(VDISP(TNC->TNC_GRPCID,"TLG_DESCRI"))',;          //Picture//VALID//USADO//RELACAO
			" ",1,X3_RESERV_USADO,"","","S",;     //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","V","V","","",;	                  //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	      //CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			   //PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 	
	
	Aadd(aSX3,{"TNY","09","TNY_DESGRP","C",80,; //Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0938,STR0938,STR0938,;  	         //Decimal//Titulo//Titulo SPA//Titulo ***** "Grupo C.I.D."###"Grupo C.I.D."###"Grupo C.I.D."
			STR0938,STR0938,STR0938,;             //Decimal//Titulo//Titulo SPA//Titulo ***** "Grupo C.I.D."###"Grupo C.I.D."###"Grupo C.I.D."
			"@!","",X3_USADO_EMUSO,'TLG->(VDISP(TNY->TNY_GRPCID,"TLG_DESCRI"))',;          //Picture//VALID//USADO//RELACAO
			" ",1,X3_RESERV_USADO,"","","S",;     //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","V","V","","",;	                  //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	      //CBOX//CBOX SPA//CBOX ENG
			"",""," ","","1","N"," ",; 			   //PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 	
	
	Aadd(aSX3,{"TMT","11","TMT_DESGRP","C",80,; //Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0938,STR0938,STR0938,;  	         //Decimal//Titulo//Titulo SPA//Titulo ***** "Grupo C.I.D."###"Grupo C.I.D."###"Grupo C.I.D."
			STR0938,STR0938,STR0938,;             //Decimal//Titulo//Titulo SPA//Titulo ***** "Grupo C.I.D."###"Grupo C.I.D."###"Grupo C.I.D."
			"@!","",X3_USADO_EMUSO,'TLG->(VDISP(TMT->TMT_GRPCID,"TLG_DESCRI"))',;          //Picture//VALID//USADO//RELACAO
			" ",1,X3_RESERV_USADO,"","","S",;     //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","V","V","","",;	                  //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	      //CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			   //PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 	
	
	Aadd(aSX3,{"TKI","01","TKI_FILIAL","C",2,;  //Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0123,STR0123,STR0123,;  	         //Decimal//Titulo//Titulo SPA//Titulo ***** "Filial"###"Filial"###"Filial"
			STR0123,STR0123,STR0123,;              //Decimal//Titulo//Titulo SPA//Titulo ***** "Filial"###"Filial"###"Filial"
			"@!","",X3_NAOUSADO_RESERV," ",;  	   //Picture//VALID//USADO//RELACAO
			"",1,X3_NAOUSADO_USADO,"","","S",;    //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N"," "," ","","",;	                  //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	      //CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			   //PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						         //ChkSQL,IdxSrv,Idx,Ortogra

	Aadd(aSX3,{"TKI","02","TKI_NATEST","C",10,;  //Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0899,STR0899,STR0899,;  	         //Decimal//Titulo//Titulo SPA//Titulo ***** "No. Atestado"###"No. Atestado"###"No. Atestado"
			STR0899,STR0899,STR0899,;              //Decimal//Titulo//Titulo SPA//Titulo ***** "No. Atestado"###"No. Atestado"###"No. Atestado"
			"@!","",X3_USADO_EMUSO," ",;  	      //Picture//VALID//USADO//RELACAO
			"",1,X3_RESERV_USADO,"","","S",;      //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R","","",;	                  //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	      //CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			   //PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						         //ChkSQL,IdxSrv,Idx,Ortogra 
			 			
	Aadd(aSX3,{"TKI","03","TKI_GRPCID","C",3,;  //Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0900,STR0900,STR0900,;  	         //Decimal//Titulo//Titulo SPA//Titulo ***** "Grupo C.I.D."###"Grupo C.I.D."###"Grupo C.I.D."
			STR0900,STR0900,STR0900,;             //Decimal//Titulo//Titulo SPA//Titulo ***** "Grupo C.I.D."###"Grupo C.I.D."###"Grupo C.I.D."
			"@!","MDT685SECID()",X3_USADO_EMUSO," ",;//Picture//VALID//USADO//RELACAO
			"TLG",1,X3_RESERV_USADO,"","S","S",;   //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R","","",;	                  //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	      //CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			   //PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						         //ChkSQL,IdxSrv,Idx,Ortogra
			
	Aadd(aSX3,{"TKI","04","TKI_DESGRP","C",80,; //Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0938,STR0938,STR0938,;  	         //Decimal//Titulo//Titulo SPA//Titulo ***** "Grupo C.I.D."###"Grupo C.I.D."###"Grupo C.I.D."
			STR0938,STR0938,STR0938,;             //Decimal//Titulo//Titulo SPA//Titulo ***** "Grupo C.I.D."###"Grupo C.I.D."###"Grupo C.I.D."
			"@!","",X3_USADO_EMUSO,'TLG->(VDISP(TKI->TKI_GRPCID,"TLG_DESCRI"))',;          //Picture//VALID//USADO//RELACAO
			" ",1,X3_RESERV_USADO,"","","S",;     //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","V","V","","",;	                  //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	      //CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			   //PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						         //ChkSQL,IdxSrv,Idx,Ortogra

	Aadd(aSX3,{"TKI","05","TKI_CID","C",8,;     //Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0901,STR0901,STR0901,;  	         //Decimal//Titulo//Titulo SPA//Titulo ***** "C.I.D. Sec."###"C.I.D. Sec."###"C.I.D. Sec."
			STR0901,STR0901,STR0901,;              //Decimal//Titulo//Titulo SPA//Titulo ***** "C.I.D. Sec."###"C.I.D. Sec."###"C.I.D. Sec."
			"@!","MDT685DOEN()",X3_USADO_EMUSO,"",;//Picture//VALID//USADO//RELACAO
			"TMR",1,X3_RESERV_USADO,"","S","S",;    //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R","","",;	                  //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	      //CBOX//CBOX SPA//CBOX ENG
			"","WhenTKICID()"," ","","","N"," ",; 	//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						         //ChkSQL,IdxSrv,Idx,Ortogra
			
	Aadd(aSX3,{"TKI","06","TKI_DOENCA","C",80,; //Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0902,STR0902,STR0902,;  	         //Decimal//Titulo//Titulo SPA//Titulo ***** "Desc. Doenca"###"Desc. Doenca"###"Desc. Doenca"
			STR0902,STR0902,STR0902,;              //Decimal//Titulo//Titulo SPA//Titulo ***** "Desc. Doenca"###"Desc. Doenca"###"Desc. Doenca"
			"@!","",X3_USADO_EMUSO,'TMR->(VDISP(TKI->TKI_CID,"TMR_DOENCA"))',;//Picture//VALID//USADO//RELACAO
			"",1,X3_RESERV_USADO,"","","S",;      //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","V","V","","",;	                  //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	      //CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			   //PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						         //ChkSQL,IdxSrv,Idx,Ortogra
			
	Aadd(aSX3,{"TKJ","01","TKJ_FILIAL","C",2,;  //Arquivo//Ordem//Campo//Tipo//Tamanho
		0,STR0123,STR0123,STR0123,;  	         //Decimal//Titulo//Titulo SPA//Titulo ***** "Filial"###"Filial"###"Filial"
		STR0123,STR0123,STR0123,;              //Decimal//Titulo//Titulo SPA//Titulo ***** "Filial"###"Filial"###"Filial"
		"@!","",X3_NAOUSADO_RESERV," ",;  	   //Picture//VALID//USADO//RELACAO
		"",1,X3_NAOUSADO_USADO,"","","S",;    //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
		"N"," "," ","","",;	                  //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
		" "," "," ",;                   	      //CBOX//CBOX SPA//CBOX ENG
		"",""," ","","","N"," ",; 			   //PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
		"","","",""}) 						         //ChkSQL,IdxSrv,Idx,Ortogra

	Aadd(aSX3,{"TKJ","02","TKJ_NUMFIC","C",9,;  //Arquivo//Ordem//Campo//Tipo//Tamanho
		0,STR0759,STR0759,STR0759,;  	         //Decimal//Titulo//Titulo SPA//Titulo ***** "Ficha Medica"###"Ficha Medica"###"Ficha Medica"
		STR0759,STR0759,STR0759,;             //Decimal//Titulo//Titulo SPA//Titulo ***** "Ficha Medica"###"Ficha Medica"###"Ficha Medica"
		"@!","",X3_USADO_EMUSO,"",;           //Picture//VALID//USADO//RELACAO
		"",1,X3_RESERV_USADO,"","","S",;     //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
		"N","A","R","","",;	                  //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
		" "," "," ",;                   	      //CBOX//CBOX SPA//CBOX ENG
		"",""," ","","","N"," ",;             //PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
		"","","",""}) 						         //ChkSQL,IdxSrv,Idx,Ortogra
		
	Aadd(aSX3,{"TKJ","03","TKJ_DTCONS","D",8,;  //Arquivo//Ordem//Campo//Tipo//Tamanho
		0,STR0904,STR0904,STR0904,;  	         //Decimal//Titulo//Titulo SPA//Titulo ***** "Dt. Consulta"###"Dt. Consulta"###"Dt. Consulta"
		STR0904,STR0904,STR0904,;             //Decimal//Titulo//Titulo SPA//Titulo ***** "Dt. Consulta"###"Dt. Consulta"###"Dt. Consulta"
		"99/99/99","",X3_USADO_EMUSO,"",;     //Picture//VALID//USADO//RELACAO
		"",1,X3_RESERV_USADO,"","","S",;     //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
		"N","A","R","","",;	                  //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
		" "," "," ",;                   	      //CBOX//CBOX SPA//CBOX ENG
		"",""," ","","","N"," ",;             //PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
		"","","",""}) 						         //ChkSQL,IdxSrv,Idx,Ortogra
			
	Aadd(aSX3,{"TKJ","04","TKJ_HRCONS","C",5,;  //Arquivo//Ordem//Campo//Tipo//Tamanho
		0,STR0905,STR0905,STR0905,;  	         //Decimal//Titulo//Titulo SPA//Titulo ***** "Hr. Consulta"###"Hr. Consulta"###"Hr. Consulta"
		STR0905,STR0905,STR0905,;             //Decimal//Titulo//Titulo SPA//Titulo ***** "Hr. Consulta"###"Hr. Consulta"###"Hr. Consulta"
		"99:99","",X3_USADO_EMUSO,"",;       //Picture//VALID//USADO//RELACAO
		"",1,X3_RESERV_USADO,"","","S",;     //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
		"N","A","R","","",;	                  //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
		" "," "," ",;                   	      //CBOX//CBOX SPA//CBOX ENG
		"",""," ","","","N"," ",;             //PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
		"","","",""}) 						         //ChkSQL,IdxSrv,Idx,Ortogra				
			
	Aadd(aSX3,{"TKJ","05","TKJ_GRPCID","C",3,;  //Arquivo//Ordem//Campo//Tipo//Tamanho
		0,STR0900,STR0900,STR0900,;  	         //Decimal//Titulo//Titulo SPA//Titulo ***** "Grupo C.I.D."###"Grupo C.I.D."###"Grupo C.I.D."
		STR0900,STR0900,STR0900,;             //Decimal//Titulo//Titulo SPA//Titulo ***** "Grupo C.I.D."###"Grupo C.I.D."###"Grupo C.I.D."
		"@!","MDT155SECID()",X3_USADO_EMUSO," ",;//Picture//VALID//USADO//RELACAO
		"TLG",1,X3_RESERV_USADO,"","S","S",;   //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
		"N","A","R","","",;	                  //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
		" "," "," ",;                   	      //CBOX//CBOX SPA//CBOX ENG
		"",""," ","","","N"," ",; 			   //PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
		"","","",""}) 						         //ChkSQL,IdxSrv,Idx,Ortogra
		
	Aadd(aSX3,{"TKJ","06","TKJ_DESGRP","C",80,; //Arquivo//Ordem//Campo//Tipo//Tamanho
		0,STR0938,STR0938,STR0938,;  	         //Decimal//Titulo//Titulo SPA//Titulo ***** "Desc. Grupo"###"Desc. Grupo"###"Desc. Grupo"
		STR0938,STR0938,STR0938,;             //Decimal//Titulo//Titulo SPA//Titulo ***** "Desc. Grupo"###"Desc. Grupo"###"Desc. Grupo"
		"@!","",X3_USADO_EMUSO,'TLG->(VDISP(TKJ->TKJ_GRPCID,"TLG_DESCRI"))',;          //Picture//VALID//USADO//RELACAO
		" ",1,X3_RESERV_USADO,"","","S",;     //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
		"N","V","V","","",;	                  //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
		" "," "," ",;                   	      //CBOX//CBOX SPA//CBOX ENG
		"",""," ","","","N"," ",; 			   //PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
		"","","",""}) 						         //ChkSQL,IdxSrv,Idx,Ortogra

	Aadd(aSX3,{"TKJ","07","TKJ_CID","C",8,;     //Arquivo//Ordem//Campo//Tipo//Tamanho
		0,STR0901,STR0901,STR0901,;  	         //Decimal//Titulo//Titulo SPA//Titulo ***** "C.I.D. Sec."###"C.I.D. Sec."###"C.I.D. Sec."
		STR0901,STR0901,STR0901,;              //Decimal//Titulo//Titulo SPA//Titulo ***** "C.I.D. Sec."###"C.I.D. Sec."###"C.I.D. Sec."
		"@!","MDT155DOEN()",X3_USADO_EMUSO,"",;//Picture//VALID//USADO//RELACAO
		"TMR",1,X3_RESERV_USADO,"","S","S",;    //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
		"N","A","R","","",;	                  //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
		" "," "," ",;                   	      //CBOX//CBOX SPA//CBOX ENG
		"","WhenTKJCID()"," ","","","N"," ",; //PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
		"","","",""}) 						         //ChkSQL,IdxSrv,Idx,Ortogra
			
	Aadd(aSX3,{"TKJ","08","TKJ_DOENCA","C",80,; //Arquivo//Ordem//Campo//Tipo//Tamanho
		0,STR0902,STR0902,STR0902,;  	         //Decimal//Titulo//Titulo SPA//Titulo ***** "Desc. Doenca"###"Desc. Doenca"###"Desc. Doenca"
		STR0902,STR0902,STR0902,;              //Decimal//Titulo//Titulo SPA//Titulo ***** "Desc. Doenca"###"Desc. Doenca"###"Desc. Doenca"
		"@!","",X3_USADO_EMUSO,'TMR->(VDISP(TKJ->TKJ_CID,"TMR_DOENCA"))',;//Picture//VALID//USADO//RELACAO
		"",1,X3_RESERV_USADO,"","","S",;      //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
		"N","V","V","","",;	                  //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
		" "," "," ",;                   	      //CBOX//CBOX SPA//CBOX ENG
		"",""," ","","","N"," ",; 			   //PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
		"","","",""}) 						         //ChkSQL,IdxSrv,Idx,Ortogra		
                                                                         
	Aadd(aSX3,{"TKK","01","TKK_FILIAL","C",2,;  //Arquivo//Ordem//Campo//Tipo//Tamanho
		0,STR0123,STR0123,STR0123,;  	         //Decimal//Titulo//Titulo SPA//Titulo  **** "Filial"###"Filial"###"Filial"
		STR0123,STR0123,STR0123,;              //Decimal//Titulo//Titulo SPA//Titulo ***** "Filial"###"Filial"###"Filial"
		"@!","",X3_NAOUSADO_RESERV," ",;  	   //Picture//VALID//USADO//RELACAO
		"",1,X3_NAOUSADO_USADO,"","","S",;    //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
		"N"," "," ","","",;	                  //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
		" "," "," ",;                   	      //CBOX//CBOX SPA//CBOX ENG
		"",""," ","","","N"," ",; 			   //PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
		"","","",""}) 						         //ChkSQL,IdxSrv,Idx,Ortogra
		
	Aadd(aSX3,{"TKK","02","TKK_ACIDEN","C",6,;  //Arquivo//Ordem//Campo//Tipo//Tamanho
		0,STR0436,STR0436,STR0436,;  	             //Decimal//Titulo//Titulo SPA//Titulo ***** "Acidente"###"Acidente"###"Acidente"
		STR0436,STR0436,STR0436,;                 //Decimal//Titulo//Titulo SPA//Titulo *****  "Acidente"###"Acidente"###"Acidente"
		"@!","",X3_USADO_EMUSO,'',;               //Picture//VALID//USADO//RELACAO
		"",1,X3_RESERV_USADO,"","S","S",;        //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
		"N","A","R","","",;	                     //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
		" "," "," ",;                   	         //CBOX//CBOX SPA//CBOX ENG
		"",""," ","","","N"," ",;                //PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
		"","","",""}) 						            //ChkSQL,IdxSrv,Idx,Ortogra  

	Aadd(aSX3,{"TKK","03","TKK_GRPCID","C",3,;  //Arquivo//Ordem//Campo//Tipo//Tamanho
		0,STR0900,STR0900,STR0900,;  	            //Decimal//Titulo//Titulo SPA//Titulo ***** "Grupo C.I.D."###"Grupo C.I.D."###"Grupo C.I.D."
		STR0900,STR0900,STR0900,;                //Decimal//Titulo//Titulo SPA//Titulo ***** "Grupo C.I.D."###"Grupo C.I.D."###"Grupo C.I.D."
		"@!","MDT640SECID()",X3_USADO_EMUSO," ",;//Picture//VALID//USADO//RELACAO
		"TLG",1,X3_RESERV_USADO,"","S","S",;      //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
		"N","A","R","","",;	                     //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
		" "," "," ",;                   	         //CBOX//CBOX SPA//CBOX ENG
		"",""," ","","","N"," ",; 			      //PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
		"","","",""}) 						            //ChkSQL,IdxSrv,Idx,Ortogra
		
	Aadd(aSX3,{"TKK","04","TKK_DESGRP","C",80,; //Arquivo//Ordem//Campo//Tipo//Tamanho
		0,STR0938,STR0938,STR0938,;  	         //Decimal//Titulo//Titulo SPA//Titulo ***** "Desc. Grupo"###"Desc. Grupo"###"Desc. Grupo"
		STR0938,STR0938,STR0938,;             //Decimal//Titulo//Titulo SPA//Titulo ***** "Desc. Grupo"###"Desc. Grupo"###"Desc. Grupo"
		"@!","",X3_USADO_EMUSO,'TLG->(VDISP(TKK->TKK_GRPCID,"TLG_DESCRI"))',;          //Picture//VALID//USADO//RELACAO
		" ",1,X3_RESERV_USADO,"","","S",;     //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
		"N","V","V","","",;	                  //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
		" "," "," ",;                   	      //CBOX//CBOX SPA//CBOX ENG
		"",""," ","","","N"," ",; 			   //PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
		"","","",""}) 						         //ChkSQL,IdxSrv,Idx,Ortogra		

	Aadd(aSX3,{"TKK","05","TKK_CID","C",8,;  //Arquivo//Ordem//Campo//Tipo//Tamanho
		0,STR0901,STR0901,STR0901,;  	         //Decimal//Titulo//Titulo SPA//Titulo ***** "C.I.D. Sec."###"C.I.D. Sec."###"C.I.D. Sec."
		STR0901,STR0901,STR0901,;              //Decimal//Titulo//Titulo SPA//Titulo ***** "C.I.D. Sec."###"C.I.D. Sec."###"C.I.D. Sec."
		"@!","MDT640DOEN()",X3_USADO_EMUSO,'',;//Picture//VALID//USADO//RELACAO
		"TMR",1,X3_RESERV_USADO,"","S","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
		"N","A","R","","",;	                  //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
		" "," "," ",;                   	      //CBOX//CBOX SPA//CBOX ENG
		"","WhenTKKCID()"," ","","","N"," ",;             //PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
		"","","",""}) 						         //ChkSQL,IdxSrv,Idx,Ortogra
			
	Aadd(aSX3,{"TKK","06","TKK_DOENCA","C",80,; //Arquivo//Ordem//Campo//Tipo//Tamanho
		0,STR0902,STR0902,STR0902,;  	            //Decimal//Titulo//Titulo SPA//Titulo ***** "Desc. Doenca"###"Desc. Doenca"###"Desc. Doenca"
		STR0902,STR0902,STR0902,;                //Decimal//Titulo//Titulo SPA//Titulo ***** "Desc. Doenca"###"Desc. Doenca"###"Desc. Doenca"
		"@!","",X3_USADO_EMUSO,'TMR->(VDISP(TKK->TKK_CID,"TMR_DOENCA"))',;//Picture//VALID//USADO//RELACAO
		"",1,X3_RESERV_USADO,"","","S",;         //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
		"N","V","V","","",;	                     //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
		" "," "," ",;                   	        //CBOX//CBOX SPA//CBOX ENG
		"",""," ","","","N"," ",; 			     //PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
		"","","",""}) 						           //ChkSQL,IdxSrv,Idx,Ortogra				
	
	//Adiciona Help
	
	aAdd(aHelp,{"TNC_GRPCID" ,STR0911,,," "}) //"Código principal do grupo de doenças na C.I.D. (Classificação Internacional deDoenças)."
	aAdd(aHelp,{"TNC_DESGRP" ,STR0941,,," "}) //"Descrição da classifição internacional de doenças. "	
	aAdd(aHelp,{"TNY_DESGRP" ,STR0941,,," "}) //"Descrição da classifição internacional de doenças. "	
	aAdd(aHelp,{"TMT_DESGRP" ,STR0941,,," "}) //"Descrição do grupo da classificação internacional de doenças. "
	
	//CID por atestado
	aAdd(aHelp,{"TKI_FILIAL" ,STR0496,,," "}) //"Código da filial da empresa."
	aAdd(aHelp,{"TKI_NATEST" ,STR0910,,," "}) //"Numero do atestado"
	aAdd(aHelp,{"TKI_GRPCID" ,STR0911,,," "}) //"Código principal do grupo de doenças na C.I.D. (Classificação Internacional deDoenças)."
	aAdd(aHelp,{"TKI_DESGRP" ,STR0941,,," "}) //"Descrição do grupo da classificação internacional de doenças. "
	aAdd(aHelp,{"TKI_CID"    ,STR0912,,," "}) //"Código de classifição internacional de doenças."
	aAdd(aHelp,{"TKI_DOENCA" ,STR0913,,," "}) //"Descrição da classifição internacional de doenças. "
	
	//CID por Atestado Medico
	aAdd(aHelp,{"TKJ_FILIAL" ,STR0496,,," "}) //"Código da filial da empresa."
	aAdd(aHelp,{"TKJ_NUMFIC" ,STR0914,,," "}) //"Número da Ficha Médica do Funcionário afastado que recebeu o atestado."
	aAdd(aHelp,{"TKJ_DTCONS" ,STR0915,,," "}) //"Data inicio do afastamento do funcionário."
	aAdd(aHelp,{"TKJ_HRCONS" ,STR0916,,," "}) //"Hora inicio do afastamento do funcionário."
	aAdd(aHelp,{"TKJ_GRPCID" ,STR0911,,," "}) //"Código principal do grupo de doenças na C.I.D. (Classificação Internacional deDoenças)."
	aAdd(aHelp,{"TKJ_DESGRP" ,STR0941,,," "}) //"Descrição do grupo da classificação internacional de doenças. "
	aAdd(aHelp,{"TKJ_CID"    ,STR0912,,," "}) //"Código de classifição internacional de doenças."
	aAdd(aHelp,{"TKJ_DOENCA" ,STR0913,,," "}) //"Descrição da classifição internacional de doenças. "
	
	//CID por Acidentes
	aAdd(aHelp,{"TKK_FILIAL" ,STR0496,,," "}) //"Código da filial da empresa."
	aAdd(aHelp,{"TKK_ACIDEN" ,STR0917,,," "}) //"Numero do acidente"
	aAdd(aHelp,{"TKK_GRPCID" ,STR0911,,," "}) //"Código principal do grupo de doenças na C.I.D. (Classificação Internacional deDoenças)."
	aAdd(aHelp,{"TKK_DESGRP" ,STR0941,,," "}) //"Descrição do grupo da classificação internacional de doenças. "
	aAdd(aHelp,{"TKK_CID"    ,STR0912,,," "}) //"Código de classifição internacional de doenças."
	aAdd(aHelp,{"TKK_DOENCA" ,STR0913,,," "}) //"Descrição da classifição internacional de doenças. "
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SXB º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	
	//CID complementar por Atestado Medico
	aADD(aSXB,{"TMR5  ","1","01","DB","C.I.D."         ,"C.I.D."       ,"C.I.D."        ,"TMR"         })//"C.I.D."#"C.I.D."#"C.I.D."
	aADD(aSXB,{"TMR5  ","2","01","01","Codigo"         ,"Codigo"       ,"Codigo"        ,"TMR"         })//"Codigo"#"Codigo"#"Codigo"
	aADD(aSXB,{"TMR5  ","2","01","02","Nome"           ,"Nome"	        ,"Nome"          ,""            })//"Nome"#"Nome"#"Nome"
	aADD(aSXB,{"TMR5  ","3","01","01","Cadastrar Novo"	,"Cadastrar Novo","Cadastrar Novo","01"          })//"Nome"#"Nome"#"Nome"
	aADD(aSXB,{"TMR5  ","4","01","01","Codigo"         ,"Codigo"       ,"Codigo"        ,"TMR_CID"     })//"Codigo"#"Codigo"#"Codigo"
	aADD(aSXB,{"TMR5  ","4","01","02","Nome"           ,"Nome"	        ,"Nome"          ,"TMR_DOENCA"  })//"Nome"#"Nome"#"Nome"
	aADD(aSXB,{"TMR5  ","4","02","01","Nome"           ,"Nome"	        ,"Nome"          ,"TMR_DOENCA"  })//"Nome"#"Nome"#"Nome"
	aADD(aSXB,{"TMR5  ","4","02","02","Codigo"         ,"Codigo"       ,"Codigo"        ,"TMR_CID"     })//"Codigo"#"Codigo"#"Codigo"
	aADD(aSXB,{"TMR5  ","5","01","  ",""               ,""             ,""              ,"TMR->TMR_CID"})
	aADD(aSXB,{"TMR5  ","6","01","  ",""               ,""             ,""              ,"SubStr(TMR->TMR_CID,1,3) == aCols[n][nGrpCid]" })
	
	//CID complementar por Acidente
	aADD(aSXB,{"TMR6  ","1","01","DB","C.I.D."         ,"C.I.D."       ,"C.I.D."        ,"TMR"         })//"C.I.D."#"C.I.D."#"C.I.D."
	aADD(aSXB,{"TMR6  ","2","01","01","Codigo"         ,"Codigo"       ,"Codigo"        ,"TMR"         })//"Codigo"#"Codigo"#"Codigo"
	aADD(aSXB,{"TMR6  ","2","01","02","Nome"           ,"Nome"	        ,"Nome"          ,""            })//"Nome"#"Nome"#"Nome"
	aADD(aSXB,{"TMR6  ","3","01","01","Cadastrar Novo"	,"Cadastrar Novo","Cadastrar Novo","01"          })//"Nome"#"Nome"#"Nome"
	aADD(aSXB,{"TMR6  ","4","01","01","Codigo"         ,"Codigo"       ,"Codigo"        ,"TMR_CID"     })//"Codigo"#"Codigo"#"Codigo"
	aADD(aSXB,{"TMR6  ","4","01","02","Nome"           ,"Nome"	        ,"Nome"          ,"TMR_DOENCA"  })//"Nome"#"Nome"#"Nome"
	aADD(aSXB,{"TMR6  ","4","02","01","Nome"           ,"Nome"	        ,"Nome"          ,"TMR_DOENCA"  })//"Nome"#"Nome"#"Nome"
	aADD(aSXB,{"TMR6  ","4","02","02","Codigo"         ,"Codigo"       ,"Codigo"        ,"TMR_CID"     })//"Codigo"#"Codigo"#"Codigo"
	aADD(aSXB,{"TMR6  ","5","01","  ",""               ,""             ,""              ,"TMR->TMR_CID"})
	aADD(aSXB,{"TMR6  ","6","01","  ",""               ,""             ,""              ,"SubStr(TMR->TMR_CID,1,3) == M->TKK_GRPCID" })
	   
		//CID principal por Acidente
	aADD(aSXB,{"TMR7  ","1","01","DB","C.I.D."         ,"C.I.D."       ,"C.I.D."        ,"TMR"         })//"C.I.D."#"C.I.D."#"C.I.D."
	aADD(aSXB,{"TMR7  ","2","01","01","Codigo"         ,"Codigo"       ,"Codigo"        ,"TMR"         })//"Codigo"#"Codigo"#"Codigo"
	aADD(aSXB,{"TMR7  ","2","01","02","Nome"           ,"Nome"	        ,"Nome"          ,""            })//"Nome"#"Nome"#"Nome"
	aADD(aSXB,{"TMR7  ","3","01","01","Cadastrar Novo"	,"Cadastrar Novo","Cadastrar Novo","01"          })//"Nome"#"Nome"#"Nome"
	aADD(aSXB,{"TMR7  ","4","01","01","Codigo"         ,"Codigo"       ,"Codigo"        ,"TMR_CID"     })//"Codigo"#"Codigo"#"Codigo"
	aADD(aSXB,{"TMR7  ","4","01","02","Nome"           ,"Nome"	        ,"Nome"          ,"TMR_DOENCA"  })//"Nome"#"Nome"#"Nome"
	aADD(aSXB,{"TMR7  ","4","02","01","Nome"           ,"Nome"	        ,"Nome"          ,"TMR_DOENCA"  })//"Nome"#"Nome"#"Nome"
	aADD(aSXB,{"TMR7  ","4","02","02","Codigo"         ,"Codigo"       ,"Codigo"        ,"TMR_CID"     })//"Codigo"#"Codigo"#"Codigo"
	aADD(aSXB,{"TMR7  ","5","01","  ",""               ,""             ,""              ,"TMR->TMR_CID"})
	aADD(aSXB,{"TMR7  ","6","01","  ",""               ,""             ,""              ,"SubStr(TMR->TMR_CID,1,3) == M->TNC_GRPCID" })
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX7 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼	

	aAdd(aSx7,{'TKJ_CID   ','001','TMR->TMR_DOENCA','TKJ_DOENCA','P','S','TMR',1,"xFILIAL('TMR')+M->TKJ_CID",,'S'})
	aAdd(aSx7,{'TKJ_GRPCID','001','TLG->TLG_DESCRI' ,'TKJ_DESGRP','P','S','TLG',1,"xFILIAL('TLG')+M->TKJ_GRPCID",,'S'})
	aAdd(aSx7,{'TMT_GRPCID','001','TLG->TLG_DESCRI' ,'TMT_DESGRP','P','S','TLG',1,"xFILIAL('TLG')+M->TMT_GRPCID",,'S'})

	aAdd(aSx7,{'TKK_CID   ','001','TMR->TMR_DOENCA','TKK_DOENCA','P','S','TMR',1,"xFILIAL('TMR')+M->TKK_CID",,'S'})
	aAdd(aSx7,{'TKK_GRPCID','001','TLG->TLG_DESCRI' ,'TKK_DESGRP','P','S','TLG',1,"xFILIAL('TLG')+M->TKK_GRPCID",,'S'})
	aAdd(aSx7,{'TNC_GRPCID','001','TLG->TLG_DESCRI' ,'TNC_DESGRP','P','S','TLG',1,"xFILIAL('TLG')+M->TNC_GRPCID",,'S'})
	
	aAdd(aSx7,{'TKI_CID   ','001','TMR->TMR_DOENCA','TKI_DOENCA','P','S','TMR',1,"xFILIAL('TMR')+M->TKI_CID",,'S'})
	aAdd(aSx7,{'TKI_GRPCID','001','TLG->TLG_DESCRI' ,'TKI_DESGRP','P','S','TLG',1,"xFILIAL('TLG')+M->TKI_GRPCID",,'S'})
	aAdd(aSx7,{'TNY_GRPCID','001','TLG->TLG_DESCRI' ,'TNY_DESGRP','P','S','TLG',1,"xFILIAL('TLG')+M->TNY_GRPCID",,'S'})	   
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³  fFinal   ³Autor ³Taina Alberto Cardoso  ³ Data ³13/04/2011 ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao executa apos atualizacao do dicionario.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³UPDMDT37                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fFinal()

dbSelectArea("TMT")
dbGotop()
While !Eof()
	If !Empty(TMT->TMT_CID2)
		dbSelectArea("TKJ")
		dbSetOrder(1)
		If !dbSeek(xFilial("TKJ")+TMT->TMT_NUMFIC+DTOS(TMT->TMT_DTCONS)+TMT->TMT_HRCONS+TMT->TMT_GRPCI2+TMT->TMT_CID2)
			RecLock("TKJ",.T.)
			TKJ->TKJ_FILIAL := xFilial("TKJ")
			TKJ->TKJ_NUMFIC := TMT->TMT_NUMFIC
			TKJ->TKJ_DTCONS := TMT->TMT_DTCONS
			TKJ->TKJ_HRCONS := TMT->TMT_HRCONS
			TKJ->TKJ_GRPCID := TMT->TMT_GRPCI2
			TKJ->TKJ_CID    := TMT->TMT_CID2
			MsUnlock("TKJ")
		EndIf
	EndIf
	dbSelectArea("TMT")
	dbSkip()
End			
			
Return .T.
