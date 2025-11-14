#Include "Protheus.ch"
#INCLUDE "UPDNGCH.CH"
#define UPDVERSAO 3

#define X3_USADO_EMUSO "€€€€€€€€€€€€€€ "
#define X3_USADO_NAOUSADO "€€€€€€€€€€€€€€€" 

#define X3_RESERV_NAOUSADO "€€"
#define X3_RESERV_USADO "þÀ"
#define X3_RESERV_OBRIGAT 'A€'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ UPDMDT19 ³ Autor ³Taina A. Cardoso       ³ Data ³04/11/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Update que cria novos campos na tabela  (TMI)               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAMDT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDMDT19()
	Local cModulo := "MDT" 
	Local bPrepar := {|| fMDT19INI() }
	Local nVersao := UPDVERSAO
	Local bFinish := {|| fMDT19FIM() }
	
	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fMDT19INI ³Autor ³Taina A. Cardoso       ³ Data ³05/11/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao que carrega variaveis para alteracao do dicionario.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³UPDMDT19                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fMDT19INI()	


	
	aSX2		 := {}
	aSX3 		 := {}
	aSIX 		 := {}
	aHelp		 := {}
	aSx3Alter := {}
	aSX3 		 := {}
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX2 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼

	aAdd (aSX2, {"TMH",Nil,Nil,Nil,Nil,Nil})	
	aAdd (aSX2, {"TMI",Nil,Nil,Nil,Nil,Nil,"TMI_FILIAL+TMI_NUMFIC+TMI_QUESTI+DTOS(TMI_DTREAL)+TMI_QUESTA+TMI_RESPOS"})	
	aAdd (aSX2, {"TM0",Nil,Nil,Nil,Nil,Nil,Nil})
	aAdd (aSX2, {"TK0",Nil,STR0603,STR0603,STR0603,"E","TK0_FILIAL+TK0_CODGRU"}) // "GRUPO DE PERGUNTAS"###"GRUPO DE PERGUNTAS"###"GRUPO DE PERGUNTAS"
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SIX º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	        
	aAdd(aSix,{"TMH","4","TMH_FILIAL+TMH_QUESTI+TMH_ORDEM","Codigo + Ordem","Codigo + Ordem","Codigo + Ordem","S","S"})
	aAdd(aSix,{"TMI","3","TMI_FILIAL+TMI_NUMFIC+TMI_QUESTI+DTOS(TMI_DTREAL)+TMI_QUESTA+TMI_RESPOS","Codigo + Ordem","Codigo + Ordem","Codigo + Ordem","S","S"})
	aAdd(aSix,{"TK0","1","TK0_FILIAL+TK0_CODGRU",;
				STR0604,; // "Grupo de Pergunta"
				STR0604,; // "Grupo de Pergunta"
				STR0604,"S","   "," ","S"}) // "Grupo de Pergunta"
	
	aAdd(aSix,{"TK0","2","TK0_FILIAL+TK0_DESCRI",;
				STR0111,; // "Descricao"
				STR0111,; // "Descricao"
				STR0111,"S","   "," ","S"}) // "Descricao"

	nITP2 := NGRETORDEM("TMH","TMH_FILIAL+TMH_CODGRU",.T.)
	cPxITP2 := ""
	If nITP2 == 0
		cPxITP2 := NGSIXPROXORD("TMH") //Proximo codigo do indice
		aAdd(aSix,{"TMH",cPxITP2,"TMH_FILIAL+TMH_CODGRU",;
					STR0604,; // "Grupo de Pergunta"
					STR0604,; // "Grupo de Pergunta"
					STR0604,"S","   "," ","S"}) // "Grupo de Pergunta"
	Endif
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX3 Alter º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	
	***************************************************
	// -- Alteracao do SX3
	***************************************************
	aSX3Alter := {}	
	aAdd(aSx3Alter,{"TMI","TMI_DESRES","X3_INIBRW","MDT145IBRW()"})
	aAdd(aSx3Alter,{"TMI","TMI_DESRES","X3_TAMANHO",30})
	aAdd(aSx3Alter,{"TMI","TMI_RESPOS","X3_RELACAO"," "})
	aAdd(aSx3Alter,{"TMI","TMI_RESPOS","X3_WHEN","fChgGD145()"})
	aAdd(aSx3Alter,{"TMH","TMH_COMBO" ,"X3_WHEN","MDT55WBOX(1)"})
	aAdd(aSx3Alter,{"TMH","TMH_COMBO" ,"X3_RELACAO"," "})	
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX3 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼

	aAdd(aSX3,{	"TMH",Nil,"TMH_CODGRU","C",3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						STR0606,STR0606,STR0606,; //Tit. Port.,Tit.Esp.,Tit.Ing. ***** "Grupo Perg."###"Grupo Perg."###"Grupo Perg."
						STR0605,STR0605,STR0605,; //Tit. Port.,Tit.Esp.,Tit.Ing. ***** "Grupo Pergunta"###"Grupo Pergunta"###"Grupo Pergunta"
						"@!",;//Picture
						"If(Empty(M->TMH_CODGRU),.T.,ExistCpo('TK0',M->TMH_CODGRU))",;//Valid
						X3_USADO_EMUSO,;//Usado
						"",;//Relacao
						"TK0",0,X3_RESERV_USADO,"","",;//F3,Nivel,Reserv,Check,Trigger
						"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
						"",;	//VldUser
						"","","",;//Box Port.,Box Esp.,Box Ing.
						"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
						"","","","","",""}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	"TMH",Nil,"TMH_COMBO","C",250,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						STR0607,STR0607,STR0607,; //Tit. Port.,Tit.Esp.,Tit.Ing. ***** "Editar Opc."###"Editar Opc."###"Editar Opc."
						STR0608,STR0608,STR0608,; //Tit. Port.,Tit.Esp.,Tit.Ing. ***** "Editar Opcoes"###"Editar Opcoes"###"Editar Opcoes"
						"",;//Picture
						"",;//Valid
						X3_USADO_EMUSO,;//Usado
						'',;//Relacao
						"",0,X3_RESERV_USADO,"","",;//F3,Nivel,Reserv,Check,Trigger
						"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
						"",;	//VldUser
						"","","",;//Box Port.,Box Esp.,Box Ing.
						"","MDT55WBOX(1)","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
						"","","","","",""}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	cBoxTM0 := STR0609 // "0=Não é portador de deficiência;1=Fisica;2=Auditiva;3=Visual;4=Mental;5=Multipla;6=Reabilitado"
	aAdd(aSX3,{	"TM0",Nil,"TM0_TIPDEF","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						STR0610,STR0610,STR0610,; //Tit. Port.,Tit.Esp.,Tit.Ing. ***** "Tp.Deficien."###"Tp.Deficien."###"Tp.Deficien."
						STR0611,STR0611,STR0611,; //Tit. Port.,Tit.Esp.,Tit.Ing. ***** "Tipo Deficiencia"###"Tipo Deficiencia"###"Tipo Deficiencia"
						"@!",;//Picture
						"",;//Valid
						X3_USADO_EMUSO,;//Usado
						"'0'",;//Relacao
						"",0,X3_RESERV_USADO,"","",;//F3,Nivel,Reserv,Check,Trigger
						"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
						"",;	//VldUser
						cBoxTM0,cBoxTM0,cBoxTM0,;//Box Port.,Box Esp.,Box Ing.
						"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
						"","","","","",""}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	Aadd(aSX3,{"TK0","01","TK0_FILIAL","C",2,;//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0123,STR0123,STR0123,;  	//Decimal//Titulo//Titulo SPA//Titulo ***** "Filial"###"Filial"###"Filial"
			STR0123,STR0123,STR0123,;        //Decimal//Titulo//Titulo SPA//Titulo ***** "Filial"###"Filial"###"Filial"
			"@!","",X3_NAOUSADO_RESERV," ",;  				//Picture//VALID//USADO//RELACAO
			"",1,X3_NAOUSADO_USADO,"","","S",;            //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N"," "," ","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra

	Aadd(aSX3,{"TK0","02","TK0_CODGRU","C",3,; 	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0612,STR0612,STR0612,; //Decimal//Titulo//Titulo SPA//Titulo ENG ***** "Codigo Grupo"###"Codigo Grupo"###"Codigo Grupo"
			STR0612,STR0612,STR0612,; //Decimal//Titulo//Titulo SPA//Titulo ENG ***** "Codigo Grupo"###"Codigo Grupo"###"Codigo Grupo"
			"@!","ExistChav('TK0',M->TK0_CODGRU)",X3_EMUSO_USADO,"",;//Picture//VALID//USADO//RELACAO
			" ",1,X3_USADO_RESERV,"","","S",;            //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","",""," ","","N","",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra

 	Aadd(aSX3,{"TK0","03","TK0_DESCRI","C",40,; 	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0111,STR0111,STR0111,;  //Decimal//Titulo//Titulo SPA//Titulo ENG **** "Descricao"###"Descricao"###"Descricao"
			STR0111,STR0111,STR0111,;  //Decimal//Titulo//Titulo SPA//Titulo ENG **** "Descricao"###"Descricao"###"Descricao"
			"@!","",X3_EMUSO_USADO," ",;  				//Picture//VALID//USADO//RELACAO
			"",1,X3_OBRIGATORIO,"","","S",;            //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N","",;			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
 
	       
	aAdd(aSX3,{	'TMH',Nil,'TMH_ORDEM','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0113,STR0113,STR0113,; //Tit. Port.,Tit.Esp.,Tit.Ing.##"Ordem"##"Ordem"##"Ordem"
				STR0113,STR0113,STR0113,;//Desc. Port.,Desc.Esp.,Desc.Ing.##"Ordem"##"Ordem"##"Ordem"
				'999999',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				' ','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	cBox := STR0749	 //"1=Opção Exclusiva;2=Várias Opções"	
	aAdd(aSX3,{	'TMH',Nil,'TMH_TPLIST','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0750,STR0750,STR0750,; //Tit. Port.,Tit.Esp.,Tit.Ing.##"Tipo Respost"##"Tipo Respost"##"Tipo Respost" 
				STR0750,STR0750,STR0750,;//Desc. Port.,Desc.Esp.,Desc.Ing.##"Tipo Respost"##"Tipo Respost"##"Tipo Respost" 
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'"1"',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				' ','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				cBox,cBox,cBox,;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	cBox := STR0751 //"1=Sim;2=Não"
	aAdd(aSX3,{	'TMH',Nil,'TMH_ONMEMO','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0752,STR0752,STR0752,; //Tit. Port.,Tit.Esp.,Tit.Ing. ##"Campo Obs."##"Campo Obs."##"Campo Obs."
				STR0752,STR0752,STR0752,;//Desc. Port.,Desc.Esp.,Desc.Ing.##"Campo Obs."##"Campo Obs."##"Campo Obs."
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'"2"',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				' ','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				cBox,cBox,cBox,;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra 

	aAdd(aSX3,{	'TMH',Nil,'TMH_COMBO2','C',250,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0753,STR0753,STR0753,; //Tit. Port.,Tit.Esp.,Tit.Ing. ##"Cont. Lista"##"Cont. Lista"##"Cont. Lista"
				STR0753,STR0753,STR0753,;//Desc. Port.,Desc.Esp.,Desc.Ing.##"Cont. Lista"##"Cont. Lista"##"Cont. Lista"
				'',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				' ','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','MDT55WBOX(2)','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra									
                             
	aAdd(aSX3,{	'TMH',Nil,'TMH_NOMGRU','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0754,STR0754,STR0754,; //Tit. Port.,Tit.Esp.,Tit.Ing. ##"Nome Grupo"##"Nome Grupo"##"Nome Grupo"
				STR0754,STR0754,STR0754,;//Desc. Port.,Desc.Esp.,Desc.Ing.##"Nome Grupo"##"Nome Grupo"##"Nome Grupo"
				'@!',;//Picture  
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				' ','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	aAdd(aSX3,{	'TMH',Nil,'TMH_DEFAUL','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0784,STR0784,STR0784,; //Tit. Port.,Tit.Esp.,Tit.Ing. ##"Default"##"Default"##"Default"
				STR0784,STR0784,STR0784,;//Desc. Port.,Desc.Esp.,Desc.Ing.##"Default"##"Default"##"Default"
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				' ','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra				 
								

aAdd(aSX3,{	'TMI',Nil,'TMI_DESCRI','M',10,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0111,STR0111,STR0111,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				STR0111,STR0111,STR0111,; //Desc. Port.,Desc.Esp.,Desc.Ing.
				'',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				' ','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SXB º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aADD(aSXB,{"TK0   ","1","01","DB",STR0605		,STR0605		,STR0605		,"TK0"				}) // "Grupo Pergunta"
	aADD(aSXB,{"TK0   ","2","01","01",STR0116		,STR0116		,STR0116		,"  "					}) // "Codigo"
	aADD(aSXB,{"TK0   ","2","02","02",STR0111		,STR0111		,STR0111		,"  "					}) // "Descricao"
	aADD(aSXB,{"TK0   ","3","01","01",STR0337		,STR0337		,STR0337		,"01"					}) // "Cadastra Novo"
	aADD(aSXB,{"TK0   ","4","01","01",STR0116		,STR0116		,STR0116		,"TK0_CODGRU"		}) // "Codigo"
	aADD(aSXB,{"TK0   ","4","01","02",STR0111		,STR0111		,STR0111		,"TK0_DESCRI"	 	}) // "Descricao"
	aADD(aSXB,{"TK0   ","4","02","01",STR0111	   ,STR0111	   ,STR0111	   ,"TK0_DESCRI"	 	}) // "Descricao"
	aADD(aSXB,{"TK0   ","4","02","02",STR0116		,STR0116		,STR0116		,"TK0_CODGRU"		}) // "Codigo"
	aADD(aSXB,{"TK0   ","5","01"," " ," "	      ," "	      ," "	      ,"TK0->TK0_CODGRU"})
		
	//Help de campos
	aAdd(aHelp,{"TMH_CODGRU",STR0613,,," "}) // "Codigo do Grupo de Pergunta."
	aAdd(aHelp,{"TMH_COMBO" ,STR0614,,," "}) // "Lista de Opções das respostas para a pergunta."
	aAdd(aHelp,{"TMH_COMBO2",STR0614,,," "}) // "Lista de Opções das respostas para a pergunta."
	aAdd(aHelp,{"TMH_DEFAUL",STR0780,,," "}) // "Mostra qual opção vai ser o default da resposta."	
	aAdd(aHelp,{"TMH_ONMEMO",STR0781,,," "}) // "Observação para a Resposta,1=Sim,2=Não"
	aAdd(aHelp,{"TMI_DESCRI",STR0782,,," "}) // "Descrição da resposta"
	aAdd(aHelp,{"TMH_TPLIST",STR0783,,," "}) // "Tipo da resposta, unica ou varias opções."
	aAdd(aHelp,{"TK0_FILIAL",STR0107,,," "}) // "Filial do Sistema"
	aAdd(aHelp,{"TK0_CODGRU",STR0613,,," "}) // "Codigo do Grupo de Pergunta."
	aAdd(aHelp,{"TK0_DESCRI",STR0615,,," "}) // "Descricao do Grupo de Pergunta."
	aAdd(aHelp,{"TM0_TIPDEF",STR0616,,," "}) // "Informe o tipo de deficiência física do funcionário."
     
Return 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³fMDT19FIM ºAutor  ³Taina A. Cardoso    º Data ³  17/11/2010 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Define as mudancas a serem apos o termino do update.       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAMDT                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fMDT19FIM()

dbSelectArea("TMH")
dbSetOrder(1)
dbGoTop()
While !Eof()
	If Empty(TMH->TMH_TPLIST) .Or.Empty(TMH->TMH_COMBO) .Or. Empty(TMH->TMH_ONMEMO)
		RecLock("TMH",.F.)
		TMH->TMH_COMBO  := "1=Sim;2=Não"
		TMH->TMH_TPLIST := "1"
		TMH->TMH_ONMEMO := "2"
		TMH->TMH_DEFAUL := "1"
		TMH->(MsUnlock())
	EndIf
	dbSelectArea("TMH")
	dbSkip()			
End	
Return .T.