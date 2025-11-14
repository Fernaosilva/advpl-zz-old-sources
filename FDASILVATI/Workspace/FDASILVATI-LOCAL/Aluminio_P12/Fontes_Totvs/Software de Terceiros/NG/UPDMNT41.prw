#Include "Protheus.ch"
#Include "UPDMNTCH.ch"

#define UPDVERSAO 1

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNT41
Update para cria็ใo da tabela de famํlia de ocorr๊ncias (TUS) e alteracoes na ST8

@return Nil

@sample
U_UPDMNT41()

@author Jackson Machado
@since 05/02/2012
@version 1.0
/*/
//---------------------------------------------------------------------
User Function UPDMNT41()
	Local cModulo := "MNT" 
	Local bPrepar := {|| fInicio() }
	Local nVersao := UPDVERSAO
	
	NGCriaUpd(cModulo,bPrepar,nVersao)
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} fInicio
Funcao que carrega variaveis para alteracao do dicionario.

@return Nil

@sample
fInicio()

@author Jackson Machado
@since 05/02/2012
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fInicio()
	Local nTamFil	:= If(FindFunction("FwSizeFilial"),FwSizeFilial(),2)
	Local cContSX3  := ""
	Local aArea     := {}
	aSX2      := {}
	aSX3      := {}
	aSIX      := {}
	aHelp     := {}
	aSx3Alter := {}
	aSX6      := {}
	//ษอออออออออออออออป
	//บPREPARANDO SX2 บ
	//ศอออออออออออออออผ 
	aAdd(aSX2, {"TUS",Nil,STR0228,STR0228,STR0228,"E","TUS_FILIAL+TUS_CODOCO+TUS_TIPO+TUS_FAMILI"})//"Famํlia Ocorr๊ncia"###"Famํlia Ocorr๊ncia"###"Famํlia Ocorr๊ncia"
	aAdd(aSX2, {"STN"})
	aAdd(aSX2, {"STZ"})
	
	//ษอออออออออออออออป
	//บPREPARANDO SIX บ
	//ศอออออออออออออออผ
	aAdd(aSix,{"TUS","1","TUS_FILIAL+TUS_CODOCO+TUS_TIPO+TUS_FAMILI",;
				STR0229,;					//"Ocorr๊ncia + Tipo + Famํlia"
				STR0229,;					//"Ocorr๊ncia + Tipo + Famํlia"
				STR0229,"S","   "," ","S"})//"Ocorr๊ncia + Tipo + Famํlia"
	aAdd(aSix,{"TUS","2","TUS_FILIAL+TUS_FAMILI",;
				STR0230,;					//"Famํlia"
				STR0230,;					//"Famํlia"
				STR0230,"S","   "," ","S"})//"Famํlia"
	
	//ษอออออออออออออออป
	//บPREPARANDO SX7 บ
	//ศอออออออออออออออผ			
	aAdd(aSx7,{"TUS_FAMILI","001","ST6->T6_NOME","TUS_NOMFAM","P","S","ST6",1,"xFilial('ST6')+M->TUS_FAMILI","","S"})
	
	//ษอออออออออออออออป
	//บPREPARANDO SX3 บ
	//ศอออออออออออออออผ	
	Aadd(aSX3,{"TUS",Nil,"TUS_FILIAL","C",nTamFil,;	                //Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0005,STR0005,STR0005,;  	                        	//Decimal//Titulo//Titulo SPA//Titulo//"Filial"###"Filial"###"Filial"
			STR0006,STR0006,STR0006,;									//DESC//DESC//DESC//"Filial do Sistema"###"Filial do Sistema"###"Filial do Sistema"
			"@!","",X3_NAOUSADO_RESERV,"",;                          	//Picture//VALID//USADO//RELACAO
			"",1,X3_NAOUSADO_USADO,"","","S",;                         //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","","","","",;	                                        //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	                            //CBOX//CBOX SPA//CBOX ENG
			"",""," ","033"," ","N"," ",; 			                    //PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						                        //ChkSQL,IdxSrv,Idx,Ortogra 
	Aadd(aSX3,{"TUS","02","TUS_CODOCO","C",6,;	                        //Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0231,STR0231,STR0231,;  		                        //Decimal//Titulo//Titulo SPA//Titulo//"Ocorr๊ncia"###"Ocorr๊ncia"###"Ocorr๊ncia"
			STR0232,STR0232,STR0232,;        	                        //Decimal//Titulo//Titulo SPA//Titulo//"C๓digo da Ocorr๊ncia"###"C๓digo da Ocorr๊ncia"###"C๓digo da Ocorr๊ncia"
			"@!","EXISTCPO('ST8',M->TUS_CODOCO)",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"ST8",1,X3_OBRIGAT_RESERV,"","S","S",;  					//F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R",X3_X3OBRIG,"",;	                				//BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                      							//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 		   							//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 					   							//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TUS","03","TUS_TIPO","C",1,;							//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0233,STR0233,STR0233,;  								//Decimal//Titulo//Titulo SPA//Titulo//"Tipo Carac."###"Tipo Carac."###"Tipo Carac."
			STR0234,STR0234,STR0234,;        							//Decimal//Titulo//Titulo SPA//Titulo//"Tipo da Caracterํstica"###"Tipo da Caracterํstica"###"Tipo da Caracterํstica"
			"@!"," ",X3_EMUSO_USADO," ",;				  				//Picture//VALID//USADO//RELACAO
			" ",1,X3_OBRIGAT_RESERV,"","S","S",;  						//F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R",X3_X3OBRIG,"",;	            				    //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   							//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 									//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 												//ChkSQL,IdxSrv,Idx,Ortogra  
	Aadd(aSX3,{"TUS","04","TUS_FAMILI","C",6,;							//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0230,STR0230,STR0230,;  								//Decimal//Titulo//Titulo SPA//Titulo//"Famํlia"###"Famํlia"###"Famํlia"
			STR0235,STR0235,STR0235,;        							//Decimal//Titulo//Titulo SPA//Titulo//"C๓digo da Famํlia"###"C๓digo da Famํlia"###"C๓digo da Famํlia"
			"@!","EXISTCPO('ST6',M->TUS_FAMILI)",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"ST6",1,X3_OBRIGAT_RESERV,"","S","S",;  					//F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R",X3_X3OBRIG,"",;									//BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                 							  	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 									//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 												//ChkSQL,IdxSrv,Idx,Ortogra
	Aadd(aSX3,{"TUS","05","TUS_NOMFAM","C",40,;						//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0081,STR0081,STR0081,;  								//Decimal//Titulo//Titulo SPA//Titulo//"Descri็ใo"###"Descri็ใo"###"Descri็ใo"
			STR0236,STR0236,STR0236,;        							//Decimal//Titulo//Titulo SPA//Titulo//"Descri็ใo da Famํlia"###"Descri็ใo da Famํlia"###"Descri็ใo da Famํlia"
			"@!","",X3_EMUSO_USADO,"IF(INCLUI,' ',POSICIONE( 'ST6', 1, xFilial('ST6') + TUS->TUS_FAMILI, 'T6_NOME') )",;//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","S",; 							//F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","V","","",;	                						//BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   							//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 									//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 												//ChkSQL,IdxSrv,Idx,Ortogra 
	
	//ษออออออออออออออออออออป
	//บPREPARANDO SX3Alter บ
	//ศออออออออออออออออออออผ	 
	cContSX3 := NGSEEKDIC("SX3","TN_CODOCOR",2,"AllTrim(SX3->X3_VALID)")
	If !("MNT125VOC" $ cContSX3)
		aAdd(aSx3Alter,{"STN","TN_CODOCOR","X3_VALID",If(Empty(cContSX3),"MNT125VOC(,.T.)",cContSX3+" .And. MNT125VOC(,.T.)")})
	Endif
	
	cContSX3 := NGSEEKDIC("SX3","TN_CAUSA",2,"AllTrim(SX3->X3_VALID)")
   	If !("MNT125VOC" $ cContSX3)
		aAdd(aSx3Alter,{"STN","TN_CAUSA","X3_VALID",If(Empty(cContSX3),"MNT125VOC(,.T.)",cContSX3+" .And. MNT125VOC(,.T.)")})
	Endif
	
	cContSX3 := NGSEEKDIC("SX3","TN_SOLUCAO",2,"AllTrim(SX3->X3_VALID)")
    If !("MNT125VOC" $ cContSX3)
		aAdd(aSx3Alter,{"STN","TN_SOLUCAO","X3_VALID",If(Empty(cContSX3),"MNT125VOC(,.T.)",cContSX3+" .And. MNT125VOC(,.T.)")})
	Endif
	
	cContSX3 := NGSEEKDIC("SX3","TZ_CAUSA",2,"AllTrim(SX3->X3_VALID)")
	If !("MNT125VOC" $ cContSX3)
		aAdd(aSx3Alter,{"STN","TZ_CAUSA","X3_VALID",If(Empty(cContSX3),"MNT125VOC(,.T.)",cContSX3+" .And. MNT125VOC(,.T.)")})
	Endif
	
	//ษอออออออออออออออป
	//บPREPARANDO SXB บ
	//ศอออออออออออออออผ
	aArea := GetArea()
	dbSelectArea("SXB")
	dbSetOrder(1)
	If dbSeek("ST8   6") .AND. !("MNT125VOC" $ SXB->XB_CONTEM)
		RecLock("SXB",.F.)
		SXB->XB_CONTEM := If(EMPTY(SXB->XB_CONTEM),"MNT125VOC()",AllTrim(SXB->XB_CONTEM)+" .AND. MNT125VOC()")
		MsUnLock("SXB")
	Endif
	
	dbSelectArea("SXB")
	dbSetOrder(1)
	If dbSeek("STN   6") .AND. !("MNT125VOC" $ SXB->XB_CONTEM)
		RecLock("SXB",.F.)
		SXB->XB_CONTEM := If(EMPTY(SXB->XB_CONTEM),"MNT125VOC()",AllTrim(SXB->XB_CONTEM)+" .AND. MNT125VOC()")
		MsUnLock("SXB")
	Endif
	
	dbSelectArea("SXB")
	dbSetOrder(1)
	If dbSeek("STV   6") .AND. !("MNT125VOC" $ SXB->XB_CONTEM)
		RecLock("SXB",.F.)
		SXB->XB_CONTEM := If(EMPTY(SXB->XB_CONTEM),"MNT125VOC()",AllTrim(SXB->XB_CONTEM)+" .AND. MNT125VOC()")
		MsUnLock("SXB")
	Endif
	
	dbSelectArea("SXB")
	dbSetOrder(1)
	If dbSeek("NGTQ5 6") .AND. !("MNT125VOC" $ SXB->XB_CONTEM)
		RecLock("SXB",.F.)
		SXB->XB_CONTEM := If(EMPTY(SXB->XB_CONTEM),"MNT125VOC('TQ5')",AllTrim(SXB->XB_CONTEM)+" .AND. MNT125VOC('TQ5')")
		MsUnLock("SXB")
	Endif		 
	RestArea(aArea)
	
	//ษอออออออออออออออป
	//บPREPARANDO SX9 บ
	//ศอออออออออออออออผ		
	aADD(aSX9,   {"ST6","   ","TUS","T6_CODFAMI","TUS_FAMILI","S","1","N"," ","S","S"}) 
	aADD(aSX9,   {"ST8","   ","TUS","T8_CODOCOR+T8_TIPO" ,"TUS_CODOCO+TUS_TIPO","S","1","N"," ","S","S"})
	aArea := GetArea()
	dbSelectArea("SX9") 
	dbSetOrder(2)
	If dbSeek("TQ5ST8")
		While !Eof() .AND. SX9->X9_CDOM == "TQ5" .AND. SX9->X9_DOM == "ST8"
		    If AllTrim(SX9->X9_EXPCDOM) == "TQ5_CODOCO"
			    RecLock("SX9",.F.)
			    SX9->(dbDelete())
			    MsUnLock("SX9")
			Endif
			SX9->(dbSkip())
		End
	Endif
	RestArea(aArea)
	//ษอออออออออออออออป
	//บPREPARANDO HELPบ
	//ศอออออออออออออออผ	
	aAdd(aHelp,{ "TUS_FILIAL" , STR0237 })//"Informe a Filial da Famํlia da Ocorr๊ncia."
	aAdd(aHelp,{ "TUS_CODOCO" , STR0238 })//"Informe o C๓digo da Ocorr๊ncia."
	aAdd(aHelp,{ "TUS_TIPO"   , STR0239 })//"Informe o Tipo da Ocorr๊ncia."
	aAdd(aHelp,{ "TUS_FAMILI" , STR0240 })//"Informe a Famํlia da Ocorr๊ncia."
	aAdd(aHelp,{ "TUS_NOMFAM" , STR0241 })//"Informe o Nome da Famํlia do Ocorr๊ncia."
Return