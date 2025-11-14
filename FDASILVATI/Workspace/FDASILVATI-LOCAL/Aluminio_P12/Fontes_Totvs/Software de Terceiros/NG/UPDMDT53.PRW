#INCLUDE "protheus.ch"
#INCLUDE "UPDMDTCH.ch"

#DEFINE _nVERSAO 1 //Versao do fonte

User Function UPDMDT53
	Local cModulo := "MDT"
	Local bPrepar := {|| fInicio() }
	Local nVersao := _nVERSAO

	NGCRIAUPD(cModulo,bPrepar,nVersao)
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fInicio   ³ Autor ³Guilherme Benkendorf   ³ Data ³ 26/12/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inicializacao do Update									  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fInicio()

	aSX2	:= {}
	aSX3	:= {}
	aSX7	:= {}
	aSIX	:= {}
	aHelp	:= {}

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX2 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	//Criacao
	aAdd(aSX2, {"TJG",NIL,STR0777,STR0777,STR0777,NGSX2MODO("TA0"),"TJG_FILIAL+TJG_LAUDO+TJG_CODPLA"})//"Laudo x Plano Emergencial"
		
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX3 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	//Criacao 
	aAdd(aSX3,{"TJG",NIL,"TJG_FILIAL","C",FwSizeFilial(),;	//Arquivo//Ordem//Campo//Tipo//Tamanho//Len(xFilial("SA1"))
		0,STR0111,STR0111,STR0111,;  	//Decimal//Titulo//Titulo SPA//Titulo  //"Filial"
		STR0111,STR0111,STR0111,;		//DESC//DESC//DESC
		"@!","",X3_NAOUSADO_RESERV,"",;  	//Picture//VALID//USADO//RELACAO
		"",1,X3_NAOUSADO_USADO,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
		"N","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
		""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
		"",""," "," "," ","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
		"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
		
	//TJG_LAUDO
	aAdd(aSX3,{"TJG",NIL,"TJG_LAUDO","C",12,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0780,STR0780,STR0780,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Desc. Ing"
			STR0781,STR0781,STR0781,;        	//DESC//DESC//DESC
			"@!","EXISTCPO('TO0',M->TJG_LAUDO)",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","","","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","S","N","N"}) 						//ChkSQL,IdxSrv,Idx,Ortogra
			
	//TJG_CODPLA		
	aAdd(aSX3,{"TJG",NIL,"TJG_CODPLA","C",6,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0147,STR0147,STR0147,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Desc. Ing"
			STR0141,STR0141,STR0141,;        	//DESC//DESC//DESC
			"@!","EXISTCPO('TJK',M->TJG_CODPLA)",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"TJK",1,X3_EMUSO_USADO,"","S","",; //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R",X3_X3OBRIG,"",;	        //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","","","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","N","N","N"}) 					//ChkSQL,IdxSrv,Idx,Ortogra
	//TJG_DESPLA
	aAdd(aSX3,{"TJG",NIL,"TJG_DESPLA","C",80,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0041,STR0041,STR0041,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Desc. Ing"
			STR0149,STR0149,STR0149,;        	//DESC//DESC//DESC
			"@!","",X3_EMUSO_USADO,"NGSEEK('TJK',TJG->TJG_CODPLA,1,'TJK_DESPLA')",; //Picture//VALID//USADO//RELACAO
			"",1,X3_EMUSO_USADO,"","","",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","V","","",;	        //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","","","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","N","N","N"}) 					//ChkSQL,IdxSrv,Idx,Ortogra
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SIX º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	//Criacao
	aAdd(aSIX,{"TJG","1","TJG_FILIAL+TJG_LAUDO+TJG_CODPLA",;
		STR0778,;
		STR0778,;
		STR0778,"S","   "," "})//"Filial + Codigo Laudo + Codigo Plano Emergencial"
			
	aAdd(aSIX,{"TJG","2","TJG_FILIAL+TJG_CODPLA+TJG_LAUDO",;
		STR0779,;
		STR0779,;
		STR0779,"S","   "," "})//"Filial + Codigo do Plano Emergencial + Codigo Laudo"

    //ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO HELPº
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼	
	aAdd(aHelp,{"TJG_FILIAL" ,STR0782})//"Informe a Filial de Laudo x Plano Emergencial"	
	aAdd(aHelp,{"TJG_LAUDO" ,STR0783})//"Informa o código do Laudo"
    aAdd(aHelp,{"TJG_CODPLA",STR0784}) // "Informa o código do Plano Emergencial"
    aAdd(aHelp,{"TJG_DESPLA",STR0785}) // "Informa a descrição do Plano Emergencial"
    
    //ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX7 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼	
	aAdd(aSX7,{"TJG_CODPLA    ","001","TJK->TJK_DESPLA","TJG_DESPLA","P","S","TJG",1,'xFILIAL("TJK")+M->TJG_CODPLA'," ","S"})
	
Return