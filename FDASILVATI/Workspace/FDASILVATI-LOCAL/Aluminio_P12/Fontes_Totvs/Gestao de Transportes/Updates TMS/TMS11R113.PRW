#INCLUDE "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o     ³TMS11R113 ³Autor  ³ Katia                ³Data  ³ 25.10.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Criacao de campos para Operadora de Frotas - REPOM         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³BOPS      ³ 											                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaTMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function TMS11R113()     

Local aRet       := {{},{},{},{},{},{},{}}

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

TMS11R113Des()

aRet[3] := TMS113SX3()
aRet[5] := TMS113SX7()
aRet[7] := TMS113SXB()
TMSAtuHlp()

Return( aRet )  


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS113SX3 ³ Autor ³Katia                  ³ Data ³ 25.10.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o  ³ Retorna os dados para atualizacao do SX3                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS113SX3()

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
If SX3->( MsSeek( "DT3_DESCRI" ) )
	AAdd( aPropCpos[5], {SX3->X3_USADO, SX3->X3_RESERV} )
EndIf
       
If SX3->(!DbSeek(Padr("DTR_CIOT",10)))	
	SX3->(DbSetOrder(1))
	SX3->(MsSeek("DTR"+"z",.T.))
	SX3->(dbSkip(-1))
	If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DTR"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
	Aadd(aSX3,{	"DTR",;						//Arquivo
				cOrdem,;					//Ordem
				"DTR_CIOT",;				//Campo
				"C",;						//Tipo
				17,;						//Tamanho
				0,;					   		//Decimal
				"CIOT",;					//Titulo
				"CIOT",;					//Titulo SPA
				"CIOT",;					//Titulo ENG
				"Cod. Ident.Operac.Transp.",;//Descricao
				"Cod. Ident.Operac.Transp.",;//Descricao SPA
				"Cod. Ident.Operac.Transp.",;//Descricao ENG
				"@9",;					    //Picture
				"",;						//VALID
				aPropCpos[4][2][1],;		//USADO
				"",;						//RELACAO
				"",;	   					//F3
				1,;		   					//NIVEL
				aPropCpos[4][2][2],;		//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"N",;						//BROWSE
				"V",;						//VISUAL
				"R",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"",;    					//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"3",;						//FOLDER
				"N"})						//PYME
EndIf 

SX3->(DbSetOrder(1))
SX3->(MsSeek("DTR"+"z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DTR"  .And. Empty(cOrdem)
	cOrdem  := SX3->X3_ORDEM
EndIf
SX3->(DbSetOrder(2))
If SX3->(!MsSeek("DTR_TIPCRG"))
	cOrdem:= Soma1(cOrdem)
	
	Aadd(aSX3,{"DTR",;                                   //Arquivo
				cOrdem,;                                 //Ordem
				"DTR_TIPCRG",;                           //Campo
				"C",;                                    //Tipo
				01,;                                     //Tamanho
				0,;                                      //Decimal
				"Tipo Carga" ,;                          //Titulo
				"",;                                     //Titulo SPA
				"",;                                     //Titulo ENG
				"Tipo da Carga Transportada.",;          //Descricao
				"",;							  		 //Descricao SPA
				"",;        					    	 //Descricao ENG
				"@!",;                                   //Picture
				"Vazio() .Or. Pertence('12') ",;         //VALID
				aPropCpos[4][2][1],;                     //USADO
				"'2'",;                                  //RELACAO
				"",;                                     //F3
				1,;                                      //NIVEL
				aPropCpos[4][2][2],;                     //RESERV
				"",;                                     //CHECK
				"",;                                     //TRIGGER
				"S",;                                    //PROPRI
				"N",;                                    //BROWSE
				"A",;                                    //VISUAL
				"R",;                                    //CONTEXT
				"",;                                     //OBRIGAT
				"",;                                     //VLDUSER
				"1=Lotacao;2=Fracionada",;               //CBOX
				"",;                                     //CBOX SPA
				"",;                                     //CBOX ENG
				"",;                                     //PICTVAR
				"",;                                     //WHEN
				"",;                                     //INIBRW
				"",;                                     //SXG
				"3",;                                    //FOLDER
				"N"})                                    //PYME
	
	cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld                              //Guarda o Ultima ordem
EndIf


If SX3->(!DbSeek("DUO_PGPEDG"))
	SX3->(DbSetOrder(1))
	SX3->(MsSeek("DUO"+"z",.T.))
	SX3->(dbSkip(-1))
	If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DUO"
		cOrdemOld  := SX3->X3_ORDEM
	EndIf
	cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	 := cOrdemOld		//Guarda o Ultima ordem
	
	Aadd(aSX3,{	"DUO",;							//Arquivo
				cOrdem,;						//Ordem
				"DUO_PGPEDG",;					//Campo
				"C",;							//Tipo
				1,;								//Tamanho
				0,;					   			//Decimal
				"PG.Pedagio",;					//Titulo
				"",;							//Titulo SPA
				"",;							//Titulo ENG
				"Possui Vale Pedagio?",;	    //Descricao
				"",;	   						//Descricao SPA
				"",;	   						//Descricao ENG
				"@!",;					  		//Picture
				"Pertence('12')",;				//VALID
				aPropCpos[4][2][1],;			//USADO
				"'2'",;							//RELACAO
				"",;   							//F3
				1,;		   						//NIVEL
				aPropCpos[4][2][2],;			//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"S",;							//PROPRI
				"N",;							//BROWSE
				"A",;							//VISUAL
				"R",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"1=Sim;2=Não",;	  				//CBOX
				"1=Si;2=No",;					//CBOX SPA
				"1=Yes;2=No",;		 		  	//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"",;							//SXG
				"1",;							//FOLDER
				"N"})							//PYME                                                          


	cOrdem := Soma1(cOrdem)
	
	Aadd(aSX3,{	"DUO",;							//Arquivo
				cOrdem,;						//Ordem
				"DUO_OPECOL",;					//Campo
				"C",;							//Tipo
				3,;								//Tamanho
				0,;					   			//Decimal
				"Oper Col",;					//Titulo
				"",;							//Titulo SPA
				"",;							//Titulo ENG
				"Oper Coleta",;	    			//Descricao
				"",;	    					//Descricao SPA
				"",;	    					//Descricao ENG
				"@!",;					  		//Picture
				"",;							//VALID
				aPropCpos[4][2][1],;			//USADO
				"",;							//RELACAO
				"DEJ1",;   						//F3
				1,;		   						//NIVEL
				aPropCpos[4][2][2],;			//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"S",;							//PROPRI
				"N",;							//BROWSE
				"A",;							//VISUAL
				"R",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"",;     	 					//CBOX
				"",;							//CBOX SPA
				"",;		 		  			//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"",;							//SXG
				"1",;							//FOLDER
				"N"})							//PYME


	cOrdem := Soma1(cOrdem)
	
	Aadd(aSX3,{	"DUO",;							//Arquivo
				cOrdem,;						//Ordem
				"DUO_OPEENT",;					//Campo
				"C",;							//Tipo
				3,;								//Tamanho
				0,;					   			//Decimal
				"Oper Entr",;					//Titulo
				"",;							//Titulo SPA
				"",;							//Titulo ENG
				"Oper Entreg",;	  				//Descricao
				"",;	   						//Descricao SPA
				"",;	   						//Descricao ENG
				"@!",;					  		//Picture
				"",;							//VALID
				aPropCpos[4][2][1],;			//USADO
				"",;							//RELACAO
				"DEJ1",;   						//F3
				1,;		   						//NIVEL
				aPropCpos[4][2][2],;		    //RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"S",;							//PROPRI
				"N",;							//BROWSE
				"A",;							//VISUAL
				"R",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"",;     	 					//CBOX
				"",;							//CBOX SPA
				"",;		 		  			//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"",;							//SXG
				"1",;							//FOLDER
				"N"})							//PYME
EndIf    

If SX3->(!DbSeek("DEG_BANCO"))
	SX3->(DbSetOrder(1))
	SX3->(MsSeek("DEG"+"z",.T.))
	SX3->(dbSkip(-1))
	If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DEG"
		cOrdemOld  := SX3->X3_ORDEM
	EndIf
	cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	 := cOrdemOld		//Guarda o Ultima ordem
	
	Aadd(aSX3,{	"DEG",;							//Arquivo
				cOrdem,;						//Ordem
				"DEG_BANCO",;					//Campo
				"C",;							//Tipo
				3,;								//Tamanho
				0,;					   			//Decimal
				"Banco",;					    //Titulo
				"Banco",;					    //Titulo SPA
				"Bank",;					    //Titulo ENG
				"Codigo do Banco",;	            //Descricao
				"Codigo del Banco",;	        //Descricao SPA
				"Bank Code",;	                //Descricao ENG
				"@!",;					  		//Picture
				"",;				            //VALID
				aPropCpos[4][2][1],;			//USADO
				"",;							//RELACAO
				"SA6",;   						//F3
				1,;		   						//NIVEL
				aPropCpos[4][2][2],;		    //RESERV
				"",;							//CHECK
				"S",;							//TRIGGER
				"S",;							//PROPRI
				"N",;							//BROWSE
				"A",;							//VISUAL
				"R",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"",;	  					    //CBOX
				"",;						    //CBOX SPA
				"",;		 		  		    //CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"007",;							//SXG
				"1",;							//FOLDER
				"N"})							//PYME  
				
				
	cOrdem := Soma1(cOrdem)
	
	Aadd(aSX3,{	"DEG",;						        	//Arquivo
				cOrdem,;								//Ordem
				"DEG_AGENCI",;						    //Campo
				"C",;									//Tipo
				5,;									    //Tamanho
				0,;					   			        //Decimal
				"Cod Agencia",;					        //Titulo
				"Agencia",;						        //Titulo SPA
				"Agency Code",;						    //Titulo ENG
				"Cod Agencia Fornecedor",;	            //Descricao
				"Cod Agencia del Provedor"	,;	        //Descricao SPA
				"Supplier Agency Code"	,;	            //Descricao ENG
				"@!",;					  			    //Picture
				"",;									//VALID
				aPropCpos[4][2][1],;				    //USADO
				"",;                                    //RELACAO
				"",;   								    //F3
				1,;		   						        //NIVEL
				aPropCpos[4][2][2],;				    //RESERV
				"",;									//CHECK
				"",;									//TRIGGER
				"S",;									//PROPRI
				"N",;									//BROWSE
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
				"008",;									//SXG
				"1",;									//FOLDER
				"N"})									//PYME
				
	cOrdem := Soma1(cOrdem)
	
	Aadd(aSX3,{	"DEG",;							        //Arquivo
				cOrdem,;								//Ordem
				"DEG_NUMCON",;						    //Campo
				"C",;									//Tipo
				10,;									//Tamanho
				0,;					   			        //Decimal
				"Cta Corrente",;					    //Titulo
				"C. Corriente",;					    //Titulo SPA
				"Curr. Acct.",;						    //Titulo ENG
				"Conta Corrente Fornecedor",;       	//Descricao
				"Cta.Corriente Proveedor",;		        //Descricao SPA
				"Supplier's Current Acct.",;			//Descricao ENG
				"@!",;					  			    //Picture
				"",;                                    //VALID
				aPropCpos[4][2][1],;				    //USADO
				"",;									//RELACAO
				"",;		   						    //F3
				1,;		   						        //NIVEL
				aPropCpos[4][2][2],;				    //RESERV
				"",;									//CHECK
				"",;									//TRIGGER
				"S",;									//PROPRI
				"N",;									//BROWSE
				"A",;									//VISUAL
				"R",;									//CONTEXT
				"",;									//OBRIGAT
				"",;									//VLDUSER
				"",;								  	//CBOX
				"",;									//CBOX SPA
				"",;		 		  					//CBOX ENG
				"",;									//PICTVAR
				"",;									//WHEN
				"",;									//INIBRW
				"009",;									//SXG
				"1",;									//FOLDER
				"N"})									//PYME

EndIf
		
If SX3->(!DbSeek("DTY_LOCQUI"))
	SX3->(DbSetOrder(1))
	SX3->(MsSeek("DTY"+"z",.T.))
	SX3->(dbSkip(-1))
	If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DTY"
		cOrdemOld  := SX3->X3_ORDEM
	EndIf
	cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	 := cOrdemOld		//Guarda o Ultima ordem
	
	Aadd(aSX3,{	"DTY",;							//Arquivo
				cOrdem,;						//Ordem
				"DTY_LOCQUI",;					//Campo
				"C",;							//Tipo
				1,;								//Tamanho
				0,;					   			//Decimal
				"Local Quitacao",;					//Titulo
				"",;					//Titulo SPA
				"",;					//Titulo ENG
				"Local Quitacao Contrato",;	    //Descricao
				"",;	    //Descricao SPA
				"",;	    //Descricao ENG
				"@!",;					  		//Picture
				"Pertence('01')",;				//VALID
				aPropCpos[4][2][1],;			//USADO
				"",;							//RELACAO
				"",;   							//F3
				1,;		   						//NIVEL
				aPropCpos[4][2][2],;				    //RESERV
				"",;									//CHECK
				"",;									//TRIGGER
				"S",;									//PROPRI
				"N",;									//BROWSE
				"V",;									//VISUAL
				"R",;									//CONTEXT
				"",;									//OBRIGAT
				"",;									//VLDUSER
				"0=Filial;1=Posto",;     				//CBOX
				"",;							//CBOX SPA
				"",;		 		  			//CBOX ENG
				"",;									//PICTVAR
				"",;									//WHEN
				"",;									//INIBRW
				"",;									//SXG
				"",;									//FOLDER
				"N"})									//PYME
EndIf        

If SX3->(!DbSeek("A2_LOCQUIT"))
	SX3->(DbSetOrder(1))
	SX3->(MsSeek("SA2"+"z",.T.))
	SX3->(dbSkip(-1))
	If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SA2"
		cOrdemOld  := SX3->X3_ORDEM
	EndIf
	cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	 := cOrdemOld		//Guarda o Ultima ordem
	
	Aadd(aSX3,{	"SA2",;							//Arquivo
				cOrdem,;						//Ordem
				"A2_LOCQUIT",;					//Campo
				"C",;							//Tipo
				1,;								//Tamanho
				0,;					   			//Decimal
				"Local Quitac",;					//Titulo
				"",;					//Titulo SPA
				"",;					//Titulo ENG
				"Local Quitacao",;	    //Descricao
				"",;	    //Descricao SPA
				"",;	    //Descricao ENG
				"@!",;					  		//Picture
				"Pertence('01')",;				//VALID
				aPropCpos[4][2][1],;			//USADO
				"",;							//RELACAO
				"",;   							//F3
				1,;		   						//NIVEL
				aPropCpos[4][2][2],;				    //RESERV
				"",;									//CHECK
				"",;									//TRIGGER
				"S",;									//PROPRI
				"N",;									//BROWSE
				"A",;									//VISUAL
				"R",;									//CONTEXT
				"",;									//OBRIGAT
				"",;									//VLDUSER
				"0=Filial;1=Posto",;     	 					//CBOX
				"",;							//CBOX SPA
				"",;		 		  			//CBOX ENG
				"",;									//PICTVAR
				"",;									//WHEN
				"",;									//INIBRW
				"",;									//SXG
				"6",;									//FOLDER
				"N"})									//PYME
EndIf      


If SX3->(DbSeek("DTY_STATUS"))
	 SX3->(DbSetOrder(1))
     If SX3->X3_CBOX == '1=Em Aberto;2=Aguard. Lib. p/ Pagto;3=Lib. p/ Pagto;4=Contr. Quit. com Ped. Compras;5=Contr. Quitado/Pagto. Realiz;6=Tit. Fatura'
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
				'1=Em Abert;2=Ag. Lib. Pg;3=Lib. Pg;4=Contr. Quit. c Ped. Comp.;5=Contr. Quit/Pg. Realiz;6=Tit. Fatura;7=Ag. WS;8=Ag. Autoriz. Pg',;     	 					//CBOX
				SX3->X3_CBOXSPA,;							//CBOX SPA
				SX3->X3_CBOXENG,;		 		  			//CBOX ENG
				SX3->X3_PICTVAR,;									//PICTVAR
				SX3->X3_WHEN,;									//WHEN
				SX3->X3_INIBRW,;									//INIBRW
				SX3->X3_GRPSXG,;									//SXG
				SX3->X3_FOLDER,;									//FOLDER
				SX3->X3_PYME})									//PYME  	
     Endif
Endif   

SX3->(DbSetOrder(2))
If SX3->(DbSeek("DEG_CODACE"))
	SX3->(DbSetOrder(1))
	Aadd(aSX3,{	SX3->X3_ARQUIVO,;							//Arquivo
				SX3->X3_ORDEM,;						//Ordem
				SX3->X3_CAMPO,;					//Campo
				SX3->X3_TIPO,;							//Tipo
				40,;								//Tamanho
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
				SX3->X3_GRPSXG,;									//SXG
				SX3->X3_FOLDER,;									//FOLDER
				SX3->X3_PYME})									//PYME
EndIf 


			
Return(aSX3)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS113SX7 ³ Autor ³Guilherme R. Gaiofatto ³ Data ³ 21.12.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao do SX7                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS113SX7()

Local aSX7    := {}
Local lExist  := .F.

If DUP->(FieldPos('DUP_IDOPE')) > 0
SX7->(DbSetOrder(1))
	If SX7->(dbSeek("DUP_CODMOT"))
		While SX7->(!EoF()) .AnD. SX7->X7_CAMPO == "DUP_CODMOT"
		    If SX7->X7_SEQUENC == "003" .And. SX7->X7_CAMPO == "DUP_CODMOT"
		    	lExist := .T.
		    EndIf
			SX7->(DbSkip())
		EndDo
		If !lExist
		Aadd(aSX7,{	"DUP_CODMOT",; 		//Campo
					"003",;				//Sequencia
					"Posicione('DEL',1,xFilial('DEL')+DUP_CODMOT+M->DTR_CODOPE,'DEL_IDOPE')                              ",;	//Regra
					"DUP_IDOPE",;   	//Campo Dominio
					"P",;               //Tipo
					"N",;  				//Posiciona?
					"",;				//Alias
					0,;					//Ordem do Indice
					"",;				//Chave
					"S",;				//Proprietario
					""})				//Condicao 
		EndIf			
	EndIf 
EndIf   

Return aSX7

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o     ³TMS113SXB ³ Autor ³Guilherme R. Gaiofatto ³ Data ³ 30.11.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o  ³ Retorna os dados para atualizacao do SXB                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS113SXB()

Local aSXB := {}     

//-- Consulta  para campo DUO_OPECOL e DUO_OPEENT
aadd(aSXB,{	"DEJ1","1","01","RE","Operacoes x Oper","Operacion x Oper","Operations x Oper","DEJ"})
aadd(aSXB,{	"DEJ1","2","01","01","Operacoes"       ,"Operaciones"     ,"Operations"       ,"TMSOPERF3()"}) 
aadd(aSXB,{	"DEJ1","5","01","01",""                ,""                ,""                 ,"VAR_IXB"})

Return aSXB

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o     ³TMSAtuHlp ³ Autor ³Guilherme R. Gaiofatto ³ Data ³05/12/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o  ³ Retorna os dados para atualizacao dos Helps                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMSAtuHlp()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajustando os Helps de Campos                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    
              
PutHelp('PA2_LOCQUIT',{'Informa onde será o local da quitação.'},;
						{'Información, donde la ubicación de la descarga.'},;
						{'Reports where is the location of the discharge.'},.F.) 
						  					                                                          
PutHelp('PDUO_OPEENT',{'Codigo da Operacao de Entrega'},;
						{'Codigo de la operacion de entrega'},;
						{'Delivery Operation code.'},.F.) 
PutHelp('PDUO_PGPEDG',{'Cliente possui vale-pedágio?'},;
						{'El cliente tiene peaje del valle'},;
						{'Customer has toll-valley'},.F.)     
						
PutHelp('PDTY_LOCQUI',{'Local de quitação do contrato'},;
						{'lugar de descarga del contrato'},;
						{'place of discharge of contract.'},.F.)   
						
PutHelp('PDTR_CIOT',{'Código Identificador do Operador de transporte'},;
						{'Código de identificación del operador de transporte'},;
						{'Identifier Code of the transport operator'},.F.) 		 
						
PutHelp('PDTR_TIPCRG',{'Tipo de carregamento'},;
						{'Tipo de carga'},;
						{'Type of loading..'},.F.)   

PutHelp('PDEG_BANCO',{'Banco da Operadora de Frota'},;
						{'Banco de operador de la flota'},;
						{'Bank of Fleet Operator.'},.F.)  
						
PutHelp('PDEG_AGENCI',{'Agencia da Operadora de Frota'},;
					{'Agencia de la flota del operador'},;
					{'Agency Operator Fleet.'},.F.) 
					
PutHelp('PDEG_NUMCON',{'Número da conta da Operadora de Frota'},;        
						{'número de cuenta de la flota del operador'},;
						{'account number of the Operator Fleet'},.F.)								
						
Return(.T.)

/*            
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o     ³TMS11R113Des³Autor  ³Guilherme R. Gaiofatto³ Data ³ 25.11.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o  ³ Retorna a Descricao do Update                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                 

Function TMS11R113Des()

Local aRet 	:= {}                                                                       

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ESTRUTURA DO ARRAY aRET:                                             ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ aRet[01] - (C) Nome da Function                                      ³
//³ aRet[02] - (C) Descritivo do Update                                  ³
//³ aRet[03] - (L) Situacao para determinar se o Update ja foi executado ³
//³ aRet[04] - (C) Numero do Chamado / Numero do BOPS                    ³                                              
//³ aRet[05] - (C) Boletim tecnico publicado no FTP (Nome do Arquivo)    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

AAdd( aRet, 'TMS11R113')
AAdd( aRet, 'Repom - Inclusão de novos campos')
AAdd( aRet, AliasIndic("DTR") .And. DTR->(FieldPos('DTR_CIOT')) > 0 ) 
AAdd( aRet, ' TEJTRE / 00000002511/2012')
AAdd( aRet, '' )           

Return( aRet )
