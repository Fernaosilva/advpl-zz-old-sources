#Include 'Protheus.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TMS11R155 ³Autor  ³ Alex Amaral           ³Data  ³ 11.06.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³  -  Serie do Manifesto                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaTMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R155()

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

	TMS11R155Des()
	aRet[2] := TMS155SIX()
	aRet[3] := TMS155SX3()
	aRet[4] := TMS155SX5()
	aRet[9] := TMS155SX6()
    
Return( aRet )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS11R155Des      ³ Alex Amaral           ³Data  ³ 11.06.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a Descricao do Update                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R155Des()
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
	SX3->(dbSeek("DT6"))

	AAdd( aRet, 'TMS11R155' )
	AAdd( aRet, 'Inclusão do campo série do Manifesto -MDF-e' )
	AAdd( aRet, AliasIndic("DUD") .And. DUD->(FieldPos('DUD_SERMAN')) > 0 )
	AAdd( aRet, 'TPRGZA' )
	AAdd( aRet, '' )
	
Return( aRet )

//------------------------------------------------------------------------------------------------------------
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TMS155SX3 ³ Autor ³ Alex Amaral           ³Data  ³ 11.06.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna os dados para atualizacao do SX3                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS155SX3()

	Local aSX3      := {}
	Local aPropCpos := {}
	Local cOrdem    := ""
	Local cOrdemOld := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³VERIFICA AS PROPRIEDADES DOS CAMPOS³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SX3")
	SX3->(DbSetOrder(2))

	AAdd( aPropCpos, {'FILIAL'} )
	AAdd( aPropCpos, {'OBRIGATORIO-NAO ALTERAVEL'} )
	AAdd( aPropCpos, {'VIRTUAL'} )
	AAdd( aPropCpos, {'NORMAL'} )
	AAdd( aPropCpos, {'OBRIGATORIO-ALTERAVEL'})
//--Pesquisa um campo existente para gravar o Reserv e o Usado (Campo Filial)
	If SX3->( MsSeek( "DT6_FILIAL" ) )
		AAdd( aPropCpos[1], {SX3->X3_USADO, SX3->X3_RESERV} )
	EndIf
//--Pesquisa um campo existente para gravar o Reserv e o Usado (Campo Obrigatorio - Nao Alteravel)
	If SX3->( MsSeek( "DTC_LOTNFC" ) )
		AAdd( aPropCpos[2], {SX3->X3_USADO, SX3->X3_RESERV} )
	EndIf
//--Pesquisa um campo existente para gravar o Reserv e o Usado (Campo Virtual)
	If SX3->( MsSeek( "DTY_NOMFOR" ) )
		AAdd( aPropCpos[3], {SX3->X3_USADO, SX3->X3_RESERV} )
	EndIf
//--Pesquisa um campo existente para gravar o Reserv e o Usado (Campo Normal, sem obrigatoriedade)
	If SX3->( MsSeek( "DT3_ATALHO" ) )
		AAdd( aPropCpos[4], {SX3->X3_USADO, SX3->X3_RESERV} )
	EndIf
//--Pesquisa um campo OBRIGATORIO existente para gravar o Reserv e o Usado (Campo Obrigatorio - Alteravel)
	If SX3->( MsSeek( "DT3_SERMAN" ) )
		AAdd( aPropCpos[5], {SX3->X3_USADO, SX3->X3_RESERV} )
	EndIf

	If	SX3->(!DbSeek("DUD_SERMAN"))                       
	
		SX3->(DbSetOrder(1))
		SX3->(MsSeek("DUD"+"z",.T.))
		SX3->(dbSkip(-1))
		If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DUD"
			cOrdemOld  := SX3->X3_ORDEM
		EndIf
		cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem    := cOrdemOld	//Guarda o Ultima ordem

		Aadd(aSX3,{	"DUD",;		//Arquivo
		cOrdem,;						//Ordem
		"DUD_SERMAN",;				//Campo
		"C",;							//Tipo
		3,;							   //Tamanho
		0,;					   	 	   //Decimal
		"Serie Manifesto",;	    	//Titulo
		"",;	    	           	//Titulo SPA
		"",;          				//Titulo ENG
		"Serie do Manifesto",;	    //Descricao
		"",;		                  //Descricao SPA
		"",;	                     //Descricao ENG
		"@!",;							//Picture
		"",;							//VALID
		aPropCpos[4][2][1],;			//USADO
		"",;							//RELACAO
		"",;   						//F3
		1,;		   						//NIVEL
		aPropCpos[4][2][2],;			//RESERV
		"",;							//CHECK
		"",;							//TRIGGER
		"S",;							//PROPRI
		"S",;							//BROWSE
		"V",;							//VISUAL
		"R",;							//CONTEXT
		"",;							//OBRIGAT
		"",;							//VLDUSER
		"",;							//CBOX
		"",;							//CBOX SPA
		"",;				 		  	//CBOX ENG
		"",;							//PICTVAR
		"",;							//WHEN
		"",;							//INIBRW
		"",;							//SXG
		"1",;							//FOLDER
		"S"})							//PYME
	EndIf

	SX3->(DbSetOrder(2))
	If	SX3->(!DbSeek("DT6_SERMAN"))
		SX3->(DbSetOrder(1))
		SX3->(MsSeek("DT6"+"z",.T.))
		SX3->(dbSkip(-1))
		If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DT6"
			cOrdemOld  := SX3->X3_ORDEM
		EndIf
		cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem    := cOrdemOld	//Guarda o Ultima ordem

		Aadd(aSX3,{	"DT6",;					//Arquivo
		cOrdem,;						//Ordem
		"DT6_SERMAN",;				//Campo
		"C",;							//Tipo
		3,;							//Tamanho
		0,;					   	 		//Decimal
		"Serie Manifesto",;			 		//Titulo
		"",;					 		//Titulo SPA
		"",;					 		//Titulo ENG
		"Serie do Manifesto",;      //Descricao
		"",;	   						//Descricao SPA
		"",;	   						//Descricao ENG
		"@!",;							//Picture
		"",;							//VALID
		aPropCpos[4][2][1],;			//USADO
		'Posicione("DUD",1,xFilial("DUD")+DT6->DT6_FILDOC+DT6->DT6_DOC+DT6->DT6_SERIE+DT6->DT6_FILVGA+DT6->DT6_NUMVGA,"DUD_SERMAN")',;	                     //RELACAO
		"",;   						//F3
		1,;		   						//NIVEL
		aPropCpos[4][2][2],;			//RESERV
		"",;							//CHECK
		"",;							//TRIGGER
		"S",;							//PROPRI
		"N",;							//BROWSE
		"V",;							//VISUAL
		"V",;							//CONTEXT
		"",;							//OBRIGAT
		"",;							//VLDUSER
		"",;							//CBOX
		"",;							//CBOX SPA
		"",;				 		  	//CBOX ENG
		"",;							//PICTVAR
		"",;							//WHEN
		"",;	                     //INIBRW
		"",;							//SXG
		"1",;							//FOLDER
		"S"})							//PYME
	EndIf

	SX3->(DbSetOrder(2))
	If	SX3->(!DbSeek("DTX_SERMAN"))
		SX3->(DbSetOrder(1))
		SX3->(MsSeek("DTX"+"z",.T.))
		SX3->(dbSkip(-1))
		If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DTX"
			cOrdemOld  := SX3->X3_ORDEM
		EndIf
		cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem    := cOrdemOld	//Guarda o Ultima ordem

		Aadd(aSX3,{	"DTX",;		//Arquivo
		cOrdem,;						//Ordem
		"DTX_SERMAN",;				//Campo
		"C",;							//Tipo
		3,;							//Tamanho
		0,;					   	 		//Decimal
		"Serie Manifesto",;			//Titulo
		"",;					 		//Titulo SPA
		"",;					 		//Titulo ENG
		"Serie do Manifesto",;      //Descricao
		"",;	   						//Descricao SPA
		"",;	   						//Descricao ENG
		"@!",;							//Picture
		"",;							//VALID
		aPropCpos[4][2][1],;			//USADO
		"",;                     	//RELACAO
		"",;   						//F3
		1,;		   						//NIVEL
		aPropCpos[4][2][2],;			//RESERV
		"",;							//CHECK
		"",;							//TRIGGER
		"S",;							//PROPRI
		"S",;							//BROWSE
		"V",;							//VISUAL
		"R",;							//CONTEXT
		"",;							//OBRIGAT
		"",;							//VLDUSER
		"",;							//CBOX
		"",;							//CBOX SPA
		"",;				 		  	//CBOX ENG
		"",;							//PICTVAR
		"",;							//WHEN
		"",;    	                 	//INIBRW
		"",;							//SXG
		"1",;							//FOLDER
		"S"})							//PYME
	EndIf

	SX3->(DbSetOrder(2))
	If	SX3->(!DbSeek("DYN_SERMAN"))
		SX3->(DbSetOrder(1))
		SX3->(MsSeek("DYN"+"z",.T.))
		SX3->(dbSkip(-1))
		If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DYN"
			cOrdemOld  := SX3->X3_ORDEM
		EndIf
		cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem    := cOrdemOld	//Guarda o Ultima ordem

		Aadd(aSX3,{	"DYN",;		//Arquivo
		cOrdem,;						//Ordem
		"DYN_SERMAN",;				//Campo
		"C",;							//Tipo
		3,;							   //Tamanho
		0,;					   	 		//Decimal
		"Serie Manifesto",;			//Titulo
		"",;					 		//Titulo SPA
		"",;					 		//Titulo ENG
		"Serie do Manifesto",;      //Descricao
		"",;	   						//Descricao SPA
		"",;	   						//Descricao ENG
		"@!",;							//Picture
		"",;							//VALID
		aPropCpos[4][2][1],;			//USADO
		"",;	                     //RELACAO
		"",;   						//F3
		1,;		   						//NIVEL
		aPropCpos[4][2][2],;			//RESERV
		"",;							//CHECK
		"",;							//TRIGGER
		"S",;							//PROPRI
		"N",;							//BROWSE
		"V",;							//VISUAL
		"R",;							//CONTEXT
		"",;							//OBRIGAT
		"",;							//VLDUSER
		"",;							//CBOX
		"",;							//CBOX SPA
		"",;				 		  	//CBOX ENG
		"",;							//PICTVAR
		"",;							//WHEN
		"",;	          	           //INIBRW
		"",;							//SXG
		"1",;							//FOLDER
		"S"})							//PYME
	EndIf

	SX3->(DbSetOrder(2))
	If SX3->(DbSeek("DUD_MANIFE"))        //-- Remove Valid
		Aadd(aSX3,{	SX3->X3_ARQUIVO,;	   //Arquivo
		SX3->X3_ORDEM,;					   //Ordem
		SX3->X3_CAMPO,;					   //Campo
		SX3->X3_TIPO,;					   //Tipo
		9,;								       //Tamanho
		SX3->X3_DECIMAL,;					   	//Decimal
		SX3->X3_TITULO,;					    //Titulo
		SX3->X3_TITSPA,;					   //Titulo SPA
		SX3->X3_TITENG,;					   //Titulo ENG
		SX3->X3_DESCRIC,;	                 //Descricao
		SX3->X3_DESCSPA,;	                 //Descricao SPA
		SX3->X3_DESCENG,;	                 //Descricao ENG
		SX3->X3_PICTURE,;					   //Picture
		SX3->X3_VALID,;				      	//VALID
		SX3->X3_USADO,;			        	  //USADO
		SX3->X3_RELACAO,;					   //RELACAO
		SX3->X3_F3,;   						   //F3
		SX3->X3_NIVEL,;		   			     	//NIVEL
		SX3->X3_RESERV,;				      //RESERV
		SX3->X3_CHECK,;							//CHECK
		SX3->X3_TRIGGER,;						//TRIGGER
		SX3->X3_PROPRI,;					   //PROPRI
		SX3->X3_BROWSE,;					   //BROWSE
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
		'018',;								   //SXG
		SX3->X3_FOLDER,;					   //FOLDER
		SX3->X3_PYME})					   //PYME
	Endif

	If SX3->(DbSeek("DT6_MANIFE"))     //-- Remove Valid
		Aadd(aSX3,{	SX3->X3_ARQUIVO,;							//Arquivo
		SX3->X3_ORDEM,;						//Ordem
		SX3->X3_CAMPO,;					//Campo
		SX3->X3_TIPO,;							//Tipo
		9,;								//Tamanho
		SX3->X3_DECIMAL,;					   			//Decimal
		SX3->X3_TITULO,;					//Titulo
		SX3->X3_TITSPA,;					//Titulo SPA
		SX3->X3_TITENG,;					//Titulo ENG
		SX3->X3_DESCRIC,;	    //Descricao
		SX3->X3_DESCSPA,;	    //Descricao SPA
		SX3->X3_DESCENG,;	    //Descricao ENG
		SX3->X3_PICTURE,;					  		//Picture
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
		SX3->X3_CBOXENG,;		 		  			       //CBOX ENG
		SX3->X3_PICTVAR,;									//PICTVAR
		SX3->X3_WHEN,;									//WHEN
		SX3->X3_INIBRW,;									//INIBRW
		'018',;									       //SXG
		SX3->X3_FOLDER,;									//FOLDER
		SX3->X3_PYME})									//PYME
	Endif
	If SX3->(DbSeek("DTX_MANIFE"))     //-- Remove Valid
		Aadd(aSX3,{	SX3->X3_ARQUIVO,;							//Arquivo
		SX3->X3_ORDEM,;						//Ordem
		SX3->X3_CAMPO,;					//Campo
		SX3->X3_TIPO,;							//Tipo
		9,;								//Tamanho
		SX3->X3_DECIMAL,;					   			//Decimal
		SX3->X3_TITULO,;					//Titulo
		SX3->X3_TITSPA,;					//Titulo SPA
		SX3->X3_TITENG,;					//Titulo ENG
		SX3->X3_DESCRIC,;	    //Descricao
		SX3->X3_DESCSPA,;	    //Descricao SPA
		SX3->X3_DESCENG,;	    //Descricao ENG
		SX3->X3_PICTURE,;					  		//Picture
		SX3->X3_VALID,;				//VALID
		SX3->X3_USADO,;			//USADO
		'',;							//RELACAO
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
		'018',;									//SXG
		SX3->X3_FOLDER,;									//FOLDER
		SX3->X3_PYME})									//PYME
	Endif

	If SX3->(DbSeek("DYN_MANIFE"))     //-- Remove Valid
		Aadd(aSX3,{	SX3->X3_ARQUIVO,;							//Arquivo
		SX3->X3_ORDEM,;						//Ordem
		SX3->X3_CAMPO,;					//Campo
		SX3->X3_TIPO,;							//Tipo
		9,;								//Tamanho
		SX3->X3_DECIMAL,;					   			//Decimal
		SX3->X3_TITULO,;					//Titulo
		SX3->X3_TITSPA,;					//Titulo SPA
		SX3->X3_TITENG,;					//Titulo ENG
		SX3->X3_DESCRIC,;	    //Descricao
		SX3->X3_DESCSPA,;	    //Descricao SPA
		SX3->X3_DESCENG,;	    //Descricao ENG
		SX3->X3_PICTURE,;					  		//Picture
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
		'018',;									//SXG
		SX3->X3_FOLDER,;									//FOLDER
		SX3->X3_PYME})									//PYME
	Endif
Return(aSX3)
//------------------------------------------------------------------------------------------------------------
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS155SIX ³ Autor ³Alex Amaral            ³ Data ³ 11/06/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Indice utilizando lote na DTX, DUD, DYN                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS155SIX()
	Local aSIX := {}

	dbSelectArea("SIX")

	If SIX->(MsSeek("DTX1"))
		Aadd(aSIX , { SIX->INDICE,;
			SIX->ORDEM , ;
			"DTX_FILIAL+DTX_MANIFE+DTX_SERMAN", ;
			"No.Manifesto + Serie Manif.", ;
			SIX->DESCSPA,;
			SIX->DESCENG,;
			SIX->PROPRI,;
			SIX->F3,;
			SIX->NICKNAME,;
			SIX->SHOWPESQ} )
	EndIf

	If SIX->(MsSeek("DTX2"))
		Aadd(aSIX , { SIX->INDICE,;
			SIX->ORDEM , ;
			"DTX_FILIAL+DTX_FILMAN+DTX_MANIFE+DTX_SERMAN", ;
			"Fil.Manifes. + No.Manifesto + Serie Manif.", ;
			SIX->DESCSPA,;
			SIX->DESCENG,;
			SIX->PROPRI,;
			SIX->F3,;
			SIX->NICKNAME,;
			SIX->SHOWPESQ} )
	EndIf

	If SIX->(MsSeek("DTX3"))
		Aadd(aSIX , { SIX->INDICE,;
			SIX->ORDEM , ;
			"DTX_FILIAL+DTX_FILORI+DTX_VIAGEM+DTX_FILMAN+DTX_MANIFE+DTX_SERMAN", ;
			"Fil.Origem + Viagem + Fil.Manifes. + No.Manifesto + Serie Manif.", ;
			SIX->DESCSPA,;
			SIX->DESCENG,;
			SIX->PROPRI,;
			SIX->F3,;
			SIX->NICKNAME,;
			SIX->SHOWPESQ} )
	EndIf

	If SIX->(MsSeek("DTX6"))
		Aadd(aSIX , { SIX->INDICE,;
			SIX->ORDEM , ;
			"DTX_FILIAL+DTX_TIPMAN+DTX_STATUS+DTX_FILMAN+DTX_MANIFE+DTX_SERMAN", ;
			"Tipo.Manif + Status + Fil.Manifes + No.Manifesto + Serie Manif.", ;
			SIX->DESCSPA,;
			SIX->DESCENG,;
			SIX->PROPRI,;
			SIX->F3,;
			SIX->NICKNAME,;
			SIX->SHOWPESQ} )
	EndIf

	If SIX->(MsSeek("DUD5"))
		Aadd(aSIX , { SIX->INDICE,;
			SIX->ORDEM , ;
			"DUD_FILIAL+DUD_FILORI+DUD_VIAGEM+DUD_FILMAN+DUD_MANIFE+DUD_SERMAN", ;
			"Fil.Origem + Viagem + Fil.Manifes. + No.Manifesto + Serie Manif.", ;
			SIX->DESCSPA,;
			SIX->DESCENG,;
			SIX->PROPRI,;
			SIX->F3,;
			SIX->NICKNAME,;
			SIX->SHOWPESQ} )
	EndIf
	If !SIX->(MsSeek("DYN3"))
		Aadd(aSIX,{	"DYN",; 								//Indice
		"3",;                  						//Ordem
		"DYN_FILIAL+DYN_FILMAN+DYN_MANIFE+DYN_SERMAN+DYN_STCMDF",;	//Chave
		"Fil.Manif. + No.Manifesto + Serie Manifesto+ Sit.Can.MDF",;//Descricao Port.
		"",;											//Descricao Spa.
		"",;											//Descricao Eng.
		"S",;											//Proprietario
		"",; 											//F3
		"",; 											//NickName
		"S"})											//ShowPesq
	EndIf

Return(aSIX)

//-----------------------------------------------------------------------------------------------------------
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS155SX5 ³ Autor ³Alex Amaral            ³ Data ³11.06.14  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao do SX5                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS155SX5()
	Local aSX5      := {}
	Local cEspecie  := '001'

//-- Grava o Tipo do Documento na SX5.
	dbSelectArea("SX5")
	SX5->(DbSetOrder(1))

	If !SX5->(MsSeek(xFilial("SX5")+"00PT"))
		Aadd(aSX5,{	"00",;
			"PT",;
			"SERIE MANIFESTO ELETRONICO",;
			"",;
			""})
	EndIf

	If !SX5->(MsSeek(xFilial("SX5")+"PT"+cEspecie))
		Aadd(aSX5,{	"PT",;
			cEspecie,;
			"000000001",;
			"000000001",;
			"000000001"})
	EndIf

Return(aSX5)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSAtuSX6 ³ Autor ³Alex Amaral            ³ Data ³11.06.14  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao do SX6                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS155SX6()
Local aSx6	:= {}

AAdd( aSX6,	{ 	"  ",;		   								//--X6_FIL
		'MV_SERMAN',;										//--X6_VAR
		"C",;												//--X6_TIPO
		"Serie do Manifesto utilizada no modulo TMS",;		//--X6_DESCRIC
		"",;   												//--X6_DSCSPA
		"",;   												//--X6_DSCENG
		"",;														//--X6_DESC1
		"",;														//--X6_DSCSPA1
		"",;														//--X6_DSCENG1
		"",;														//--X6_DESC2
		"",;														//--X6_DSCSPA2
		"",;														//--X6_DSCENG2
		""	,;	   											//--X6_CONTEUD
		""	,;												//--X6_CONTSPA
		""	,;												//--X6_CONTENG				
		"S",;														//--X6_PROPRI
		"N",;														//--X6_PYME
		"",;														//--X6_VALID
		"",;														//--X6_INIT
		"",;														//--X6_DEFPOR
		"",;														//--X6_DEFSPA
		"" } )													//--X6_DEFENG

Return(aSX6)