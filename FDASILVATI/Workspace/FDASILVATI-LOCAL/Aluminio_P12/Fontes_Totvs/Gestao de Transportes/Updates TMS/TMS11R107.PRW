#INCLUDE "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS11R107 ³Autor  ³ Leandro Paulino       ³Data  ³ 27.02.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Criar campos necessários para Ct-e em Modo Express         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³BOPS      ³ 											    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaTMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function TMS11R107()     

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

TMS11R107Des()

aRet[3] := TMS107SX3()
aRet[4] := TMS107SX5()
aRet[5] := TMS107SX7()

Return( aRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS107SX3 ³ Autor ³Leandro Paulino        ³ Data ³ 27.02.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao do SX3                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS107SX3()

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
       
If SX3->(!DbSeek(Padr("A2_RNTRC",10)))	
	SX3->(DbSetOrder(1))
	SX3->(MsSeek("SA2"+"z",.T.))
	SX3->(dbSkip(-1))
	If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SA2"
		cOrdemOld := Soma1(SX3->X3_ORDEM)
	EndIf
	cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	 := cOrdemOld		//Guarda o Ultima ordem
	Aadd(aSX3,{	"SA2",;						//Arquivo
				cOrdem,;					//Ordem
				"A2_RNTRC",;				//Campo
				"C",;						//Tipo
				14,;							//Tamanho
				0,;					   		//Decimal
				"RNTRC",;					//Titulo
				"RNTRC",;					//Titulo SPA
				"RNTRC",;					//Titulo ENG
				"Reg. Nac. Tr. Rod. Cargas",;//Descricao
				"Nat. Reg. R. Fr. Carriers",;//Descricao SPA
				"Reg. Nac. Tr. Mrc. Carret",;//Descricao ENG
				"@9",;					//Picture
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
				"A",;						//VISUAL
				"R",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"",;   					//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"6",;						//FOLDER
				"N"})						//PYME

Else

	Aadd(aSX3,{"SA2",;						//Arquivo
					SX3->X3_ORDEM,;
					SX3->X3_CAMPO,;
					SX3->X3_TIPO,;
					14,;
					SX3->X3_DECIMAL,;
					SX3->X3_TITULO,;
					SX3->X3_TITSPA,;
					SX3->X3_TITENG,;
					SX3->X3_DESCRIC,;
					SX3->X3_DESCSPA,;
					SX3->X3_DESCENG,;
					"@9",;					//Picture
					SX3->X3_VALID,; //SX3->X3_VALID,;
					SX3->X3_USADO,;
					SX3->X3_RELACAO,;
					SX3->X3_F3,;
					SX3->X3_NIVEL,;
					SX3->X3_RESERV,;
					SX3->X3_CHECK,;
					SX3->X3_TRIGGER,;
					SX3->X3_PROPRI,;
					SX3->X3_BROWSE,; // SX3->X3_BROWSE,;
					SX3->X3_VISUAL,;
					SX3->X3_CONTEXT,;
					SX3->X3_OBRIGAT,;
					SX3->X3_VLDUSER,;
					SX3->X3_CBOX,; //SX3->X3_CBOX,;
					SX3->X3_CBOXSPA,;
					SX3->X3_CBOXENG,;
					SX3->X3_PICTVAR,;
					SX3->X3_WHEN,;
					SX3->X3_INIBRW,;
					SX3->X3_GRPSXG,;
					SX3->X3_FOLDER,;
					SX3->X3_PYME})
EndIf

If SX3->(!DbSeek("DUT_TIPROD"))
	SX3->(DbSetOrder(1))
	SX3->(MsSeek("DUT"+"z",.T.))
	SX3->(dbSkip(-1))
	If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DUT"
		cOrdemOld  := SX3->X3_ORDEM
	EndIf
	cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	 := cOrdemOld		//Guarda o Ultima ordem
	
	Aadd(aSX3,{	"DUT",;							//Arquivo
				cOrdem,;								//Ordem
				"DUT_TIPROD",;						//Campo
				"C",;									//Tipo
				2,;									//Tamanho
				0,;					   			//Decimal
				"Tp.Rodado",;					//Titulo
				"Tp.de Toma",;					//Titulo SPA
				"Shot Type",;						//Titulo ENG
				"Tipo de Rodado (Ct-e)    ",;	//Descricao
				"Tipo de Toma (Ct-e) "		,;	//Descricao SPA
				"Shot Type (Ct-e)"			,;	//Descricao ENG
				"@!",;					  			//Picture
				"Vazio() .Or. ExistCpo('SX5','MU'+M->DUT_TIPROD)",;//VALID
				aPropCpos[4][2][1],;				//USADO
				"",;									//RELACAO
				"MU",;   							//F3
				1,;		   						//NIVEL
				aPropCpos[4][2][2],;				//RESERV
				"",;									//CHECK
				"S",;									//TRIGGER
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
				"",;									//FOLDER
				"S"})									//PYME

	cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdem := RetAsc(Str(cOrdem),2,.T.)
	
	Aadd(aSX3,{	"DUT",;							//Arquivo
				cOrdem,;								//Ordem
				"DUT_DESROD",;						//Campo
				"C",;									//Tipo
				20,;									//Tamanho
				0,;					   			//Decimal
				"Desc.Rodado",;					//Titulo
				"Desc.Toma",;						//Titulo SPA
				"Shot Desc.",;						//Titulo ENG
				"Descricao Rodado (Ct-e)",;	//Descricao
				"Descrip. de Toma (Ct-e)"	,;	//Descricao SPA
				"Shot description (Ct-e)"	,;	//Descricao ENG
				"@!",;					  			//Picture
				"",;									//VALID
				aPropCpos[4][2][1],;				//USADO
				"Iif(Inclui,'',Tabela('MU',DUT->DUT_TIPROD,.F.))",;//RELACAO
				"",;   								//F3
				1,;		   						//NIVEL
				aPropCpos[4][2][2],;				//RESERV
				"",;									//CHECK
				"",;									//TRIGGER
				"S",;									//PROPRI
				"S",;									//BROWSE
				"V",;									//VISUAL
				"V",;									//CONTEXT
				"",;									//OBRIGAT
				"",;									//VLDUSER
				"",;	  								//CBOX
				"",;									//CBOX SPA
				"",;		 		  					//CBOX ENG
				"",;									//PICTVAR
				"",;									//WHEN
				"Tabela('MU',DUT->DUT_TIPROD,.F.)",;									//INIBRW
				"",;									//SXG
				"",;									//FOLDER
				"S"})									//PYME
				
	cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdem := RetAsc(Str(cOrdem),2,.T.)
	
	Aadd(aSX3,{	"DUT",;							//Arquivo
				cOrdem,;								//Ordem
				"DUT_TIPCAR",;						//Campo
				"C",;									//Tipo
				2,;									//Tamanho
				0,;					   			//Decimal
				"Tp.Carroce.",;					//Titulo
				"Tp.de Cuerpo",;					//Titulo SPA
				"Body Type",;						//Titulo ENG
				"Tipo de Carroceria (Ct-e)",;	//Descricao
				"Tipo de Cuerpo (Ct-e)",;		//Descricao SPA
				"Body Type (Ct-e)",;				//Descricao ENG
				"@!",;					  			//Picture
				"Vazio() .Or. ExistCpo('SX5','MV'+M->DUT_TIPCAR)",;//VALID
				aPropCpos[4][2][1],;				//USADO
				"",;									//RELACAO
				"MV",;		   						//F3
				1,;		   						//NIVEL
				aPropCpos[4][2][2],;				//RESERV
				"",;									//CHECK
				"S",;									//TRIGGER
				"S",;									//PROPRI
				"S",;									//BROWSE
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
				"",;									//SXG
				"",;									//FOLDER
				"S"})									//PYME

	cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdem := RetAsc(Str(cOrdem),2,.T.)

	Aadd(aSX3,{	"DUT",;							//Arquivo
				cOrdem,;								//Ordem
				"DUT_DESCAR",;						//Campo
				"C",;									//Tipo
				20,;									//Tamanho
				0,;					   			//Decimal
				"Desc.Carroce",;					//Titulo
				"Desc.Cuerpo",;					//Titulo SPA
				"Body Desc.",;						//Titulo ENG
				"Descri. Carroceria(Ct-e)",;	//Descricao
				"Descrip. de Cuerpo (Ct-e)"	,;	//Descricao SPA
				"Body description (Ct-e)"	,;	//Descricao ENG
				"@!",;					  			//Picture
				"",;									//VALID
				aPropCpos[4][2][1],;				//USADO
				"Iif(Inclui,'',Tabela('MV',DUT->DUT_TIPCAR,.F.))",; //RELACAO
				"",;   								//F3
				1,;		   						//NIVEL
				aPropCpos[4][2][2],;				//RESERV
				"",;									//CHECK
				"",;									//TRIGGER
				"S",;									//PROPRI
				"S",;									//BROWSE
				"V",;									//VISUAL
				"V",;									//CONTEXT
				"",;									//OBRIGAT
				"",;									//VLDUSER
				"",;	  								//CBOX
				"",;									//CBOX SPA
				"",;		 		  					//CBOX ENG
				"",;									//PICTVAR
				"",;									//WHEN
				"Tabela('MV',DUT->DUT_TIPCAR,.F.)",;									//INIBRW
				"",;									//SXG
				"",;									//FOLDER
				"S"})									//PYME
EndIf

SX3->(dbSetOrder(2))
If SX3->(dbSeek('DUT_CATVEI'))
	RecLock('SX3',.F.)
	SX3->X3_TRIGGER := 'S'
	MsUnLock()
EndIf	
					
Return(aSX3)


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS107SX5 ³ Autor ³Leandro Paulino        ³ Data ³22.03.2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX5 - Campos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao TMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMS107SX5()
Local aSX5    := {}

              
SX5->(dbSetOrder(1))
//--Pesquisa um campo existente para gravar o Reserv e o Usado (Campo Filial).

If SX5->(!MsSeek(xFilial("SX5")+"MU"))
	Aadd(aSX5,{"00",;					// Arquivo
	"MU",;								// Chave
	"TIPOS DE RODADO (Ct-e)",;		// Portugues
	"FOTO DE LOS TIPOS (Ct-e)",;	// Espanhol
	"SHOT TYPES (Ct-e)"})			// Ingles
	//--------------------------------------------	
	//Campos da tabela.
	//--------------------------------------------
	Aadd(aSX5,{	'MU',; 		// Tabela
	'00',;						// Chave
	'NAO APLICAVEL',;			// Portugues
	'NO ES APLICABLE',; 		// Espanhol
	'NOT APPLICABLE'}) 		// Ingles
	
	Aadd(aSX5,{	'MU',; 		// Tabela
	'01',;						// Chave
	'TRUCK',;					// Portugues
	'CAMION',;	 				// Espanhol
	'TRUCK'}) 					// Ingles
	
	Aadd(aSX5,{	'MU',; 		// Tabela
	'02',;						// Chave
	'TOCO',;		 				// Portugues
	'MUÑON',; 					// Espanhol
	'STUMP'}) 					// Ingles
	
	Aadd(aSX5,{	'MU',; 		// Tabela
	'03',;						// Chave
	'CAVALO MECANICO',;		// Portugues
	'CABALLO MECANICO',; 	// Espanhol
	'TRACTOR'}) 				// Ingles
	
	Aadd(aSX5,{	'MU',; 		// Tabela
	'04',;						// Chave
	'VAN',;						// Portugues
	'VAN',; 						// Espanhol
	'VAN'}) 				 		// Ingles
	
	Aadd(aSX5,{	'MU',; 		// Tabela
	'05',;						// Chave
	'UTILTARIO',;				// Portugues
	'UTILIDAD',; 				// Espanhol
	'UTILITY'}) 				// Ingles

EndIf

If SX5->(!MsSeek(xFilial("SX5")+"MV"))
	Aadd(aSX5,{"00",;					// Arquivo
	"MV",;								// Chave
	"TIPOS DE CARROCERIA (Ct-e)",;		// Portugues
	"TIPOS DE CUERPO (Ct-e)",;	// Espanhol
	"BODY TYPES(Ct-e)"})			// Ingles
	//--------------------------------------------	
	//Campos da tabela.
	//--------------------------------------------
	Aadd(aSX5,{	'MV',; 		// Tabela
	'00',;						// Chave
	'NAO APLICAVEL',;			// Portugues
	'NO ES APLICABLE',; 		// Espanhol
	'NOT APPLICABLE'}) 		// Ingles
	
	Aadd(aSX5,{	'MV',; 		// Tabela
	'01',;						// Chave
	'ABERTA',;					// Portugues
	'ABIERTA',;	 				// Espanhol
	'OPEN'}) 					// Ingles
	
	Aadd(aSX5,{	'MV',; 		// Tabela
	'02',;						// Chave
	'FECHADA/BAU',;		 	// Portugues
	'CERRADA/TRONCO',; 	// Espanhol
	'CLOSE/TRUNCK'}) 			// Ingles
	
	Aadd(aSX5,{	'MV',; 		// Tabela
	'03',;						// Chave
	'GRANELERA',;		// Portugues
	'DE GRANOS ',; 	// Espanhol
	'GRAIN'}) 				// Ingles
	
	Aadd(aSX5,{	'MV',; 				 // Tabela
	'04',;								 // Chave
	'PORTA CONTAINER',;  			 // Portugues
	'CONTENEDORES EN LOS PUERTOS',;// Espanhol
	'CONTAINER PORT'}) 				 // Ingles
	
	Aadd(aSX5,{	'MV',; 		// Tabela
	'05',;						// Chave
	'SIDER',;				// Portugues
	'SIDER',; 				// Espanhol
	'SIDER'}) 				// Ingles

EndIf

Return(aSX5)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS107SX7 ³ Autor ³Leandro Paulino       	³ Data ³ 22.03.11³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao do SX7                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS107SX7()

Local aSX7    := {}

SX7->(DbSetOrder(1))
If SX7->(!dbSeek("DUT_TIPROD"))
	Aadd(aSX7,{	"DUT_TIPROD",; //Campo
				"001",;				//Sequencia
				"X5Descri()",;		//Regra
				"DUT_DESROD",;   	//Campo Dominio
				"P",;             //Tipo
				"S",;  				//Posiciona?
				"SX5",;					//Alias
				1,;					//Ordem do Indice
				"xFilial('SX5')+'MU'+M->DUT_TIPROD",;//Chave
				"S",;					//Proprietario
				"!Empty(M->DUT_TIPROD)"})//Condicao
EndIf

If SX7->(!dbSeek("DUT_TIPCAR"))
	Aadd(aSX7,{	"DUT_TIPCAR",; //Campo
				"001",;				//Sequencia
				"X5Descri()",;		//Regra
				"DUT_DESCAR",;    //Campo Dominio
				"P",;             //Tipo
				"S",;  				//Posiciona?
				"SX5",;				//Alias
				1,;					//Ordem do Indice
				"xFilial('SX5')+'MV'+M->DUT_TIPCAR",;//Chave
				"S",;				//Proprietario
				"!Empty(M->DUT_TIPCAR)"})				//Condicao
EndIf

If SX7->(!dbSeek("DUT_CATVEI"))

	//GATILHA PARA O DUT_TIPROD E DUT_TIPCAR
	
	Aadd(aSX7,{	"DUT_CATVEI",; //Campo
				"001",;				//Sequencia
				"'03'",;				//Regra
				"DUT_TIPROD",;    //Campo Dominio
				"P",;             //Tipo
				"N",;  				//Posiciona?
				"",;   				//Alias
				0,;					//Ordem do Indice
				"",;					//Chave
				"S",;					//Proprietario
				"M->DUT_CATVEI == '2'"})			//Condicao
			

	Aadd(aSX7,{	"DUT_CATVEI",; //Campo
				"002",;				//Sequencia
				"'05'"        ,;	//Regra
				"DUT_TIPROD",;    //Campo Dominio
				"P",;             //Tipo
				"N",;  				//Posiciona?
				"",;   				//Alias
				0,;					//Ordem do Indice
				"",;//Chave
				"S",;				//Proprietario
				"M->DUT_CATVEI == '5'"})				//Condicao								
				
	Aadd(aSX7,{	"DUT_CATVEI",; //Campo
				"003",;				//Sequencia
				"Space(2)",;		//Regra
				"DUT_TIPROD",;    //Campo Dominio
				"P",;             //Tipo
				"N",;  				//Posiciona?
				"",;   				//Alias
				0,;					//Ordem do Indice
				"",;					//Chave
				"S",;					//Proprietario
				"!(M->DUT_CATVEI $ '2;5')"})//Condicao

	Aadd(aSX7,{	"DUT_CATVEI",; //Campo
				"004",;				//Sequencia
				"'00'"        ,;	//Regra
				"DUT_TIPCAR",;    //Campo Dominio
				"P",;             //Tipo
				"N",;  				//Posiciona?
				"",;   				//Alias
				0,;					//Ordem do Indice
				"",;					//Chave
				"S",;					//Proprietario
				"M->DUT_CATVEI $ '2;5'"})//Condicao

	Aadd(aSX7,{	"DUT_CATVEI",; //Campo
				"005",;				//Sequencia
				"Space(2)",;			//Regra
				"DUT_TIPCAR",;    //Campo Dominio
				"P",;             //Tipo
				"N",;  				//Posiciona?
				"",;   				//Alias
				0,;					//Ordem do Indice
				"",;//Chave
				"S",;				//Proprietario
				"!(M->DUT_CATVEI $ '2;5')"})				//Condicao				
		   
	//GATILHA DUT_DESROD e DUT_DESCAR
	// 2 - DESCAR = NAO APLICAVEL

	Aadd(aSX7,{	"DUT_CATVEI",; //Campo
				"006",;				//Sequencia
				"X5Descri()"  ,;	//Regra
				"DUT_DESROD",;    //Campo Dominio
				"P",;             //Tipo
				"S",;  				//Posiciona?
				"SX5",;   			//Alias
				1,;					//Ordem do Indice
				"xFilial('SX5')+'MU'+M->DUT_TIPROD",;//Chave
				"S",;				//Proprietario
				"M->DUT_CATVEI  $ '2;5'"})			//Condicao
	
	Aadd(aSX7,{	"DUT_CATVEI",; //Campo
				"007",;				//Sequencia
				"X5Descri()"        ,;		//Regra
				"DUT_DESCAR",;    //Campo Dominio
				"P",;             //Tipo
				"S",;  				//Posiciona?
				"SX5",;   				//Alias
				1,;					//Ordem do Indice
				"xFilial('SX5')+'MV'+M->DUT_TIPCAR",;//Chave
				"S",;				//Proprietario
				"M->DUT_CATVEI $ '2;5'"})			//Condicao
					
				
	Aadd(aSX7,{	"DUT_CATVEI",; //Campo
				"008",;				//Sequencia
				"Space(20)",;		//Regra
				"DUT_DESROD",;    //Campo Dominio
				"P",;             //Tipo
				"N",;  				//Posiciona?
				"",;   				//Alias
				0,;					//Ordem do Indice
				"",;//Chave
				"S",;				//Proprietario
				"!(M->DUT_CATVEI $ '2;5')"})				//Condicao
				
		Aadd(aSX7,{	"DUT_CATVEI",; //Campo
				"009",;				//Sequencia
				"Space(20)",;		//Regra
				"DUT_DESCAR",;    //Campo Dominio
				"P",;             //Tipo
				"N",;  				//Posiciona?
				"",;   				//Alias
				0,;					//Ordem do Indice
				"",;//Chave
				"S",;				//Proprietario
				"!(M->DUT_CATVEI $ '2;5')"})				//Condicao				
				
EndIf

Return(aSX7)




/*            
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS11R107Des³Autor  ³Leandro Paulino       ³ Data ³ 27.02.11³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a Descricao do Update                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                 

Function TMS11R107Des()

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

AAdd( aRet, 'TMS11R107')
AAdd( aRet, 'Ct-e (Modo Express - Informações do veículo)')
AAdd( aRet, AliasIndic("DUT") .And. DUT->(FieldPos('DUT_TIPROD')) > 0 ) 
AAdd( aRet, ' SDHIEC / 00000005769/2011')
AAdd( aRet, '' )           

Return( aRet )