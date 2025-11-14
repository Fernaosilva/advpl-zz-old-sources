#Include 'Protheus.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TMS11R177 ³Autor  ³ Katia Bianchi         ³Data  ³ 14.01.15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³  -  Permisso Transporte Internacional                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaTMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R177()

	Local aRet := {{},{},{},{},{},{},{},{},{}}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ESTRUTURA DO ARRAY aRET:                                             ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ aRet[01] - Array com os dados SX2                                    ³
//³ aRet[02] - Array com os dados SIX                                    ³
//³ aRet[03] - Array com os dados SX3                                    ³
//³ aRet[04] - Array com os dados SX5                                    ³
//³ aRet[05] - Array com os dados SX7                                    ³
//³ aRet[06] - Array com os dados SXA                                    ³
//³ aRet[07] - Array com os dados SXB                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	aRet[1] := TMS177SX2()
	aRet[2] := TMS177SIX()
	aRet[3] := TMS177SX3()
	aRet[4] := TMS177SX5()
    
Return( aRet )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS11R177Des      ³ Katia Bianchi         ³Data  ³ 14.06.15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a Descricao do Update                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R177Des()
	Local aRet    := {}
//-----------------------------------------------------------------------------------------------	
/*
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ESTRUTURA DO ARRAY aRET:                                             ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ aRet[01] - (C) Nome da Function                                      ³
//³ aRet[02] - (C) Descritivo do Update                                  ³
//³ aRet[03] - (L) Situacao para determinar se o Update ja foi executado ³
//³ aRet[04] - (C) Numero do Chamado / Numero do BOPS                    ³
//³ aRet[05] - (C) Boletim tecnico publicado no FTP (Nome do Arquivo)    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/
	SX3->(DbSetOrder(1)) //X3_CAMPO
	SX3->(dbSeek("DI0"))

	AAdd( aRet, 'TMS11R177' )
	AAdd( aRet, 'Atualização para permitir mais de um permisso por filial' )
	AAdd( aRet, AliasIndic("DI0") .And. DI0->(FieldPos('DI0_PAIS')) > 0 )
	AAdd( aRet, 'TRJTQ0' )
	AAdd( aRet, '' )
	
Return( aRet )

//------------------------------------------------------------------------------------------------------------
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TMS177SX3 ³ Autor ³ Katia Bianchi         ³Data  ³ 14.01.15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna os dados para atualizacao do SX3                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS177SX3()

	Local aSX3      := {}
	Local cOrdem    := ""
	Local cOrdemOld := ""

	
	SX3->(DbSetOrder(1))
	SX3->(MsSeek("DI0"+"z",.T.))
	SX3->(dbSkip(-1))
	If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DI0"
		cOrdemOld  := SX3->X3_ORDEM
	EndIf
	cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld	//Guarda o Ultima ordem
	
	//Inclusao do campo DI0_PAIS
	SX3->(DbSetOrder(2))
	If SX3->(DbSeek("A1_PAIS"))        //-- Remove Valid
		Aadd(aSX3,{	"DI0",;	   //Arquivo
		SX3->X3_ORDEM,;					   //Ordem
		"DI0_PAIS",;						   //Campo
		SX3->X3_TIPO,;					   //Tipo
		SX3->X3_TAMANHO,;								       //Tamanho
		SX3->X3_DECIMAL,;					   	//Decimal
		SX3->X3_TITULO,;					    //Titulo
		SX3->X3_TITSPA,;					   //Titulo SPA
		SX3->X3_TITENG,;					   //Titulo ENG
		SX3->X3_DESCRIC,;	                 //Descricao
		SX3->X3_DESCSPA,;	                 //Descricao SPA
		SX3->X3_DESCENG,;	                 //Descricao ENG
		SX3->X3_PICTURE,;					   //Picture
		"Vazio() .or. ExistCpo('SYA',M->DI0_PAIS)",;				      	//VALID
		SX3->X3_USADO,;			        	  //USADO
		SX3->X3_RELACAO,;					   //RELACAO
		SX3->X3_F3,;   						   //F3
		SX3->X3_NIVEL,;		   			     	//NIVEL
		'‡€',;				      //RESERV
		SX3->X3_CHECK,;							//CHECK
		SX3->X3_TRIGGER,;						//TRIGGER
		SX3->X3_PROPRI,;					   //PROPRI
		'S',;					 				  //BROWSE
		SX3->X3_VISUAL,;					   //VISUAL
		SX3->X3_CONTEXT,;					   //CONTEXT
		SX3->X3_OBRIGAT,;					   //OBRIGAT
		SX3->X3_VLDUSER,;					   //VLDUSER
		SX3->X3_CBOX,;     		 			   //CBOX
		SX3->X3_CBOXSPA,;					   //CBOX SPA
		SX3->X3_CBOXENG,;		 		  	   //CBOX ENG
		SX3->X3_PICTVAR,;					   //PICTVAR
		SX3->X3_WHEN,;						   //WHEN
		SX3->X3_INIBRW,;					   //INIBRW
		SX3->X3_GRPSXG,;								   //SXG
		SX3->X3_FOLDER,;					   //FOLDER
		SX3->X3_PYME})					   //PYME
		
		cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
		cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem    := cOrdemOld		//Guarda o Ultima ordem		
	Endif
	
	//Inclusao do campo DI0_SERIE
	SX3->(DbSetOrder(2))
	If SX3->(DbSeek("DUI_SERIE"))     //-- Remove Valid
		Aadd(aSX3,{	"DI0",;							//Arquivo
		SX3->X3_ORDEM,;						//Ordem
		"DI0_SERIE",;					//Campo
		SX3->X3_TIPO,;							//Tipo
		SX3->X3_TAMANHO,;								//Tamanho
		SX3->X3_DECIMAL,;					   			//Decimal
		SX3->X3_TITULO,;					//Titulo
		SX3->X3_TITSPA,;					//Titulo SPA
		SX3->X3_TITENG,;					//Titulo ENG
		SX3->X3_DESCRIC,;	    //Descricao
		SX3->X3_DESCSPA,;	    //Descricao SPA
		SX3->X3_DESCENG,;	    //Descricao ENG
		SX3->X3_PICTURE,;					  		//Picture
		'TmsAI05Valid(M->DI0_SERIE)',;				//VALID
		SX3->X3_USADO,;			//USADO
		SX3->X3_RELACAO,;							//RELACAO
		SX3->X3_F3,;   							//F3
		SX3->X3_NIVEL,;		   						//NIVEL
		'‡€',;				   								 //RESERV
		SX3->X3_CHECK,;									//CHECK
		SX3->X3_TRIGGER,;									//TRIGGER
		SX3->X3_PROPRI,;									//PROPRI
		SX3->X3_BROWSE,;									//BROWSE
		SX3->X3_VISUAL,;									//VISUAL
		SX3->X3_CONTEXT,;									//CONTEXT
		SX3->X3_OBRIGAT,;									//OBRIGAT
		SX3->X3_VLDUSER,;									//VLDUSER
		SX3->X3_CBOX,;     	 					//CBOX
		SX3->X3_CBOXSPA,;							//CBOX SPA
		SX3->X3_CBOXENG,;		 		  			       //CBOX ENG
		SX3->X3_PICTVAR,;									//PICTVAR
		SX3->X3_WHEN,;									//WHEN
		SX3->X3_INIBRW,;									//INIBRW
		SX3->X3_GRPSXG,;									       //SXG
		SX3->X3_FOLDER,;									//FOLDER
		SX3->X3_PYME})									//PYME
	Endif
	
	//Alteração do campo DI0_NUMPER
	SX3->(DbSetOrder(2))
	If SX3->(DbSeek("DI0_NUMPER"))     //-- Remove Valid
		Aadd(aSX3,{	SX3->X3_ARQUIVO,;							//Arquivo
		SX3->X3_ORDEM,;						//Ordem
		SX3->X3_CAMPO,;					//Campo
		SX3->X3_TIPO,;							//Tipo
		4,;								//Tamanho
		SX3->X3_DECIMAL,;					   			//Decimal
		SX3->X3_TITULO,;					//Titulo
		SX3->X3_TITSPA,;					//Titulo SPA
		SX3->X3_TITENG,;					//Titulo ENG
		SX3->X3_DESCRIC,;	    //Descricao
		SX3->X3_DESCSPA,;	    //Descricao SPA
		SX3->X3_DESCENG,;	    //Descricao ENG
		'9999',;					  		//Picture
		SX3->X3_VALID,;				//VALID
		SX3->X3_USADO,;			//USADO
		SX3->X3_RELACAO,;							//RELACAO
		SX3->X3_F3,;   							//F3
		SX3->X3_NIVEL,;		   						//NIVEL
		SX3->X3_RESERV,;				    //RESERV
		SX3->X3_CHECK,;									//CHECK
		SX3->X3_TRIGGER,;									//TRIGGER
		SX3->X3_PROPRI,;									//PROPRI
		SX3->X3_BROWSE,;									//BROWSE
		SX3->X3_VISUAL,;									//VISUAL
		SX3->X3_CONTEXT,;									//CONTEXT
		SX3->X3_OBRIGAT,;									//OBRIGAT
		SX3->X3_VLDUSER,;									//VLDUSER
		SX3->X3_CBOX,;     	 					//CBOX
		SX3->X3_CBOXSPA,;							//CBOX SPA
		SX3->X3_CBOXENG,;		 		  			//CBOX ENG
		SX3->X3_PICTVAR,;									//PICTVAR
		SX3->X3_WHEN,;									//WHEN
		SX3->X3_INIBRW,;									//INIBRW
		SX3->X3_GRPSXG,;									//SXG
		SX3->X3_FOLDER,;									//FOLDER
		SX3->X3_PYME})									//PYME
	Endif
	
	//Alteração do campo DI0_NUMPER
	SX3->(DbSetOrder(2))
	If SX3->(DbSeek("DII_NUMMIC"))     //-- Remove Valid
		Aadd(aSX3,{	SX3->X3_ARQUIVO,;							//Arquivo
		SX3->X3_ORDEM,;						//Ordem
		SX3->X3_CAMPO,;					//Campo
		SX3->X3_TIPO,;							//Tipo
		SX3->X3_TAMANHO,;								//Tamanho
		SX3->X3_DECIMAL,;					   			//Decimal
		SX3->X3_TITULO,;					//Titulo
		SX3->X3_TITSPA,;					//Titulo SPA
		SX3->X3_TITENG,;					//Titulo ENG
		SX3->X3_DESCRIC,;	    //Descricao
		SX3->X3_DESCSPA,;	    //Descricao SPA
		SX3->X3_DESCENG,;	    //Descricao ENG
		'@R XX.XXXX.XXXXX',;					  		//Picture
		SX3->X3_VALID,;				//VALID
		SX3->X3_USADO,;			//USADO
		SX3->X3_RELACAO,;							//RELACAO
		SX3->X3_F3,;   							//F3
		SX3->X3_NIVEL,;		   						//NIVEL
		SX3->X3_RESERV,;				    //RESERV
		SX3->X3_CHECK,;									//CHECK
		SX3->X3_TRIGGER,;									//TRIGGER
		SX3->X3_PROPRI,;									//PROPRI
		SX3->X3_BROWSE,;									//BROWSE
		SX3->X3_VISUAL,;									//VISUAL
		SX3->X3_CONTEXT,;									//CONTEXT
		SX3->X3_OBRIGAT,;									//OBRIGAT
		SX3->X3_VLDUSER,;									//VLDUSER
		SX3->X3_CBOX,;     	 					//CBOX
		SX3->X3_CBOXSPA,;							//CBOX SPA
		SX3->X3_CBOXENG,;		 		  			//CBOX ENG
		SX3->X3_PICTVAR,;									//PICTVAR
		SX3->X3_WHEN,;									//WHEN
		SX3->X3_INIBRW,;									//INIBRW
		SX3->X3_GRPSXG,;									//SXG
		SX3->X3_FOLDER,;									//FOLDER
		SX3->X3_PYME})									//PYME
	Endif
	
		//Alteração do campo DI0_NUMPER
	SX3->(DbSetOrder(2))
	If SX3->(DbSeek("DID_NUMMIC"))     //-- Remove Valid
		Aadd(aSX3,{	SX3->X3_ARQUIVO,;							//Arquivo
		SX3->X3_ORDEM,;						//Ordem
		SX3->X3_CAMPO,;					//Campo
		SX3->X3_TIPO,;							//Tipo
		SX3->X3_TAMANHO,;								//Tamanho
		SX3->X3_DECIMAL,;					   			//Decimal
		SX3->X3_TITULO,;					//Titulo
		SX3->X3_TITSPA,;					//Titulo SPA
		SX3->X3_TITENG,;					//Titulo ENG
		SX3->X3_DESCRIC,;	    //Descricao
		SX3->X3_DESCSPA,;	    //Descricao SPA
		SX3->X3_DESCENG,;	    //Descricao ENG
		'@R XX.XXXX.XXXXX',;					  		//Picture
		SX3->X3_VALID,;				//VALID
		SX3->X3_USADO,;			//USADO
		SX3->X3_RELACAO,;							//RELACAO
		SX3->X3_F3,;   							//F3
		SX3->X3_NIVEL,;		   						//NIVEL
		SX3->X3_RESERV,;				    //RESERV
		SX3->X3_CHECK,;									//CHECK
		SX3->X3_TRIGGER,;									//TRIGGER
		SX3->X3_PROPRI,;									//PROPRI
		SX3->X3_BROWSE,;									//BROWSE
		SX3->X3_VISUAL,;									//VISUAL
		SX3->X3_CONTEXT,;									//CONTEXT
		SX3->X3_OBRIGAT,;									//OBRIGAT
		SX3->X3_VLDUSER,;									//VLDUSER
		SX3->X3_CBOX,;     	 					//CBOX
		SX3->X3_CBOXSPA,;							//CBOX SPA
		SX3->X3_CBOXENG,;		 		  			//CBOX ENG
		SX3->X3_PICTVAR,;									//PICTVAR
		SX3->X3_WHEN,;									//WHEN
		SX3->X3_INIBRW,;									//INIBRW
		SX3->X3_GRPSXG,;									//SXG
		SX3->X3_FOLDER,;									//FOLDER
		SX3->X3_PYME})									//PYME
	Endif
	
		//Alteração do campo DI0_NUMPER
	SX3->(DbSetOrder(2))
	If SX3->(DbSeek("DIJ_NUMMIC"))     //-- Remove Valid
		Aadd(aSX3,{	SX3->X3_ARQUIVO,;							//Arquivo
		SX3->X3_ORDEM,;						//Ordem
		SX3->X3_CAMPO,;					//Campo
		SX3->X3_TIPO,;							//Tipo
		SX3->X3_TAMANHO,;								//Tamanho
		SX3->X3_DECIMAL,;					   			//Decimal
		SX3->X3_TITULO,;					//Titulo
		SX3->X3_TITSPA,;					//Titulo SPA
		SX3->X3_TITENG,;					//Titulo ENG
		SX3->X3_DESCRIC,;	    //Descricao
		SX3->X3_DESCSPA,;	    //Descricao SPA
		SX3->X3_DESCENG,;	    //Descricao ENG
		'@R XX.XXXX.XXXXX',;					  		//Picture
		SX3->X3_VALID,;				//VALID
		SX3->X3_USADO,;			//USADO
		SX3->X3_RELACAO,;							//RELACAO
		SX3->X3_F3,;   							//F3
		SX3->X3_NIVEL,;		   						//NIVEL
		SX3->X3_RESERV,;				    //RESERV
		SX3->X3_CHECK,;									//CHECK
		SX3->X3_TRIGGER,;									//TRIGGER
		SX3->X3_PROPRI,;									//PROPRI
		SX3->X3_BROWSE,;									//BROWSE
		SX3->X3_VISUAL,;									//VISUAL
		SX3->X3_CONTEXT,;									//CONTEXT
		SX3->X3_OBRIGAT,;									//OBRIGAT
		SX3->X3_VLDUSER,;									//VLDUSER
		SX3->X3_CBOX,;     	 					//CBOX
		SX3->X3_CBOXSPA,;							//CBOX SPA
		SX3->X3_CBOXENG,;		 		  			//CBOX ENG
		SX3->X3_PICTVAR,;									//PICTVAR
		SX3->X3_WHEN,;									//WHEN
		SX3->X3_INIBRW,;									//INIBRW
		SX3->X3_GRPSXG,;									//SXG
		SX3->X3_FOLDER,;									//FOLDER
		SX3->X3_PYME})									//PYME
	Endif
	
	SX3->(DbSetOrder(1))
	SX3->(MsSeek("DT6"+"z",.T.))
	SX3->(dbSkip(-1))
	If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DT6"
		cOrdemOld  := SX3->X3_ORDEM
	EndIf
	cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld	//Guarda o Ultima ordem

	//Inclusão do campo DT6_NUMPER
	SX3->(DbSetOrder(2))
	If SX3->(DbSeek("DI0_NUMPER"))     //-- Remove Valid
		Aadd(aSX3,{	"DT6",;							//Arquivo
		SX3->X3_ORDEM,;						//Ordem
		"DT6_NUMPER",;					//Campo
		SX3->X3_TIPO,;							//Tipo
		4,;								//Tamanho
		SX3->X3_DECIMAL,;					   			//Decimal
		SX3->X3_TITULO,;					//Titulo
		SX3->X3_TITSPA,;					//Titulo SPA
		SX3->X3_TITENG,;					//Titulo ENG
		SX3->X3_DESCRIC,;	    //Descricao
		SX3->X3_DESCSPA,;	    //Descricao SPA
		SX3->X3_DESCENG,;	    //Descricao ENG
		'9999',;					  		//Picture
		'',;				//VALID
		SX3->X3_USADO,;			//USADO
		SX3->X3_RELACAO,;							//RELACAO
		SX3->X3_F3,;   							//F3
		SX3->X3_NIVEL,;		   						//NIVEL
		'†A',;				    //RESERV
		SX3->X3_CHECK,;									//CHECK
		SX3->X3_TRIGGER,;									//TRIGGER
		SX3->X3_PROPRI,;									//PROPRI
		SX3->X3_BROWSE,;									//BROWSE
		SX3->X3_VISUAL,;									//VISUAL
		SX3->X3_CONTEXT,;									//CONTEXT
		SX3->X3_OBRIGAT,;									//OBRIGAT
		SX3->X3_VLDUSER,;									//VLDUSER
		SX3->X3_CBOX,;     	 					//CBOX
		SX3->X3_CBOXSPA,;							//CBOX SPA
		SX3->X3_CBOXENG,;		 		  			//CBOX ENG
		SX3->X3_PICTVAR,;									//PICTVAR
		SX3->X3_WHEN,;									//WHEN
		SX3->X3_INIBRW,;									//INIBRW
		SX3->X3_GRPSXG,;									//SXG
		SX3->X3_FOLDER,;									//FOLDER
		SX3->X3_PYME})									//PYME
	Endif
Return(aSX3)
//------------------------------------------------------------------------------------------------------------
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS177SIX ³ Autor ³ Katia Bianchi         ³ Data ³ 14/01/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Indice utilizando lote na DTX, DUD, DYN                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS177SIX()
	Local aSIX := {}

	dbSelectArea("SIX")

	If SIX->(MsSeek("DI01"))
		Aadd(aSIX , { SIX->INDICE,;
			SIX->ORDEM , ;
			"DI0_FILIAL+DI0_FILORI+DI0_FILDES+DI0_PAIS", ;
			"Fil.Origem + Fil. Destino + Pais", ;
			SIX->DESCSPA,;
			SIX->DESCENG,;
			SIX->PROPRI,;
			SIX->F3,;
			SIX->NICKNAME,;
			SIX->SHOWPESQ} )
	EndIf



Return(aSIX)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TMS177SX2 ³ Autor ³ Katia Bianchi         ³ Data ³ 14.01.15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna os dados para atualizacao do SX2                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS177SX2()
Local aSX2   := {}
	  
SX2->(DbSetOrder(1))	  
If SX2->(DbSeek("DI0"))

	AAdd(aSX2,{SX2->X2_CHAVE,;					//Chave
				SX2->X2_PATH,;			//Path
				SX2->X2_ARQUIVO,;		//Nome do Arquivo
				SX2->X2_NOME,;			//Nome Port
				SX2->X2_NOMESPA,;  		//Nome Esp
				SX2->X2_NOMEENG,;		//Nome Ing
				SX2->X2_DELET,;			//Delete
				SX2->X2_MODO,;			//Modo - (C)Compartilhado ou (E)Exclusivo
				SX2->X2_TTS,;			//TTS
				SX2->X2_ROTINA,;		//Rotina
				SX2->X2_PYME,;			//Pyme
				"DI0_FILIAL+DI0_FILORI+DI0_FILDES+DI0_PAIS",;	//X2_UNICO
				SX2->X2_MODOEMP,;						//X2_MODOEMP
				SX2->X2_MODOUN,;						//X2_MODOUN
				SX2->X2_MODULO,;						//X2_MODULO
				SX2->X2_SYSOBJ,;
				SX2->X2_USROBJ,;
				SX2->X2_DISPLAY})						
EndIf
Return aSX2

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS177SX5 ³ Autor ³Katia Bianchi          ³ Data ³16.01.15  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao do SX5                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS177SX5()
	Local aSX5      := {}

//-- Grava os bloqueios do transporte internacional.

	If !SX5->(MsSeek(xFilial("SX5")+"MBI1"))
		Aadd(aSX5,{	"MB",;
			'I1',;
			"Bloqueio de Permisso Vencido",;
			"",;
			""})
	EndIf
	
	If !SX5->(MsSeek(xFilial("SX5")+"MBI2"))
		Aadd(aSX5,{	"MB",;
			'I2',;
			"Bloqueio de Ausencia de Permisso",;
			"",;
			""})
	EndIf
	
	If !SX5->(MsSeek(xFilial("SX5")+"MBI3"))
		Aadd(aSX5,{	"MB",;
			'I3',;
			"Bloqueio de Ausencia de Permisso Para a Regiao",;
			"",;
			""})
	EndIf

Return(aSX5)
