#Include 'Protheus.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TMS11R208 ³Autor  ³ Felipe Barbieri       ³Data  ³ 08.08.16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³  -  Inclusao de Região de Origem MDF-e - Serie 3           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaTMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R208()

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
	
	aRet[3] := TMS208SX3()	
	aRet[5] := TMS208SX7()
    
Return( aRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao   ³TMS11R208Des ³  Autor ³ Felipe Barbieri    ³Data  ³ 08.08.16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a Descricao do Update                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R208Des()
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
	SX3->(dbSeek("DYB"))

	AAdd( aRet, 'TMS11R208' )
	AAdd( aRet, 'Inclusão de Região de Origem de Carregamento MDF-e - Serie 3' )
	AAdd( aRet, AliasIndic("DYB") .And. DYB->(FieldPos('DYB_CDOMDF')) > 0 )
	AAdd( aRet, 'TVNTS2' )
	AAdd( aRet, '' )
	
Return( aRet )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TMS208SX3 ³ Autor ³ Felipe Barbieri       ³Data  ³ 08.08.16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna os dados para atualizacao do SX3                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS208SX3()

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
	
	If	SX3->(!DbSeek("DYB_CDOMDF"))      
	
		SX3->(DbSetOrder(1))
		SX3->(MsSeek("DYB"+"z",.T.))
		SX3->(dbSkip(-1))
		If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DYB"
			cOrdemOld  := SX3->X3_ORDEM
		EndIf                 
	
		cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem    := cOrdemOld	//Guarda o Ultima ordem

		Aadd(aSX3,{	"DYB",;		//Arquivo
		cOrdem,;						//Ordem
		"DYB_CDOMDF",;				//Campo
		"C",;							//Tipo
		6,;						   //Tamanho
		0,;					   	 	   //Decimal
		"Cd.Ori.MDF-e",;	    	//Titulo
		"",;	    	           	//Titulo SPA
		"",;          				//Titulo ENG
		"Região Ori. Carreg. MDF-e",;	    //Descricao
		"",;		                  //Descricao SPA
		"",;	                     //Descricao ENG
		"@!",;							//Picture
		'ExistCpo("DUY",M->DYB_CDOMDF)',;	//VALID
		aPropCpos[4][2][1],;			//USADO
		"",;							//RELACAO
		"DUY",;   						//F3
		1,;		   						//NIVEL
		aPropCpos[4][2][2],;			//RESERV
		"",;							//CHECK
		"S",;							//TRIGGER
		"S",;							//PROPRI
		"N",;							//BROWSE
		"A",;							//VISUAL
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
	
	cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1 
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld	//Guarda o Ultima ordem

	Aadd(aSX3,{	"DYB",;		//Arquivo
		cOrdem,;						//Ordem
		"DYB_ORIMDF",;				//Campo
		"C",;							//Tipo
		60,;						   //Tamanho
		0,;					   	 	   //Decimal
		"Origem MDF-e",;	    	//Titulo
		"",;	    	           	//Titulo SPA
		"",;          				//Titulo ENG
		"Origem Carreg. MDF-e",;	    //Descricao
		"",;		                  //Descricao SPA
		"",;	                     //Descricao ENG
		"@!",;							//Picture
		"",;							//VALID
		aPropCpos[4][2][1],;			//USADO
		'Iif(Inclui,"",Posicione("DUY",1,xFilial("DUY")+DYB->DYB_CDOMDF,"DUY_DESCRI"))',; 	//RELACAO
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
		"",;							//INIBRW
		"",;							//SXG
		"1",;							//FOLDER
		"S"})							//PYME

Return(aSX3)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS208SX7 Autor ³ Felipe Barbieri     º Data ³  08.08.16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX7 - Gatilhos      ³±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS208SX7()
Local aSX7      := {}

SX7->(DbSetOrder(1))
If SX7->(!dbSeek("DYB_CDOMDF"))
	Aadd(aSX7,{	;
		'DYB_CDOMDF'													, ; //X7_CAMPO
		'001'															, ; //X7_SEQUENC
		'DUY->DUY_DESCRI'													, ; //X7_REGRA
		'DYB_ORIMDF'													, ; //X7_CDOMIN
		'P'																, ; //X7_TIPO
		'S'																, ; //X7_SEEK
		'DUY'															, ; //X7_ALIAS
		1																, ; //X7_ORDEM
		'xFilial("DUY")+M->DYB_CDOMDF'								, ; //X7_CHAVE
		'S'																, ; //X7_PROPRI
		'!Empty(FwFldGet("DYB_CDOMDF"))'								} ) //X7_CONDIC
EndIf

Return aClone( aSX7 )