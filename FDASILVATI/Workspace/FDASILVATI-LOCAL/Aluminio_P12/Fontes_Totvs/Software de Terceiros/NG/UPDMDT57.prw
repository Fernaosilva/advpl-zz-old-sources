#INCLUDE "protheus.ch"
#INCLUDE "UPDMDTCH.ch"

#DEFINE _nVERSAO 1 //Versao do fonte

User Function UPDMDT57
	Local cModulo := "MDT"
	Local bPrepar := {|| fInicio() }
	Local nVersao := _nVERSAO

	NGCRIAUPD(cModulo,bPrepar,nVersao)
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณfInicio   ณ Autor ณGuilherme Benkendorf   ณ Data ณ 26/12/12 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Inicializacao do Update									  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function fInicio()

	aSX2	:= {}
	aSX3	:= {}
	aSX7	:= {}
	aSIX	:= {}
	aHelp	:= {}

	//ษอออออออออออออออป
	//บPREPARANDO SX2 บ
	//ศอออออออออออออออผ
	//Criacao
	aAdd(aSX2, {"TJE",NIL,"Laudo x Requisitos","Laudo x Requisitos","Laudo x Requisitos",NGSX2MODO("TA0"),"TJE_FILIAL+TJE_CODLEG+TJE_CALEND+TJE_CURSO+TJE_TURMA"})//"Laudo x Requisitos"
		
	//ษอออออออออออออออป
	//บPREPARANDO SX3 บ
	//ศอออออออออออออออผ
	//Criacao 
	aAdd(aSX3,{"TJE",NIL,"TJE_FILIAL","C",FwSizeFilial(),;	//Arquivo//Ordem//Campo//Tipo//Tamanho//Len(xFilial("SA1"))
		0,STR0111,STR0111,STR0111,;  	//Decimal//Titulo//Titulo SPA//Titulo  //"Filial"
		STR0111,STR0111,STR0111,;		//DESC//DESC//DESC
		"@!","",X3_NAOUSADO_RESERV,"",;  	//Picture//VALID//USADO//RELACAO
		"",1,X3_NAOUSADO_USADO,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
		"N","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
		""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
		"",""," "," "," ","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
		"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra

	//TJE_CODLEG
	aAdd(aSX3,{"TJE",NIL,"TJE_CODLEG","C",12,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0790,STR0790,STR0790,;  		//Decimal//Titulo//Titulo SPA//Titulo ***** //"Requisito"
			STR0790,STR0790,STR0790,;        	//DESC//DESC//DESC
			"@!","",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_OBRIGAT_RESERV,"","","",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","","","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","S","N","N"}) 						//ChkSQL,IdxSrv,Idx,Ortogra
			
	//TJE_CALEND
	aAdd(aSX3,{"TJE",NIL,"TJE_CALEND","C",4,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0082,STR0082,STR0082,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Treinamento"
			STR0333,STR0333,STR0333,;        	//DESC//DESC//DESC //"C๓digo do Treinamento"
			"9999","SGA010CPS(1)",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"RA2",1,X3_OBRIGAT_RESERV,"","S","",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","","","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","S","N","N"}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	//TJE_DESC
	aAdd(aSX3,{"TJE",NIL,"TJE_DESC","C",20,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0041,STR0041,STR0041,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Descricao"
			STR0335,STR0335,STR0335,;        	//DESC//DESC//DESC //"Descri็ใo do Treinamento"
			"@!","",X3_EMUSO_USADO,"NGSEEK('RA2',TJE->TJE_CALEND,1,'RA2_DESC')",; //Picture//VALID//USADO//RELACAO
			"",1,X3_EMUSO_USADO,"","","",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","V","","",;	        //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","","","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","N","N","N"}) 					//ChkSQL,IdxSrv,Idx,Ortogra
			
	//TJE_CURSO		
	aAdd(aSX3,{"TJE",NIL,"TJE_CURSO","C",4,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0108,STR0108,STR0108,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Curso"
			STR0336,STR0336,STR0336,;        	//DESC//DESC//DESC //"Curso do Treinamento"
			"9999","SGA010CPS(2)",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"RA2CUR",1,X3_EMUSO_USADO,"","S","",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","","","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","S","N","N"}) 						//ChkSQL,IdxSrv,Idx,Ortogra

	//TJE_DESCCU		
	aAdd(aSX3,{"TJE",NIL,"TJE_DESCCU","C",30,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0109,STR0109,STR0109,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Desc. Curso"
			STR0337,STR0337,STR0337,;        	//DESC//DESC//DESC ***** //"Descri็ใo do Curso do Treinamento"
			"@!","",X3_EMUSO_USADO,"NGSEEK('RA1',TJE->TJE_CURSO,1,'RA1_DESC')",; //Picture//VALID//USADO//RELACAO
			"",1,X3_EMUSO_USADO,"","","",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","V","","",;	        //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","","","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","N","N","N"}) 					//ChkSQL,IdxSrv,Idx,Ortogra

	//TJE_TURMA
	aAdd(aSX3,{"TJE",NIL,"TJE_TURMA","C",3,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0791,STR0791,STR0791,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Turma"
			STR0792,STR0792,STR0792,;        	//DESC//DESC//DESC ***** //"Turma do Treinamento"
			"999","SGA010CPS(3)",X3_EMUSO_USADO,"",; //Picture//VALID//USADO//RELACAO
			"",1,X3_EMUSO_USADO,"","","",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	        //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","","","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","N","N","N"}) 					//ChkSQL,IdxSrv,Idx,Ortogra

	//ษอออออออออออออออป
	//บPREPARANDO SIX บ
	//ศอออออออออออออออผ
	//Criacao
	aAdd(aSIX,{"TJE","1","TJE_FILIAL+TJE_CODLEG+TJE_CALEND+TJE_CURSO+TJE_TURMA",;
		STR0793,;
		STR0793,;
		STR0793,"S","   "," "})//"Filial + Requisito + Cod. Treinamento + Cod.Curso + Turma"
			
	aAdd(aSIX,{"TJE","2","TJE_FILIAL+TJE_CODLEG+TJE_CURSO+TJE_TURMA",;
		STR0794,;
		STR0794,;
		STR0794,"S","   "," "})//"Filial + Requisito + Cod.Curso + Turma"

    //ษอออออออออออออออป
	//บPREPARANDO HELPบ
	//ศอออออออออออออออผ	
	aAdd(aHelp,{"TJE_FILIAL" ,STR0796})//"Informar a Filial de Requisitos x Treinamentos"	
    aAdd(aHelp,{"TJE_CALEND",STR0797}) // "Informar o c๓digo Treinamento do Requisito"
    aAdd(aHelp,{"TJE_CURSO",STR0798}) // "Informar o Curso do Treinamento"
    aAdd(aHelp,{"TJE_TURMA",STR0799}) // "Informar a Turma do Treinamento"*/
    //ษอออออออออออออออป
	//บPREPARANDO SX7 บ
	//ศอออออออออออออออผ
	aAdd(aSX7,{"TJE_CALEND"	,"001","RA2->RA2_DESC"	,"TJE_DESC"		,"P","S","RA2"	,1,'xFILIAL("RA2")+M->TJE_CALEND+RA2->RA2_CURSO'," ","S"})
	aAdd(aSx7,{"TJE_CALEND"	,"002","RA2->RA2_CURSO"	,"TJE_CURSO"	,"P","N",""		,0,""											,"","S"})	
	aAdd(aSx7,{"TJE_CALEND"	,"003","RA2->RA2_TURMA"	,"TJE_TURMA"	,"P","N",""		,0,""											,"","S"})
	aAdd(aSx7,{"TJE_CALEND"	,"004","RA1->RA1_DESC"	,"TJE_DESCCU"	,"P","S","RA1"	,1,"xFilial('RA1')+RA2->RA2_CURSO"				,"","S"})
	aAdd(aSx7,{"TJE_CURSO"	,"001","RA2->RA2_TURMA"	,"TJE_TURMA"	,"P","S","RA2"	,1,"xFilial('RA2')+M->TJE_CALEND+M->TJE_CURSO"	,"","S"})
	aAdd(aSx7,{"TJE_CURSO"	,"002","RA1->RA1_DESC"	,"TJE_DESCCU"	,"P","S","RA1"	,1,"xFilial('RA1')+M->TJE_CURSO"				,"","S"})
	//ษอออออออออออออออป
	//บPREPARANDO SX9 บ
	//ศอออออออออออออออผ
	aAdd(aSX9,{"TA0",,"TJE","TA0_CODLEG","TJE_CODLEG","S","1","N"," ","S","S"})
	
	aAdd(aSX9,{"RA2",,"TJE","RA2_CALEND","TJE_CALEND","S","1","N"," ","S","S"})
Return