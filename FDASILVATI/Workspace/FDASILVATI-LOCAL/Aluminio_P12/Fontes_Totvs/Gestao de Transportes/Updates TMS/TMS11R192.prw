
#Include 'Protheus.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TMS11R192 ³Autor  ³ Felipe Barbieri       ³Data  ³ 25.05.15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³  -  CRT - Instruções de Alfândega.			 	ÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R192()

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
	
	aRet[3] := TMS192SX3()	
    
Return( aRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao   ³TMS11R192Des ³  Autor ³ Felipe Barbieri    ³Data  ³ 25.05.15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a Descricao do Update                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R192Des()
	Local aRet    := {}
	Local lExitCpo := .F.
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
	SX3->(dbSeek("DIG"))

	lExitCpo := DIG->(FieldPos('DIG_PTROB1')) > 0
	
	AAdd( aRet, 'TMS11R192' )
	AAdd( aRet, 'MIC - Impressão do verso')
	AAdd( aRet, lExitCpo) 	
	AAdd( aRet, 'TSMRA9' )
	AAdd( aRet, '' )
	
Return( aRet )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TMS192SX3 ³ Autor ³ Felipe Barbieri       ³Data  ³ 25.05.15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna os dados para atualizacao do SX3                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS192SX3()

	Local aSX3      := {}
	Local aPropCpos := {}
	Local cOrdem    := ""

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
	
	SX3->(DbSetOrder(1))
	
	If	SX3->(!DbSeek("DIG_PTROB1"))      
	
		SX3->(DbSetOrder(1))
		SX3->(MsSeek("DIG"+"z",.T.))
		SX3->(dbSkip(-1))
		If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DIG"
			cOrdemOld  := SX3->X3_ORDEM
		EndIf                 
	
		cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem    := cOrdemOld	//Guarda o Ultima ordem

		Aadd(aSX3,{	"DIG",;							//Arquivo
				cOrdem,;								//Ordem
				"DIG_PPAOB1",;	    		    	//Campo
				"M",;									//Tipo
				80,;									//Tamanho
				0,;					   			//Decimal
				"Pais Part.1",;				   //Titulo
				".",;					   //Titulo SPA
				"",;			    	//Titulo ENG
				"País de Partida. Obs Col.1",;      	//Descricao
				"",;			//Descricao SPA
				"",;		      	//Descricao ENG
				"@!",;  								//Picture
				"",;								   //VALID
				aPropCpos[4][2][1],;				//USADO
				"",;		  							//RELACAO
				"",;	   	   					//F3
				1,;		   						//NIVEL
				aPropCpos[4][2][2],;				//RESERV
				"",;									//CHECK
				"",;									//TRIGGER
				"S",;									//PROPRI
				"S",;									//BROWSE
				"A",;									//VISUAL
				"R",;									//CONTEXT
				"",;									//OBRIGAT
				"",;									//VLDUSER
				"",;	  								//CBOX
				"",;									//CBOX SPA
				"",;		 		  					//CBOX ENG
				"",;									//PICTVAR
				"",;									//WHEN
				"",;									//INIBRW
				"",;									//SXG
				"1",;									//FOLDER
				"N"})									//PYME    
				
		cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
		cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem    := cOrdemOld		//Guarda o Ultima ordem		
		
		Aadd(aSX3,{	"DIG",;							//Arquivo
				cOrdem,;								//Ordem
				"DIG_PPAOB2",;	    		    	//Campo
				"M",;									//Tipo
				80,;									//Tamanho
				0,;					   			//Decimal
				"Pais Part.2",;				   //Titulo
				".",;					   //Titulo SPA
				"",;			    	//Titulo ENG
				"País de Partida. Obs Col.2",;      	//Descricao
				"",;			//Descricao SPA
				"",;		      	//Descricao ENG
				"@!",;  								//Picture
				"",;								   //VALID
				aPropCpos[4][2][1],;				//USADO
				"",;		  							//RELACAO
				"",;	   	   					//F3
				1,;		   						//NIVEL
				aPropCpos[4][2][2],;				//RESERV
				"",;									//CHECK
				"",;									//TRIGGER
				"S",;									//PROPRI
				"S",;									//BROWSE
				"A",;									//VISUAL
				"R",;									//CONTEXT
				"",;									//OBRIGAT
				"",;									//VLDUSER
				"",;	  								//CBOX
				"",;									//CBOX SPA
				"",;		 		  					//CBOX ENG
				"",;									//PICTVAR
				"",;									//WHEN
				"",;									//INIBRW
				"",;									//SXG
				"1",;									//FOLDER
				"N"})									//PYME    
				
		cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
		cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem    := cOrdemOld		//Guarda o Ultima ordem		  
		
		Aadd(aSX3,{	"DIG",;							//Arquivo
				cOrdem,;								//Ordem
				"DIG_PTROB1",;	    		    	//Campo
				"M",;									//Tipo
				80,;									//Tamanho
				0,;					   			//Decimal
				"Pais Trans.1",;				   //Titulo
				".",;					   //Titulo SPA
				"",;			    	//Titulo ENG
				"País de Transito. Obs Col.1",;      	//Descricao
				"",;			//Descricao SPA
				"",;		      	//Descricao ENG
				"@!",;  								//Picture
				"",;								   //VALID
				aPropCpos[4][2][1],;				//USADO
				"",;		  							//RELACAO
				"",;	   	   					//F3
				1,;		   						//NIVEL
				aPropCpos[4][2][2],;				//RESERV
				"",;									//CHECK
				"",;									//TRIGGER
				"S",;									//PROPRI
				"S",;									//BROWSE
				"A",;									//VISUAL
				"R",;									//CONTEXT
				"",;									//OBRIGAT
				"",;									//VLDUSER
				"",;	  								//CBOX
				"",;									//CBOX SPA
				"",;		 		  					//CBOX ENG
				"",;									//PICTVAR
				"",;									//WHEN
				"",;									//INIBRW
				"",;									//SXG
				"1",;									//FOLDER
				"N"})									//PYME    
				
		cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
		cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem    := cOrdemOld		//Guarda o Ultima ordem
		
		Aadd(aSX3,{	"DIG",;							//Arquivo
				cOrdem,;								//Ordem
				"DIG_PTROB2",;	    		    	//Campo
				"M",;									//Tipo
				80,;									//Tamanho
				0,;					   			//Decimal
				"Pais Trans.2",;				   //Titulo
				".",;					   //Titulo SPA
				"",;			    	//Titulo ENG
				"País de Transito. Obs Col.2",;      	//Descricao
				"",;			//Descricao SPA
				"",;		      	//Descricao ENG
				"@!",;  								//Picture
				"",;								   //VALID
				aPropCpos[4][2][1],;				//USADO
				"",;		  							//RELACAO
				"",;	   	   					//F3
				1,;		   						//NIVEL
				aPropCpos[4][2][2],;				//RESERV
				"",;									//CHECK
				"",;									//TRIGGER
				"S",;									//PROPRI
				"S",;									//BROWSE
				"A",;									//VISUAL
				"R",;									//CONTEXT
				"",;									//OBRIGAT
				"",;									//VLDUSER
				"",;	  								//CBOX
				"",;									//CBOX SPA
				"",;		 		  					//CBOX ENG
				"",;									//PICTVAR
				"",;									//WHEN
				"",;									//INIBRW
				"",;									//SXG
				"1",;									//FOLDER
				"N"})									//PYME    
		
		cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
		cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem    := cOrdemOld		//Guarda o Ultima ordem
		
		Aadd(aSX3,{	"DIG",;							//Arquivo
				cOrdem,;								//Ordem
				"DIG_PDEOB1",;	    		    	//Campo
				"M",;									//Tipo
				80,;									//Tamanho
				0,;					   			//Decimal
				"Pais Dest.1",;				   //Titulo
				".",;					   //Titulo SPA
				"",;			    	//Titulo ENG
				"País de Destino. Obs Col.1",;      	//Descricao
				"",;			//Descricao SPA
				"",;		      	//Descricao ENG
				"@!",;  								//Picture
				"",;								   //VALID
				aPropCpos[4][2][1],;				//USADO
				"",;		  							//RELACAO
				"",;	   	   					//F3
				1,;		   						//NIVEL
				aPropCpos[4][2][2],;				//RESERV
				"",;									//CHECK
				"",;									//TRIGGER
				"S",;									//PROPRI
				"S",;									//BROWSE
				"A",;									//VISUAL
				"R",;									//CONTEXT
				"",;									//OBRIGAT
				"",;									//VLDUSER
				"",;	  								//CBOX
				"",;									//CBOX SPA
				"",;		 		  					//CBOX ENG
				"",;									//PICTVAR
				"",;									//WHEN
				"",;									//INIBRW
				"",;									//SXG
				"1",;									//FOLDER
				"N"})									//PYME    
				
		cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
		cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem    := cOrdemOld		//Guarda o Ultima ordem		
				
		cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
		cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem    := cOrdemOld		//Guarda o Ultima ordem
		
		Aadd(aSX3,{	"DIG",;							//Arquivo
				cOrdem,;								//Ordem
				"DIG_PDEOB2",;	    		    	//Campo
				"M",;									//Tipo
				80,;									//Tamanho
				0,;					   			//Decimal
				"Pais Dest.2",;				   //Titulo
				".",;					   //Titulo SPA
				"",;			    	//Titulo ENG
				"País de Destino. Obs Col.2",;      	//Descricao
				"",;			//Descricao SPA
				"",;		      	//Descricao ENG
				"@!",;  								//Picture
				"",;								   //VALID
				aPropCpos[4][2][1],;				//USADO
				"",;		  							//RELACAO
				"",;	   	   					//F3
				1,;		   						//NIVEL
				aPropCpos[4][2][2],;				//RESERV
				"",;									//CHECK
				"",;									//TRIGGER
				"S",;									//PROPRI
				"S",;									//BROWSE
				"A",;									//VISUAL
				"R",;									//CONTEXT
				"",;									//OBRIGAT
				"",;									//VLDUSER
				"",;	  								//CBOX
				"",;									//CBOX SPA
				"",;		 		  					//CBOX ENG
				"",;									//PICTVAR
				"",;									//WHEN
				"",;									//INIBRW
				"",;									//SXG
				"1",;									//FOLDER
				"N"})									//PYME    
			
EndIf		

Return(aSX3)