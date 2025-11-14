#Include 'Protheus.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TMS11R180 ³Autor  ³Fabio Marchiori Sampaio³Data  ³ 10.02.15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³  -  Permisso Transporte Internacional                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaTMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R180()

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

	aRet[3] := TMS180SX3()
    
Return( aRet )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS11R180Des      ³Fabio Marchiori Sampaio³Data  ³ 10.02.15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a Descricao do Update                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R180Des()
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

	AAdd( aRet, 'TMS11R180' )
	AAdd( aRet, 'Atualização para permitir aumentar o permisso' )
	AAdd( aRet, TamSx3("DID_NUMMIC")[1] == 12)   
	AAdd( aRet, 'TRJNL1' )
	AAdd( aRet, '' )
	
Return( aRet )

//------------------------------------------------------------------------------------------------------------
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TMS180SX3 ³ Autor ³Fabio Marchiori Sampaio³Data  ³ 10/02/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna os dados para atualizacao do SX3                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS180SX3()

	Local aSX3      := {}

	//Alteração do campo DID_NUMMIC
	SX3->(DbSetOrder(2))
	If SX3->(DbSeek("DID_NUMMIC"))     		
		Aadd(aSX3,{	SX3->X3_ARQUIVO,;		//Arquivo
		SX3->X3_ORDEM,;						//Ordem
		SX3->X3_CAMPO,;						//Campo
		SX3->X3_TIPO,;						//Tipo
		12,;								//Tamanho
		SX3->X3_DECIMAL,;					//Decimal
		SX3->X3_TITULO,;					//Titulo
		SX3->X3_TITSPA,;					//Titulo SPA
		SX3->X3_TITENG,;					//Titulo ENG
		SX3->X3_DESCRIC,;	    			//Descricao
		SX3->X3_DESCSPA,;	    			//Descricao SPA
		SX3->X3_DESCENG,;	    			//Descricao ENG
		'@R XX.XXXX.XXXXXX',;		  		//Picture
		SX3->X3_VALID,;			   			//VALID
		SX3->X3_USADO,;						//USADO
		SX3->X3_RELACAO,;					//RELACAO
		SX3->X3_F3,;   						//F3
		SX3->X3_NIVEL,;		   				//NIVEL
		SX3->X3_RESERV,;				    //RESERV
		SX3->X3_CHECK,;						//CHECK
		SX3->X3_TRIGGER,;					//TRIGGER
		SX3->X3_PROPRI,;					//PROPRI
		SX3->X3_BROWSE,;					//BROWSE
		SX3->X3_VISUAL,;					//VISUAL
		SX3->X3_CONTEXT,;					//CONTEXT
		SX3->X3_OBRIGAT,;					//OBRIGAT
		SX3->X3_VLDUSER,;					//VLDUSER
		SX3->X3_CBOX,;     	 				//CBOX
		SX3->X3_CBOXSPA,;					//CBOX SPA
		SX3->X3_CBOXENG,;		 		  	//CBOX ENG
		SX3->X3_PICTVAR,;					//PICTVAR
		SX3->X3_WHEN,;						//WHEN
		SX3->X3_INIBRW,;					//INIBRW
		SX3->X3_GRPSXG,;					//SXG
		SX3->X3_FOLDER,;					//FOLDER
		SX3->X3_PYME})						//PYME
	Endif
	
	//Alteração do campo DII_NUMMIC
	SX3->(DbSetOrder(2))
	If SX3->(DbSeek("DII_NUMMIC"))     	
		Aadd(aSX3,{	SX3->X3_ARQUIVO,;			//Arquivo
		SX3->X3_ORDEM,;							//Ordem
		SX3->X3_CAMPO,;							//Campo
		SX3->X3_TIPO,;							//Tipo
		12,;									//Tamanho
		SX3->X3_DECIMAL,;					   	//Decimal
		SX3->X3_TITULO,;						//Titulo
		SX3->X3_TITSPA,;						//Titulo SPA
		SX3->X3_TITENG,;						//Titulo ENG
		SX3->X3_DESCRIC,;	    				//Descricao
		SX3->X3_DESCSPA,;	    				//Descricao SPA
		SX3->X3_DESCENG,;	    				//Descricao ENG
		'@R XX.XXXX.XXXXXX',;					  		//Picture
		SX3->X3_VALID,;							//VALID
		SX3->X3_USADO,;							//USADO
		SX3->X3_RELACAO,;						//RELACAO
		SX3->X3_F3,;   							//F3
		SX3->X3_NIVEL,;		   					//NIVEL
		SX3->X3_RESERV,;				    	//RESERV
		SX3->X3_CHECK,;							//CHECK
		SX3->X3_TRIGGER,;						//TRIGGER
		SX3->X3_PROPRI,;						//PROPRI
		SX3->X3_BROWSE,;						//BROWSE
		SX3->X3_VISUAL,;						//VISUAL
		SX3->X3_CONTEXT,;						//CONTEXT
		SX3->X3_OBRIGAT,;						//OBRIGAT
		SX3->X3_VLDUSER,;						//VLDUSER
		SX3->X3_CBOX,;     	 					//CBOX
		SX3->X3_CBOXSPA,;						//CBOX SPA
		SX3->X3_CBOXENG,;		 		  		//CBOX ENG
		SX3->X3_PICTVAR,;						//PICTVAR
		SX3->X3_WHEN,;							//WHEN
		SX3->X3_INIBRW,;						//INIBRW
		SX3->X3_GRPSXG,;						//SXG
		SX3->X3_FOLDER,;						//FOLDER
		SX3->X3_PYME})							//PYME
	Endif
	
	//Alteração do campo DIJ_NUMMIC
	SX3->(DbSetOrder(2))
	If SX3->(DbSeek("DIJ_NUMMIC"))  
		Aadd(aSX3,{	SX3->X3_ARQUIVO,;			//Arquivo
		SX3->X3_ORDEM,;							//Ordem
		SX3->X3_CAMPO,;							//Campo
		SX3->X3_TIPO,;							//Tipo
		12,;									//Tamanho
		SX3->X3_DECIMAL,;					   	//Decimal
		SX3->X3_TITULO,;						//Titulo
		SX3->X3_TITSPA,;						//Titulo SPA
		SX3->X3_TITENG,;						//Titulo ENG
		SX3->X3_DESCRIC,;	    				//Descricao
		SX3->X3_DESCSPA,;	    				//Descricao SPA
		SX3->X3_DESCENG,;	    				//Descricao ENG
		'@R XX.XXXX.XXXXX',;			 		//Picture
		SX3->X3_VALID,;							//VALID
		SX3->X3_USADO,;							//USADO
		SX3->X3_RELACAO,;						//RELACAO
		SX3->X3_F3,;   							//F3
		SX3->X3_NIVEL,;		   					//NIVEL
		SX3->X3_RESERV,;				    	//RESERV
		SX3->X3_CHECK,;							//CHECK
		SX3->X3_TRIGGER,;						//TRIGGER
		SX3->X3_PROPRI,;						//PROPRI
		SX3->X3_BROWSE,;						//BROWSE
		SX3->X3_VISUAL,;						//VISUAL
		SX3->X3_CONTEXT,;						//CONTEXT
		SX3->X3_OBRIGAT,;						//OBRIGAT
		SX3->X3_VLDUSER,;						//VLDUSER
		SX3->X3_CBOX,;     	 					//CBOX
		SX3->X3_CBOXSPA,;						//CBOX SPA
		SX3->X3_CBOXENG,;		 		  		//CBOX ENG
		SX3->X3_PICTVAR,;						//PICTVAR
		SX3->X3_WHEN,;							//WHEN
		SX3->X3_INIBRW,;						//INIBRW
		SX3->X3_GRPSXG,;						//SXG
		SX3->X3_FOLDER,;						//FOLDER
		SX3->X3_PYME})							//PYME
	Endif
	
Return(aSX3)
//------------------------------------------------------------------------------------------------------------
